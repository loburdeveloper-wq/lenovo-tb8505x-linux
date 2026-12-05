# Boot image and Halium notes

## Observed boot metadata

- Image header: Android boot image; boot name `akita_row_call`; page size 2048.
- Kernel 11,095,115 bytes; ramdisk 5,404,482 bytes.
- Kernel load address `0x40080000`; ramdisk `0x51b00000`; tags `0x47880000`.
- Original prepared `boot.img` command line: `bootopt=64S3,32N2,64N2 systempart=/dev/disk/by-partlabel/system`.
- Local `boot_userdata.img` changed to `bootopt=64S3,32N2,64N2`; not flashed or boot tested in available screenshots. A later proposal to add `console=tty0` was not verified as executed.

## Halium discovery

The unpacked initramfs includes `scripts/halium`, which checks the mounted data partition for `/tmpmnt/rootfs.img`, `/tmpmnt/ubuntu.img`, or `/tmpmnt/halium-rootfs`. The second choice sets `file_layout="legacy"`. The script also mounts/checks the data partition as ext4 and has paths for Android image mounting.

The Ubuntu rootfs includes `/var/lib/lxc/android/android-rootfs.img` (537,280,512 bytes), but simply finding this file does not verify kernel, vendor, GPU, radio, display or touch compatibility.

## Open questions before any boot-partition write

1. Confirm the exact built kernel/dtbo target and provenance match TB-8505X hardware.
2. Check complete boot arguments (and any appended kernel command line) against kernel/Halium boot requirements; do not assume adding/removing one parameter is sufficient.
3. Determine whether the Halium code expects a companion Android system image from the correct partition or embedded rootfs.
4. Preserve stock `boot_original.img` and `dtbo_original.img` locally.
5. Do not erase firmware-critical partitions (preloader, GPT, NVRAM, persist, bootloader).
6. Record the exact result of the first boot attempt and diagnose from observable logs, not assumptions.

**Status: not boot-tested.**
