cmake_minimum_required(VERSION 3.16)
project(ak-lab2 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(calculator STATIC src/calc.cpp)
target_include_directories(calculator PUBLIC ${CMAKE_SOURCE_DIR}/include)

add_executable(calc_app src/main.cpp)
target_link_libraries(calc_app PRIVATE calculator)
