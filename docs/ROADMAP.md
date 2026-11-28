# CaeaOS roadmap

This roadmap is incremental. A milestone is complete only after its acceptance checks have been run and their results recorded.

## Phase 1 — Repository and toolchain foundation
- [x] Create the initial repository structure and project documentation.
- [x] Add Windows PowerShell helper scripts and a safe host-only CMake check.
- [ ] Select and pin a Limine release and its official protocol headers.
- [ ] Add a reproducible freestanding x86-64 compiler/linker configuration.
- [ ] Build a protocol-correct kernel ELF and UEFI bootable ISO.
- [ ] Boot the ISO in QEMU with OVMF and record evidence.

## Phase 2 — Kernel fundamentals
- [ ] Limine base revision and request/response handling.
- [ ] Kernel logging and serial output.
- [ ] CPU exception and interrupt handling.
- [ ] Physical memory map and page-frame allocator.
- [ ] Virtual memory management.

## Phase 3 — Device support
- [ ] Timer and interrupt controller.
- [ ] Keyboard input.
- [ ] Mouse input.
- [ ] Storage and filesystem foundations.

## Phase 4 — Graphics
- [ ] Framebuffer initialization.
- [ ] Pixel and rectangle drawing.
- [ ] Bitmap or PSF font rendering.
- [ ] Cursor rendering and input integration.

## Phase 5 — CaeaOS desktop
- [ ] macOS-inspired top menu bar.
- [ ] Dock and application launcher.
- [ ] Window manager and basic window controls.
- [ ] Desktop background and theme.

## Phase 6 — Built-in applications
- [ ] File manager.
- [ ] Notepad.
- [ ] Calculator.
- [ ] Settings and system information.

## Phase 7 — Operating-system services
- [ ] Process and task management.
- [ ] Filesystem implementation.
- [ ] User/session model.
- [ ] Program loading and execution.

## Phase 8 — Release preparation
- [ ] Repeatable ISO build.
- [ ] QEMU regression tests.
- [ ] Documentation and known-issues list.
- [ ] CaeaOS 1.0 release candidate.

## Definition of done

Do not mark a feature complete because source code exists. Build it, test it in the intended environment, document the result, and record limitations.
