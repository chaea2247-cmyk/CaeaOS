# CaeaOS

**CaeaOS** is a hobby operating-system project targeting x86-64 UEFI systems. Its long-term desktop direction is inspired by the clean, restrained visual language of macOS, while the kernel and operating-system services are developed as an independent project.

> **Status: Phase 1 — repository and build-system foundation.**
> This repository is an early scaffold. It is not yet a bootable operating system. Boot support, hardware drivers, graphics, and desktop features will be added and tested in later milestones.

## Project goals

- Build an independent freestanding x86-64 kernel.
- Boot in a UEFI virtual machine before attempting physical hardware.
- Use Limine as the initial bootloader, keeping the kernel independent of firmware-specific startup code.
- Develop in C and C++, with assembly only where it is genuinely needed.
- Use Visual Studio 2022 with its CMake integration as the primary IDE.
- Use QEMU and OVMF for safe, repeatable testing.

## Repository layout

- `boot/` — bootloader configuration and boot documentation.
- `kernel/` — kernel source and public headers.
- `arch/x86_64/` — x86-64 architecture-specific code and linker script.
- `drivers/` — keyboard and mouse driver work.
- `desktop/` — future window manager and desktop UI.
- `apps/` — future built-in applications.
- `scripts/` — Windows PowerShell build, run, and clean helpers.
- `docs/` — roadmap and architecture notes.
- `tests/` — future automated tests.

## Development environment

Install the following tools as needed:

1. Visual Studio 2022 with **Desktop development with C++**, CMake tools, and a Windows SDK.
2. LLVM/Clang and LLD with an x86-64 freestanding target.
3. CMake and Ninja (or use the Visual Studio CMake generator).
4. QEMU with x86-64 system emulation.
5. OVMF UEFI firmware.
6. Limine bootloader files and the ISO creation utilities required by the selected Limine release.

The exact versions and paths should be recorded in your local development notes. Do not assume that a tool is installed just because a script references it.

## Current status

The initial commit establishes the repository structure, documentation, kernel entry scaffold, and Windows helper scripts. It does **not** claim to produce a bootable ISO yet. The Limine protocol integration and end-to-end QEMU boot test are explicit follow-up tasks.

## Roadmap

See [docs/ROADMAP.md](docs/ROADMAP.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Safety

Test CaeaOS in QEMU with a disposable virtual disk. Do not write experimental boot images to a physical disk or change the host computer's boot configuration during early development.
