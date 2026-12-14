#!/bin/bash
#
# Apply kittyliveOS modifications to a LineageOS source tree.
#
# Usage:
#   ./apply.sh /path/to/lineage
#
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
TREE="${1:-$PWD}"

if [ ! -f "$TREE/build/envsetup.sh" ] || [ ! -d "$TREE/device" ]; then
    echo "Usage: $0 /path/to/lineage" >&2
    exit 1
fi

echo "==> Copying device tree"
mkdir -p "$TREE/device/realme/senna"
cp -a "$ROOT/device/realme/senna/." "$TREE/device/realme/senna/"

if [ -d "$TREE/.repo" ]; then
    echo "==> Copying local manifests"
    mkdir -p "$TREE/.repo/local_manifests"
    cp -a "$ROOT/local_manifests/." "$TREE/.repo/local_manifests/"
    echo "    (run repo sync if the manifests were not present before the last sync)"
fi

echo "==> Applying patches"
failed=0
while IFS= read -r -d '' patch; do
    rel="${patch#"$ROOT/patches/"}"
    project="${rel%.patch}"
    if [ ! -d "$TREE/$project/.git" ]; then
        echo "!! skip $project (not present in source tree)"
        continue
    fi
    if git -C "$TREE/$project" apply --binary --check "$patch" 2>/dev/null; then
        git -C "$TREE/$project" apply --binary "$patch"
        echo "OK   $project"
    else
        echo "FAIL $project (patch does not apply cleanly)"
        failed=1
    fi
done < <(find "$ROOT/patches" -name '*.patch' -print0 | sort -z)

if [ "$failed" -ne 0 ]; then
    echo
    echo "Some patches failed. Check that the source tree is on the"
    echo "LineageOS 24.0 branch and that repo sync completed successfully."
    exit 1
fi

echo
echo "Done. You can now run:"
echo "  cd $TREE && $ROOT/build.sh"
