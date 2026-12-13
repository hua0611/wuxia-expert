; 98647  BuffFuncAddHeroSecondSkillBuff::OnCreate()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xca1]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x508]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xac8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x9c8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0x558]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xca1]
L0030  ldr      x8, [x19, #0x20]
L0031  cbz      x8, L0040
L0032  adrp     x9, ext_00001
L0033  ldr      x9, [x9, #0x9c8]
L0034  ldr      x10, [x8]
L0035  ldr      x9, [x9]
L0036  ldrb     w12, [x10, #0x130]
L0037  ldrb     w11, [x9, #0x130]
L0038  cmp      w12, w11
L0039  b.hs     L0042
L0040  mov      x0, xzr
L0041  b        L0047
L0042  ldr      x10, [x10, #0xc8]
L0043  add      x10, x10, x11, lsl #3
L0044  ldur     x10, [x10, #-8]
L0045  cmp      x10, x9
L0046  csel     x0, x8, xzr, eq
L0047  mov      x1, xzr
L0048  mov      x2, xzr
L0049  str      x0, [x19, #0x40]
L0050  bl       ActorEntity::op_Equality
L0051  tbz      w0, #0, L0059
L0052  ldp      x19, x30, [sp, #0x50]
L0053  ldp      x21, x20, [sp, #0x40]
L0054  ldp      x23, x22, [sp, #0x30]
L0055  ldp      x25, x24, [sp, #0x20]
L0056  ldp      x27, x26, [sp, #0x10]
L0057  ldr      x28, [sp], #0x60
L0058  ret
L0059  adrp     x25, ext_00001
L0060  adrp     x26, ext_00023
L0061  adrp     x23, ext_00023
L0062  adrp     x21, ext_00184
L0063  adrp     x22, ext_00184
L0064  ldr      x25, [x25, #0x698]
L0065  ldr      x26, [x26, #0x558]
L0066  ldr      x23, [x23, #0x508]
L0067  ldr      x21, [x21, #0xac8]
L0068  ldr      x22, [x22, #0xa28]
L0069  mov      x24, xzr
L0070  mov      w27, #0x20
L0071  ldr      x8, [x19, #0x18]
L0072  cbz      x8, L0160
L0073  ldr      x8, [x8, #0x18]
L0074  cbz      x8, L0160
L0075  ldr      w9, [x8, #0x18]
L0076  cmp      x24, x9
L0077  b.hs     L0161
L0078  ldr      x0, [x25]
L0079  ldr      x20, [x8, x27]
L0080  ldr      w9, [x0, #0xe0]
L0081  cbnz     w9, L0083
L0082  bl       ext_00016
L0083  mov      w0, wzr
L0084  mov      x1, xzr
L0085  bl       FP::op_Implicit
L0086  mov      x1, x0
L0087  mov      x0, x20
L0088  mov      x2, xzr
L0089  bl       FP::op_GreaterThan
L0090  tbz      w0, #0, L0128
L0091  ldr      x8, [x19, #0x18]
L0092  cbz      x8, L0160
L0093  ldr      x28, [x8, #0x18]
L0094  cbz      x28, L0160
L0095  ldr      x0, [x25]
L0096  ldr      x20, [x19, #0x38]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  ldr      w8, [x28, #0x18]
L0101  cmp      x24, x8
L0102  b.hs     L0161
L0103  add      x0, x28, x27
L0104  mov      x1, xzr
L0105  bl       FP::AsInt
L0106  cbz      x20, L0160
L0107  ldr      w10, [x20, #0x1c]
L0108  ldr      x8, [x20, #0x10]
L0109  ldr      x9, [x26]
L0110  add      w10, w10, #1
L0111  str      w10, [x20, #0x1c]
L0112  cbz      x8, L0160
L0113  ldrsw    x10, [x20, #0x18]
L0114  ldr      w11, [x8, #0x18]
L0115  mov      w1, w0
L0116  cmp      w10, w11
L0117  b.hs     L0123
L0118  add      w9, w10, #1
L0119  add      x8, x8, x10, lsl #2
L0120  str      w9, [x20, #0x18]
L0121  str      w1, [x8, #0x20]
L0122  b        L0128
L0123  ldr      x8, [x9, #0x20]
L0124  mov      x0, x20
L0125  ldr      x8, [x8, #0xc0]
L0126  ldr      x2, [x8, #0x70]
L0127  bl       ext_00088
L0128  add      x24, x24, #1
L0129  cmp      x24, #0x11
L0130  add      x27, x27, #8
L0131  b.ne     L0071
L0132  ldr      x8, [x19, #0x40]
L0133  cbz      x8, L0160
L0134  ldr      w1, [x8, #0x29c]
L0135  mov      x0, x19
L0136  bl       BuffFuncAddHeroSecondSkillBuff::OnHeroChangeLevel
L0137  ldr      x8, [x19, #0x40]
L0138  cbz      x8, L0160
L0139  ldr      x0, [x23]
L0140  ldr      x20, [x8, #0x200]
L0141  bl       ext_00004
L0142  ldr      x2, [x21]
L0143  mov      x1, x19
L0144  mov      x3, xzr
L0145  mov      x21, x0
L0146  bl       ext_00199
L0147  cbz      x20, L0160
L0148  ldr      x3, [x19, #0x20]
L0149  ldr      x4, [x22]
L0150  mov      x0, x20
L0151  mov      x2, x21
L0152  ldp      x19, x30, [sp, #0x50]
L0153  ldp      x21, x20, [sp, #0x40]
L0154  ldp      x23, x22, [sp, #0x30]
L0155  ldp      x25, x24, [sp, #0x20]
L0156  ldp      x27, x26, [sp, #0x10]
L0157  mov      w1, #9
L0158  ldr      x28, [sp], #0x60
L0159  b        ext_00200
L0160  bl       ext_00011
L0161  bl       ext_00012

; 98648  BuffFuncAddHeroSecondSkillBuff::OnHeroChangeLevel(heroLv)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xca2]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x548]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xca2]
L0012  ldr      x0, [x19, #0x40]
L0013  mov      x1, xzr
L0014  mov      x2, xzr
L0015  bl       ActorEntity::op_Equality
L0016  tbz      w0, #0, L0020
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldp      x21, x20, [sp], #0x20
L0019  ret
L0020  sub      w8, w20, #1
L0021  cmp      w8, #3
L0022  adrp     x8, ext_00023
L0023  ldr      x8, [x8, #0x548]
L0024  b.hi     L0034
L0025  ldr      x9, [x19, #0x40]
L0026  cbz      x9, L0051
L0027  ldr      x0, [x19, #0x38]
L0028  cbz      x0, L0051
L0029  ldr      x19, [x9, #0x248]
L0030  ldr      w9, [x9, #0x29c]
L0031  ldr      x2, [x8]
L0032  sub      w1, w9, #1
L0033  b        L0043
L0034  cmp      w20, #5
L0035  b.lt     L0017
L0036  ldr      x9, [x19, #0x40]
L0037  cbz      x9, L0051
L0038  ldr      x0, [x19, #0x38]
L0039  cbz      x0, L0051
L0040  ldr      x19, [x9, #0x248]
L0041  ldr      x2, [x8]
L0042  mov      w1, #4
L0043  bl       ext_00193
L0044  cbz      x19, L0051
L0045  mov      w1, w0
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  mov      x2, xzr
L0049  ldp      x21, x20, [sp], #0x20
L0050  b        HeroAttackCmpt::set_SecondSkillID
L0051  bl       ext_00011

; 98649  BuffFuncAddHeroSecondSkillBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xca3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xac8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xca3]
L0017  ldr      x0, [x19, #0x40]
L0018  mov      x1, xzr
L0019  mov      x2, xzr
L0020  bl       ActorEntity::op_Equality
L0021  tbz      w0, #0, L0025
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  ret
L0025  ldr      x8, [x19, #0x40]
L0026  cbz      x8, L0049
L0027  adrp     x9, ext_00023
L0028  ldr      x9, [x9, #0x508]
L0029  adrp     x21, ext_00184
L0030  ldr      x20, [x8, #0x200]
L0031  ldr      x0, [x9]
L0032  ldr      x21, [x21, #0xac8]
L0033  bl       ext_00004
L0034  ldr      x2, [x21]
L0035  mov      x1, x19
L0036  mov      x3, xzr
L0037  mov      x21, x0
L0038  bl       ext_00199
L0039  cbz      x20, L0049
L0040  adrp     x8, ext_00184
L0041  ldr      x8, [x8, #0xa38]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  mov      w1, #9
L0044  mov      x0, x20
L0045  ldr      x3, [x8]
L0046  mov      x2, x21
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        ext_00201
L0049  bl       ext_00011

; 98650  BuffFuncAddHeroSecondSkillBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xca4]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xca4]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x38]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
