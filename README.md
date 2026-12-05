# Lenovo Tab M8 TB-8505X — Linux / Ubuntu Touch (Halium)

**Work in progress · experimental port · not a tested release**

Documenting an Ubuntu/Ubuntu Touch-style ARM64 rootfs and Halium-based boot workflow for Lenovo Tab M8 HD (2nd Gen), **TB-8505X**, MediaTek **MT6761 / Helio A22**. Flashing is performed using [MTKClient](https://github.com/bkerler/mtkclient).

> ⚠️ This repository does **not** contain a verified bootable firmware release. A completed eMMC write is **not** evidence that Linux boots or that display, touch, LTE, Wi-Fi and other hardware work.

## Important origin and compatibility warning

**The supplied source port is adapted from an upstream project for TB-8505F, not a proven TB-8505X port.** Its README and upstream forum state the upstream device is TB-8505F. The local `deviceinfo` targets TB-8505X (`akita_row_call`), but this alone does not prove kernel, DTBO, display or modem compatibility. Also, upstream's `fastboot flash system ubuntu.img` flow is **not** the same as the experimental `userdata`-hosted legacy layout here.

Reviewed port files are now stored in [`port/`](port/); see [source audit and import decisions](docs/PORT_SOURCE_AUDIT_2026-12-05.md). **Do not use this repository as a confirmed installation guide.**

## Verified status — 2026-12-05

- Device detected in MediaTek BROM; MTKClient successfully read the GPT and original `boot` and `dtbo` partitions.
- `ubuntu.img` was identified as ext4: **4,085,252,096 bytes**.
- A **25,192,021,504-byte** ext4 image `userdata_linux.img` was built with `/ubuntu.img` inside it.
- Offline `e2fsck -fn` completed without reported filesystem inconsistencies, and SHA-256 of the extracted `/ubuntu.img` matched the source (`True`).
- **MTKClient wrote `userdata_linux.img` to `userdata`: 100% and final “Wrote ...” confirmation.**
- **Boot is NOT yet confirmed**. No verified flash of `boot_userdata.img` or `dtbo.img`; no successful Ubuntu boot demonstrated.
- `boot_userdata.img` is a local modification of `boot.img` removing `systempart=`. Its final cmdline and compatibility must be reviewed **before** flashing.

## Layout

```
docs/       Device details, paths, evidence, boot notes, status and next steps
scripts/    Read-only local inspection commands
kernel/     Source/build recipes — NOT YET IMPORTED
device-tree/ Device-tree source/configuration — NOT YET IMPORTED
configs/    Build configs — NOT YET IMPORTED
```

The original source build may still exist under WSL:
`\\wsl$\Ubuntu\home\Windows-is-shit\m8-build\output-tb8505x\`

## Local Windows image directory

`C:\Users\bohdan\Downloads\Lenovo_M8_Linux_Install\`

| File | Meaning |
|---|---|
| `boot.img` | Prepared boot image with Linux kernel + Halium initramfs; **not stock backup** |
| `boot_userdata.img` | Modified boot image for the userdata-file layout; **not yet boot-tested** |
| `dtbo.img` | Prepared device-tree overlay image, compatibility unverified |
| `ubuntu.img` | ARM64 rootfs ext4, 4.085 GB |
| `userdata_linux.img` | Full raw userdata ext4 image, 25.192 GB, containing `/ubuntu.img` |
| `backup/boot_original.img` | Stock boot partition dump |
| `backup/dtbo_original.img` | Stock DTBO partition dump |

**Do not commit disk images, stock dumps, vendor binaries, personal device identifiers, credentials or flash logs containing identifiers.** The `.gitignore` blocks common binary image types.

## Important: Android compatibility layer

The extracted Halium initramfs recognizes `/tmpmnt/ubuntu.img` as its **legacy** file layout. The Ubuntu rootfs contains `/var/lib/lxc/android/android-rootfs.img` (512 MiB). That does **not** prove the Android container, kernel and device tree match the physical tablet.

## Continue

Read [current status](docs/STATUS_2026-12-05.md), [boot/Halium notes](docs/BOOT_AND_HALIUM.md), [local files and tools](docs/FILES_AND_PATHS.md) and [next steps](docs/NEXT_STEPS.md).

This is a private development repository; no license or redistribution permission for included third-party firmware is claimed.
