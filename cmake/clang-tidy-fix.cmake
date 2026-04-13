include_guard(GLOBAL)

file(GLOB_RECURSE ALL_SOURCE_FILES 
        ${CMAKE_SOURCE_DIR}/*.cpp 
        ${CMAKE_SOURCE_DIR}/*.h
        ${CMAKE_SOURCE_DIR}/*.hpp
)
list(FILTER ALL_SOURCE_FILES EXCLUDE REGEX "build/")

find_program(CLANG_TIDY_EXECUTABLE NAMES clang-tidy-16 clang-tidy-17 clang-tidy clang-tidy-18 clang-tidy-20 REQUIRED)

if(NOT CLANG_TIDY_EXECUTABLE)
    message(FATAL_ERROR "clang-tidy executable not found. Please install clang-tidy and ensure it's in your PATH.")
endif()

add_custom_target(
        clang-tidy-fix
        COMMAND ${CLANG_TIDY_EXECUTABLE}
        ${ALL_SOURCE_FILES}
        --quiet
        --fix
        --fix-errors
        --format-style=file
        -p ${CMAKE_BINARY_DIR}
        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
        COMMENT "Running clang-tidy with fix on all source files"
        VERBATIM
)