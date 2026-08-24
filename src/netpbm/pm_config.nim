

when defined(windows):
  const netpbm* = "(cyg|lib)netpbm(|11).dll"
elif defined(macosx):
  const netpbm* = "libnetpbm(|.11).dylib"
else:
  const netpbm* = "libnetpbm.so(|.11)"

type pm_filepos* = clong
