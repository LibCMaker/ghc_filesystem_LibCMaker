/*****************************************************************************
 * Project:  LibCMaker
 * Purpose:  A CMake build scripts for build libraries with CMake
 * Author:   NikitaFeodonit, nfeodonit@yandex.com
 *****************************************************************************
 *   Copyright (c) 2017-2026 NikitaFeodonit
 *
 *    This file is part of the LibCMaker project.
 *
 *    This program is free software: you can redistribute it and/or modify
 *    it under the terms of the GNU General Public License as published
 *    by the Free Software Foundation, either version 3 of the License,
 *    or (at your option) any later version.
 *
 *    This program is distributed in the hope that it will be useful,
 *    but WITHOUT ANY WARRANTY; without even the implied warranty of
 *    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *    See the GNU General Public License for more details.
 *
 *    You should have received a copy of the GNU General Public License
 *    along with this program. If not, see <http://www.gnu.org/licenses/>.
 ****************************************************************************/

// The code is based on the code from
// <ghc_filesystem sources>/examples/du.cpp

#include <ghc/filesystem.hpp>

#include "gtest/gtest.h"

namespace fs
{

using namespace ghc::filesystem;
using ifstream = ghc::filesystem::ifstream;
using ofstream = ghc::filesystem::ofstream;
using fstream = ghc::filesystem::fstream;

}  // namespace fs

TEST (Examle, test)
{
  char *argv_[] = {const_cast<char *> ("my_tests"), nullptr};
  char **argv = argv_;
  int argc = 1;

#ifdef GHC_FILESYSTEM_VERSION
  fs::u8arguments u8guard (argc, argv);
  if (! u8guard.valid())
  {
    EXPECT_TRUE (false)
        << "Invalid character encoding, UTF-8 based encoding needed.";
  }
#endif
  fs::path dir {"."};

  uint64_t totalSize = 0;
  int totalDirs = 0;
  int totalFiles = 0;
  int maxDepth = 0;

  try
  {
    auto rdi = fs::recursive_directory_iterator (dir);
    for (auto de : rdi)
    {
      if (rdi.depth() > maxDepth)
      {
        maxDepth = rdi.depth();
      }
      if (de.is_regular_file())
      {
        totalSize += de.file_size();
        ++totalFiles;
      }
      else if (de.is_directory())
      {
        ++totalDirs;
      }
    }
  }
  catch (fs::filesystem_error fe)
  {
    EXPECT_TRUE (false) << "Error: " << fe.what();
  }

  EXPECT_LE (1, totalSize);
  EXPECT_LE (1, totalFiles);
  EXPECT_LE (1, totalDirs);
  EXPECT_LE (1, maxDepth);
}
