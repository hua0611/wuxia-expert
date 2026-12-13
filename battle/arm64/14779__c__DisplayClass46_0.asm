; 99710  <>c__DisplayClass46_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99711  <>c__DisplayClass46_0::<UpdateFollowDummy>b__0(dummyPoint, pos, dummyForward)
L0000  sub      sp, sp, #0x80
L0001  str      x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x10]
L0005  cbz      x0, L0043
L0006  ldr      x8, [x0, #0xd8]
L0007  cbz      x8, L0043
L0008  ldr      x8, [x8, #0x60]
L0009  cbz      x8, L0043
L0010  ldr      w8, [x8, #0x14]
L0011  cmp      w8, w1
L0012  b.ne     L0039
L0013  ldr      x8, [x2, #0x10]
L0014  ldr      q0, [x2]
L0015  add      x1, sp, #0x40
L0016  mov      x20, x3
L0017  str      x8, [sp, #0x50]
L0018  str      q0, [sp, #0x40]
L0019  bl       ShootPointBullet::SetCenter
L0020  ldr      x0, [x19, #0x10]
L0021  ldr      x8, [x20, #0x10]
L0022  ldr      q0, [x20]
L0023  str      x8, [sp, #0x30]
L0024  str      q0, [sp, #0x20]
L0025  cbz      x0, L0043
L0026  ldr      q0, [sp, #0x20]
L0027  ldr      x8, [sp, #0x30]
L0028  mov      x1, sp
L0029  str      q0, [sp]
L0030  str      x8, [sp, #0x10]
L0031  bl       ShootPointBullet::SetForward
L0032  ldr      x0, [x19, #0x10]
L0033  cbz      x0, L0043
L0034  ldr      x1, [x19, #0x18]
L0035  bl       ShootPointBullet::SetScale
L0036  ldr      x0, [x19, #0x10]
L0037  cbz      x0, L0043
L0038  bl       ShootPointBullet::SetEffectScale
L0039  ldp      x19, x30, [sp, #0x70]
L0040  ldr      x20, [sp, #0x60]
L0041  add      sp, sp, #0x80
L0042  ret
L0043  bl       ext_00011
