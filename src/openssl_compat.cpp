#include <openssl/ssl.h>

extern "C" {

#ifdef SSL_library_init
#undef SSL_library_init

void SSL_library_init() { OPENSSL_init_ssl(0, NULL); }

#endif

#ifdef SSL_load_error_strings
#undef SSL_load_error_strings

void SSL_load_error_strings() {
  OPENSSL_init_ssl(
      OPENSSL_INIT_LOAD_SSL_STRINGS | OPENSSL_INIT_LOAD_CRYPTO_STRINGS, NULL);
}

#endif
}
