# Copyright Advanced Micro Devices, Inc.
# SPDX-License-Identifier: MIT

# Prefetch LibElf to nullify the shady embedded find modules.
# Maddeningly, the find module calls itself "LibElf" (camel case) but sets
# "LIBELF_FOUND" (uppercase).
#find_package(LibElf CONFIG REQUIRED)
find_library(LibElf_LIBRARY NAMES elf
        HINTS /usr/lib
              /usr/lib/x86_64-linux-gnu
)
find_path(LibElf_INCLUDE_DIR NAMES libelf.h gelf.h
        HINTS /usr/include
              /usr/include/libelf
)

message(STATUS "LibElf_LIBRARY    = ${LibElf_LIBRARY}")
message(STATUS "LibElf_INCLUDE_DIR = ${LibElf_INCLUDE_DIR}")

if(NOT LibElf_INCLUDE_DIR)
	message(FATAL_ERROR "libelf headers not found - install libelf-dev")
endif()

if(NOT LibElf_LIBRARY)
	message(FATAL_ERROR "libelf library not found - install libelf-dev")
endif()

add_library(LibElf::LibElf SHARED IMPORTED)
set_target_properties(LibElf::LibElf PROPERTIES
    IMPORTED_LOCATION             ${LibElf_LIBRARY}
    INTERFACE_INCLUDE_DIRECTORIES ${LibElf_INCLUDE_DIR}
)

add_library(elf::elf ALIAS LibElf::LibElf)
set(LIBELF_FOUND ON)
