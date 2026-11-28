#include <cstdint>

extern "C" [[noreturn]] void kernel_main() {
    // Phase 1 scaffold:
    // The real kernel entry will be connected to the selected Limine protocol
    // after its official headers and request structures are added.
    volatile std::uint16_t* const debug_port = nullptr;
    (void)debug_port;

    for (;;) {
#if defined(__x86_64__) || defined(_M_X64)
        asm volatile("hlt");
#else
        // Host-only compilers should never execute this kernel entry.
        for (;;) {}
#endif
    }
}
