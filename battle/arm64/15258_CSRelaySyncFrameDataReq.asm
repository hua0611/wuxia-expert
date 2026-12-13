; 102637  CSRelaySyncFrameDataReq::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x21, ext_00184
L0006  ldrb     w8, [x22, #0xbbc]
L0007  ldr      x20, [x20, #0x548]
L0008  ldr      x21, [x21, #0x4b0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x4b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x548]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xbbc]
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
L0030  mov      x20, x0
L0031  bl       CSRelayOnePlayerFrameCmd::.ctor
L0032  str      x20, [x19, #0x20]
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  ret

; 102638  CSRelaySyncFrameDataReq::create()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x20]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        CSRelayOnePlayerFrameCmd::create
L0005  bl       ext_00011

; 102639  CSRelaySyncFrameDataReq::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0040
L0005  mov      w2, #1
L0006  mov      x19, x1
L0007  bl       CSRelayRoomInfo::pack
L0008  cbnz     w0, L0031
L0009  cbz      x19, L0040
L0010  ldrb     w1, [x20, #0x18]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00557
L0014  cbnz     w0, L0031
L0015  ldr      w1, [x20, #0x1c]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00558
L0019  cbnz     w0, L0031
L0020  ldr      x0, [x20, #0x20]
L0021  cbz      x0, L0040
L0022  mov      w2, #1
L0023  mov      x1, x19
L0024  bl       CSRelayOnePlayerFrameCmd::pack
L0025  cbnz     w0, L0031
L0026  ldr      w1, [x20, #0x28]
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00558
L0030  cbz      w0, L0034
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  ldr      w1, [x20, #0x2c]
L0035  mov      x0, x19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x2, xzr
L0038  ldr      x20, [sp], #0x20
L0039  b        ext_00558
L0040  bl       ext_00011

; 102640  CSRelaySyncFrameDataReq::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0040
L0005  mov      w2, #1
L0006  mov      x19, x1
L0007  bl       CSRelayRoomInfo::unpack
L0008  cbnz     w0, L0031
L0009  cbz      x19, L0040
L0010  add      x1, x20, #0x18
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00559
L0014  cbnz     w0, L0031
L0015  add      x1, x20, #0x1c
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00373
L0019  cbnz     w0, L0031
L0020  ldr      x0, [x20, #0x20]
L0021  cbz      x0, L0040
L0022  mov      w2, #1
L0023  mov      x1, x19
L0024  bl       CSRelayOnePlayerFrameCmd::unpack
L0025  cbnz     w0, L0031
L0026  add      x1, x20, #0x28
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00373
L0030  cbz      w0, L0034
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x10]
L0036  add      x1, x20, #0x2c
L0037  mov      x2, xzr
L0038  ldr      x20, [sp], #0x20
L0039  b        ext_00373
L0040  bl       ext_00011
