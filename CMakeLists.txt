# spaceinvadersxl-nuon-recomp - Space Invaders XL (NUON, 2001) on the nuonrecomp toolkit.
cmake_minimum_required(VERSION 3.16)
project(spaceinvadersxl_nuon_recomp C)

if(NOT EXISTS ${CMAKE_CURRENT_SOURCE_DIR}/nuonrecomp/CMakeLists.txt)
    message(FATAL_ERROR "nuonrecomp submodule missing. Run: git submodule update --init --recursive")
endif()
add_subdirectory(nuonrecomp)

# The program extracted from your disc (Setup.cmd step 3). Recompiled at build
# time; the generated C stays in the build tree. No BLOBS: the code the game
# copies to the other MPEs is in labelled COFF overlay sections, which the
# toolkit turns into units by itself.
set(COF ${CMAKE_CURRENT_SOURCE_DIR}/work/spaceinvadersxl.cof)
if(EXISTS ${COF})
    nuon_recomp(spaceinvadersxl ${COF})
else()
    message(STATUS "work/spaceinvadersxl.cof not found: building the toolkit only (run Setup.cmd)")
endif()
