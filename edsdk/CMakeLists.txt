cmake_minimum_required(VERSION 3.16)
project(papyrus_edsdk_bridge LANGUAGES CXX)

add_executable(papyrus_edsdk_bridge bridge.cpp)
target_compile_features(papyrus_edsdk_bridge PRIVATE cxx_std_17)
if(WIN32)
  target_include_directories(papyrus_edsdk_bridge PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/windows-x64/include")
  target_link_libraries(papyrus_edsdk_bridge PRIVATE
    "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/windows-x64/lib/EDSDK.lib"
    ws2_32
    ole32
  )
  add_custom_command(TARGET papyrus_edsdk_bridge POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/windows-x64/bin/EDSDK.dll"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/EDSDK.dll"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/windows-x64/bin/EdsImage.dll"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/EdsImage.dll"
  )
elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux")
  target_compile_definitions(papyrus_edsdk_bridge PRIVATE TARGET_OS_LINUX=1)
  if(CMAKE_SYSTEM_PROCESSOR MATCHES "^(aarch64|arm64)$")
    set(CANON_EDSDK_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/linux-arm64")
  else()
    set(CANON_EDSDK_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../edsdk/linux-x86_64")
  endif()
  target_include_directories(papyrus_edsdk_bridge PRIVATE "${CANON_EDSDK_DIR}/include")
  target_link_libraries(papyrus_edsdk_bridge PRIVATE
    "${CANON_EDSDK_DIR}/lib/libEDSDK.so"
  )
  set_target_properties(papyrus_edsdk_bridge PROPERTIES
    BUILD_RPATH "$ORIGIN"
  )
  add_custom_command(TARGET papyrus_edsdk_bridge POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CANON_EDSDK_DIR}/lib/libEDSDK.so"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/libEDSDK.so"
  )
else()
  message(FATAL_ERROR "Canon EDSDK bridge supports Windows and Linux x64 only.")
endif()
