; 100101  <>c__DisplayClass8_1::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100102  <>c__DisplayClass8_1::<OnShootTarget>b__0(dummytype, pos, dummyForward)
L0000  sub      sp, sp, #0x90
L0001  str      x30, [sp, #0x80]
L0002  ldr      x9, [x0, #0x38]
L0003  cbz      x9, L0037
L0004  ldr      x8, [x9, #0x10]
L0005  cbz      x8, L0037
L0006  ldr      w8, [x8, #0x14]
L0007  cmp      w8, w1
L0008  b.ne     L0034
L0009  ldr      x10, [x2, #0x10]
L0010  ldr      q0, [x2]
L0011  ldr      x8, [x9, #0x18]
L0012  str      x10, [sp, #0x70]
L0013  str      q0, [sp, #0x60]
L0014  ldr      x10, [x0, #0x20]
L0015  ldr      q0, [x0, #0x10]
L0016  str      x10, [sp, #0x50]
L0017  str      q0, [sp, #0x40]
L0018  cbz      x8, L0037
L0019  ldr      w6, [x9, #0x28]
L0020  ldr      x5, [x9, #0x20]
L0021  ldp      x3, x4, [x0, #0x28]
L0022  ldr      q0, [sp, #0x60]
L0023  ldr      x9, [sp, #0x70]
L0024  ldr      q1, [sp, #0x40]
L0025  ldr      x10, [sp, #0x50]
L0026  add      x1, sp, #0x20
L0027  mov      x2, sp
L0028  mov      x0, x8
L0029  str      q0, [sp, #0x20]
L0030  str      x9, [sp, #0x30]
L0031  str      q1, [sp]
L0032  str      x10, [sp, #0x10]
L0033  bl       SkillRepeatBulletHandle::CreateTargetBullet
L0034  ldr      x30, [sp, #0x80]
L0035  add      sp, sp, #0x90
L0036  ret
L0037  bl       ext_00011
