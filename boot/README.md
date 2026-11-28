# Boot process

CaeaOS plans to use the Limine bootloader with its x86-64 UEFI boot protocol.

The repository does not yet contain a complete Limine installation or a bootable ISO recipe. The configuration in `limine.conf` is a starter example only; it must be matched to the Limine release and kernel protocol implementation before boot testing.

Do not copy an unverified boot image to a physical disk. Use QEMU and OVMF during development.
