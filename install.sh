#!/usr/bin/env bash
# Install the manager from a trusted checkout of OneLegChicken/NexusNet-Sub.
set -euo pipefail

[[ ${EUID} -eq 0 ]] || { echo "run as root: sudo bash install.sh" >&2; exit 1; }
release_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
command -v sha256sum >/dev/null || { echo "sha256sum is required" >&2; exit 1; }
for name in nxt-sub SHA256SUMS; do
  [[ -f "$release_dir/$name" && ! -L "$release_dir/$name" ]] || { echo "invalid release file: $name" >&2; exit 1; }
done
tmp="$(mktemp)"
trap 'rm -f -- "$tmp"' EXIT

cp -- "$release_dir/nxt-sub" "$tmp"
expected="$(awk '$2=="nxt-sub" {print $1}' "$release_dir/SHA256SUMS")"
actual="$(sha256sum < "$tmp")"
if [[ ! "$expected" =~ ^[0-9a-f]{64}$ || "$expected" != "${actual%% *}" ]]; then
  echo "missing or invalid checksum for nxt-sub" >&2
  exit 1
fi
bash -n "$tmp"
# Stage each executable beside its destination so replacement is atomic.
replace_manager() (
  dest="$1"
  [[ ! -d "$dest" ]] || { echo "unexpected directory: $dest" >&2; exit 1; }
  stage="$(mktemp -- "${dest%/*}/.nxt-sub.XXXXXXXXXX")"
  trap 'rm -f -- "$stage"' EXIT
  install -m 755 -- "$tmp" "$stage"
  mv -fT -- "$stage" "$dest"
)
replace_manager /usr/local/bin/nxt-sub
if [[ -f /usr/bin/nxt-sub && ! /usr/bin/nxt-sub -ef /usr/local/bin/nxt-sub ]]; then
  replace_manager /usr/bin/nxt-sub
fi
echo "nxt-sub $(/usr/local/bin/nxt-sub version) installed"
if (( $# )); then /usr/local/bin/nxt-sub "$@"; fi
