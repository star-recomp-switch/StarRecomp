# KirbyRecomp Release Package Configuration
# This file configures the installation of static libraries and headers for distribution
# Users link their generated code against these static libraries

cmake_minimum_required(VERSION 3.25)

# Create a package target that bundles all static libraries and headers for distribution
# This is not a build target - it's for packaging only

# List of all static libraries to include in the release package
# Only include libraries that actually exist
set(KIRBYRECOMP_RELEASE_LIBS
    kirbyrecomp_rt
    kirbyrecomp_nvn
    kirbyrecomp_shader
    kirbyrecomp_bfres
    kirbyrecomp_kfl
    kirbyrecomp_nso
    kirbyrecomp_codegen
    kirbyrecomp_translator
    kirbyrecomp_hle
    sr_runtime
    sr_ir
    sr_translator
    sr_codegen
    sr_platform
)

# List of all public headers
set(KIRBYRECOMP_RELEASE_HEADERS
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/runtime.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/nvn/resource_manager.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/nvn/command_translator.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/nvn/command_buffer.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/nvn/fsr_smaa.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/nvn/bc7_encoder.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/nvn/astc_decoder.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/hle/service.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/shader/shader.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/shader/maxwell_decoder.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/shader/spirv_generator.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/bfres/bfres.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/bfres/cmp_decompress.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/kirbyrecomp.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/types.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/export.h
    ${CMAKE_SOURCE_DIR}/include/kirbyrecomp/numeric.h
)

# Custom target to create release package structure
add_custom_target(kirbyrecomp_release_package
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/lib
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/nvn
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/hle
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/shader
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/bfres
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/nso
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/kfl
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/codegen
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/translator
)

# Copy static libraries - use absolute paths with lib prefix
foreach(lib ${KIRBYRECOMP_RELEASE_LIBS})
    if(TARGET ${lib})
        add_custom_command(TARGET kirbyrecomp_release_package POST_BUILD
            COMMAND ${CMAKE_COMMAND} -E copy_if_different
                ${CMAKE_BINARY_DIR}/lib/lib${lib}.a
                ${CMAKE_BINARY_DIR}/release/lib/lib${lib}.a
            COMMENT "Copying ${lib} to release package"
        )
    endif()
endforeach()

# Copy headers
foreach(header ${KIRBYRECOMP_RELEASE_HEADERS})
    if(EXISTS ${header})
        get_filename_component(header_name ${header} NAME)
        get_filename_component(header_dir ${header} DIRECTORY)
        get_filename_component(dir_name ${header_dir} NAME)
        add_custom_command(TARGET kirbyrecomp_release_package POST_BUILD
            COMMAND ${CMAKE_COMMAND} -E copy_if_different
                ${header}
                ${CMAKE_BINARY_DIR}/release/include/kirbyrecomp/${dir_name}/${header_name}
            COMMENT "Copying header ${header_name}"
        )
    endif()
endforeach()

# Custom target to create .zip package
add_custom_target(kirbyrecomp_release_zip
    DEPENDS kirbyrecomp_release_package
    COMMAND ${CMAKE_COMMAND} -E tar cfvz ${CMAKE_BINARY_DIR}/kirbyrecomp-${PROJECT_VERSION}-${CMAKE_SYSTEM_NAME}-${CMAKE_SYSTEM_PROCESSOR}.tar.gz
        -C ${CMAKE_BINARY_DIR}/release .
    COMMENT "Creating release package"
)

# Install is handled by individual library targets