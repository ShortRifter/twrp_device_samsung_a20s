# OrangeFox device tree — Samsung Galaxy A20s

This is a conventional TWRP-style device tree intended to build OrangeFox for the Samsung Galaxy A20s (codename `a20s`, primarily SM-A207F). OrangeFox is based on TWRP and its build system uses the `twrp_<device>` product naming convention.

## Device configuration

- Platform: Qualcomm Snapdragon 450 (MSM8953)
- Architecture: ARM64 recovery with 32-bit secondary ABI
- Kernel: existing prebuilt `Image.gz-dtb`
- DTBO: existing prebuilt `dtbo.img`
- Fstab: `recovery.fstab`
- Product: `twrp_a20s`

## Build OrangeFox

Place this repository at `device/samsung/a20s` in a compatible OrangeFox source tree. Ensure any required kernel source and proprietary dependencies are available.

```bash
export ALLOW_MISSING_DEPENDENCIES=true
export FOX_BUILD_DEVICE=a20s
source build/envsetup.sh
lunch twrp_a20s-eng
mka adbd recoveryimage
```

OrangeFox-specific build variables belong in `vendorsetup.sh` or the build shell environment, not in `BoardConfig.mk`.

## Full BusyBox

`vendorsetup.sh` sets:

```bash
export FOX_USE_BUSYBOX_BINARY=1
```

OrangeFox documents this ARM64 option as adding a standalone `/sbin/busybox` binary. This ensures full BusyBox is included, but does not itself remove Toybox or redirect every Toybox applet invocation. Replacing all Toybox applets globally would require separate integration and testing against the chosen OrangeFox branch.

## Validation

This is a structural device-tree conversion and has not been compiled or tested on an A20s. Kernel/DTBO compatibility, partition mapping, decryption, touch, MTP, backup/restore, and flashing must be tested on the target firmware and variant before use.
