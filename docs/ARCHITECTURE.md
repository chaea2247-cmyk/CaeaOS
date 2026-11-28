# CaeaOS architecture

## Design principles

- Keep the kernel freestanding and independent of Windows host libraries.
- Separate architecture-specific code from generic kernel services.
- Use a bootloader protocol to enter the kernel initially; this does not make the kernel a Linux or Windows derivative.
- Develop and test in a virtual machine before using physical hardware.
- Treat the desktop as a later user-space/graphics milestone, not as part of the initial boot stub.

## Initial target

- CPU architecture: x86-64
- Firmware: UEFI
- Bootloader: Limine (initial choice)
- Kernel language: C++ with small C/assembly components where appropriate
- Test machine: QEMU with OVMF

## Planned layers

1. Firmware and bootloader
2. Kernel entry and boot protocol
3. CPU, interrupt, and memory subsystems
4. Device drivers
5. Graphics and input
6. Window manager and desktop shell
7. Built-in applications

## Important implementation note

The Limine protocol is versioned. The kernel must use the official headers and request structures for the pinned release. Do not invent request IDs, memory layouts, or framebuffer structures. The current repository contains placeholders only; it is not yet safe to package as a bootable image.
