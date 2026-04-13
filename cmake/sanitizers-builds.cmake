function(add_sanitizer_builds TARGET_NAME SOURCE_FILES TARGET_LINK_LIBS)
    # TSAN build
    add_executable(${TARGET_NAME}_tsan ${SOURCE_FILES})
    target_compile_options(${TARGET_NAME}_tsan PRIVATE -fsanitize=thread -g)
    target_link_options(${TARGET_NAME}_tsan PRIVATE -fsanitize=thread)
    target_link_libraries(${TARGET_NAME}_tsan PRIVATE ${TARGET_LINK_LIBS})
    set_target_properties(${TARGET_NAME}_tsan PROPERTIES
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/sanitize/"
    )

    # ASAN build
    add_executable(${TARGET_NAME}_asan ${SOURCE_FILES})
    target_compile_options(${TARGET_NAME}_asan PRIVATE -fsanitize=address -g)
    target_link_options(${TARGET_NAME}_asan PRIVATE -fsanitize=address)
    target_link_libraries(${TARGET_NAME}_asan PRIVATE ${TARGET_LINK_LIBS})
    set_target_properties(${TARGET_NAME}_asan PROPERTIES
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/sanitize/"
    )
endfunction()