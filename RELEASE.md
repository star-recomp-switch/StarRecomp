# KirbyRecomp Release Package

## Package Contents

```
kirbyrecomp-vX.Y.Z-windows.tar.gz
├── bin/
│   ├── kirbyrecomp_gen.exe          # Generator CLI (headless)
│   ├── kirbyrecomp_runtime.dll      # Optional: pre-built runtime (if built)
├── lib/
│   ├── kirbyrecomp_rt.a             # Core runtime
│   ├── kirbyrecomp_nvn.a            # NVN/Vulkan backend
│   ├── kirbyrecomp_shader.a         # Shader translation
│   ├── kirbyrecomp_bfres.a          # BFRES texture loading
│   ├── kirbyrecomp_kfl.a            # KFL module loader
│   ├── kirbyrecomp_nso.a            # NSO parsing
│   ├── kirbyrecomp_shader.a         # Shader translation
│   ├── kirbyrecomp_codegen.a        # Code generation
│   ├── sr_runtime.a                 # SwitchRecomp runtime
│   ├── sr_ir.a                      # SwitchRecomp IR
│   ├── sr_translator.a              # SwitchRecomp translator
│   ├── sr_codegen.a                 # SwitchRecomp codegen
│   ├── sr_platform.a                # SwitchRecomp platform
│   ├── sr_common.a                  # SwitchRecomp common
├── include/
│   └── kirbyrecomp/
│       ├── runtime.h
│       ├── export.h
│       ├── types.h
│       ├── numeric.h
│       ├── kirbyrecomp.h
│       ├── nvn/
│       │   ├── resource_manager.h
│       │   ├── command_translator.h
│       │   ├── command_buffer.h
│       │   ├── fsr_smaa.h
│       │   ├── bc7_encoder.h
│       │   └── astc_decoder.h
│       ├── hle/
│       │   └── service.h
│       ├── shader/
│       │   ├── shader.h
│       │   ├── maxwell_decoder.h
│       │   └── spirv_generator.h
│       ├── bfres/
│       │   ├── bfres.h
│       │   └── cmp_decompress.h
│       ├── nso/
│       │   └── nso.h
│       ├── kfl/
│       │   └── kfl_nso.h
│       ├── codegen/
│       │   └── codegen.h
│       └── translator/
│           └── ir.h
├── build_generated.bat              # One-click build script for generated code
├── CMakeLists.txt.template          # Template for generated project
└── LICENSE.txt
```

## Quick Start for End Users

### 1. Extract the package
```cmd
tar xzf kirbyrecomp-vX.Y.Z-windows.tar.gz
cd kirbyrecomp-vX.Y.Z-windows
```

### 2. Run the generator
```cmd
# Auto-detect common paths
kirbyrecomp_gen.exe --auto

# Or specify paths manually
kirbyrecomp_gen.exe --exefs D:\switch\ExeFS --romfs D:\switch\1 --keys D:\switch\prod.keys --output D:\switch\output
```

### 3. Build the generated code
```cmd
cd D:\switch\output
..\kirrecomp-vX.Y.Z-windows\build_generated.bat
```

This produces `kirbyrecomp_game.exe` in the output directory.

## For Developers

### Linking against static libraries
```cmake
# In your CMakeLists.txt
find_package(SDL3 REQUIRED)
find_package(Vulkan REQUIRED)
find_package(VMA REQUIRED)
find_package(Zstd REQUIRED)

# Set KIRBYRECOMP_RUNTIME_DIR to the extracted package
set(KIRBYRECOMP_RUNTIME_DIR "path/to/kirbyrecomp-vX.Y.Z-windows")

add_executable(my_game generated_code.c)
target_link_libraries(my_game PRIVATE
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_rt.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_nvn.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_shader.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_bfres.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_kfl.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_nso.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/kirbyrecomp_codegen.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/sr_runtime.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/sr_ir.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/sr_translator.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/sr_codegen.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/sr_platform.a
    ${KIRBYRECOMP_RUNTIME_DIR}/lib/sr_common.a
    SDL3::SDL3
    Vulkan::Vulkan
    VMA::VMA
    zstd::libzstd_static
)

if(WIN32)
    target_link_libraries(my_game PRIVATE shell32 ucrtbase)
endif()
```

## System Requirements

- Windows 10/11 (64-bit)
- Vulkan-compatible GPU
- ~2 GB RAM for compilation
- ~500 MB disk space for generated code

## Legal

This is a clean-room reverse engineering project. No Nintendo code or assets are included.
Users must provide their own legally obtained game files (ExeFS, RomFS, prod.keys).