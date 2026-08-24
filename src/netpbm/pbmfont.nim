import pm_config
import pbm

when defined(windows):
  type PM_WCHAR* = uint16
else:
  type PM_WCHAR* = cint

type
  pbmFontLoad* {.size: sizeof(cint).} = enum
    FIXED_DATA = 0, LOAD_PBMSHEET = 1, LOAD_BDFFILE = 2,
    CONVERTED_TYPE1_FONT = 9

  pbmFontEncoding* {.size: sizeof(cint).} = enum
    ENCODING_UNKNOWN = 0, ISO646_1991_IRV = 1,
    ISO_8859_1 = 1000, ISO_8859_2, ISO_8859_3, ISO_8859_4,
    ISO_8859_5, ISO_8859_6, ISO_8859_7, ISO_8859_8,
    ISO_8859_9, ISO_8859_10, ISO_8859_11, ISO_8859_12,
    ISO_8859_13, ISO_8859_14, ISO_8859_15, ISO_8859_16,
    ISO_10646 = 2000

  glyph* {.bycopy.} = object
    width*: cuint
    height*: cuint
    x*: cint
    y*: cint
    xadd*: cuint
    bmap*: cstring

  font* {.bycopy.} = object
    maxwidth*: cuint
    maxheight*: cuint
    x*: cint
    y*: cint
    glyph*: array[256, ptr glyph]
    oldfont*: ptr ptr bit
    fcols*: cint
    frows*: cint

  pm_selector* {.bycopy.} = object
    min*: cuint
    max*: cuint
    maxmax*: cuint
    count*: cuint
    record*: ptr uint8
    localRecord*: ptr uint8

  font2* {.bycopy.} = object
    size*: cuint
    len*: cuint
    maxwidth*: cint
    maxheight*: cint
    x*: cint
    y*: cint
    glyph*: ptr ptr glyph
    maxglyph*: PM_WCHAR
    selectorP*: ptr pm_selector
    maxmaxglyph*: PM_WCHAR
    oldfont*: ptr ptr bit
    fcols*: cuint
    frows*: cuint
    bit_format*: cuint
    total_chars*: cuint
    chars*: cuint
    load_fn*: pbmFontLoad
    default_char*: PM_WCHAR
    default_char_defined*: cuint
    name*: cstring
    charset*: pbmFontEncoding
    charset_string*: cstring


proc pbm_defaultfont*(which: cstring): ptr font {.cdecl, importc: "pbm_defaultfont",
    dynlib: netpbm.}
proc pbm_defaultfont2*(which: cstring): ptr font2 {.cdecl,
    importc: "pbm_defaultfont2", dynlib: netpbm.}
proc pbm_dissectfont*(font: ptr ptr bit; frows: cuint; fcols: cuint): ptr font {.cdecl,
    importc: "pbm_dissectfont", dynlib: netpbm.}
proc pbm_loadfont*(filename: cstring): ptr font {.cdecl, importc: "pbm_loadfont",
    dynlib: netpbm.}
proc pbm_loadfont2*(filename: cstring; maxmaxglyph: PM_WCHAR): ptr font2 {.cdecl,
    importc: "pbm_loadfont2", dynlib: netpbm.}
proc pbm_loadfont2select*(filename: cstring; maxmaxglyph: PM_WCHAR;
                         selectorP: ptr pm_selector): ptr font2 {.cdecl,
    importc: "pbm_loadfont2select", dynlib: netpbm.}
proc pbm_loadpbmfont*(filename: cstring): ptr font {.cdecl,
    importc: "pbm_loadpbmfont", dynlib: netpbm.}
proc pbm_loadpbmfont2*(filename: cstring): ptr font2 {.cdecl,
    importc: "pbm_loadpbmfont2", dynlib: netpbm.}
proc pbm_loadbdffont*(filename: cstring): ptr font {.cdecl,
    importc: "pbm_loadbdffont", dynlib: netpbm.}
proc pbm_loadbdffont2*(filename: cstring; maxmaxglyph: PM_WCHAR): ptr font2 {.
    cdecl, importc: "pbm_loadbdffont2", dynlib: netpbm.}
proc pbm_loadbdffont2select*(filename: cstring; maxmaxglyph: PM_WCHAR;
                            selectorP: ptr pm_selector): ptr font2 {.cdecl,
    importc: "pbm_loadbdffont2select", dynlib: netpbm.}
proc pbm_createbdffont2_base*(font2P: ptr ptr font2; maxmaxglyph: PM_WCHAR) {.
    cdecl, importc: "pbm_createbdffont2_base", dynlib: netpbm.}
proc pbm_destroybdffont*(fontP: ptr font) {.cdecl,
    importc: "pbm_destroybdffont", dynlib: netpbm.}
proc pbm_destroybdffont2_base*(font2P: ptr font2) {.cdecl,
    importc: "pbm_destroybdffont2_base", dynlib: netpbm.}
proc pbm_destroybdffont2*(font2P: ptr font2) {.cdecl,
    importc: "pbm_destroybdffont2", dynlib: netpbm.}
proc pbm_expandbdffont*(fontP: ptr font): ptr font2 {.cdecl,
    importc: "pbm_expandbdffont", dynlib: netpbm.}

proc pm_selector_create*(max: cuint; selectorPP: ptr ptr pm_selector) {.cdecl,
    importc: "pm_selector_create", dynlib: netpbm.}
proc pm_selector_create_fixed*(record: ptr uint8; min, max, count: cuint;
                               selectorPP: ptr ptr pm_selector) {.cdecl,
    importc: "pm_selector_create_fixed", dynlib: netpbm.}
proc pm_selector_destroy*(selectorP: ptr pm_selector) {.cdecl,
    importc: "pm_selector_destroy", dynlib: netpbm.}
proc pm_selector_copy*(max: cuint; srcSelectorP: ptr pm_selector;
                      destSelectorPP: ptr ptr pm_selector) {.cdecl,
    importc: "pm_selector_copy", dynlib: netpbm.}
proc pm_selector_mark*(selectorP: ptr pm_selector; index: cuint) {.cdecl,
    importc: "pm_selector_mark", dynlib: netpbm.}
proc pm_selector_is_marked*(selectorP: ptr pm_selector; index: cuint): cint {.
    cdecl, importc: "pm_selector_is_marked", dynlib: netpbm.}
proc pm_selector_marked_ct*(selectorP: ptr pm_selector): cuint {.cdecl,
    importc: "pm_selector_marked_ct", dynlib: netpbm.}
var pbm_defaultFixedfont* {.importc: "pbm_defaultFixedfont", dynlib: netpbm.}: font

var pbm_defaultBdffont* {.importc: "pbm_defaultBdffont", dynlib: netpbm.}: font

var pbm_defaultFixedfont2* {.importc: "pbm_defaultFixedfont2",
    dynlib: netpbm.}: font2

var pbm_defaultBdffont2* {.importc: "pbm_defaultBdffont2",
    dynlib: netpbm.}: font2
