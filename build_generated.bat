@echo off
REM KirbyRecomp Generated Code Build Script
REM This script compiles the generated C code into a playable executable

setlocal enabledelayedexpansion

echo =========================================
echo KirbyRecomp - Build Generated Code
echo =========================================
echo.

REM Check if we're in the right directory
if not exist "CMakeLists.txt" (
    echo ERROR: No CMakeLists.txt found in current directory.
    echo Please run this script from the generated output directory.
    exit /b 1
)

REM Detect compiler
where clang >nul 2>nul
if %errorlevel% equ 0 (
    set COMPILER=clang
    echo Using Clang compiler
) else (
    where gcc >nul 2>nul
    if %errorlevel% equ 0 (
        set COMPILER=gcc
        echo Using GCC compiler
    ) else (
        echo ERROR: No supported compiler found (need clang or gcc)
        exit /b 1
    )
)

REM Create build directory
if not exist "build" mkdir build
cd build

echo.
echo Configuring with CMake...
cmake -G "Ninja" -DCMAKE_BUILD_TYPE=Release ..
if %errorlevel% neq 0 (
    echo ERROR: CMake configuration failed
    exit /b 1
)

echo.
echo Building...
ninja
if %errorlevel% neq 0 (
    echo ERROR: Build failed
    exit /b 1
)

echo.
echo =========================================
echo Build successful!
echo Executable: build\kirbyrecomp_game.exe
echo =========================================