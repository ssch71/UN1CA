# Copyright (c) 2026 Rezoss
# SPDX-License-Identifier: GPL-3.0-or-later
cmake_minimum_required(VERSION 3.28)
project(unica_bixby)
set(CMAKE_CXX_STANDARD 23)

# Reuses the vendored sources of the Mosey framework hook (no second copy):
# unica/mods/wifi-mosey/gms-framework-hook/source/vendor (see PROVENANCE.txt there).
set(VENDOR ${CMAKE_CURRENT_SOURCE_DIR}/../../../../wifi-mosey/gms-framework-hook/source/vendor)
set(XDL ${VENDOR}/xDL/xdl/src/main/cpp)

# LSPlant as a static library; standalone mode links the prefab libcxx statically.
set(LSPLANT_STANDALONE ON)
set(LSPLANT_BUILD_SHARED OFF CACHE BOOL "" FORCE)
add_subdirectory(${VENDOR}/lsplant/lsplant/src/main/jni lsplant)

# Dobby: vendored prebuilt static library.
add_library(dobby_vendored STATIC IMPORTED)
set_target_properties(dobby_vendored PROPERTIES
        IMPORTED_LOCATION ${VENDOR}/dobby/lib/${ANDROID_ABI}/libdobby.a
        INTERFACE_INCLUDE_DIRECTORIES ${VENDOR}/dobby/include)

add_library(unica_bixby SHARED
        bixby_hook.cpp
        xdl_prefix.c
        ${XDL}/xdl_iterate.c
        ${XDL}/xdl_linker.c
        ${XDL}/xdl_lzma.c
        ${XDL}/xdl_util.c)
target_include_directories(unica_bixby PRIVATE . ${XDL}/include ${XDL})
set_target_properties(unica_bixby PROPERTIES CXX_SCAN_FOR_MODULES ON)
target_compile_options(unica_bixby PRIVATE -fvisibility=hidden -Wno-gnu-string-literal-operator-template)
target_link_options(unica_bixby PRIVATE -Wl,--gc-sections -Wl,--exclude-libs,ALL -Wl,-z,max-page-size=16384)
target_link_libraries(unica_bixby PRIVATE lsplant_static dobby_vendored log)
