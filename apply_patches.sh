#!/usr/bin/env bash
set -e

# Default to current directory's parent if run from patches/, or current directory if run from android-src root
PATCHES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -f "$PATCHES_DIR/../build/envsetup.sh" ]; then
    ROOT_DIR="$(cd "$PATCHES_DIR/.." && pwd)"
elif [ -f "./build/envsetup.sh" ]; then
    ROOT_DIR="$(pwd)"
else
    ROOT_DIR="/run/media/batuhantrkgl/android_hdd/android-src"
fi

echo "Source root: $ROOT_DIR"
echo "Patches dir: $PATCHES_DIR"
echo "Applying Exynos 7870 platform patches..."

apply_patch() {
    local repo="$1"
    local patch="$2"
    echo "-> Applying $patch to $repo..."
    git -C "$ROOT_DIR/$repo" apply "$PATCHES_DIR/$patch" || echo "   (already applied or failed)"
}

apply_patch "external/dng_sdk" "0001-dng_sdk-remove-sdk_version.patch"
apply_patch "frameworks/base" "0001-frameworks_base-statusbar-nullcheck-and-tuner-cleanup.patch"
apply_patch "hardware/interfaces" "0001-hardware_interfaces-configstore-relax-seccomp-ioctl.patch"
apply_patch "hardware/samsung" "0001-hardware_samsung-usb-support-microusb-otg-fallback.patch"
apply_patch "lineage-sdk" "0001-lineage_sdk-charging_control-nullcheck.patch"
apply_patch "packages/apps/Settings" "0001-packages_apps_Settings-biometric-checks.patch"
apply_patch "packages/services/Telephony" "0001-packages_services_Telephony-shell-uid-check.patch"
apply_patch "vendor/lineage" "0001-vendor_lineage-twrpapp-permissions-and-privapp-log.patch"

echo "Done! All platform patches applied."
