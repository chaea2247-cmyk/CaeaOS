cmake_minimum_required(VERSION 3.24)

# CaeaOS uses a freestanding cross-compiler for its kernel. Configure the
# compiler before enabling C/CXX languages (see cmake/toolchain-x86_64.cmake).
if(NOT CMAKE_TOOLCHAIN_FILE AND NOT CAEAOS_HOST_TOOLS_ONLY)
    message(STATUS "No freestanding kernel toolchain is included yet; host-only repository checks remain available.")
endif()

project(CaeaOS LANGUAGES NONE)

option(CAEAOS_HOST_TOOLS_ONLY "Configure repository helper targets without building the kernel" ON)

add_custom_target(caeaos-info
    COMMAND ${CMAKE_COMMAND} -E echo "CaeaOS - x86_64 hobby operating system"
    COMMAND ${CMAKE_COMMAND} -E echo "See README.md and docs/ROADMAP.md for current project status."
    VERBATIM
)

if(NOT CAEAOS_HOST_TOOLS_ONLY)
    message(FATAL_ERROR
        "Kernel compilation is not wired into this initial scaffold yet. "
        "The freestanding toolchain and Limine boot protocol integration are planned next. "
        "Use the documented Phase 1 setup; do not treat this scaffold as a bootable image."
    )
endif()
