function(execute_tests TARGET_NAME)
    find_program(CTEST_EXECUTABLE NAMES ctest REQUIRED)

    if(NOT CTEST_EXECUTABLE)
        message(FATAL_ERROR "ctest executable not found. Please install ctest and ensure it's in your PATH.")
    endif()

    add_custom_command(
        TARGET ${TARGET_NAME}
        POST_BUILD
        COMMAND rm -f ${CMAKE_BINARY_DIR}/test/*.gcno
        COMMAND rm -f ${CMAKE_BINARY_DIR}/test/*.gcda
        COMMAND ${CTEST_EXECUTABLE} --output-on-failure
        WORKING_DIRECTORY ${CMAKE_BINARY_DIR}/test
        COMMENT "Running all tests with ctest"
    )
endfunction()

function(execute_coverage_tests TARGET_NAME)
    find_program(GCOV_EXECUTABLE NAMES gcov REQUIRED)
    find_program(GCOVR_EXECUTABLE NAMES gcovr REQUIRED)

    if(NOT GCOV_EXECUTABLE OR NOT GCOVR_EXECUTABLE)
        message(FATAL_ERROR "gcov or gcovr executable not found. Please install both and ensure they are in your PATH.")
    endif()

    add_custom_command(
        TARGET ${TARGET_NAME}
        POST_BUILD
        COMMAND mkdir -p ${CMAKE_BINARY_DIR}/test/coverage/
        COMMAND rm -f ${CMAKE_BINARY_DIR}/test/coverage/*
        COMMAND gcovr --root=${CMAKE_SOURCE_DIR}/test --object-directory=${CMAKE_BINARY_DIR}/test --html --html-details -o ${CMAKE_BINARY_DIR}/test/coverage/coverage_report.html
        COMMENT "Generate coverage analysis report with gcovr"
    )
endfunction()

