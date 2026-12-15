#!/bin/bash
#
# Build kittyliveOS for realme senna (release / user build).
#
# Run from the root of the LineageOS source tree, after apply.sh.
#
set -euo pipefail

if [ ! -f build/envsetup.sh ]; then
    echo "Run this script from the root of the LineageOS source tree." >&2
    exit 1
fi

if [ ! -f vendor/lineage-priv/keys/keys.mk ]; then
    echo "Release signing keys not found in vendor/lineage-priv/keys." >&2
    exit 1
fi

export RELEASE_TYPE=RELEASE
export BUILD_USERNAME=kittyliveos
export BUILD_HOSTNAME=kittyliveos
export BUILD_NUMBER="${BUILD_NUMBER:-$(date -u +%Y%m%d)}"

source build/envsetup.sh
lunch lineage_senna-cp2a-user

export MALLOC_ARENA_MAX=2
export SOONG_NINJA=siso

JOBS="${JOBS:-4}"

m -j"$JOBS" bootimage
m -j"$JOBS" bacon

echo
echo "Build finished. OTA:"
ls -lh out/target/product/senna/kittyliveOS-*.zip 2>/dev/null || true
