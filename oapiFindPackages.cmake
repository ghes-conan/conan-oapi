find_package(ZLIB REQUIRED COMPONENTS ZLIB)
find_package(OpenSSL REQUIRED)
find_package(Threads REQUIRED)
set_property(TARGET OpenSSL::Crypto APPEND PROPERTY INTERFACE_LINK_LIBRARIES dl Threads::Threads)
