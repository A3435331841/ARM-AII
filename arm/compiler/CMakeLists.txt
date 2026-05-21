cmake_minimum_required(VERSION 3.16)
project(sycc CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

add_compile_options(-Wall -Wextra -Wno-unused-parameter -Wno-unused-variable
                    -Wno-unused-but-set-variable -Wno-unused-function
                    -Wno-sign-compare -Wno-reorder -Wno-missing-field-initializers
                    -fno-exceptions)

include_directories(${CMAKE_SOURCE_DIR}/include)

file(GLOB_RECURSE SRC_FILES CONFIGURE_DEPENDS src/*.cpp)
list(FILTER SRC_FILES EXCLUDE REGEX "/src/main\\.cpp$")

add_library(sycc_core ${SRC_FILES})
target_include_directories(sycc_core PUBLIC ${CMAKE_SOURCE_DIR}/include)

add_executable(compiler src/main.cpp)
target_link_libraries(compiler PRIVATE sycc_core)

# The contest submission must expose exactly one executable entry point named
# `compiler`. Keep auxiliary tool sources as non-entry helper code so automatic
# source scanning cannot see multiple `main` functions.
