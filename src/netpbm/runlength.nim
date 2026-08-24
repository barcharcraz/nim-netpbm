import pm_config

type
  pm_RleMode* {.size: sizeof(cint).} = enum
    PM_RLE_PACKBITS, PM_RLE_GRAPHON, PM_RLE_PPA, PM_RLE_SGI8, PM_RLE_SGI16,
    PM_RLE_PALM16, PM_RLE_PALMPDB


proc pm_rlenc_maxbytes*(inSize: csize_t; mode: pm_RleMode): csize_t {.cdecl,
    importc: "pm_rlenc_maxbytes", dynlib: netpbm.}
proc pm_rlenc_allocoutbuf*(outbufP: ptr ptr uint8; inSize: csize_t; mode: pm_RleMode) {.
    cdecl, importc: "pm_rlenc_allocoutbuf", dynlib: netpbm.}
proc pm_rlenc_freebuf*(buf: pointer) {.cdecl, importc: "pm_rlenc_freebuf",
                                    dynlib: netpbm.}
proc pm_rlenc_compressbyte*(inbuf: ptr uint8; outbuf: ptr uint8; mode: pm_RleMode;
                           inSize: csize_t; outputSizeP: ptr csize_t) {.cdecl,
    importc: "pm_rlenc_compressbyte", dynlib: netpbm.}
proc pm_rlenc_compressword*(inbuf: ptr uint16; outbuf: ptr uint8; mode: pm_RleMode;
                           itemCnt: csize_t; outputSizeP: ptr csize_t) {.cdecl,
    importc: "pm_rlenc_compressword", dynlib: netpbm.}