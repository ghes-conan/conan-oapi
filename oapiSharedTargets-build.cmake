# Create imported target oapi::oapi
add_library(oapi::oapi SHARED IMPORTED)
set_target_properties(oapi::oapi PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${PROJECT_SOURCE_DIR}/include"
  INTERFACE_LINK_LIBRARIES "oapi::openssl_compat"
  IMPORTED_LOCATION "${PROJECT_SOURCE_DIR}/lib/liboapi.so"
)
