; 97977  EventRegInfo::Init(_callback, _owner)
L0000  stp      x1, x2, [x0, #0x10]
L0001  strb     wzr, [x0, #0x20]
L0002  ret

; 97978  EventRegInfo::InitFromPool()
L0000  mov      w8, #1
L0001  stp      xzr, xzr, [x0, #0x10]
L0002  strb     w8, [x0, #0x20]
L0003  ret

; 97979  EventRegInfo::Destroy()
L0000  mov      w8, #1
L0001  stp      xzr, xzr, [x0, #0x10]
L0002  strb     w8, [x0, #0x20]
L0003  ret

; 97980  EventRegInfo::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
