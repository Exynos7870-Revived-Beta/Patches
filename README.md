# Exynos 7870 LineageOS 19.1 Platform Patches

Collection of platform, framework, and hardware HAL patches required to build and run LineageOS 19.1 (Android 12L) on Samsung Exynos 7870 devices.

## Patches

| Target Repository | Patch File | Description |
| :--- | :--- | :--- |
| `external/dng_sdk` | `0001-dng_sdk-remove-sdk_version.patch` | Removes SDK version restriction in DNG SDK build config |
| `frameworks/base` | `0001-frameworks_base-statusbar-nullcheck-and-tuner-cleanup.patch` | Status bar null checks, tuner cleanup, and suppresses the "Internal problem with your device" dialog by ensuring build consistency returns true |
| `hardware/interfaces` | `0001-hardware_interfaces-configstore-relax-seccomp-ioctl.patch` | Relaxes seccomp ioctl policy for configstore HAL |
| `hardware/samsung` | `0001-hardware_samsung-usb-support-microusb-otg-fallback.patch` | Adds Micro-USB OTG fallback support in Samsung USB HAL |
| `lineage-sdk` | `0001-lineage_sdk-charging_control-nullcheck.patch` | Null safety check in LineageSDK charging control service |
| `packages/apps/Settings` | `0001-packages_apps_Settings-biometric-checks.patch` | Biometric service availability checks in Settings |
| `packages/services/Telephony` | `0001-packages_services_Telephony-shell-uid-check.patch` | Shell UID validation in Telephony services |
| `vendor/lineage` | `0001-vendor_lineage-twrpapp-permissions-and-privapp-log.patch` | Permissions configuration and priv-app whitelist logging for TWRP app |

## Usage

Run `apply_patches.sh` from either this directory or from the root of your Android source tree:

```bash
./apply_patches.sh
```

Or specify the Android source tree path if running elsewhere:

```bash
ROOT_DIR=/path/to/android-src ./apply_patches.sh
```
