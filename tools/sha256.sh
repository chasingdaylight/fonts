# shellcheck shell=bash
# sha256 FILE: prints the file's SHA-256 in hex, with sha256sum or shasum.
sha256() {
  if command -v sha256sum >/dev/null; then
    sha256sum "$1" | cut -c1-64
  else
    shasum -a 256 "$1" | cut -c1-64
  fi
}
