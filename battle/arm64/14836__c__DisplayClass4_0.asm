; 100078  <>c__DisplayClass4_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100079  <>c__DisplayClass4_0::<AddBuff>b__0()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x22, x0
L0004  ldr      x0, [x0, #0x10]
L0005  cbz      x0, L0029
L0006  ldr      x8, [x0, #0x10]
L0007  cbz      x8, L0029
L0008  ldr      x19, [x8, #0x60]
L0009  ldp      x20, x21, [x22, #0x18]
L0010  bl       SkillRepeatBuffHandle::GetBuffId
L0011  ldr      x8, [x22, #0x10]
L0012  cbz      x8, L0029
L0013  ldr      w23, [x8, #0x28]
L0014  mov      w22, w0
L0015  mov      x0, x8
L0016  bl       SkillRepeatBuffHandle::GetBuffStackCount
L0017  cbz      x19, L0029
L0018  mov      w5, w0
L0019  mov      x0, x19
L0020  mov      x1, x20
L0021  mov      x2, x21
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w3, w22
L0025  mov      w4, w23
L0026  mov      x6, xzr
L0027  ldp      x23, x22, [sp], #0x30
L0028  b        SkillDamageHelper::AddBuff
L0029  bl       ext_00011
