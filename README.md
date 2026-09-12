# Exynos 7870 LineageOS 19.1 Platform Patches

Collection of platform, framework, and hardware HAL patches required to build and run LineageOS 19.1 (Android 12L) on Samsung Exynos 7870 devices.

## Patches

| Target Repository | Patch File | Status / Notes |
| :--- | :--- | :--- |
| `frameworks/base` | `0001-frameworks_base-statusbar-nullcheck-and-tuner-cleanup.patch` | **Active**: Status bar null checks, tuner cleanup, and suppresses "Internal problem with your device" dialog |
| `lineage-sdk` | `0001-lineage_sdk-charging_control-nullcheck.patch` | **Active**: Null safety check in LineageSDK charging control service when HAL is absent |
| `vendor/lineage` | `0001-vendor_lineage-twrpapp-permissions-and-privapp-log.patch` | **Handled in Device Tree**: Configured via `universal7870-common` (`vendor_prop.mk` and `device-common.mk`) |
| `hardware/interfaces` | `0001-hardware_interfaces-configstore-relax-seccomp-ioctl.patch` | **Handled in Device Tree**: Installed via `universal7870-common/seccomp/configstore@1.1.policy` |
| `hardware/samsung` | `0001-hardware_samsung-usb-support-microusb-otg-fallback.patch` | **Merged Upstream**: Included in `Exynos7870-Revived-Beta/android_hardware_samsung` (commit `ddcb6d6`) |
| `packages/apps/Settings` | `0001-packages_apps_Settings-biometric-checks.patch` | **Not Needed**: Required symbols already present in LineageOS-Revived base |
| `packages/services/Telephony` | `0001-packages_services_Telephony-shell-uid-check.patch` | **Not Needed**: `TelephonyPermissions.isShell()` already present in base |
| `external/dng_sdk` | `0001-dng_sdk-remove-sdk_version.patch` | **Not Needed**: Not linked by 7870 modules |


## Usage

Run `apply_patches.sh` from either this directory or from the root of your Android source tree:

```bash
./apply_patches.sh
```

Or specify the Android source tree path if running elsewhere:

```bash
ROOT_DIR=/path/to/android-src ./apply_patches.sh
```
