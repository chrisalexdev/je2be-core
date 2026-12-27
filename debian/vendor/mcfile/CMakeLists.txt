cmake_minimum_required(VERSION 3.16)
project(libminecraft-file LANGUAGES CXX)
add_library(mcfile INTERFACE)
target_include_directories(mcfile INTERFACE /usr/include)
