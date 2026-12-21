# Project-level configuration.
cmake_minimum_required(VERSION 3.14)
project(papyrusphotobox LANGUAGES CXX)

# The name of the executable created for the application. Change this to change
# the on-disk name of your application.
set(BINARY_NAME "papyrusphotobox")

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
add_definitions(-DUNICODE -D_UNICODE)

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

# Application build; see runner/CMakeLists.txt.
add_subdirectory("runner")

# Build the Canon EDSDK HTTP service as part of the Windows desktop bundle.
add_subdirectory("${CMAKE_CURRENT_SOURCE_DIR}/../edsdk"
  "${CMAKE_CURRENT_BINARY_DIR}/edsdk")
add_dependencies(${BINARY_NAME} papyrus_edsdk_bridge)


# Generated plugin build rules, which manage building the plugins and adding
# them to the application.
if(WIN32)
  # flutter_webrtc extracts libwebrtc into its plugin directory. Flutter's
  # Windows plugin symlink confuses CMake's archive extractor, so resolve the
  # real package path and prepare the archive before the plugin is added.
  set(FLUTTER_WEBRTC_LINK
    "${FLUTTER_MANAGED_DIR}/ephemeral/.plugin_symlinks/flutter_webrtc")
  if(EXISTS "${FLUTTER_WEBRTC_LINK}/third_party/CMakeLists.txt")
    get_filename_component(FLUTTER_WEBRTC_DIR "${FLUTTER_WEBRTC_LINK}" REALPATH)
    set(FLUTTER_WEBRTC_THIRD_PARTY "${FLUTTER_WEBRTC_DIR}/third_party")
    set(FLUTTER_WEBRTC_ARCHIVE
      "${FLUTTER_WEBRTC_THIRD_PARTY}/downloads/libwebrtc.zip")

    if(NOT EXISTS "${FLUTTER_WEBRTC_THIRD_PARTY}/libwebrtc")
      file(STRINGS
        "${FLUTTER_WEBRTC_THIRD_PARTY}/CMakeLists.txt"
        FLUTTER_WEBRTC_DOWNLOAD_URL_LINE
        REGEX "^set\\(DOWNLOAD_URL")
      string(REGEX REPLACE
        "^set\\(DOWNLOAD_URL \"([^\"]+)\"\\)$"
        "\\1"
        FLUTTER_WEBRTC_DOWNLOAD_URL
        "${FLUTTER_WEBRTC_DOWNLOAD_URL_LINE}")

      if("${FLUTTER_WEBRTC_DOWNLOAD_URL}"
         STREQUAL "${FLUTTER_WEBRTC_DOWNLOAD_URL_LINE}")
        message(FATAL_ERROR "Could not read the flutter_webrtc download URL")
      endif()

      file(MAKE_DIRECTORY "${FLUTTER_WEBRTC_THIRD_PARTY}/downloads")
      if(NOT EXISTS "${FLUTTER_WEBRTC_ARCHIVE}")
        file(DOWNLOAD
          "${FLUTTER_WEBRTC_DOWNLOAD_URL}"
          "${FLUTTER_WEBRTC_ARCHIVE}"
          STATUS FLUTTER_WEBRTC_DOWNLOAD_STATUS
          LOG FLUTTER_WEBRTC_DOWNLOAD_LOG)
        list(GET FLUTTER_WEBRTC_DOWNLOAD_STATUS 0 FLUTTER_WEBRTC_DOWNLOAD_CODE)
        if(NOT FLUTTER_WEBRTC_DOWNLOAD_CODE EQUAL 0)
          message(FATAL_ERROR
            "Could not download flutter_webrtc: ${FLUTTER_WEBRTC_DOWNLOAD_LOG}")
        endif()
      endif()

      file(ARCHIVE_EXTRACT
        INPUT "${FLUTTER_WEBRTC_ARCHIVE}"
        DESTINATION "${FLUTTER_WEBRTC_THIRD_PARTY}")
    endif()
  endif()
endif()

include(flutter/generated_plugins.cmake)

# Some Windows plugins still include <experimental/coroutine>, which MSVC
# 14.51 rejects unless its deprecation diagnostic is explicitly silenced.
foreach(plugin ${FLUTTER_PLUGIN_LIST})
  if(TARGET ${plugin}_plugin)
    target_compile_definitions(${plugin}_plugin PRIVATE
      _SILENCE_EXPERIMENTAL_COROUTINE_DEPRECATION_WARNINGS
    )
  endif()
endforeach()

# === Installation ===
# Support files are copied into place next to the executable, so that it can
# run in place. This is done instead of making a separate bundle (as on Linux)
# so that building and running from within Visual Studio will work.
set(BUILD_BUNDLE_DIR "$<TARGET_FILE_DIR:${BINARY_NAME}>")
# Make the "install" step default, as it's required to run.
set(CMAKE_VS_INCLUDE_INSTALL_TO_DEFAULT_BUILD 1)
# Some Visual Studio/CMake versions initialize this prefix to Program Files
# without marking it as the default. Flutter's install step must place the
# complete runnable bundle beside the executable instead.
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT OR
   CMAKE_INSTALL_PREFIX MATCHES "^[A-Za-z]:/Program Files/")
  set(CMAKE_INSTALL_PREFIX "${BUILD_BUNDLE_DIR}" CACHE PATH "..." FORCE)
endif()

set(INSTALL_BUNDLE_DATA_DIR "${CMAKE_INSTALL_PREFIX}/data")
set(INSTALL_BUNDLE_LIB_DIR "${CMAKE_INSTALL_PREFIX}")

install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION "${CMAKE_INSTALL_PREFIX}"
  COMPONENT Runtime)
install(TARGETS papyrus_edsdk_bridge
  RUNTIME DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)
install(FILES
  "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/windows-x64/bin/EDSDK.dll"
  "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/windows-x64/bin/EdsImage.dll"
  "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/nikon/windows-x64/bin/ControlServiceLayer.dll"
  "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/nikon/windows-x64/bin/NkdPTP.dll"
  "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/nikon/windows-x64/bin/NkRoyalmile.dll"
  "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/nikon/windows-x64/bin/dnssd.dll"
  DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)
install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/nikon/windows-x64/bin/type-modules/"
  DESTINATION "${INSTALL_BUNDLE_LIB_DIR}" COMPONENT Runtime)
install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/nikon/windows-x64/config/"
  DESTINATION "${INSTALL_BUNDLE_LIB_DIR}/Nikon" COMPONENT Runtime)

install(FILES "${FLUTTER_ICU_DATA_FILE}" DESTINATION "${INSTALL_BUNDLE_DATA_DIR}"
  COMPONENT Runtime)

install(FILES "${FLUTTER_LIBRARY}" DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)
install(FILES
  "${CMAKE_CURRENT_SOURCE_DIR}/runner/edsdk/bin/EDSDK.dll"
  "${CMAKE_CURRENT_SOURCE_DIR}/runner/edsdk/bin/EdsImage.dll"
  DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
  COMPONENT Runtime)

if(PLUGIN_BUNDLED_LIBRARIES)
  install(FILES "${PLUGIN_BUNDLED_LIBRARIES}"
    DESTINATION "${INSTALL_BUNDLE_LIB_DIR}"
    COMPONENT Runtime)
endif()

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
