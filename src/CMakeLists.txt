add_library(openssl_compat openssl_compat.cpp)
target_link_libraries(openssl_compat OpenSSL::SSL OpenSSL::Crypto z)

add_library(oapi INTERFACE)
target_include_directories(oapi INTERFACE
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
