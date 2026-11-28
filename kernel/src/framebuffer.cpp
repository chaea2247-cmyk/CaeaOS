#include "caea/framebuffer.hpp"

namespace caea::video {

bool is_valid(const FramebufferInfo& info) noexcept {
    return info.address != nullptr &&
           info.width > 0 &&
           info.height > 0 &&
           info.pitch >= info.width * 4;
}

} // namespace caea::video
