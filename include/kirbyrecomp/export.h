#pragma once

// Cross-platform symbol visibility / DLL export macros
// Include this header in public APIs that need to be exported from the runtime DLL

#if defined(_WIN32) || defined(__CYGWIN__)
  #if defined(KIRBYRECOMP_RUNTIME_EXPORTS)
    #define KIRBYRECOMP_API __declspec(dllexport)
  #else
    #define KIRBYRECOMP_API __declspec(dllimport)
  #endif
  #define KIRBYRECOMP_API_LOCAL
#else
  #if __GNUC__ >= 4
    #define KIRBYRECOMP_API __attribute__((visibility("default")))
    #define KIRBYRECOMP_API_LOCAL __attribute__((visibility("hidden")))
  #else
    #define KIRBYRECOMP_API
    #define KIRBYRECOMP_API_LOCAL
  #endif
#endif

// For C linkage functions
#if defined(__cplusplus)
  #define KIRBYRECOMP_C_API extern "C" KIRBYRECOMP_API
#else
  #define KIRBYRECOMP_C_API KIRBYRECOMP_API
#endif