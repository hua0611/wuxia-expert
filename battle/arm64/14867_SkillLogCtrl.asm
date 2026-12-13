; 100219  SkillLogCtrl::SkillNeedLog(idType, id, type)
L0000  mov      w0, wzr
L0001  ret

; 100220  SkillLogCtrl::Log(str)
L0000  ret

; 100221  SkillLogCtrl::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  adrp     x23, ext_00202
L0005  adrp     x22, ext_00202
L0006  adrp     x21, ext_00332
L0007  ldrb     w8, [x20, #0x58]
L0008  ldr      x23, [x23, #0x2c0]
L0009  ldr      x22, [x22, #0x2c8]
L0010  ldr      x21, [x21, #0x438]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x2c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x2c0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x438]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x58]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x1, [x22]
L0027  mov      x20, x0
L0028  bl       ext_00235
L0029  str      x20, [x19, #0x10]
L0030  ldr      x0, [x23]
L0031  bl       ext_00004
L0032  ldr      x1, [x22]
L0033  mov      x20, x0
L0034  bl       ext_00235
L0035  str      x20, [x19, #0x18]
L0036  ldr      x1, [x21]
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldp      x23, x22, [sp], #0x30
L0041  b        ext_00167
