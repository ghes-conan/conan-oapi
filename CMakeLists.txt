cmake_minimum_required(VERSION 3.14)

project (OAPI VERSION 4.1.0 DESCRIPTION "OMnet API (OAP)")

# global parameters
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY true)

# since we use intrinsics, this is required for clang build
set(CMAKE_CXX_FLAGS "-m64 -march=haswell -mtune=skylake")

if(${CMAKE_BUILD_TYPE} STREQUAL "Release")
  set(CMAKE_CXX_FLAGS_RELEASE "-O3 -DNDEBUG")
endif()

option(ENABLE_THREAD_SANITIZER "Enable thread-sanitizer support" OFF)
option(ENABLE_ASAN "Enable AddressSanitizer" OFF)

if(ENABLE_THREAD_SANITIZER)
  set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fsanitize=thread -fPIE -g")
  set(CMAKE_EXE_LINKER_FLAGS="${CMAKE_EXE_LINKER_FLAGS} -fsanitize=thread -pie")
endif()

if(ENABLE_ASAN)
  set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -fsanitize=address -g")
  set(CMAKE_EXE_LINKER_FLAGS="${CMAKE_EXE_LINKER_FLAGS} -fsanitize=address")
  message(STATUS "Compiling with AddressSanitizer enabled")
endif()


# Require out-of-source builds
file(TO_CMAKE_PATH "${PROJECT_BINARY_DIR}/CMakeLists.txt" LOC_PATH)
if(EXISTS "${LOC_PATH}")
    message(FATAL_ERROR "You cannot build in a source directory \
           (or any directory with a CMakeLists.txt file). \
           Please make a build subdirectory. \
           Feel free to remove CMakeCache.txt and CMakeFiles.")
endif()

include(${CMAKE_BINARY_DIR}/conanbuildinfo.cmake)
conan_basic_setup(TARGETS)

# Find packages that we need to build our apps
include(${PROJECT_SOURCE_DIR}/oapiFindPackages.cmake)

add_subdirectory(src)

# cmake > 3.14 one doesn't need to provide LIBRARY/ARCHIVE..
include(GNUInstallDirs)
install(TARGETS openssl_compat
        EXPORT oapiTargets)
install(EXPORT oapiTargets
				NAMESPACE oapi::
				DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/oapi)

install(DIRECTORY
		include/oapi
	DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

include(CMakePackageConfigHelpers)
write_basic_package_version_file(
  oapiConfigVersion.cmake
  COMPATIBILITY SameMajorVersion
)

add_custom_target(symlink1
  ${CMAKE_COMMAND} -E create_symlink ${PROJECT_SOURCE_DIR}/lib/liboapi.so ${CMAKE_INSTALL_LIBDIR}/liboapi.so)

add_custom_target(symlink2
  ${CMAKE_COMMAND} -E create_symlink ${PROJECT_SOURCE_DIR}/lib/liboapi.so.4 ${CMAKE_INSTALL_LIBDIR}/liboapi.so.4)

install(FILES
  "${PROJECT_SOURCE_DIR}/lib/liboapi.so.4.1.0"
  DESTINATION ${CMAKE_INSTALL_LIBDIR}
)

install(FILES
  "${PROJECT_SOURCE_DIR}/oapiFindPackages.cmake"
  "${PROJECT_SOURCE_DIR}/oapiConfig.cmake"
  "${CMAKE_CURRENT_BINARY_DIR}/oapiConfigVersion.cmake"
	"${PROJECT_SOURCE_DIR}/oapiSharedTargets.cmake"
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/oapi
)
