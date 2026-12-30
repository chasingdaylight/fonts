//! Prints what the checks of a built TrueType font need: its tables, names,
//! style bits, advance widths, mapped private use code points, GSUB features,
//! and the outline of each glyph asked for.
//! Usage: zig run tools/fontinfo.zig -- FONT [GLYPH... | all | chars]
//! A GLYPH is a code point (U+0067) or a glyph name the post table lists
//! beyond the standard Macintosh names (g.cv02). Each prints a line
//! "glyph GLYPH ID HASH SHAPE XMIN YMIN XMAX YMAX INSTRUCTIONS": the hashes
//! cover the points and contours, not the instructions, so a hinted glyph
//! hashes as the unhinted one; SHAPE is the same wherever the glyph is moved
//! to; INSTRUCTIONS counts the bytes of its hinting. "all" prints
//! "id ID HASH" for every glyph instead, and "chars" "char CODE ID HASH" for
//! every code point the Unicode cmap maps (CODE as U+0067).

const std = @import("std");

const Error = error{ Truncated, TableMissing, NoUnicodeCmap, GlyphNotFound, BadGlyphArgument, Usage };

const Font = struct {
    data: []const u8,

    fn int(f: Font, comptime T: type, at: usize) Error!T {
        const n = @sizeOf(T);
        if (at + n > f.data.len) return error.Truncated;
        return std.mem.readInt(T, f.data[at..][0..n], .big);
    }

    fn slice(f: Font, at: usize, len: usize) Error![]const u8 {
        if (at + len > f.data.len) return error.Truncated;
        return f.data[at..][0..len];
    }

    /// The offset of a table, or null where the font has none.
    fn find(f: Font, tag: []const u8) Error!?usize {
        const count = try f.int(u16, 4);
        for (0..count) |i| {
            const rec = 12 + 16 * i;
            if (std.mem.eql(u8, try f.slice(rec, 4), tag)) return try f.int(u32, rec + 8);
        }
        return null;
    }

    fn table(f: Font, tag: []const u8) Error!usize {
        return (try f.find(tag)) orelse error.TableMissing;
    }
};

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const io = init.io;
    const args = try init.minimal.args.toSlice(arena);
    if (args.len < 2) return error.Usage;
    const font: Font = .{ .data = try std.Io.Dir.cwd().readFileAlloc(io, args[1], arena, .limited(1 << 28)) };

    var buf: [4096]u8 = undefined;
    var stdout = std.Io.File.stdout().writerStreaming(io, &buf);
    const out = &stdout.interface;

    try out.writeAll("tables");
    const count = try font.int(u16, 4);
    for (0..count) |i| try out.print(" {s}", .{std.mem.trimEnd(u8, try font.slice(12 + 16 * i, 4), " ")});
    try out.writeAll("\n");

    for ([_]u16{ 0, 1, 2, 3, 4, 5, 6, 16, 17 }) |id| {
        try out.print("name{d} ", .{id});
        try writeName(font, out, id);
        try out.writeAll("\n");
    }

    const os2 = try font.table("OS/2");
    const head = try font.table("head");
    const post = try font.table("post");
    try out.print("weight {d}\n", .{try font.int(u16, os2 + 4)});
    try out.print("fs_selection {d}\n", .{try font.int(u16, os2 + 62)});
    try out.print("mac_style {d}\n", .{try font.int(u16, head + 44)});
    try out.print("fixed_pitch {d}\n", .{try font.int(u32, post + 12)});
    try out.print("glyphs {d}\n", .{try font.int(u16, (try font.table("maxp")) + 4)});
    try writeAdvances(font, out);
    try out.print("pua {d}\n", .{try countPrivateUse(font)});
    try writeFeatures(font, out);

    if (args.len == 3 and std.mem.eql(u8, args[2], "all")) {
        const glyphs = try font.int(u16, (try font.table("maxp")) + 4);
        for (0..glyphs) |g| try out.print("id {d} {x:0>16}\n", .{ g, (try outline(font, @intCast(g))).hash });
        try out.flush();
        return;
    }
    if (args.len == 3 and std.mem.eql(u8, args[2], "chars")) {
        var cp: u21 = 0;
        while (cp <= 0x10FFFF) : (cp += 1) {
            const g = try glyphOf(font, cp);
            if (g != 0) try out.print("char U+{X:0>4} {d} {x:0>16}\n", .{ cp, g, (try outline(font, g)).hash });
        }
        try out.flush();
        return;
    }
    for (args[2..]) |arg| {
        const glyph = if (std.mem.startsWith(u8, arg, "U+"))
            try glyphOf(font, std.fmt.parseInt(u21, arg[2..], 16) catch return error.BadGlyphArgument)
        else
            try glyphNamed(font, arg);
        const o = try outline(font, glyph);
        try out.print("glyph {s} {d} {x:0>16} {x:0>16} {d} {d} {d} {d} {d}\n", .{ arg, glyph, o.hash, o.shape, o.box[0], o.box[1], o.box[2], o.box[3], o.instructions });
    }
    try out.flush();
}

