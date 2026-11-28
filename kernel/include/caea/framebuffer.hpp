#pragma once

#include <cstdint>

namespace caea::video {

struct FramebufferInfo {
    void* address{};
    std::uint64_t width{};
    std::uint64_t height{};
    std::uint64_t pitch{};
};

[[nodiscard]] bool is_valid(const FramebufferInfo& info) noexcept;

} // namespace caea::video
