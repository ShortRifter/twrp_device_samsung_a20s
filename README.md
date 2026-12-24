# TWRP device tree — Samsung Galaxy A20s

Device tree for the Samsung Galaxy A20s (codename `a20s`, primarily SM-A207F).

## Device configuration

- Platform: Qualcomm Snapdragon 450 (MSM8953)
- Architecture: 64-bit ARM with 32-bit userspace compatibility
- Recovery: dedicated recovery partition
- Kernel: prebuilt `Image.gz-dtb` and DTBO are retained under `prebuilt/`
- Fstab: `recovery.fstab`

> This is a device-tree cleanup and build-system layout conversion. It does not certify that the included kernel, DTBO, partition map, or recovery configuration works on every A20s variant or firmware.

## Build

Place this repository at `device/samsung/a20s` in a compatible TWRP source tree, sync the matching kernel source at `kernel/samsung/a20s` if your build configuration requires it, then run:

```bash
source build/envsetup.sh
lunch twrp_a20s-eng
mka recoveryimage
```

The exact manifest branch and proprietary dependency setup must match the TWRP source tree being used.

## Notes

- The original Omni product makefile has been replaced by the conventional `twrp_a20s.mk` product definition.
- Hardware-specific boot parameters and existing prebuilt images have been preserved.
- Encryption support and compatibility with individual firmware revisions have not been validated by this layout conversion.
