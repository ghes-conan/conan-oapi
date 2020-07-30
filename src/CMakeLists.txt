add_library(openssl_compat openssl_compat.cpp)
target_link_libraries(openssl_compat OpenSSL::SSL OpenSSL::Crypto z)
