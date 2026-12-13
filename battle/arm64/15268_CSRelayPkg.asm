; 102677  CSRelayPkg::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x21, ext_00184
L0006  ldrb     w8, [x22, #0xbc4]
L0007  ldr      x20, [x20, #0x560]
L0008  ldr      x21, [x21, #0x580]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x580]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x560]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xbc4]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  bl       ext_00004
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       ext_00015
L0027  str      x20, [x19, #0x10]
L0028  ldr      x0, [x21]
L0029  bl       ext_00004
L0030  mov      x1, xzr
L0031  mov      x20, x0
L0032  bl       ext_00015
L0033  str      x20, [x19, #0x18]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  ret

; 102678  CSRelayPkg::pack(destBuf, cutVer, stack)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0031
L0003  mov      x20, x0
L0004  ldr      x0, [x0, #0x10]
L0005  cbz      x0, L0031
L0006  ldr      w21, [x1, #0x18]
L0007  mov      w2, #1
L0008  mov      x19, x1
L0009  bl       CSRelayPkgHead::pack
L0010  cbnz     w0, L0020
L0011  ldr      x8, [x20, #0x10]
L0012  cbz      x8, L0031
L0013  ldr      x0, [x20, #0x18]
L0014  cbz      x0, L0031
L0015  ldrb     w1, [x8, #0x11]
L0016  mov      w3, #1
L0017  mov      x2, x19
L0018  bl       CSRelayPkgBody::pack
L0019  cbz      w0, L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret
L0023  ldr      w8, [x19, #0x18]
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  add      w2, w21, #2
L0027  sub      w1, w8, w21
L0028  mov      x3, xzr
L0029  ldp      x21, x20, [sp], #0x20
L0030  b        ext_00569
L0031  bl       ext_00011

; 102679  CSRelayPkg::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  strh     wzr, [sp, #0xc]
L0003  cbz      x1, L0039
L0004  ldr      w8, [x1, #0x18]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  add      x1, sp, #0xc
L0008  add      w2, w8, #2
L0009  mov      x0, x19
L0010  mov      x3, xzr
L0011  strh     wzr, [sp, #0xc]
L0012  bl       ext_00570
L0013  cbnz     w0, L0036
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       ext_00372
L0017  ldrh     w8, [sp, #0xc]
L0018  cmp      w0, w8
L0019  b.ge     L0022
L0020  mov      w0, wzr
L0021  b        L0036
L0022  ldr      x0, [x20, #0x10]
L0023  cbz      x0, L0039
L0024  mov      w2, #1
L0025  mov      x1, x19
L0026  bl       CSRelayPkgHead::unpack
L0027  cbnz     w0, L0036
L0028  ldr      x8, [x20, #0x10]
L0029  cbz      x8, L0039
L0030  ldr      x0, [x20, #0x18]
L0031  cbz      x0, L0039
L0032  ldrb     w1, [x8, #0x11]
L0033  mov      w3, #1
L0034  mov      x2, x19
L0035  bl       CSRelayPkgBody::unpack
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011
