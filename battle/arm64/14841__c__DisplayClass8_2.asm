; 100103  <>c__DisplayClass8_2::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 100104  <>c__DisplayClass8_2::<OnShootTarget>b__1(dummytype, pos, dummyForward)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x290
L0007  str      x3, [sp, #0x38]
L0008  mrs      x23, tpidr_el0
L0009  ldr      x8, [x23, #0x28]
L0010  adrp     x19, ext_00336
L0011  mov      x21, x2
L0012  mov      w22, w1
L0013  str      x8, [sp, #0x288]
L0014  ldrb     w8, [x19, #0xd]
L0015  mov      x20, x0
L0016  add      x25, sp, #0x200
L0017  tbnz     w8, #0, L0029
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x178]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x180]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x1a0]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x19, #0xd]
L0029  movi     v0.2d, #0000000000000000
L0030  str      xzr, [sp, #0x1f0]
L0031  str      xzr, [sp, #0x260]
L0032  str      xzr, [sp, #0x270]
L0033  str      xzr, [sp, #0x268]
L0034  stur     xzr, [x25, #0x77]
L0035  stp      xzr, xzr, [sp, #0x1a8]
L0036  str      xzr, [sp, #0x1a0]
L0037  str      xzr, [sp, #0x248]
L0038  str      xzr, [sp, #0x240]
L0039  stp      q0, q0, [sp, #0x1c0]
L0040  str      q0, [sp, #0x1e0]
L0041  stur     xzr, [x25, #0x4f]
L0042  ldr      x8, [x20, #0x28]
L0043  cbz      x8, L0213
L0044  ldr      x9, [x8, #0x10]
L0045  str      x23, [sp, #0x10]
L0046  cbz      x9, L0213
L0047  ldr      w9, [x9, #0x14]
L0048  cmp      w9, w22
L0049  b.ne     L0200
L0050  ldr      x9, [x21, #0x10]
L0051  ldr      q0, [x21]
L0052  str      x9, [x20, #0x20]
L0053  str      q0, [x20, #0x10]
L0054  ldr      x8, [x8, #0x30]
L0055  cbz      x8, L0213
L0056  ldr      x21, [x8, #0x10]
L0057  cbz      x21, L0213
L0058  ldr      w8, [x21, #0x18]
L0059  cmp      w8, #1
L0060  b.lt     L0200
L0061  add      x8, x20, #0x10
L0062  str      x8, [sp, #0x30]
L0063  add      x8, sp, #0x110
L0064  add      x9, sp, #0x1c0
L0065  add      x10, sp, #0x260
L0066  add      x11, sp, #0x40
L0067  add      x12, x8, #0x39
L0068  mov      w22, wzr
L0069  str      x12, [sp, #0x28]
L0070  add      x12, x8, #0x60
L0071  add      x8, x8, #0x79
L0072  orr      x26, x9, #8
L0073  add      x19, x9, #0x20
L0074  orr      x27, x10, #7
L0075  add      x28, x11, #0x39
L0076  add      x29, x11, #0x60
L0077  add      x24, x11, #0x79
L0078  stp      x8, x12, [sp, #0x18]
L0079  adrp     x8, ext_00332
L0080  ldr      x8, [x8, #0x180]
L0081  mov      x0, x21
L0082  mov      w1, w22
L0083  ldr      x2, [x8]
L0084  bl       ext_00039
L0085  ldr      x8, [x20, #0x28]
L0086  cbz      x8, L0213
L0087  ldr      x9, [x8, #0x18]
L0088  cbz      x9, L0213
L0089  ldr      x11, [x9, #0x10]
L0090  cbz      x11, L0213
L0091  ldr      x10, [x9, #0x60]
L0092  cbz      x10, L0213
L0093  mov      x23, x0
L0094  ldr      x0, [x11, #0x68]
L0095  cbz      x0, L0213
L0096  ldr      x1, [x8, #0x38]
L0097  ldr      w3, [x9, #0x28]
L0098  ldr      x4, [x8, #0x20]
L0099  ldr      x5, [x10, #0x30]
L0100  mov      x2, x23
L0101  mov      x6, xzr
L0102  bl       SkillShootUtil::CanTriggerTarget
L0103  tbz      w0, #0, L0196
L0104  ldr      x8, [x20, #0x28]
L0105  cbz      x8, L0213
L0106  ldr      x0, [x8, #0x18]
L0107  cbz      x0, L0213
L0108  add      x8, sp, #0x110
L0109  bl       SkillRepeatBulletHandle::CreateFlyParam
L0110  ldp      x10, x9, [sp, #0x20]
L0111  ldr      x8, [sp, #0x110]
L0112  ldr      q0, [x9]
L0113  ldur     q1, [x9, #0xf]
L0114  ldr      x9, [x10, #0x10]
L0115  str      x8, [sp, #0x1c0]
L0116  str      q0, [sp, #0x260]
L0117  ldr      q0, [x10]
L0118  ldr      x10, [sp, #0x18]
L0119  stur     q1, [x25, #0x6f]
L0120  str      x9, [sp, #0x1b0]
L0121  ldr      x9, [sp, #0x30]
L0122  ldr      q1, [x10]
L0123  ldur     x8, [x10, #0xf]
L0124  str      q0, [sp, #0x1a0]
L0125  str      q1, [sp, #0x240]
L0126  stur     x8, [x25, #0x4f]
L0127  ldr      x8, [x9, #0x10]
L0128  ldr      q0, [x9]
L0129  ldr      x9, [sp, #0x38]
L0130  str      x8, [x26, #0x10]
L0131  str      q0, [x26]
L0132  ldr      x8, [x9, #0x10]
L0133  ldr      q0, [x9]
L0134  str      x8, [x19, #0x10]
L0135  str      q0, [x19]
L0136  cbz      x23, L0213
L0137  ldr      x23, [x23, #0x28]
L0138  cbz      x23, L0213
L0139  add      x8, sp, #0x110
L0140  mov      x0, x23
L0141  mov      x1, xzr
L0142  bl       ActorEntity::get_Position
L0143  ldr      x8, [sp, #0x120]
L0144  ldr      q0, [sp, #0x110]
L0145  str      x8, [sp, #0x100]
L0146  str      q0, [sp, #0xf0]
L0147  str      x8, [x27, #0x10]
L0148  str      q0, [x27]
L0149  ldr      x8, [x20, #0x28]
L0150  cbz      x8, L0213
L0151  ldp      q0, q2, [sp, #0x1c0]
L0152  ldp      x0, x1, [x8, #0x18]
L0153  ldr      q3, [sp, #0x260]
L0154  ldr      q1, [sp, #0x1e0]
L0155  stp      q0, q2, [sp, #0x110]
L0156  ldur     q0, [x25, #0x6f]
L0157  str      q3, [sp, #0x220]
L0158  ldr      x9, [sp, #0x1f0]
L0159  ldr      x10, [sp, #0x1b0]
L0160  stur     q0, [x25, #0x2f]
L0161  ldr      q0, [sp, #0x1a0]
L0162  ldur     x11, [x25, #0x4f]
L0163  str      q1, [sp, #0x130]
L0164  str      x9, [sp, #0x140]
L0165  str      q0, [sp, #0xd0]
L0166  ldr      q0, [sp, #0x240]
L0167  str      x10, [sp, #0xe0]
L0168  stur     x11, [x25, #0xf]
L0169  str      q0, [sp, #0x200]
L0170  cbz      x0, L0213
L0171  ldp      q0, q2, [sp, #0x110]
L0172  ldr      q1, [sp, #0x130]
L0173  ldr      w3, [x8, #0x28]
L0174  ldr      x8, [sp, #0x140]
L0175  stp      q0, q2, [sp, #0x40]
L0176  ldur     q0, [x25, #0x2f]
L0177  str      q1, [sp, #0x60]
L0178  ldr      q1, [sp, #0x220]
L0179  mov      w10, #1
L0180  strb     w10, [sp, #0x78]
L0181  str      x8, [sp, #0x70]
L0182  stur     q0, [x28, #0xf]
L0183  ldr      q0, [sp, #0xd0]
L0184  ldr      x8, [sp, #0xe0]
L0185  str      q1, [x28]
L0186  ldr      q1, [sp, #0x200]
L0187  ldur     x9, [x25, #0xf]
L0188  add      x2, sp, #0x40
L0189  str      x23, [sp, #0x98]
L0190  str      x8, [x29, #0x10]
L0191  str      q0, [x29]
L0192  strb     w10, [sp, #0xb8]
L0193  stur     x9, [x24, #0xf]
L0194  str      q1, [x24]
L0195  bl       SkillRepeatBulletHandle::CreateBulletInst
L0196  ldr      w8, [x21, #0x18]
L0197  add      w22, w22, #1
L0198  cmp      w22, w8
L0199  b.lt     L0079
L0200  ldr      x8, [sp, #0x10]
L0201  ldr      x8, [x8, #0x28]
L0202  ldr      x9, [sp, #0x288]
L0203  cmp      x8, x9
L0204  b.ne     L0214
L0205  add      sp, sp, #0x290
L0206  ldp      x29, x30, [sp, #0x50]
L0207  ldp      x20, x19, [sp, #0x40]
L0208  ldp      x22, x21, [sp, #0x30]
L0209  ldp      x24, x23, [sp, #0x20]
L0210  ldp      x26, x25, [sp, #0x10]
L0211  ldp      x28, x27, [sp], #0x60
L0212  ret
L0213  bl       ext_00011
L0214  bl       ext_00158
