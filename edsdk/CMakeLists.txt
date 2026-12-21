cmake_minimum_required(VERSION 3.16)
project(papyrus_edsdk_bridge LANGUAGES CXX)

add_executable(papyrus_edsdk_bridge bridge.cpp)
target_compile_features(papyrus_edsdk_bridge PRIVATE cxx_std_17)
if(WIN32)
  target_include_directories(papyrus_edsdk_bridge PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/include")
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
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/bin/ControlServiceLayer.dll"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/ControlServiceLayer.dll"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/bin/NkdPTP.dll"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/NkdPTP.dll"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/bin/NkRoyalmile.dll"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/NkRoyalmile.dll"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/bin/dnssd.dll"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/dnssd.dll"
    COMMAND ${CMAKE_COMMAND} -E make_directory "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/Nikon"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/config/DC_PTP_Config.config"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/Nikon/DC_PTP_Config.config"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/config/MaidLayer.config"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/Nikon/MaidLayer.config"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different
      "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/config/RangeValue.config"
      "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/Nikon/RangeValue.config"
  )
  file(GLOB NIKON_TYPE_MODULES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/nikon/windows-x64/bin/type-modules/*.md3")
  foreach(NIKON_TYPE_MODULE IN LISTS NIKON_TYPE_MODULES)
    get_filename_component(NIKON_TYPE_MODULE_NAME "${NIKON_TYPE_MODULE}" NAME)
    add_custom_command(TARGET papyrus_edsdk_bridge POST_BUILD
      COMMAND ${CMAKE_COMMAND} -E copy_if_different
        "${NIKON_TYPE_MODULE}"
        "$<TARGET_FILE_DIR:papyrus_edsdk_bridge>/${NIKON_TYPE_MODULE_NAME}")
  endforeach()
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
