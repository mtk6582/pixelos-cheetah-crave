#!/usr/bin/env bash
set -euo pipefail

top="${1:-$PWD}"
device_dir="$top/device/google/pantah"
product="$device_dir/aosp_cheetah.mk"

if [[ ! -f "$product" ]]; then
  echo "Pixel 7 Pro device tree is missing: $device_dir" >&2
  exit 1
fi

if ! grep -q 'vendor/aosp/config/common_full_phone.mk' "$product"; then
  printf '\n# PixelOS configuration\n$(call inherit-product, vendor/aosp/config/common_full_phone.mk)\nCUSTOM_BUILD := cheetah\n' >> "$product"
fi

echo "PixelOS product configured for cheetah"
