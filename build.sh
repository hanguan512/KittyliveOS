#!/bin/bash
#
# Build kittyliveOS for realme senna.
#
# Run from the root of the LineageOS source tree, after apply.sh.
#
set -euo pipefail

if [ ! -f build/envsetup.sh ]; then
    echo "Run this script from the root of the LineageOS source tree." >&2
    exit 1
fi

source build/envsetup.sh
lunch lineage_senna-cp2a-userdebug

export MALLOC_ARENA_MAX=2
export SOONG_NINJA=siso

JOBS="${JOBS:-4}"

m -j"$JOBS" bootimage
m -j"$JOBS" bacon

echo
echo "Build finished. OTA:"
ls -lh out/target/product/senna/kittyliveOS-*.zip 2>/dev/null || true
