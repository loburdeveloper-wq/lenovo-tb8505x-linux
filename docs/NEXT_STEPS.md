# Next steps — Lenovo TB-8505X Linux experiment

## Current checkpoint

A complete on-device `userdata` write was confirmed by MTKClient (100% and a final 'Wrote' message). The rootfs file inside the source image was SHA-256 verified. These checks do **not** establish a successful Linux boot.

## Before boot/dtbo flash

- Inspect current local WSL build source, build configuration, boot and dtbo metadata; compare to tablet's precise board/revision.
- Verify modified boot command line and initramfs behavior for userdata legacy layout.
- Decide whether changing dtbo is necessary; never flash it merely because an image is present.
- Confirm reliable MTKClient connectivity and correct target partition(s) before issuing any writes. The earlier USB connection was intermittently unstable.
- Keep recovery files separate from the shared repository.

## First boot observations to capture

- Boot logo, screen transitions, reboot/bootloop/no-display symptoms.
- UART/kmsg/ADB/SSH availability where applicable.
- Detection of userdata, mount of `ubuntu.img`, Halium init outcome.
- UI, display, touch and device hardware only after the rootfs is confirmed booting.

## Repository import

The GitHub connector can publish text documents but cannot inspect files residing on the Windows computer or WSL. Start with the read-only inventory script and import only reviewed source/config files, rather than blindly uploading the whole kernel tree.

Do not publish disk images, device-specific dumps, personal identifiers, credentials or unlicensed firmware.
