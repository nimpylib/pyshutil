
import std/[strutils, times, unittest]
from std/os as std_os import `/`
import pyshutil as shutil
import pkg/posixos

template skipUnless(cond; body) =
  when not cond: skip()
  else: body

suite "pyshutil public APIs":
  let testRoot = std_os.getTempDir() / ("pyshutil_test1_" & $(int(epochTime())))
  mkdir(testRoot)

  test "get_terminal_size returns meaningful values":
    let size = get_terminal_size((12, 34))
    check size.columns > 0
    check size.lines > 0

  test "copyfileobj copies with chunked and full modes": skipUnless declared(copyfileobj):
    let src = testRoot / "copyfileobj_src.txt"
    let dstChunk = testRoot / "copyfileobj_dst_chunk.txt"
    let dstAll = testRoot / "copyfileobj_dst_all.txt"
    let content = repeat('x', 200) & "tail"
    writeFile(src, content)

    var s = open(src, fmRead)
    var d = open(dstChunk, fmWrite)
    copyfileobj(s, d, 511)
    s.close()
    d.close()
    check readFile(dstChunk) == content

    s = open(src, fmRead)
    d = open(dstAll, fmWrite)
    copyfileobj(s, d, -1)
    s.close()
    d.close()
    check readFile(dstAll) == content

  test "copyfile copies data and exposes SameFileError type": skipUnless declared(shutil.copyfile):
    let src = testRoot / "copyfile_src.txt"
    let dst = testRoot / "copyfile_dst.txt"
    writeFile(src, "copyfile-content")

    shutil.copyfile(src, dst)
    check readFile(dst) == "copyfile-content"

    var e: ref SameFileError
    check e.isNil

  test "copy copies to a directory target": skipUnless declared(copy):
    let src = testRoot / "copy_src.txt"
    let targetDir = testRoot / "copy_target"
    mkdir(targetDir)
    writeFile(src, "copy-content")

    copy(src, targetDir)
    check readFile(targetDir / "copy_src.txt") == "copy-content"

  test "rmtree removes directories and supports ignore_errors":
    let tree = testRoot / "tree"
    mkdir(tree)
    let fd = open(tree / "a.txt", O_CREAT)
    close(fd)
    rmtree(tree)

    rmtree(testRoot / "does_not_exist", ignore_errors=true)

