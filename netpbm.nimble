# Package

version       = "0.2.0"
author        = "Charles Barto"
description   = "Wrapper for libnetpbm"
license       = "MIT"

# Dependencies

requires "nim >= 1.6.0"


srcDir = "src"

task test, "Run format and ABI tests":
  exec "nim c -r --path:src tests/test_netpbm.nim"
