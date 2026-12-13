; 102649  CSRelayReadyBattleRes::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x21, ext_00184
L0006  ldrb     w8, [x22, #0xbbf]
L0007  ldr      x20, [x20, #0x548]
L0008  ldr      x21, [x21, #0x748]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x748]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x548]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xbbf]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  bl       ext_00015
L0022  ldr      x0, [x20]
L0023  bl       ext_00004
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       ext_00015
L0027  str      x20, [x19, #0x18]
L0028  ldr      x0, [x21]
L0029  bl       ext_00004
L0030  mov      x20, x0
L0031  bl       CSRelayRoomAllPlayerInfo::.ctor
L0032  str      x20, [x19, #0x30]
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  ret

; 102650  CSRelayReadyBattleRes::create()
L0000  ret

; 102651  CSRelayReadyBattleRes::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0041
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbnz     w0, L0031
L0010  ldr      x0, [x20, #0x18]
L0011  cbz      x0, L0041
L0012  mov      w2, #1
L0013  mov      x1, x19
L0014  bl       CSRelayRoomInfo::pack
L0015  cbnz     w0, L0031
L0016  ldr      w1, [x20, #0x20]
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00560
L0020  cbnz     w0, L0031
L0021  ldr      w1, [x20, #0x24]
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00558
L0025  cbnz     w0, L0031
L0026  ldr      w1, [x20, #0x28]
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00558
L0030  cbz      w0, L0034
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  ldr      x0, [x20, #0x30]
L0035  cbz      x0, L0041
L0036  mov      x1, x19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w2, #1
L0039  ldr      x20, [sp], #0x20
L0040  b        CSRelayRoomAllPlayerInfo::pack
L0041  bl       ext_00011

; 102652  CSRelayReadyBattleRes::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0041
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbnz     w0, L0031
L0010  ldr      x0, [x20, #0x18]
L0011  cbz      x0, L0041
L0012  mov      w2, #1
L0013  mov      x1, x19
L0014  bl       CSRelayRoomInfo::unpack
L0015  cbnz     w0, L0031
L0016  add      x1, x20, #0x20
L0017  mov      x0, x19
L0018  mov      x2, xzr
L0019  bl       ext_00561
L0020  cbnz     w0, L0031
L0021  add      x1, x20, #0x24
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00373
L0025  cbnz     w0, L0031
L0026  add      x1, x20, #0x28
L0027  mov      x0, x19
L0028  mov      x2, xzr
L0029  bl       ext_00373
L0030  cbz      w0, L0034
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  ldr      x0, [x20, #0x30]
L0035  cbz      x0, L0041
L0036  mov      x1, x19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w2, #1
L0039  ldr      x20, [sp], #0x20
L0040  b        CSRelayRoomAllPlayerInfo::unpack
L0041  bl       ext_00011
