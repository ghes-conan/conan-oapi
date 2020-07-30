from conans import ConanFile, CMake
import os
import shutil


class OAPIConan(ConanFile):
    name = "oapi"
    version = "4.1.0"
    url = "N/A"
    description = "OMnet API"
    settings = "os", "compiler", "build_type", "arch"
    default_options = {}
    requires = ()
    generators = ("cmake", "cmake_paths")
    exports = []
    exports_sources = (
            "CMakeLists.txt",
            "include/*",
            "lib/*",
            "src/*",
            "oapiConfig.cmake",
            "oapiFindPackages.cmake",
            "oapiSharedTargets-build.cmake",
            "oapiSharedTargets.cmake")
    _build_folder = "build/"

    def install(self):
        raise RuntimeError("")

    def requirements(self):
        self.requires.add("OpenSSL/1.1.1@vatic/stable")
        self.requires.add("zlib/1.2.11@conan/stable")

    def configure_cmake(self):
        cmake = CMake(self)
        cmake.definitions["CMAKE_POSITION_INDEPENDENT_CODE"] = True
        cmake.configure(build_folder=self._build_folder)
        return cmake

    def build(self):
        src = os.getcwd()
        dst = os.path.join(src, self._build_folder)
        os.makedirs(dst)
        shutil.move(os.path.join(src, "conanbuildinfo.cmake"), os.path.join(dst, "conanbuildinfo.cmake"))
        shutil.move(os.path.join(src, "conan_paths.cmake"), os.path.join(dst, "conan_paths.cmake"))
        cmake = self.configure_cmake()
        cmake.build()

    def package(self):
        cmake = self.configure_cmake()
        cmake.install()

    def package_info(self):
        self.cpp_info.libs.append("oapi")
        self.cpp_info.libs.append("openssl_compat")
