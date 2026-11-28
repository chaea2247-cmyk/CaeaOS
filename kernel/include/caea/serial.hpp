#pragma once

namespace caea::debug {

// Writes a null-terminated message to the debug serial port.
// The implementation is a no-op until the x86-64 serial driver is added.
void write(const char* text) noexcept;

} // namespace caea::debug
