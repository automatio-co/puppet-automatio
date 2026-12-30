#!/usr/bin/env bash
# Downloads one release of the Automatio CLI, checks its SHA-256 and installs it.
# Arguments: version, download base URL, install folder.
set -euo pipefail

version=$1
base_url=$2
dir=$3

case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  aarch64 | arm64) arch=arm64 ;;
  *) echo "No Automatio CLI build for $(uname -m)." >&2; exit 1 ;;
esac
file="automatio_linux_${arch}.tar.gz"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
curl -fsSL --retry 3 -o "$tmp/$file" "$base_url/v$version/$file"
curl -fsSL --retry 3 -o "$tmp/checksums.txt" "$base_url/v$version/checksums.txt"
(cd "$tmp" && grep " $file\$" checksums.txt | sha256sum -c -)
tar -xzf "$tmp/$file" -C "$tmp" automatio
install -m 0755 "$tmp/automatio" "$dir/automatio"
