# KirbyRecomp GUI Frontend
# ImGui-based GUI with SDL3 + Vulkan

cmake_minimum_required(VERSION 3.25)

project(kirbyrecomp_gui)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# GUI frontend executable
add_executable(kirbyrecomp_gui
    gui_main.cpp
    gui_app.cpp
    gui_main_window.cpp
    gui_file_dialog.cpp
    gui_log_panel.cpp
    gui_progress_panel.cpp
    gui_settings_panel.cpp
)

target_include_directories(kirbyrecomp_gui PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_SOURCE_DIR}/include
    ${CMAKE_SOURCE_DIR}/src/gen
    ${imgui_SOURCE_DIR}
    ${imgui_SOURCE_DIR}/backends
)

target_link_libraries(kirbyrecomp_gui PRIVATE
    kirbyrecomp_gen_lib
    kirbyrecomp_nvn
    kirbyrecomp_shader
    kirbyrecomp_bfres
    SDL3::SDL3
    Vulkan::Vulkan
    imgui
    nlohmann_json::nlohmann_json
    shell32
)

# ucrtbase is linked automatically by clang on Windows; don't add it explicitly to avoid strtod conflicts
# target_link_libraries(kirbyrecomp_gui PRIVATE ucrtbase)

# Set Windows subsystem to console and entry point (clang on Windows)
if(WIN32)
    target_link_options(kirbyrecomp_gui PRIVATE "-Wl,--entry=mainCRTStartup")
endif()

target_compile_features(kirbyrecomp_gui PRIVATE cxx_std_20)

# Add mingw64 C++ stdlib includes for clang
if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang" AND MINGW64_CXX_INCLUDE_DIR)
    target_include_directories(kirbyrecomp_gui SYSTEM PRIVATE
        ${MINGW64_CXX_INCLUDE_DIR}
        ${MINGW64_CXX_ARCH_INCLUDE_DIR}
    )
endif()

# Install
install(TARGETS kirbyrecomp_gui
    RUNTIME DESTINATION bin
)