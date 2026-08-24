import std/os
import netpbm/[pm, ppm]

let outputPath =
  if paramCount() > 0: paramStr(paramCount())
  else: "example.ppm"

const
  width = 3
  height = 2
  maxval = 255'u32

let output = pm_openw(outputPath.cstring)
ppm_writeppminit(output, width, height, maxval, 0)
let row = ppm_allocrow(width)

for y in 0 ..< height:
  for x in 0 ..< width:
    cast[ptr UncheckedArray[pixel]](row)[x] = pixel(
      r: pixval(x * 100),
      g: pixval(y * 180),
      b: pixval((x + y) * 50)
    )
  ppm_writeppmrow(output, row, width, maxval, 0)

pm_freerow(row)
pm_closew(output)
echo "wrote ", outputPath
