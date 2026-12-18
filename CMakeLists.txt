cmake_minimum_required(VERSION 3.16)
project(renderer CXX C)
set(CMAKE_CXX_STANDARD 17)

include(FetchContent)
FetchContent_Declare(minifb
  GIT_REPOSITORY https://github.com/emoon/minifb.git
  GIT_TAG master)
set(MINIFB_BUILD_EXAMPLES OFF CACHE BOOL "" FORCE)

FetchContent_MakeAvailable(minifb)

add_executable(mesh-renderer main.cpp)
target_link_libraries(mesh-renderer minifb)