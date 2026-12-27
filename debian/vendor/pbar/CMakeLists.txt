cmake_minimum_required(VERSION 3.16)
project(pbar LANGUAGES CXX)
add_library(pbar INTERFACE)
target_include_directories(pbar INTERFACE ${CMAKE_CURRENT_SOURCE_DIR})
