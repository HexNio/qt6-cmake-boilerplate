file(GLOB_RECURSE ALL_SOURCE_FILES 
        ${CMAKE_SOURCE_DIR}/*.cpp 
        ${CMAKE_SOURCE_DIR}/*.h
        ${CMAKE_SOURCE_DIR}/*.hpp
)
list(FILTER ALL_SOURCE_FILES EXCLUDE REGEX "build/")

find_program(CLANG_FORMAT_BIN NAMES clang-format-16 clang-format-17 clang-format clang-format-18 clang-format-20 REQUIRED)
if(NOT CLANG_FORMAT_BIN)
    message(FATAL_ERROR "clang-format executable not found. Please install clang-format and ensure it's in your PATH.")
endif()

add_custom_target(
        auto-clang-format
        COMMAND ${CLANG_FORMAT_BIN}
        -style=file
        -i
        ${ALL_SOURCE_FILES}
        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
        COMMENT "Running clang-format on all source files"
        VERBATIM)