/// The English name of Windows (platform 3), or "-" where there is none.
fn writeName(font: Font, out: *std.Io.Writer, id: u16) !void {
    const name = try font.table("name");
    const count = try font.int(u16, name + 2);
    const strings = name + try font.int(u16, name + 4);
    for (0..count) |i| {
        const rec = name + 6 + 12 * i;
        if (try font.int(u16, rec) != 3 or try font.int(u16, rec + 4) != 0x409 or try font.int(u16, rec + 6) != id) continue;
        const text = try font.slice(strings + try font.int(u16, rec + 10), try font.int(u16, rec + 8));
        var k: usize = 0;
        while (k + 1 < text.len) : (k += 2) {
            var c: u21 = std.mem.readInt(u16, text[k..][0..2], .big);
            if (c >= 0xD800 and c < 0xDC00 and k + 3 < text.len) {
                const low = std.mem.readInt(u16, text[k + 2 ..][0..2], .big);
                c = 0x10000 + ((c - 0xD800) << 10) + (low - 0xDC00);
                k += 2;
            }
            var utf8: [4]u8 = undefined;
            const n = std.unicode.utf8Encode(c, &utf8) catch return error.Truncated;
            try out.writeAll(utf8[0..n]);
        }
        return;
    }
    try out.writeAll("-");
}

/// The distinct advance widths of the hmtx table.
fn writeAdvances(font: Font, out: *std.Io.Writer) !void {
    const metrics = try font.int(u16, (try font.table("hhea")) + 34);
    const hmtx = try font.table("hmtx");
    var seen: [16]u16 = undefined;
    var n: usize = 0;
    for (0..metrics) |i| {
        const w = try font.int(u16, hmtx + 4 * i);
        if (std.mem.findScalar(u16, seen[0..n], w) == null and n < seen.len) {
            seen[n] = w;
            n += 1;
        }
    }
    try out.writeAll("advances");
    for (seen[0..n]) |w| try out.print(" {d}", .{w});
    try out.writeAll("\n");
}

/// The tags of the GSUB feature list, each once.
fn writeFeatures(font: Font, out: *std.Io.Writer) !void {
    try out.writeAll("features");
    if (try font.find("GSUB")) |gsub| {
        const list = gsub + try font.int(u16, gsub + 6);
        const count = try font.int(u16, list);
        for (0..count) |i| {
            const tag = try font.slice(list + 2 + 6 * i, 4);
            var again = false;
            for (0..i) |j| again = again or std.mem.eql(u8, tag, try font.slice(list + 2 + 6 * j, 4));
            if (!again) try out.print(" {s}", .{tag});
        }
    }
    try out.writeAll("\n");
}

