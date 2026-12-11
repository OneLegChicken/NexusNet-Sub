#!/usr/bin/env bash
# Install the manager from a reviewed checkout of OneLegChicken/NexusNet-Sub.
set -euo pipefail

[[ ${EUID} -eq 0 ]] || { echo "run as root: sudo bash install.sh" >&2; exit 1; }
release_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
command -v sha256sum >/dev/null || { echo "sha256sum is required" >&2; exit 1; }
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
install -m 755 -- "$tmp" /usr/local/bin/nxt-sub
# Replace the second copy only when upgrading a previous installation.
if [[ -f /usr/bin/nxt-sub ]]; then install -m 755 -- "$tmp" /usr/bin/nxt-sub; fi
echo "nxt-sub $(/usr/local/bin/nxt-sub version) installed"
if (( $# )); then /usr/local/bin/nxt-sub "$@"; fi
