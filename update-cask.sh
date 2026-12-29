#!/usr/bin/env bash
# Put a new release into its cask and push it. The plugins' release workflows run this in a checkout of the tap.
# Usage: update-cask.sh <cask> <version> <macOS zip>
set -euo pipefail

[ $# -eq 3 ] || { echo "usage: $0 <cask> <version> <macOS zip>" >&2; exit 2; }
version=$2
[[ $version =~ ^[0-9]+(\.[0-9]+)+$ ]] || { echo "not a release version: $version" >&2; exit 1; }
sha=$(shasum -a 256 "$3" | cut -d' ' -f1)
[[ $sha =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for $3" >&2; exit 1; }

cd "$(dirname "$0")"
cask=Casks/$1.rb
old=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask")
[ -n "$old" ] || { echo "no version in $cask" >&2; exit 1; }
# Running an old tag's workflow again must not take users back.
if [ "$(printf '%s\n' "$old" "$version" | sort -V | tail -1)" != "$version" ]; then
  echo "$cask is at $old already, newer than $version: nothing to do"
  exit 0
fi

sed -i.bak -e "s/^  version \".*\"$/  version \"$version\"/" -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" "$cask"
rm "$cask.bak"
grep -q "^  sha256 \"$sha\"$" "$cask" || { echo "no sha256 in $cask" >&2; exit 1; }
if git diff --quiet -- "$cask"; then
  echo "$cask is up to date"
  exit 0
fi

git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
  commit -q -m "$1 $version" -- "$cask"
# Another plugin's release may push at the same time.
for _ in 1 2 3; do
  git push -q origin HEAD:main && exit 0
  git -c user.name="github-actions[bot]" -c user.email="41898282+github-actions[bot]@users.noreply.github.com" \
    pull -q --rebase origin main
done
echo "could not push $cask" >&2
exit 1
