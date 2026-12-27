cmake_minimum_required(VERSION 3.16)
project(sparse LANGUAGES CXX)
add_library(sparse INTERFACE)
target_include_directories(sparse INTERFACE ${CMAKE_CURRENT_SOURCE_DIR}/include)
