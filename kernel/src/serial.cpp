#include "caea/serial.hpp"

namespace caea::debug {

void write(const char* text) noexcept {
    // Serial port I/O is intentionally not implemented in this scaffold.
    // Add architecture-specific port access and initialize COM1 before use.
    (void)text;
}

} // namespace caea::debug
