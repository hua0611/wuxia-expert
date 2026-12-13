; 99898  <>c__DisplayClass7_0::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 99899  <>c__DisplayClass7_0::<OnStart>b__0(initPos, initRot, lockTargetActor)
L0000  sub      sp, sp, #0x80
L0001  stp      x23, x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xfb0]
L0006  mov      x20, x3
L0007  mov      x21, x2
L0008  mov      x22, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xf20]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xf28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00194
L0021  ldr      x0, [x0, #0x568]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xfb0]
L0025  ldr      x0, [x19, #0x10]
L0026  cbz      x0, L0112
L0027  ldr      x8, [x22, #0x10]
L0028  ldr      q0, [x22]
L0029  ldr      x1, [x19, #0x18]
L0030  ldp      x2, x3, [x0, #0x28]
L0031  str      x8, [sp, #0x40]
L0032  str      q0, [sp, #0x30]
L0033  ldr      x8, [x21, #0x10]
L0034  ldr      q0, [x21]
L0035  adrp     x22, ext_00023
L0036  adrp     x23, ext_00194
L0037  ldr      x22, [x22, #0xb28]
L0038  ldr      x23, [x23, #0x568]
L0039  add      x5, sp, #0x30
L0040  add      x6, sp, #0x10
L0041  mov      w4, wzr
L0042  mov      x7, x20
L0043  str      x8, [sp, #0x20]
L0044  str      q0, [sp, #0x10]
L0045  str      xzr, [sp]
L0046  bl       SkillBulletHandle::CreateBulletInst
L0047  cmp      w0, #1
L0048  b.lt     L0077
L0049  ldr      x20, [x19, #0x10]
L0050  cbz      x20, L0112
L0051  ldr      w9, [x20, #0x48]
L0052  ldr      x8, [x20, #0x18]
L0053  add      w9, w9, #1
L0054  str      w9, [x20, #0x48]
L0055  cbz      x8, L0112
L0056  ldr      x8, [x8, #0x10]
L0057  cbz      x8, L0112
L0058  ldr      x9, [x19, #0x20]
L0059  cbz      x9, L0112
L0060  ldr      x0, [x22]
L0061  adrp     x22, ext_00241
L0062  ldr      x21, [x8, #0x58]
L0063  ldr      x19, [x9, #0xd8]
L0064  ldr      x22, [x22, #0xf20]
L0065  bl       ext_00004
L0066  ldr      x2, [x22]
L0067  mov      x1, x20
L0068  mov      x3, xzr
L0069  mov      x22, x0
L0070  bl       ext_00024
L0071  cbz      x21, L0112
L0072  ldr      x2, [x23]
L0073  add      x1, x20, #0x50
L0074  mov      x0, x21
L0075  mov      x3, x19
L0076  b        L0104
L0077  ldr      x8, [x19, #0x20]
L0078  cbz      x8, L0112
L0079  ldr      w9, [x8, #0xd0]
L0080  cmp      w9, #1
L0081  b.lt     L0107
L0082  ldr      x19, [x19, #0x10]
L0083  cbz      x19, L0112
L0084  ldr      x9, [x19, #0x18]
L0085  cbz      x9, L0112
L0086  ldr      x9, [x9, #0x10]
L0087  cbz      x9, L0112
L0088  ldr      x0, [x22]
L0089  adrp     x22, ext_00241
L0090  ldr      x21, [x9, #0x58]
L0091  ldr      x20, [x8, #0xd8]
L0092  ldr      x22, [x22, #0xf28]
L0093  bl       ext_00004
L0094  ldr      x2, [x22]
L0095  mov      x1, x19
L0096  mov      x3, xzr
L0097  mov      x22, x0
L0098  bl       ext_00024
L0099  cbz      x21, L0112
L0100  ldr      x2, [x23]
L0101  add      x1, x19, #0x50
L0102  mov      x0, x21
L0103  mov      x3, x20
L0104  mov      x4, x22
L0105  mov      x5, xzr
L0106  bl       FTimerMgr::CreateLoopTimer
L0107  ldp      x19, x30, [sp, #0x70]
L0108  ldp      x21, x20, [sp, #0x60]
L0109  ldp      x23, x22, [sp, #0x50]
L0110  add      sp, sp, #0x80
L0111  ret
L0112  bl       ext_00011
