# ****************************************************************************
#  Project:  LibCMaker
#  Purpose:  A CMake build scripts for build libraries with CMake
#  Author:   NikitaFeodonit, nfeodonit@yandex.com
# ****************************************************************************
#    Copyright (c) 2017-2026 NikitaFeodonit
#
#    This file is part of the LibCMaker project.
#
#    This program is free software: you can redistribute it and/or modify
#    it under the terms of the GNU General Public License as published
#    by the Free Software Foundation, either version 3 of the License,
#    or (at your option) any later version.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU General Public License for more details.
#
#    You should have received a copy of the GNU General Public License
#    along with this program. If not, see <http://www.gnu.org/licenses/>.
# ****************************************************************************


#-----------------------------------------------------------------------
# Library version
#

set(ghc_filesystem_VERSION "1.5.16.20261211" CACHE STRING "ghc_filesystem_VERSION")
set(ghc_filesystem_sha256
  "20d8426ee674ba6d36a12c52c5aaef541e8f4717cf1f81e7eadd17a0b892242b"
  CACHE STRING "ghc_filesystem_sha256"
)


#-----------------------------------------------------------------------
# ghc_filesystem options
#-----------------------------------------------------------------------

option(GHC_FILESYSTEM_BUILD_EXAMPLES "Build examples" OFF)
option(GHC_FILESYSTEM_BUILD_TESTING "Enable tests" OFF)
option(GHC_FILESYSTEM_WITH_INSTALL "With install target" ON)
option(GHC_FILESYSTEM_BUILD_STD_TESTING "Enable STD tests" ${GHC_FILESYSTEM_BUILD_TESTING})


#-----------------------------------------------------------------------
# Unpack, configure and build the required libraries
#-----------------------------------------------------------------------

# Set CMAKE_CXX_STANDARD and CMAKE_CXX_STANDARD_REQUIRED.

set(_CMAKE_CXX_STANDARD 23)
set(_CMAKE_CXX_STANDARD_REQUIRED ON)

if(DEFINED CACHE{CMAKE_CXX_STANDARD})
  set(_STORE_CACHE__CMAKE_CXX_STANDARD ${CMAKE_CXX_STANDARD})
  set(CMAKE_CXX_STANDARD ${_CMAKE_CXX_STANDARD} CACHE BOOL "CMAKE_CXX_STANDARD" FORCE)
endif()
if(DEFINED CMAKE_CXX_STANDARD AND NOT DEFINED CACHE{CMAKE_CXX_STANDARD})
  set(_STORE__CMAKE_CXX_STANDARD ${CMAKE_CXX_STANDARD})
endif()

if(DEFINED CACHE{CMAKE_CXX_STANDARD_REQUIRED})
  set(_STORE_CACHE__CMAKE_CXX_STANDARD_REQUIRED ${CMAKE_CXX_STANDARD_REQUIRED})
  set(CMAKE_CXX_STANDARD_REQUIRED ${_CMAKE_CXX_STANDARD_REQUIRED} CACHE BOOL "CMAKE_CXX_STANDARD_REQUIRED" FORCE)
endif()
if(DEFINED CMAKE_CXX_STANDARD_REQUIRED AND NOT DEFINED CACHE{CMAKE_CXX_STANDARD_REQUIRED})
  set(_STORE__CMAKE_CXX_STANDARD_REQUIRED ${CMAKE_CXX_STANDARD_REQUIRED})
endif()

set(CMAKE_CXX_STANDARD ${_CMAKE_CXX_STANDARD})
set(CMAKE_CXX_STANDARD_REQUIRED ${_CMAKE_CXX_STANDARD_REQUIRED})


# find_package(Git 2.17.1 REQUIRED)

# set(ghc_filesystem_SRC_NAME "ghc_filesystem-${ghc_filesystem_VERSION}")
# set(ghc_filesystem_ARCHIVE_DIR "${CMAKE_CURRENT_LIST_DIR}/source")
# set(ghc_filesystem_PATCH_DIR "${ghc_filesystem_ARCHIVE_DIR}/patch/${ghc_filesystem_SRC_NAME}")


include(FetchContent)

FetchContent_Declare(
  ghc_filesystem
  URL "${CMAKE_CURRENT_LIST_DIR}/source/ghc_filesystem-${ghc_filesystem_VERSION}.tar.xz"
  URL_HASH "SHA256=${ghc_filesystem_sha256}"
  SYSTEM
  OVERRIDE_FIND_PACKAGE
  # PATCH_COMMAND
  #   ${GIT_EXECUTABLE} apply
  #     "${ghc_filesystem_PATCH_DIR}/Add__ghc_fs_std_impl.cpp.patch"
)

FetchContent_MakeAvailable(ghc_filesystem)


# Restore CMAKE_CXX_STANDARD and CMAKE_CXX_STANDARD_REQUIRED.
if(DEFINED _STORE_CACHE__CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD ${_STORE_CACHE__CMAKE_CXX_STANDARD} CACHE BOOL "CMAKE_CXX_STANDARD" FORCE)
endif()
if(DEFINED _STORE__CMAKE_CXX_STANDARD)
  set(CMAKE_CXX_STANDARD ${_STORE__CMAKE_CXX_STANDARD})
else()
  unset(CMAKE_CXX_STANDARD)
endif()

if(DEFINED _STORE_CACHE__CMAKE_CXX_STANDARD_REQUIRED)
  set(CMAKE_CXX_STANDARD_REQUIRED ${_STORE_CACHE__CMAKE_CXX_STANDARD_REQUIRED} CACHE BOOL "CMAKE_CXX_STANDARD_REQUIRED" FORCE)
endif()
if(DEFINED _STORE__CMAKE_CXX_STANDARD_REQUIRED)
  set(CMAKE_CXX_STANDARD_REQUIRED ${_STORE__CMAKE_CXX_STANDARD_REQUIRED})
else()
  unset(CMAKE_CXX_STANDARD_REQUIRED)
endif()
