cmake_minimum_required(VERSION 3.20)
project(msan-instrument LANGUAGES CXX)

add_executable(umr umr.cpp)
