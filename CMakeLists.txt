cmake_minimum_required(VERSION 3.16)

project(qt6-cmake-boilerplate VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

include(cmake/clang-tidy-fix.cmake)
include(cmake/clang-format.cmake)
include(cmake/sanitizers-builds.cmake)

find_package(Qt6 REQUIRED COMPONENTS Core)

qt_standard_project_setup()

set(SOURCE_LIST
    src/main.cpp
)

set(TARGET_LINK_LIBS
    Qt6::Core
)

qt_add_executable(qt6-cmake-boilerplate
    ${SOURCE_LIST}
)

target_compile_options(qt6-cmake-boilerplate PRIVATE -Wall -Wextra -Wpedantic -Wshadow -Werror)
target_link_libraries(qt6-cmake-boilerplate PRIVATE ${TARGET_LINK_LIBS})

add_dependencies(qt6-cmake-boilerplate auto-clang-format clang-tidy-fix)
add_sanitizer_builds(qt6-cmake-boilerplate ${SOURCE_LIST} ${TARGET_LINK_LIBS})

add_subdirectory(test)
