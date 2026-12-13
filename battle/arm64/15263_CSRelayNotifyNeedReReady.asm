; 102657  CSRelayNotifyNeedReReady::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x20, ext_00184
L0005  adrp     x21, ext_00184
L0006  ldrb     w8, [x22, #0xbc0]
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
L0018  strb     w8, [x22, #0xbc0]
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
L0031  bl       CSRelayRoomAllPlayerInfo::.ctor
L0032  str      x20, [x19, #0x20]
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  ret

; 102658  CSRelayNotifyNeedReReady::create()
L0000  ret

; 102659  CSRelayNotifyNeedReReady::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0025
L0005  mov      w2, #1
L0006  mov      x19, x1
L0007  bl       CSRelayRoomInfo::pack
L0008  cbnz     w0, L0015
L0009  cbz      x19, L0025
L0010  ldr      w1, [x20, #0x18]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  ldr      x0, [x20, #0x20]
L0019  cbz      x0, L0025
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      w2, #1
L0023  ldr      x20, [sp], #0x20
L0024  b        CSRelayRoomAllPlayerInfo::pack
L0025  bl       ext_00011

; 102660  CSRelayNotifyNeedReReady::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0025
L0005  mov      w2, #1
L0006  mov      x19, x1
L0007  bl       CSRelayRoomInfo::unpack
L0008  cbnz     w0, L0015
L0009  cbz      x19, L0025
L0010  add      x1, x20, #0x18
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00561
L0014  cbz      w0, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  ldr      x0, [x20, #0x20]
L0019  cbz      x0, L0025
L0020  mov      x1, x19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      w2, #1
L0023  ldr      x20, [sp], #0x20
L0024  b        CSRelayRoomAllPlayerInfo::unpack
L0025  bl       ext_00011
