# Project-level configuration.
cmake_minimum_required(VERSION 3.14)
project(moonfin LANGUAGES CXX)

set(BINARY_NAME "moonfin")

# Explicitly opt in to modern CMake behaviors to avoid warnings with recent
# versions of CMake.
cmake_policy(VERSION 3.14...3.25)

# Define build configuration option.
get_property(IS_MULTICONFIG GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
if(IS_MULTICONFIG)
  set(CMAKE_CONFIGURATION_TYPES "Debug;Profile;Release"
    CACHE STRING "" FORCE)
else()
  if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE "Debug" CACHE
      STRING "Flutter build mode" FORCE)
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
      "Debug" "Profile" "Release")
  endif()
endif()
# Define settings for the Profile build mode.
set(CMAKE_EXE_LINKER_FLAGS_PROFILE "${CMAKE_EXE_LINKER_FLAGS_RELEASE}")
set(CMAKE_SHARED_LINKER_FLAGS_PROFILE "${CMAKE_SHARED_LINKER_FLAGS_RELEASE}")
set(CMAKE_C_FLAGS_PROFILE "${CMAKE_C_FLAGS_RELEASE}")
set(CMAKE_CXX_FLAGS_PROFILE "${CMAKE_CXX_FLAGS_RELEASE}")

# Use Unicode for all projects.
add_definitions(-DUNICODE -D_UNICODE -D_SILENCE_EXPERIMENTAL_COROUTINE_DEPRECATION_WARNINGS)

# Compilation settings that should be applied to most targets.
#
# Be cautious about adding new options here, as plugins use this function by
# default. In most cases, you should add new options to specific targets instead
# of modifying this function.
function(APPLY_STANDARD_SETTINGS TARGET)
  target_compile_features(${TARGET} PUBLIC cxx_std_17)
  target_compile_options(${TARGET} PRIVATE /W4 /WX /wd"4100")
  target_compile_options(${TARGET} PRIVATE /EHsc)
  target_compile_definitions(${TARGET} PRIVATE "_HAS_EXCEPTIONS=0")
  target_compile_definitions(${TARGET} PRIVATE "$<$<CONFIG:Debug>:_DEBUG>")
endfunction()

# Flutter library and tool build rules.
set(FLUTTER_MANAGED_DIR "${CMAKE_CURRENT_SOURCE_DIR}/flutter")
add_subdirectory(${FLUTTER_MANAGED_DIR})

# Shared libretro host and its desktop audio sink, linked into the runner.
set(LIBRETRO_HOST_AUDIO ON CACHE BOOL "" FORCE)
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../native/libretro_host" libretro_host)

# Application build; see runner/CMakeLists.txt.
add_subdirectory("runner")


# Firebase's Windows C++ SDK ships x64 binaries only, so building the real
# firebase_core plugin fails to compile on Windows ARM64 (its header pulls in
# firebase/app.h from the missing SDK). The app only uses Firebase on mobile, so
# on ARM64 we swap that one plugin for a no-op stub, and point its include at a
# stub header so the generated plugin registrant does not pull in the real
# firebase header either. Every other plugin builds normally.
if(CMAKE_SYSTEM_PROCESSOR MATCHES "ARM64|arm64|aarch64")
  macro(add_subdirectory dir)
    if("${dir}" MATCHES "firebase_core")
      add_library(firebase_core_plugin STATIC
        "${CMAKE_CURRENT_SOURCE_DIR}/firebase_core_stub.cpp")
      target_compile_features(firebase_core_plugin PUBLIC cxx_std_17)
      target_include_directories(firebase_core_plugin PUBLIC
        "${CMAKE_CURRENT_SOURCE_DIR}/firebase_core_stub")
    else()
      _add_subdirectory("${dir}" ${ARGN})
    endif()
  endmacro()
endif()

# Generated plugin build rules, which manage building the plugins and adding
# them to the application.
include(flutter/generated_plugins.cmake)


