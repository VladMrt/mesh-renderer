# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/vlad/mesh-renderer/build/_deps/minifb-src")
  file(MAKE_DIRECTORY "/home/vlad/mesh-renderer/build/_deps/minifb-src")
endif()
file(MAKE_DIRECTORY
  "/home/vlad/mesh-renderer/build/_deps/minifb-build"
  "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix"
  "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix/tmp"
  "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix/src/minifb-populate-stamp"
  "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix/src"
  "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix/src/minifb-populate-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix/src/minifb-populate-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/vlad/mesh-renderer/build/_deps/minifb-subbuild/minifb-populate-prefix/src/minifb-populate-stamp${cfgdir}") # cfgdir has leading slash
endif()
