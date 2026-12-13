; 99642  LightChainVisualInterface::Clear()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  str      xzr, [x0, #0x20]
L0002  ret

; 99643  LightChainVisualInterface::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
