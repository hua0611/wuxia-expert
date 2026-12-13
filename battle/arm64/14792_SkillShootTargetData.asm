; 99803  SkillShootTargetData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xf74]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xf74]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x18]
L0022  str      x8, [x19, #0x38]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00015

; 99804  SkillShootTargetData::Set(targetActor, isMiss, isDead, inDir, damageRatio)
L0000  and      w8, w2, #1
L0001  and      w9, w3, #1
L0002  str      x1, [x0, #0x28]
L0003  strb     w8, [x0, #0x30]
L0004  strb     w9, [x0, #0x31]
L0005  ldr      x8, [x4, #0x10]
L0006  ldr      q0, [x4]
L0007  str      x5, [x0, #0x38]
L0008  str      x8, [x0, #0x20]
L0009  str      q0, [x0, #0x10]
L0010  ret

; 99805  SkillShootTargetData::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xf75]
L0005  ldr      x21, [x21, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xf75]
L0016  ldr      x0, [x21]
L0017  adrp     x20, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x698]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x21]
L0023  ldr      x8, [x0, #0xb8]
L0024  ldur     q0, [x8, #0x38]
L0025  ldr      x8, [x8, #0x48]
L0026  strh     wzr, [x19, #0x30]
L0027  str      q0, [x19, #0x10]
L0028  stp      x8, xzr, [x19, #0x20]
L0029  ldr      x0, [x20]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0034
L0032  bl       ext_00016
L0033  ldr      x0, [x20]
L0034  ldr      x8, [x0, #0xb8]
L0035  ldr      x8, [x8, #0x18]
L0036  str      x8, [x19, #0x38]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret

; 99806  SkillShootTargetData::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xf76]
L0005  ldr      x21, [x21, #0x688]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xf76]
L0016  ldr      x0, [x21]
L0017  adrp     x20, ext_00001
L0018  ldr      w8, [x0, #0xe0]
L0019  ldr      x20, [x20, #0x698]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x21]
L0023  ldr      x8, [x0, #0xb8]
L0024  ldur     q0, [x8, #0x38]
L0025  ldr      x8, [x8, #0x48]
L0026  strh     wzr, [x19, #0x30]
L0027  str      q0, [x19, #0x10]
L0028  stp      x8, xzr, [x19, #0x20]
L0029  ldr      x0, [x20]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0034
L0032  bl       ext_00016
L0033  ldr      x0, [x20]
L0034  ldr      x8, [x0, #0xb8]
L0035  ldr      x8, [x8, #0x18]
L0036  str      x8, [x19, #0x38]
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret
