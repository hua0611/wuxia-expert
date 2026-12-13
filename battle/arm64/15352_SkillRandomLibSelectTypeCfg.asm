; 102866  SkillRandomLibSelectTypeCfg::pack(destBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0019
L0003  mov      x19, x1
L0004  ldr      w1, [x0, #0x10]
L0005  mov      x20, x0
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00558
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  ldrb     w1, [x20, #0x14]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x2, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00557
L0019  bl       ext_00011

; 102867  SkillRandomLibSelectTypeCfg::unpack(srcBuf, cutVer, stack)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0019
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  add      x1, x0, #0x10
L0006  mov      x0, x19
L0007  mov      x2, xzr
L0008  bl       ext_00373
L0009  cbz      w0, L0013
L0010  ldp      x19, x30, [sp, #0x10]
L0011  ldr      x20, [sp], #0x20
L0012  ret
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  add      x1, x20, #0x14
L0016  mov      x2, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        ext_00559
L0019  bl       ext_00011

; 102868  SkillRandomLibSelectTypeCfg::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