/// The Unicode cmap subtable: format 12 (3, 10) where there is one, else
/// format 4 (3, 1).
fn unicodeCmap(font: Font) Error!usize {
    const cmap = try font.table("cmap");
    var best: ?usize = null;
    for (0..try font.int(u16, cmap + 2)) |i| {
        const rec = cmap + 4 + 8 * i;
        if (try font.int(u16, rec) != 3) continue;
        const enc = try font.int(u16, rec + 2);
        const sub = cmap + try font.int(u32, rec + 4);
        if (enc == 10 and try font.int(u16, sub) == 12) return sub;
        if (enc == 1 and try font.int(u16, sub) == 4) best = sub;
    }
    return best orelse error.NoUnicodeCmap;
}

fn glyphOf(font: Font, cp: u21) Error!u16 {
    const sub = try unicodeCmap(font);
    if (try font.int(u16, sub) == 12) {
        var lo: usize = 0;
        var hi: usize = try font.int(u32, sub + 12);
        while (lo < hi) {
            const mid = (lo + hi) / 2;
            const g = sub + 16 + 12 * mid;
            if (cp < try font.int(u32, g)) {
                hi = mid;
            } else if (cp > try font.int(u32, g + 4)) {
                lo = mid + 1;
            } else return @intCast(try font.int(u32, g + 8) + (cp - try font.int(u32, g)));
        }
        return 0;
    }
    if (cp > 0xFFFF) return 0;
    const segs = (try font.int(u16, sub + 6)) / 2;
    for (0..segs) |i| {
        const end = try font.int(u16, sub + 14 + 2 * i);
        if (cp > end) continue;
        const start = try font.int(u16, sub + 16 + 2 * segs + 2 * i);
        if (cp < start) return 0;
        const id_delta = try font.int(u16, sub + 16 + 4 * segs + 2 * i);
        const range_at = sub + 16 + 6 * segs + 2 * i;
        const range = try font.int(u16, range_at);
        if (range == 0) return @as(u16, @truncate(cp)) +% id_delta;
        const g = try font.int(u16, range_at + range + 2 * (cp - start));
        return if (g == 0) 0 else g +% id_delta;
    }
    return 0;
}

/// Code points mapped in U+E000 to U+F8FF and in planes 15 and 16.
fn countPrivateUse(font: Font) Error!usize {
    var n: usize = 0;
    var cp: u21 = 0xE000;
    while (cp <= 0xF8FF) : (cp += 1) n += @intFromBool(try glyphOf(font, cp) != 0);
    cp = 0xF0000;
    while (cp <= 0x10FFFD) : (cp += 1) n += @intFromBool(try glyphOf(font, cp) != 0);
    return n;
}

/// A glyph by a name of the post table (format 2) beyond the 258 standard ones.
fn glyphNamed(font: Font, name: []const u8) Error!u16 {
    const post = try font.table("post");
    if (try font.int(u32, post) != 0x00020000) return error.GlyphNotFound;
    const count = try font.int(u16, post + 32);
    // the pascal strings, numbered from 258
    var at = post + 34 + 2 * @as(usize, count);
    var index: usize = 258;
    var wanted: ?usize = null;
    while (at < font.data.len) : (index += 1) {
        const len = font.data[at];
        if (std.mem.eql(u8, try font.slice(at + 1, len), name)) {
            wanted = index;
            break;
        }
        at += 1 + len;
    }
    const target = wanted orelse return error.GlyphNotFound;
    for (0..count) |g| {
        if (try font.int(u16, post + 34 + 2 * g) == target) return @intCast(g);
    }
    return error.GlyphNotFound;
}

const Outline = struct {
    hash: u64,
    /// the hash with the points taken from the corner of the box
    shape: u64,
    box: [4]i16 = .{ 0, 0, 0, 0 },
    instructions: u16 = 0,
};

