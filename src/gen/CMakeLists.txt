# KirbyRecomp Generator Tool

cmake_minimum_required(VERSION 3.25)

# Static library for generator logic (can be linked by GUI)
add_library(kirbyrecomp_gen_lib STATIC)

target_sources(kirbyrecomp_gen_lib PRIVATE
    generator.cpp
)

target_include_directories(kirbyrecomp_gen_lib PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${KIRBYRECOMP_GENERATED_DIR}
    ${SR_INCLUDE_DIR}
    ${CMAKE_SOURCE_DIR}/include
)

# Add mingw64 C++ stdlib includes for clang
if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang" AND MINGW64_CXX_INCLUDE_DIR)
    target_include_directories(kirbyrecomp_gen_lib SYSTEM PRIVATE
        ${MINGW64_CXX_INCLUDE_DIR}
        ${MINGW64_CXX_ARCH_INCLUDE_DIR}
    )
endif()

target_link_libraries(kirbyrecomp_gen_lib PRIVATE
    sr_common
    sr_platform
    sr_ir
    sr_translator
    sr_codegen
    kirbyrecomp_nso
    kirbyrecomp_shader
    kirbyrecomp_kfl
    capstone::capstone_static
)

target_compile_features(kirbyrecomp_gen_lib PRIVATE cxx_std_20)
target_compile_definitions(kirbyrecomp_gen_lib PRIVATE KIRBYRECOMP_BUILD_GEN)

# Target: kirbyrecomp_gen (CLI executable)
add_executable(kirbyrecomp_gen)

target_sources(kirbyrecomp_gen PRIVATE
    main.cpp
)

target_include_directories(kirbyrecomp_gen PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${KIRBYRECOMP_GENERATED_DIR}
    ${SR_INCLUDE_DIR}
    ${CMAKE_SOURCE_DIR}/include
)

# Add mingw64 C++ stdlib includes for clang
if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang" AND MINGW64_CXX_INCLUDE_DIR)
    target_include_directories(kirbyrecomp_gen SYSTEM PRIVATE
        ${MINGW64_CXX_INCLUDE_DIR}
        ${MINGW64_CXX_ARCH_INCLUDE_DIR}
    )
endif()

target_link_libraries(kirbyrecomp_gen PRIVATE
    kirbyrecomp_gen_lib
)

target_compile_features(kirbyrecomp_gen PRIVATE cxx_std_20)
target_compile_definitions(kirbyrecomp_gen PRIVATE KIRBYRECOMP_BUILD_GEN)

install(TARGETS kirbyrecomp_gen
    EXPORT KirbyRecompTargets
    RUNTIME DESTINATION bin
)