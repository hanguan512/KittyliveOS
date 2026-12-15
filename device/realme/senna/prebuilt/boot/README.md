# Magisk patched boot image

`BoardConfig.mk` points `BOARD_PREBUILT_BOOTIMAGE` at:

```text
prebuilt/boot/magisk_patched-31100_fCKzQ.img
```

The image is intentionally not tracked by git because it is 192 MB.

Generate it by patching the ROM's `boot.img` with **Magisk v31.1 (31100)** on
the device, then copy the resulting image here. The build re-signs the image
with the ROM's AVB key (`BOARD_AVB_BOOT_KEY_PATH`) before packaging, so the
Magisk-patched ramdisk is preserved while the boot partition remains AVB
signed.

If the file is missing, a clean build will fail with a missing target.
