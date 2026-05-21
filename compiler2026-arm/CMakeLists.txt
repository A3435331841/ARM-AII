cmake_minimum_required(VERSION 3.16)
project(compiler2026 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -O2")

include_directories(${CMAKE_SOURCE_DIR}/src)

file(GLOB_RECURSE SOURCES CONFIGURE_DEPENDS src/*.cpp src/**/*.cpp)
list(REMOVE_ITEM SOURCES ${CMAKE_SOURCE_DIR}/src/main.cpp)

add_library(compiler_core OBJECT ${SOURCES})

add_executable(compiler src/main.cpp $<TARGET_OBJECTS:compiler_core>)
add_executable(compiler_internal_tests tests/internal/phase0_3_internal.cpp $<TARGET_OBJECTS:compiler_core>)
add_executable(compiler_additional_pass_tests tests/internal/additional_passes_internal.cpp $<TARGET_OBJECTS:compiler_core>)