/// Hashes of a glyph outline: contour ends and absolute points with their
/// on-curve bits, or a composite record without its instructions bit.
fn outline(font: Font, glyph: u16) Error!Outline {
    const long = try font.int(i16, (try font.table("head")) + 50) == 1;
    const loca = try font.table("loca");
    const glyf = try font.table("glyf");
    const start, const end = if (long)
        .{ try font.int(u32, loca + 4 * @as(usize, glyph)), try font.int(u32, loca + 4 * @as(usize, glyph) + 4) }
    else
        .{ 2 * @as(u32, try font.int(u16, loca + 2 * @as(usize, glyph))), 2 * @as(u32, try font.int(u16, loca + 2 * @as(usize, glyph) + 2)) };
    var h: std.hash.Wyhash = .init(0);
    var s: std.hash.Wyhash = .init(0);
    if (end <= start) return .{ .hash = h.final(), .shape = s.final() };
    const at = glyf + start;
    const contours = try font.int(i16, at);
    var o: Outline = .{ .hash = 0, .shape = 0 };
    for (&o.box, 0..) |*v, i| v.* = try font.int(i16, at + 2 + 2 * i);
    if (contours < 0) {
        o.hash = try compositeHash(font, at + 10, &h);
        o.shape = o.hash;
        return o;
    }

    const ends = try font.slice(at + 10, 2 * @as(usize, @intCast(contours)));
    h.update(ends);
    s.update(ends);
    const points: usize = if (contours == 0) 0 else @as(usize, try font.int(u16, at + 10 + ends.len - 2)) + 1;
    var p = at + 10 + ends.len;
    o.instructions = try font.int(u16, p);
    p += 2 + @as(usize, o.instructions);
    // flags with their repeats, then x and y as deltas
    const flags_at = p;
    var flag_count: usize = 0;
    var x_len: usize = 0;
    while (flag_count < points) {
        const flag = (try font.slice(p, 1))[0];
        p += 1;
        var repeat: usize = 1;
        if (flag & 8 != 0) {
            repeat += (try font.slice(p, 1))[0];
            p += 1;
        }
        const xs: usize = if (flag & 2 != 0) 1 else if (flag & 16 != 0) 0 else 2;
        x_len += xs * repeat;
        flag_count += repeat;
    }
    var xp = p;
    var yp = p + x_len;
    var fp = flags_at;
    var x: i32 = 0;
    var y: i32 = 0;
    var done: usize = 0;
    while (done < points) {
        const flag = (try font.slice(fp, 1))[0];
        fp += 1;
        var repeat: usize = 1;
        if (flag & 8 != 0) {
            repeat += (try font.slice(fp, 1))[0];
            fp += 1;
        }
        for (0..repeat) |_| {
            x += try coordDelta(font, &xp, flag, 2, 16);
            y += try coordDelta(font, &yp, flag, 4, 32);
            var rec: [9]u8 = undefined;
            rec[0] = flag & 1;
            std.mem.writeInt(i32, rec[1..5], x, .little);
            std.mem.writeInt(i32, rec[5..9], y, .little);
            h.update(&rec);
            std.mem.writeInt(i32, rec[1..5], x - o.box[0], .little);
            std.mem.writeInt(i32, rec[5..9], y - o.box[1], .little);
            s.update(&rec);
        }
        done += repeat;
    }
    o.hash = h.final();
    o.shape = s.final();
    return o;
}

fn coordDelta(font: Font, p: *usize, flag: u8, short: u8, same: u8) Error!i32 {
    if (flag & short != 0) {
        const v: i32 = (try font.slice(p.*, 1))[0];
        p.* += 1;
        return if (flag & same != 0) v else -v;
    }
    if (flag & same != 0) return 0;
    const v = try font.int(i16, p.*);
    p.* += 2;
    return v;
}

fn compositeHash(font: Font, first: usize, h: *std.hash.Wyhash) Error!u64 {
    var p = first;
    while (true) {
        const flags = try font.int(u16, p);
        var len: usize = 4 + @as(usize, if (flags & 1 != 0) 4 else 2);
        if (flags & 8 != 0) len += 2 else if (flags & 0x40 != 0) len += 4 else if (flags & 0x80 != 0) len += 8;
        var masked: [2]u8 = undefined;
        std.mem.writeInt(u16, &masked, flags & ~@as(u16, 0x0100), .big);
        h.update(&masked);
        h.update(try font.slice(p + 2, len - 2));
        p += len;
        if (flags & 0x20 == 0) break;
    }
    return h.final();
}
