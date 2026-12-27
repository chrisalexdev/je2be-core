cmake_minimum_required(VERSION 3.16)
project(leveldb LANGUAGES CXX)
find_library(LEVELDB_LIB NAMES leveldb REQUIRED)
add_library(leveldb INTERFACE)
target_include_directories(leveldb INTERFACE
  /usr/include
  /usr/share/leveldb-stdfs
  /usr/share/leveldb-stdfs/include
)
target_link_libraries(leveldb INTERFACE ${LEVELDB_LIB} zstd pthread)
