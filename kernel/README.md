# Kernel

The kernel will be a freestanding x86-64 C++ binary. It must not depend on the Windows SDK, the host C runtime, exceptions, RTTI, or hosted application startup.

The current source is only an entry-point scaffold. Before booting it with Limine, implement the official Limine base-revision and request/response structures for the selected protocol release, then verify the ELF layout and entry requirements.
