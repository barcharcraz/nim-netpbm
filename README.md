# nim-netpbm

Low-level Nim bindings for libnetpbm. The declarations are refreshed against
Netpbm Stable 11.02.28 and cover the PBM, PGM, PPM, PNM, and PAM libraries,
along with the drawing, color, font, option, and utility modules already
provided by this package.

## Requirements

- Nim 1.6 or newer
- libnetpbm and its public development headers

The runtime loader recognizes the unversioned and major-versioned Netpbm
library names used on Unix-like systems, macOS, Cygwin, and MinGW. The format
and ABI tests are run against the official Stable 11.02.28 source on Linux.

## Example

This writes a small binary PPM image and releases the row buffer owned by
libnetpbm:

```nim
import netpbm/[pm, ppm]

let output = pm_openw("image.ppm")
ppm_writeppminit(output, 2, 1, 255, 0)
let row = ppm_allocrow(2)
let pixels = cast[ptr UncheckedArray[pixel]](row)
pixels[0] = pixel(r: 255, g: 0, b: 0)
pixels[1] = pixel(r: 0, g: 0, b: 255)
ppm_writeppmrow(output, row, 2, 255, 0)
pm_freerow(row)
pm_closew(output)
```

The complete runnable version is in `examples/write_ppm.nim`.

## Tests

With libnetpbm and its headers installed:

```sh
nimble test
```

The test suite performs row-wise PBM, PGM, and PPM round trips, a PAM RGB
round trip, and C-backed `sizeof`/`offsetof` checks for the structures that
cross the ABI.

## License

The Nim bindings are MIT-licensed, as declared by the package manifest.
Netpbm itself is not bundled and must be installed separately. Netpbm does not
use one project-wide license: its
[official legal information](https://netpbm.sourceforge.net/#legal)
explains that individual source files carry GPL, BSD, MIT, and other
open-source terms. Review the notices in the Netpbm release you distribute.
