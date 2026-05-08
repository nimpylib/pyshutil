# Package

version       = "0.1.0"
author        = "litlighilit"
description   = "like Lib/shutil of Python"
license       = "MIT"
srcDir        = "src"


# Dependencies

requires "nim > 2.0.8"


var pylibPre = "https://github.com/nimpylib"
let envVal = getEnv("NIMPYLIB_PKGS_BARE_PREFIX")
if envVal != "": pylibPre = ""
#if pylibPre == Def: pylibPre = ""
elif pylibPre[^1] != '/':
  pylibPre.add '/'
template pylib(x, ver) =
  requires if pylibPre == "": x & ver
           else: pylibPre & x

pylib "handy_sugars", " ^= 0.1.0"
pylib "pyerrors", " ^= 0.1.0"
pylib "pyio_abc", " ^= 0.1.0"
pylib "posixos", " ^= 0.1.0"
pylib "pystat", " ^= 0.1.0"
pylib "pysugar", " ^= 0.1.0"
pylib "auditfunc", " ^= 0.1.0"


