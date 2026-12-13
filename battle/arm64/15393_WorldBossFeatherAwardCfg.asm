; 102971  WorldBossFeatherAwardCfg::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0029
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00560
L0009  cbnz     w0, L0020
L0010  ldr      w1, [x20, #0x14]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00560
L0014  cbnz     w0, L0020
L0015  ldr      w1, [x20, #0x18]
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00560
L0019  cbz      w0, L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  ldr      w1, [x20, #0x1c]
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        ext_00558
L0029  bl       ext_00011

; 102972  WorldBossFeatherAwardCfg::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0029
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00561
L0009  cbnz     w0, L0020
L0010  add      x1, x20, #0x14
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00561
L0014  cbnz     w0, L0020
L0015  add      x1, x20, #0x18
L0016  mov      x0, x19
L0017  mov      x2, xzr
L0018  bl       ext_00561
L0019  cbz      w0, L0023
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  mov      x0, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  add      x1, x20, #0x1c
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        ext_00373
L0029  bl       ext_00011

; 102973  WorldBossFeatherAwardCfg::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
