#include <stddef.h>
#include <stdbool.h>
#include <netpbm/pam.h>
#include <netpbm/pamdraw.h>
#include <netpbm/pammap.h>
#include <netpbm/pbmfont.h>
#include <netpbm/pm_system.h>
#include <netpbm/ppm.h>
#include <netpbm/ppmdfont.h>
#include <netpbm/ppmdraw.h>
#include <netpbm/shhopt.h>

size_t nim_netpbm_sizeof_pam(void) { return sizeof(struct pam); }
size_t nim_netpbm_offsetof_pam_size(void) { return offsetof(struct pam, size); }
size_t nim_netpbm_offsetof_pam_file(void) { return offsetof(struct pam, file); }
size_t nim_netpbm_offsetof_pam_tuple_type(void) {
    return offsetof(struct pam, tuple_type);
}
size_t nim_netpbm_offsetof_pam_comment_p(void) {
    return offsetof(struct pam, comment_p);
}
size_t nim_netpbm_offsetof_pam_is_seekable(void) {
    return offsetof(struct pam, is_seekable);
}
size_t nim_netpbm_offsetof_pam_raster_pos(void) {
    return offsetof(struct pam, raster_pos);
}
size_t nim_netpbm_sizeof_pixel(void) { return sizeof(pixel); }
size_t nim_netpbm_offsetof_pixel_g(void) { return offsetof(pixel, g); }
size_t nim_netpbm_offsetof_pixel_b(void) { return offsetof(pixel, b); }
size_t nim_netpbm_sizeof_filepos(void) { return sizeof(pm_filepos); }
size_t nim_netpbm_sizeof_glyph(void) { return sizeof(struct glyph); }
size_t nim_netpbm_sizeof_font(void) { return sizeof(struct font); }
size_t nim_netpbm_sizeof_selector(void) { return sizeof(struct pm_selector); }
size_t nim_netpbm_sizeof_font2(void) { return sizeof(struct font2); }
size_t nim_netpbm_offsetof_font2_glyph(void) {
    return offsetof(struct font2, glyph);
}
size_t nim_netpbm_offsetof_font2_selector(void) {
    return offsetof(struct font2, selectorP);
}
size_t nim_netpbm_offsetof_font2_charset_string(void) {
    return offsetof(struct font2, charset_string);
}

#define NIM_NETPBM_SIZE_PROBE(name, type) \
    size_t nim_netpbm_sizeof_##name(void) { return sizeof(type); }

NIM_NETPBM_SIZE_PROBE(pamtuples, struct pamtuples)
NIM_NETPBM_SIZE_PROBE(pamd_point, pamd_point)
NIM_NETPBM_SIZE_PROBE(pamd_path, pamd_path)
NIM_NETPBM_SIZE_PROBE(tupleint, struct tupleint)
NIM_NETPBM_SIZE_PROBE(tupletable2, tupletable2)
NIM_NETPBM_SIZE_PROBE(bufferdesc, struct bufferDesc)
NIM_NETPBM_SIZE_PROBE(ppmd_fontheader, struct ppmd_fontHeader)
NIM_NETPBM_SIZE_PROBE(ppmd_font, struct ppmd_font)
NIM_NETPBM_SIZE_PROBE(ppmd_point, ppmd_point)
NIM_NETPBM_SIZE_PROBE(ppmd_path, ppmd_path)
NIM_NETPBM_SIZE_PROBE(ppmd_pathbuilder, ppmd_pathbuilder)
NIM_NETPBM_SIZE_PROBE(optstruct, optStruct)
NIM_NETPBM_SIZE_PROBE(optentry, optEntry)
NIM_NETPBM_SIZE_PROBE(optstruct2, optStruct2)
NIM_NETPBM_SIZE_PROBE(optstruct3, optStruct3)
NIM_NETPBM_SIZE_PROBE(optnamevalue, struct optNameValue)
