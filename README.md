# Exynos 7870 LineageOS 24.0 (Android 17) Platform Patches

Collection of platform, framework, and HAL patches for building **LineageOS 24.0 (Android 17)** on Samsung Exynos 7870 (`3.18.140` ZephyrKernel) in-house under `Exynos7870-Revived-Beta`.

## Patch Categories

| Target Repository | Purpose | Status |
| :--- | :--- | :--- |
| `packages/modules/Connectivity` | `NetBpfLoad` / `BpfHandler` 3.18+5.4-eBPF backport compatibility (bypass `isAtLeastKernelVersion` / non-fatal missing 6.x BTF/ringbuf checks) | **Required for A17** |
| `art` | Fallback if `userfaultfd` is absent (`ro.dalvik.vm.enable_uffd_gc=false` set in `universal7870-common`) | **Handled in Common** |
| `system/memory/lmkd` | Legacy `vmpressure`/minfree fallback (`ro.lmk.use_psi=false` set in `universal7870-common`) | **Handled in Common** |
| `frameworks/base` | Status bar null checks & tuner cleanup | **Carried from 19.1** |
| `lineage-sdk` | Charging control null check when HAL is absent | **Carried from 19.1** |
| `hardware/samsung` | Micro-USB OTG fallback | **Merged in `Exynos7870-Revived-Beta/android_hardware_samsung`** |

## Usage

```bash
ROOT_DIR=/path/to/lineage-24.0 ./apply_patches.sh
```
