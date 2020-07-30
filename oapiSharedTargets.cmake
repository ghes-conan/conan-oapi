# Compute the installation prefix relative to this file.
get_filename_component(_IMPORT_PREFIX "${CMAKE_CURRENT_LIST_FILE}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
if(_IMPORT_PREFIX STREQUAL "/")
  set(_IMPORT_PREFIX "")
endif()

# Create imported target oapi::oapi
add_library(oapi::oapi SHARED IMPORTED)
set_target_properties(oapi::oapi PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
  INTERFACE_LINK_LIBRARIES oapi::openssl_compat
)
set_property(TARGET oapi::oapi APPEND PROPERTY IMPORTED_CONFIGURATIONS RELEASE)
set_target_properties(oapi::oapi PROPERTIES 
  IMPORTED_LOCATION_RELEASE "${_IMPORT_PREFIX}/lib/liboapi.so.4.1.0"
  IMPORTED_SONAME_RELEASE "liboapi.so.4.1.0"
)
