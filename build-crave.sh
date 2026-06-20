#!/usr/bin/env bash
set -euo pipefail

config_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source_dir="${1:-$PWD/pixelos}"
jobs="${JOBS:-$(nproc 2>/dev/null || sysctl -n hw.ncpu)}"

mkdir -p "$source_dir"
cd "$source_dir"

if [[ ! -d .repo ]]; then
  repo init \
    -u https://github.com/PixelOS-AOSP/android_manifest.git \
    -b sixteen-qpr2 \
    --git-lfs
fi

mkdir -p .repo/local_manifests
cp "$config_dir/local_manifests/cheetah.xml" .repo/local_manifests/cheetah.xml

repo sync -c --force-sync --no-clone-bundle --no-tags -j"$jobs"
"$config_dir/scripts/configure-cheetah.sh" "$source_dir"

set +u
source build/envsetup.sh
breakfast cheetah
set -u

m pixelos -j"$jobs"

echo "Build artifacts: $source_dir/out/target/product/cheetah"
