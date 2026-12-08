#!/usr/bin/env bash
#
# LineageOS 24.0 (Android 17) build helper for the Galaxy S21 Ultra (p3s).
#
#   ./build-p3s.sh          -> full build (bacon = flashable zip)
#   ./build-p3s.sh boot     -> boot/vendor_boot images only
#   ./build-p3s.sh sync     -> repo sync -j64
#
set -euo pipefail

cd "$(dirname "$0")"

LOGFILE="$(pwd)/livelog"
# Mirror all output to livelog (appending) while still showing it.
exec > >(tee -a "$LOGFILE") 2>&1

# Prefer the RAM-backed ccache when it already exists: tmpfs hits are fast and
# the cache is small enough to skip compression. Fall back to the disk cache.
if [ -z "${CCACHE_DIR:-}" ] && [ -d /dev/shm/ccache ]; then
  export CCACHE_DIR=/dev/shm/ccache
  export CCACHE_COMPRESS="${CCACHE_COMPRESS:-0}"
else
  export CCACHE_DIR="${CCACHE_DIR:-/mnt/sdb1/ccache}"
  export CCACHE_COMPRESS="${CCACHE_COMPRESS:-1}"
fi
export USE_CCACHE=1
export CCACHE_EXEC=/usr/bin/ccache
export LC_ALL=C
# 64 hardware threads; leave RAM headroom for the JVM + soong.
export _JAVA_OPTIONS="${_JAVA_OPTIONS:--Xmx64g}"

source build/envsetup.sh >/dev/null

case "${1:-bacon}" in
  sync)
    repo sync -c -j64 --force-sync --no-clone-bundle
    exit 0
    ;;
  env)
    lunch lineage_p3s-cp2a-userdebug
    exec bash
    ;;
esac

lunch lineage_p3s-cp2a-userdebug

case "${1:-bacon}" in
  boot)
    m -j64 bootimage vendorbootimage dtboimage
    ;;
  *)
    m -j64 bacon
    ;;
esac