# === Installation ===
# Support files are copied into place next to the executable, so that it can
# run in place. This is done instead of making a separate bundle (as on Linux)
# so that building and running from within Visual Studio will work.
set(BUILD_BUNDLE_DIR "$<TARGET_FILE_DIR:${BINARY_NAME}>")
# Make the "install" step default, as it's required to run.
set(CMAKE_VS_INCLUDE_INSTALL_TO_DEFAULT_BUILD 1)
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
  set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
endif()

set(INSTALL_BUNDLE_DATA_DIR "${CMAKE_INSTALL_PREFIX}/data")
set(INSTALL_BUNDLE_LIB_DIR "${CMAKE_INSTALL_PREFIX}")

install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}"
  COMPONENT Runtime)

install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
  COMPONENT Runtime)

install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)

if(PLUGIN_BUNDLED_LIBRARIES)
  install(FILES "${PLUGIN_BUNDLED_LIBRARIES}"
    DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
    COMPONENT Runtime)
endif()

# Put the engine library and the FFmpeg libraries it loads next to the
# executable, where the Dart binding and Windows look for them by name.
if(DEFINED ENV{CARGO_TARGET_DIR})
  file(TO_CMAKE_PATH "$ENV{CARGO_TARGET_DIR}" PRISMATIC_TARGET_DIR)
else()
  set(PRISMATIC_TARGET_DIR
    "${CMAKE_CURRENT_SOURCE_DIR}/../../Prismatic-Engine/target")
endif()
if(DEFINED ENV{PRISMATIC_FFMPEG_PREFIX})
  file(TO_CMAKE_PATH "$ENV{PRISMATIC_FFMPEG_PREFIX}/bin" PRISMATIC_FFMPEG_BIN_DIR)
else()
  set(PRISMATIC_FFMPEG_BIN_DIR
    "${CMAKE_CURRENT_SOURCE_DIR}/../../ffmpeg-prismatic/x64/bin")
endif()
set(PRISMATIC_FFI_LIB
  "${PRISMATIC_TARGET_DIR}/$<IF:$<CONFIG:Debug>,debug,release>/prismatic_ffi.dll")
install(CODE "
  if(EXISTS \"${PRISMATIC_FFI_LIB}\")
    file(INSTALL \"${PRISMATIC_FFI_LIB}\" DESTINATION \"${INSTALL_BUNDLE_LIB_DIR}\")
    foreach(ffmpeg_library avutil swresample swscale avcodec avformat avfilter)
      file(GLOB ffmpeg_dll
        \"${PRISMATIC_FFMPEG_BIN_DIR}/\${ffmpeg_library}_prismatic-*.dll\")
      if(NOT ffmpeg_dll)
        message(WARNING
          \"\${ffmpeg_library}_prismatic not found in ${PRISMATIC_FFMPEG_BIN_DIR}, the Prismatic Engine backend will report unavailable at runtime\")
      endif()
      file(INSTALL \${ffmpeg_dll} DESTINATION \"${INSTALL_BUNDLE_LIB_DIR}\")
    endforeach()
  else()
    message(WARNING
      \"prismatic_ffi.dll not found at ${PRISMATIC_FFI_LIB}, the Prismatic Engine backend will report unavailable at runtime\")
  endif()
  " COMPONENT Runtime)

# Copy the native assets provided by the build.dart from all packages.
set(NATIVE_ASSETS_DIR "${PROJECT_BUILD_DIR}native_assets/windows/")
install(DIRECTORY "${NATIVE_ASSETS_DIR}"
   DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
   COMPONENT Runtime)

# Fully re-copy the assets directory on each build to avoid having stale files
# from a previous install.
set(FLUTTER_ASSET_DIR_NAME "flutter_assets")
install(CODE "
  file(REMOVE_RECURSE \"${INSTALL_BUNDLE_DATA_DIR}/${FLUTTER_ASSET_DIR_NAME}\")
  " COMPONENT Runtime)
install(DIRECTORY "${PROJECT_BUILD_DIR}/${FLUTTER_ASSET_DIR_NAME}"
  DESTINATION "${INSTALL_BUNDLE_DATA_DIR}" COMPONENT Runtime)

# Install the AOT library on non-Debug builds only.
install(FILES "${AOT_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
  CONFIGURATIONS Profile;Release
  COMPONENT Runtime)
