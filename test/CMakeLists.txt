enable_testing()

include(${CMAKE_SOURCE_DIR}/cmake/exec-tests.cmake)

set(TEST_SOURCE_LIST
    hello_test.cc
)

add_executable(
  tests
  ${TEST_SOURCE_LIST}
)

include(GoogleTest)

target_compile_options(tests PRIVATE -O0 -g --coverage)
target_link_options(tests PRIVATE --coverage)

target_link_libraries(tests PRIVATE
  gtest
  gtest_main
  gcov
)

gtest_discover_tests(tests DISCOVERY_MODE PRE_TEST)

execute_tests("tests")
execute_coverage_tests("tests")

