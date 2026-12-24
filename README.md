# OrangeFox device tree — Samsung Galaxy A20s

Device tree for the Samsung Galaxy A20s (a20s), primarily the SM-A207F.

## Device configuration

- Platform: Qualcomm Snapdragon 450 (MSM8953)
- Architecture: ARM64 recovery with 32-bit secondary ABI
- Kernel: existing prebuilt Image.gz-dtb
- DTBO: existing prebuilt dtbo.img
- Fstab: recovery.fstab
- Recovery product: orangefox_a20s

## OrangeFox build

Place this repository at device/samsung/a20s in an OrangeFox source tree that provides vendor/orangefox/config/common.mk. Ensure the matching kernel source/dependencies are available if your build setup requires them.

```bash
source build/envsetup.sh
lunch orangefox_a20s-eng
mka recoveryimage
```

The device's vendorsetup.sh exports OrangeFox build variables, including FOX_BUILD_DEVICE=a20s.

## Full BusyBox

vendorsetup.sh sets:

```bash
export FOX_USE_BUSYBOX_BINARY=1
```

This is OrangeFox's supported ARM64 option to include the standalone full BusyBox executable at /sbin/busybox. It provides the full BusyBox binary rather than relying only on a reduced applet implementation. OrangeFox documents this option as adding a standalone binary; it does not by itself remove every Toybox binary or globally replace all Toybox applet calls. Any global applet/symlink replacement must be implemented and tested against the exact OrangeFox branch to avoid breaking recovery startup and scripts.

## Validation status

This is a structural conversion to an OrangeFox product layout. It has not yet been compiled or tested on an A20s. Kernel/DTBO compatibility, partition mapping, decryption, touch, MTP, backup/restore, and flashing must be tested on the target firmware and variant before use.
