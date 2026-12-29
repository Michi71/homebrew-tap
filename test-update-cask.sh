#!/usr/bin/env bash
# Checks update-cask.sh against a throwaway remote; touches nothing outside a temporary folder.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export GIT_CONFIG_GLOBAL=/dev/null
fail() { echo "FAIL: $1" >&2; exit 1; }

mkdir "$tmp/seed"
cp -R "$here/Casks" "$here/update-cask.sh" "$tmp/seed"
git -C "$tmp/seed" init -q -b main
git -C "$tmp/seed" add .
git -C "$tmp/seed" -c user.name=t -c user.email=t@example.invalid commit -q -m seed
git clone -q --bare "$tmp/seed" "$tmp/remote.git"
git clone -q "$tmp/remote.git" "$tmp/a"
git clone -q "$tmp/remote.git" "$tmp/b"
echo one > "$tmp/one-macOS.zip"
sha=$(shasum -a 256 "$tmp/one-macOS.zip" | cut -d' ' -f1)
cask() { git -C "$tmp/remote.git" show "main:Casks/$1.rb"; }
commits() { git -C "$tmp/remote.git" rev-list --count main; }

"$tmp/a/update-cask.sh" kong-m100 99.0.0 "$tmp/one-macOS.zip"
cask kong-m100 | grep -q 'version "99.0.0"' || fail version
cask kong-m100 | grep -q "sha256 \"$sha\"" || fail sha256
# b does not know about a's push yet
"$tmp/b/update-cask.sh" tonewerk 99.0.0 "$tmp/one-macOS.zip"
cask tonewerk | grep -q 'version "99.0.0"' || fail "simultaneous release"
cask kong-m100 | grep -q 'version "99.0.0"' || fail "simultaneous release lost the other one"
n=$(commits)
"$tmp/b/update-cask.sh" tonewerk 99.0.0 "$tmp/one-macOS.zip"
"$tmp/b/update-cask.sh" tonewerk 98.10.0 "$tmp/one-macOS.zip"
"$tmp/b/update-cask.sh" tonewerk 100.0.0-beta1 "$tmp/one-macOS.zip" 2>/dev/null && fail "took a pre-release"
"$tmp/b/update-cask.sh" tonewerk 100.0.0 "$tmp/missing.zip" 2>/dev/null && fail "took a missing zip"
[ "$(commits)" = "$n" ] || fail "pushed without a new release"
echo ok
