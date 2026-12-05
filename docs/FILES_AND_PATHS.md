# File locations, sizes and installed tools

## Windows paths — observed during development

| Path | Description |
|---|---|
| `C:\Users\bohdan\Downloads\Lenovo_M8_Linux_Install\` | Working image folder |
| `C:\Users\bohdan\Downloads\MTKClient_Standalone\mtkclient-main\mtk.py` | MTKClient Python entry point; availability after cleanup must be checked |
| `C:\Users\bohdan\Downloads\Lenovo_M8_Flash_Lab_v1.9.1_fixed\Lenovo_M8_Flash_Lab_v1.9.1\third_party\mtkclient\mtk.py` | Earlier alternative copy; not necessarily still present |
| `C:\Users\bohdan\Downloads\M8_Ubports_Community_20260824\ubuntu.img` | Original Ubuntu image location before copying to working folder |
| `\\wsl$\Ubuntu\home\Windows-is-shit\m8-build\output-tb8505x\boot.img` | Previous WSL boot output |
| `\\wsl$\Ubuntu\home\Windows-is-shit\m8-build\output-tb8505x\dtbo.img` | Previous WSL DTBO output |
| `\\wsl$\Ubuntu\home\Windows-is-shit\lenovo-boot-check\ramdisk\scripts\halium` | Unpacked Halium boot script |

## Working image files

| File | Bytes |
|---|---:|
| `boot.img` | 33,554,432 |
| `boot_userdata.img` | 33,554,432 |
| `dtbo.img` | 45,786 |
| `ubuntu.img` | 4,085,252,096 |
| `userdata_linux.img` | 25,192,021,504 |
| `backup/boot_original.img` | 33,554,432 |
| `backup/dtbo_original.img` | 8,388,608 |

## Tools observed installed

- Windows PowerShell 5.1, Python launcher via `python`, Windows WSL Ubuntu.
- Linux `abootimg`, `file`, `strings`, `cpio`, `gzip`, `mkfs.ext4`/`mke2fs`, `e2fsck`, `debugfs`, `grep`, `sed`.
- USB drivers listed in Windows included MediaTek PreLoader USB VCOM, MediaTek DA USB VCOM, MediaTek USB Port. Some historical entries were `Unknown` (this alone doesn't diagnose a driver failure).

## Data hygiene

The GitHub connector cannot directly read local Windows/WSL directories. The above is from observed screenshots and commands, **not an independent current filesystem inspection**. To bring build source into this repository, inspect the WSL tree locally and import only code/configuration files after verifying licenses and excluding credentials or proprietary dumps. See `scripts/inventory-local.ps1`.
