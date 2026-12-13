; 102605  CSRelayPkgHead::create()
L0000  mov      w8, #0x42
L0001  strb     w8, [x0, #0x10]
L0002  ret

; 102606  CSRelayPkgHead::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0024
L0003  mov      x19, x1
L0004  ldrb     w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00557
L0009  cbnz     w0, L0015
L0010  ldrb     w1, [x20, #0x11]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  ldrh     w1, [x20, #0x12]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x2, xzr
L0022  ldr      x20, [sp], #0x20
L0023  b        ext_00565
L0024  bl       ext_00011

; 102607  CSRelayPkgHead::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0024
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00559
L0009  cbnz     w0, L0015
L0010  add      x1, x20, #0x11
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00559
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  mov      x0, x19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  add      x1, x20, #0x12
L0021  mov      x2, xzr
L0022  ldr      x20, [sp], #0x20
L0023  b        ext_00566
L0024  bl       ext_00011

; 102608  CSRelayPkgHead::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
