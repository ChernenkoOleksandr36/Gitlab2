cmake_minimum_required(VERSION 3.10)
project(Calculator VERSION 1.0.0 LANGUAGES CXX)

# Set C++ standard
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Compiler flags
set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra")

# Include directories
include_directories(include)

# Create library
add_library(calculator STATIC src/calculator.cpp)

# Create executable
add_executable(calculator_app src/main.cpp)

# Link library to executable
target_link_libraries(calculator_app calculator)
