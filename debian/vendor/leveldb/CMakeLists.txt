cmake_minimum_required(VERSION 3.16)
project(leveldb LANGUAGES CXX)
include(GNUInstallDirs)
find_library(LEVELDB_LIB NAMES leveldb
  PATHS
    "${CMAKE_INSTALL_FULL_LIBDIR}/leveldb-stdfs"
    /usr/lib/x86_64-linux-gnu/leveldb-stdfs
    /usr/lib/aarch64-linux-gnu/leveldb-stdfs
  NO_DEFAULT_PATH
  REQUIRED
)
add_library(leveldb INTERFACE)
target_include_directories(leveldb INTERFACE
  /usr/include
  /usr/share/leveldb-stdfs
  /usr/share/leveldb-stdfs/include
)
target_link_libraries(leveldb INTERFACE ${LEVELDB_LIB} zstd pthread)
