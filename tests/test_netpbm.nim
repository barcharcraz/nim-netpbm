import std/[os, unittest]
import netpbm/[pam, pamdraw, pammap, pbm, pbmfont, pgm, pm, pm_config,
               pm_system, ppm, ppmdfont, ppmdraw, shhopt]

{.compile: "abi_probe.c".}

proc cSizeofPam(): csize_t {.cdecl, importc: "nim_netpbm_sizeof_pam".}
proc cOffsetofPamSize(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pam_size".}
proc cOffsetofPamFile(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pam_file".}
proc cOffsetofPamTupleType(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pam_tuple_type".}
proc cOffsetofPamCommentP(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pam_comment_p".}
proc cOffsetofPamIsSeekable(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pam_is_seekable".}
proc cOffsetofPamRasterPos(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pam_raster_pos".}
proc cSizeofPixel(): csize_t {.cdecl, importc: "nim_netpbm_sizeof_pixel".}
proc cOffsetofPixelG(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pixel_g".}
proc cOffsetofPixelB(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_pixel_b".}
proc cSizeofFilepos(): csize_t {.cdecl,
    importc: "nim_netpbm_sizeof_filepos".}
proc cSizeofGlyph(): csize_t {.cdecl, importc: "nim_netpbm_sizeof_glyph".}
proc cSizeofFont(): csize_t {.cdecl, importc: "nim_netpbm_sizeof_font".}
proc cSizeofSelector(): csize_t {.cdecl,
    importc: "nim_netpbm_sizeof_selector".}
proc cSizeofFont2(): csize_t {.cdecl, importc: "nim_netpbm_sizeof_font2".}
proc cOffsetofFont2Glyph(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_font2_glyph".}
proc cOffsetofFont2Selector(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_font2_selector".}
proc cOffsetofFont2CharsetString(): csize_t {.cdecl,
    importc: "nim_netpbm_offsetof_font2_charset_string".}

template declareSizeProbe(nimName, cName: untyped) =
  proc nimName(): csize_t {.cdecl, importc: cName.}

declareSizeProbe(cSizeofPamtuples, "nim_netpbm_sizeof_pamtuples")
declareSizeProbe(cSizeofPamdPoint, "nim_netpbm_sizeof_pamd_point")
declareSizeProbe(cSizeofPamdPath, "nim_netpbm_sizeof_pamd_path")
declareSizeProbe(cSizeofTupleint, "nim_netpbm_sizeof_tupleint")
declareSizeProbe(cSizeofTupletable2, "nim_netpbm_sizeof_tupletable2")
declareSizeProbe(cSizeofBufferdesc, "nim_netpbm_sizeof_bufferdesc")
declareSizeProbe(cSizeofPpmdFontheader, "nim_netpbm_sizeof_ppmd_fontheader")
declareSizeProbe(cSizeofPpmdFont, "nim_netpbm_sizeof_ppmd_font")
declareSizeProbe(cSizeofPpmdPoint, "nim_netpbm_sizeof_ppmd_point")
declareSizeProbe(cSizeofPpmdPath, "nim_netpbm_sizeof_ppmd_path")
declareSizeProbe(cSizeofPpmdPathbuilder, "nim_netpbm_sizeof_ppmd_pathbuilder")
declareSizeProbe(cSizeofOptstruct, "nim_netpbm_sizeof_optstruct")
declareSizeProbe(cSizeofOptentry, "nim_netpbm_sizeof_optentry")
declareSizeProbe(cSizeofOptstruct2, "nim_netpbm_sizeof_optstruct2")
declareSizeProbe(cSizeofOptstruct3, "nim_netpbm_sizeof_optstruct3")
declareSizeProbe(cSizeofOptnamevalue, "nim_netpbm_sizeof_optnamevalue")

template items(pointerValue, itemType: untyped): untyped =
  cast[ptr UncheckedArray[itemType]](pointerValue)

proc fixturePath(name: string): string =
  getTempDir() / ("nim_netpbm_" & name)

proc setTupleType(descriptor: var pam.pam; value: string) =
  for index, character in value:
    descriptor.tuple_type[index] = character

proc pamValue(row, column, plane: int): sample =
  sample((row * 41 + column * 17 + plane * 7) mod 256)

suite "Netpbm Stable 11.02.28":
  test "Nim layouts match the installed C headers":
    check cSizeofPam() == sizeof(pam.pam).csize_t
    check cOffsetofPamSize() == offsetOf(pam.pam, size).csize_t
    check cOffsetofPamFile() == offsetOf(pam.pam, file).csize_t
    check cOffsetofPamTupleType() == offsetOf(pam.pam, tuple_type).csize_t
    check cOffsetofPamCommentP() == offsetOf(pam.pam, comment_p).csize_t
    check cOffsetofPamIsSeekable() == offsetOf(pam.pam, is_seekable).csize_t
    check cOffsetofPamRasterPos() == offsetOf(pam.pam, raster_pos).csize_t
    check cSizeofPixel() == sizeof(pixel).csize_t
    check cOffsetofPixelG() == offsetOf(pixel, g).csize_t
    check cOffsetofPixelB() == offsetOf(pixel, b).csize_t
    check cSizeofFilepos() == sizeof(pm_filepos).csize_t
    check cSizeofGlyph() == sizeof(glyph).csize_t
    check cSizeofFont() == sizeof(font).csize_t
    check cSizeofSelector() == sizeof(pm_selector).csize_t
    check cSizeofFont2() == sizeof(font2).csize_t
    check cOffsetofFont2Glyph() == offsetOf(font2, glyph).csize_t
    check cOffsetofFont2Selector() == offsetOf(font2, selectorP).csize_t
    check cOffsetofFont2CharsetString() ==
      offsetOf(font2, charset_string).csize_t
    check cSizeofPamtuples() == sizeof(pamtuples).csize_t
    check cSizeofPamdPoint() == sizeof(pamd_point).csize_t
    check cSizeofPamdPath() == sizeof(pamd_path).csize_t
    check cSizeofTupleint() == sizeof(tupleint).csize_t
    check cSizeofTupletable2() == sizeof(tupletable2).csize_t
    check cSizeofBufferdesc() == sizeof(bufferDesc).csize_t
    check cSizeofPpmdFontheader() == sizeof(ppmd_fontHeader).csize_t
    check cSizeofPpmdFont() == sizeof(ppmdfont.ppmd_font).csize_t
    check cSizeofPpmdPoint() == sizeof(ppmd_point).csize_t
    check cSizeofPpmdPath() == sizeof(ppmd_path).csize_t
    check cSizeofPpmdPathbuilder() == sizeof(ppmd_pathbuilder).csize_t
    check cSizeofOptstruct() == sizeof(optStruct).csize_t
    check cSizeofOptentry() == sizeof(optEntry).csize_t
    check cSizeofOptstruct2() == sizeof(optStruct2).csize_t
    check cSizeofOptstruct3() == sizeof(optStruct3).csize_t
    check cSizeofOptnamevalue() == sizeof(optNameValue).csize_t

  test "PBM row round trip":
    let path = fixturePath("roundtrip.pbm")
    defer:
      if fileExists(path): removeFile(path)
    let expected = [PBM_BLACK, PBM_WHITE, PBM_BLACK, PBM_BLACK]
    let output = pm_openw(path.cstring)
    pbm_writepbminit(output, expected.len.cint, 1, 0)
    let writeRow = pbm_allocrow(expected.len.cuint)
    for index, value in expected:
      items(writeRow, bit)[index] = value
    pbm_writepbmrow(output, writeRow, expected.len.cint, 0)
    pm_freerow(writeRow)
    pm_closew(output)

    let input = pm_openr(path.cstring)
    var columns, rows, format: cint
    pbm_readpbminit(input, addr columns, addr rows, addr format)
    check (columns, rows, format) == (4.cint, 1.cint, RPBM_FORMAT.cint)
    let readRow = pbm_allocrow(columns.cuint)
    pbm_readpbmrow(input, readRow, columns, format)
    for index, value in expected:
      check items(readRow, bit)[index] == value
    pm_freerow(readRow)
    pm_closer(input)

  test "PGM row round trip":
    let path = fixturePath("roundtrip.pgm")
    defer:
      if fileExists(path): removeFile(path)
    let expected = [0'u32, 63'u32, 127'u32, 255'u32]
    let output = pm_openw(path.cstring)
    pgm_writepgminit(output, expected.len.cint, 1, 255, 0)
    let writeRow = pgm_allocrow(expected.len.cuint)
    for index, value in expected:
      items(writeRow, gray)[index] = value
    pgm_writepgmrow(output, writeRow, expected.len.cint, 255, 0)
    pm_freerow(writeRow)
    pm_closew(output)

    let input = pm_openr(path.cstring)
    var columns, rows, format: cint
    var maxval: gray
    pgm_readpgminit(input, addr columns, addr rows, addr maxval, addr format)
    check (columns, rows) == (4.cint, 1.cint)
    check maxval == 255
    check format == RPGM_FORMAT
    let readRow = pgm_allocrow(columns.cuint)
    pgm_readpgmrow(input, readRow, columns, maxval, format)
    for index, value in expected:
      check items(readRow, gray)[index] == value
    pm_freerow(readRow)
    pm_closer(input)

  test "PPM row round trip":
    let path = fixturePath("roundtrip.ppm")
    defer:
      if fileExists(path): removeFile(path)
    let expected = [
      pixel(r: 255, g: 0, b: 17),
      pixel(r: 3, g: 127, b: 250),
      pixel(r: 42, g: 43, b: 44)
    ]
    let output = pm_openw(path.cstring)
    ppm_writeppminit(output, expected.len.cint, 1, 255, 0)
    let writeRow = ppm_allocrow(expected.len.cuint)
    for index, value in expected:
      items(writeRow, pixel)[index] = value
    ppm_writeppmrow(output, writeRow, expected.len.cint, 255, 0)
    pm_freerow(writeRow)
    pm_closew(output)

    let input = pm_openr(path.cstring)
    var columns, rows, format: cint
    var maxval: pixval
    ppm_readppminit(input, addr columns, addr rows, addr maxval, addr format)
    check (columns, rows) == (3.cint, 1.cint)
    check maxval == 255
    check format == RPPM_FORMAT
    let readRow = ppm_allocrow(columns.cuint)
    ppm_readppmrow(input, readRow, columns, maxval, format)
    for index, value in expected:
      check items(readRow, pixel)[index] == value
    pm_freerow(readRow)
    pm_closer(input)

  test "PAM descriptor and samples round trip":
    let path = fixturePath("roundtrip.pam")
    defer:
      if fileExists(path): removeFile(path)
    var outputDescriptor = pam.pam(
      size: sizeof(pam.pam).cuint,
      len: sizeof(pam.pam).cuint,
      file: pm_openw(path.cstring),
      format: PAM_FORMAT,
      width: 3,
      height: 2,
      depth: 3,
      maxval: 255
    )
    setTupleType(outputDescriptor, PAM_PPM_TUPLETYPE)
    pnm_writepaminit(addr outputDescriptor)
    let writeRow = pnm_allocpamrow(addr outputDescriptor)
    for row in 0 ..< outputDescriptor.height.int:
      for column in 0 ..< outputDescriptor.width.int:
        for plane in 0 ..< outputDescriptor.depth.int:
          items(items(writeRow, `tuple`)[column], sample)[plane] =
            pamValue(row, column, plane)
      pnm_writepamrow(addr outputDescriptor, writeRow)
    pm_freerow(writeRow)
    pm_closew(outputDescriptor.file)

    let input = pm_openr(path.cstring)
    var inputDescriptor: pam.pam
    pnm_readpaminit(input, addr inputDescriptor, sizeof(pam.pam).cint)
    check inputDescriptor.width == 3
    check inputDescriptor.height == 2
    check inputDescriptor.depth == 3
    check inputDescriptor.maxval == 255
    check inputDescriptor.format == PAM_FORMAT
    check inputDescriptor.is_seekable != 0
    let readRow = pnm_allocpamrow(addr inputDescriptor)
    for row in 0 ..< inputDescriptor.height.int:
      pnm_readpamrow(addr inputDescriptor, readRow)
      for column in 0 ..< inputDescriptor.width.int:
        for plane in 0 ..< inputDescriptor.depth.int:
          check items(items(readRow, `tuple`)[column], sample)[plane] ==
            pamValue(row, column, plane)
    pm_freerow(readRow)
    pm_closer(input)
