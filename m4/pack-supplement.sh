#!/usr/bin/env bash
set -euo pipefail

repo_root="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
cd "$repo_root"

package_dir="$(mktemp -d "${TMPDIR:-/tmp}/hqc-supplement.XXXXXX")"
trap 'rm -rf "$package_dir"' EXIT

# Package tracked working-tree files; exclude local tools even if later tracked.
git ls-files -- common/ hqc-1/ hqc-3/ hqc-5/ review/ \
    LICENSE README.md run-all-tests.sh run-kat-tests.sh pqm4.sh speed.c pack-supplement.sh \
    ':(glob,exclude)hqc-*/tools/**' > "$package_dir/files.txt"
zip -q "$package_dir/sourcecode.zip" -@ < "$package_dir/files.txt"
(
    cd "$package_dir"
    zip -q supplement.zip sourcecode.zip
)
mv -f "$package_dir/supplement.zip" "$repo_root/supplement.zip"
unzip -l "$repo_root/supplement.zip"
