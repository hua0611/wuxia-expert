; 99850  SkillBulletMerge::ChangeBullet(elemBullet, changeData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf90]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xf90]
L0013  cbz      x19, L0080
L0014  ldr      w8, [x19, #0x20]
L0015  cmp      w8, #4
L0016  b.hi     L0076
L0017  adrp     x9, ext_00114
L0018  add      x9, x9, #0xd29
L0019  adrp     x21, ext_00001
L0020  adr      x10, L0025
L0021  ldrb     w11, [x9, x8]
L0022  add      x10, x10, x11, lsl #2
L0023  ldr      x21, [x21, #0x698]
L0024  br       x10
L0025  cbz      x20, L0080
L0026  ldr      x8, [x19, #0x28]
L0027  cbz      x8, L0080
L0028  ldr      x0, [x20, #0x60]
L0029  ldp      w1, w2, [x8, #0x10]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldr      x22, [sp], #0x30
L0033  b        SkillBulletMerge::AddBulletDir
L0034  cbz      x20, L0080
L0035  ldr      x0, [x20, #0x60]
L0036  ldr      x1, [x19, #0x30]
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  b        SkillBulletMerge::AddBulletEffect
L0041  cbz      x20, L0080
L0042  ldr      x8, [x20, #0x60]
L0043  cbz      x8, L0080
L0044  mov      w9, #1
L0045  str      w9, [x8, #0x174]
L0046  ldr      w9, [x8, #0x18c]
L0047  ldr      w10, [x19, #0x48]
L0048  add      w9, w10, w9
L0049  str      w9, [x8, #0x18c]
L0050  b        L0063
L0051  cbz      x20, L0080
L0052  ldr      x8, [x20, #0x60]
L0053  cbz      x8, L0080
L0054  ldr      w9, [x8, #0x170]
L0055  ldr      w10, [x19, #0x40]
L0056  add      w9, w10, w9
L0057  str      w9, [x8, #0x170]
L0058  b        L0063
L0059  ldr      w1, [x19, #0x44]
L0060  mov      x0, x20
L0061  bl       SkillBulletMerge::AddSeqBulletCount
L0062  cbz      x20, L0080
L0063  ldr      x22, [x20, #0x68]
L0064  cbz      x22, L0080
L0065  ldr      x0, [x21]
L0066  ldr      x20, [x22, #0x78]
L0067  ldr      x19, [x19, #0x38]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0071
L0070  bl       ext_00016
L0071  mov      x0, x20
L0072  mov      x1, x19
L0073  mov      x2, xzr
L0074  bl       FP::op_Multiply
L0075  str      x0, [x22, #0x78]
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldr      x22, [sp], #0x30
L0079  ret
L0080  bl       ext_00011

; 99851  SkillBulletMerge::AddBulletDir(bulletData, fixedDir, addCount, ratio)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xf91]
L0008  mov      w19, w2
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x750]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xea8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xf91]
L0020  cbz      x21, L0144
L0021  ldr      x24, [x21, #0xe8]
L0022  cbz      x24, L0144
L0023  adrp     x27, ext_00018
L0024  ldr      w8, [x24, #0x10]
L0025  ldr      x27, [x27, #0xea8]
L0026  cbz      w8, L0029
L0027  ldr      x21, [x24, #0x30]
L0028  b        L0045
L0029  mov      w8, #1
L0030  str      w8, [x24, #0x10]
L0031  ldr      x0, [x27]
L0032  mov      w1, #1
L0033  bl       ext_00007
L0034  str      x0, [x24, #0x20]
L0035  ldr      x0, [x27]
L0036  mov      w1, #1
L0037  bl       ext_00007
L0038  cbz      x0, L0144
L0039  ldr      w8, [x0, #0x18]
L0040  mov      x21, x0
L0041  cbz      w8, L0143
L0042  mov      w8, #1
L0043  str      w8, [x21, #0x20]
L0044  str      x21, [x24, #0x30]
L0045  ldr      x28, [x24, #0x20]
L0046  cbz      x28, L0144
L0047  ldr      x25, [x28, #0x18]
L0048  cmp      w25, #1
L0049  b.lt     L0062
L0050  mov      w8, wzr
L0051  add      x9, x28, w8, sxtw #2
L0052  ldr      w9, [x9, #0x20]
L0053  cmp      w9, w20
L0054  b.eq     L0059
L0055  add      w8, w8, #1
L0056  cmp      w25, w8
L0057  b.ne     L0051
L0058  b        L0062
L0059  tbnz     w8, #0x1f, L0062
L0060  cbnz     x21, L0129
L0061  b        L0144
L0062  ldr      x0, [x27]
L0063  adrp     x29, ext_00001
L0064  ldr      x29, [x29, #0x750]
L0065  add      w23, w25, #1
L0066  mov      w1, w23
L0067  and      x26, x25, #0xffffffff
L0068  bl       ext_00007
L0069  ldr      x8, [x29]
L0070  mov      x22, x0
L0071  mov      w1, w23
L0072  mov      x0, x8
L0073  bl       ext_00007
L0074  ldr      x0, [x29]
L0075  mov      w1, w23
L0076  bl       ext_00007
L0077  ldr      x0, [x27]
L0078  mov      w1, w23
L0079  bl       ext_00007
L0080  cmp      w25, #1
L0081  b.lt     L0112
L0082  ldr      w9, [x28, #0x18]
L0083  mov      x8, xzr
L0084  add      x10, x28, #0x20
L0085  add      x11, x22, #0x20
L0086  add      x12, x21, #0x20
L0087  add      x13, x0, #0x20
L0088  cmp      x9, x8
L0089  b.eq     L0143
L0090  cbz      x22, L0144
L0091  ldr      w14, [x22, #0x18]
L0092  cmp      x8, x14
L0093  b.hs     L0143
L0094  ldr      w14, [x10, x8, lsl #2]
L0095  str      w14, [x11, x8, lsl #2]
L0096  cbz      x21, L0144
L0097  ldr      w14, [x21, #0x18]
L0098  cmp      x8, x14
L0099  b.hs     L0143
L0100  cbz      x0, L0144
L0101  ldr      w14, [x0, #0x18]
L0102  cmp      x8, x14
L0103  b.hs     L0143
L0104  ldr      w14, [x12, x8, lsl #2]
L0105  str      w14, [x13, x8, lsl #2]
L0106  add      x8, x8, #1
L0107  cmp      x26, x8
L0108  b.ne     L0088
L0109  str      x22, [x24, #0x20]
L0110  str      x0, [x24, #0x30]
L0111  b        L0115
L0112  str      x22, [x24, #0x20]
L0113  str      x0, [x24, #0x30]
L0114  cbz      x22, L0144
L0115  ldr      w8, [x22, #0x18]
L0116  cmp      w26, w8
L0117  b.hs     L0143
L0118  sxtw     x8, w26
L0119  add      x9, x22, x8, lsl #2
L0120  str      w20, [x9, #0x20]
L0121  cbz      x0, L0144
L0122  ldr      w9, [x0, #0x18]
L0123  cmp      w26, w9
L0124  b.hs     L0143
L0125  add      x8, x0, x8, lsl #2
L0126  str      wzr, [x8, #0x20]
L0127  mov      x21, x0
L0128  mov      w8, w25
L0129  ldr      w9, [x21, #0x18]
L0130  cmp      w8, w9
L0131  b.hs     L0143
L0132  add      x8, x21, w8, sxtw #2
L0133  ldr      w9, [x8, #0x20]
L0134  add      w9, w9, w19
L0135  str      w9, [x8, #0x20]
L0136  ldp      x29, x30, [sp, #0x50]
L0137  ldp      x20, x19, [sp, #0x40]
L0138  ldp      x22, x21, [sp, #0x30]
L0139  ldp      x24, x23, [sp, #0x20]
L0140  ldp      x26, x25, [sp, #0x10]
L0141  ldp      x28, x27, [sp], #0x60
L0142  ret
L0143  bl       ext_00012
L0144  bl       ext_00011

; 99852  SkillBulletMerge::AddBulletEffect(bulletData, addEffect)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xf92]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00018
L0008  ldr      x0, [x0, #0xb50]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xe50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xf92]
L0018  mov      x0, x20
L0019  bl       SkillBulletMerge::FindFreeEffectData
L0020  cbz      x0, L0029
L0021  cbz      x19, L0066
L0022  ldr      x8, [x19, #0x10]
L0023  str      x8, [x0, #0x10]
L0024  ldr      x8, [x19, #0x18]
L0025  str      x8, [x0, #0x20]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldp      x21, x20, [sp], #0x20
L0028  ret
L0029  adrp     x8, ext_00018
L0030  ldr      x8, [x8, #0xb50]
L0031  ldr      x19, [x8]
L0032  ldr      x8, [x19, #0x38]
L0033  cbnz     x8, L0037
L0034  mov      x0, x19
L0035  bl       ext_00068
L0036  ldr      x8, [x19, #0x38]
L0037  ldr      x0, [x8, #0x10]
L0038  ldrb     w8, [x0, #0x135]
L0039  tbnz     w8, #0, L0041
L0040  bl       ext_00069
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  ldr      x8, [x19, #0x38]
L0045  adrp     x19, ext_00023
L0046  ldr      x0, [x8, #0x10]
L0047  ldrb     w8, [x0, #0x135]
L0048  ldr      x19, [x19, #0x498]
L0049  tbnz     w8, #0, L0051
L0050  bl       ext_00069
L0051  ldr      x8, [x19]
L0052  ldr      x9, [x0, #0xb8]
L0053  adrp     x20, ext_00241
L0054  ldr      w10, [x8, #0xe0]
L0055  ldr      x19, [x9]
L0056  ldr      x20, [x20, #0xe50]
L0057  cbnz     w10, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  ldr      x0, [x20]
L0061  mov      x1, x19
L0062  ldp      x19, x30, [sp, #0x10]
L0063  mov      x2, xzr
L0064  ldp      x21, x20, [sp], #0x20
L0065  b        ext_00262
L0066  bl       ext_00011

; 99853  SkillBulletMerge::AddSeqBulletCount(elemBullet, addCount)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xf93]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xf93]
L0013  cbz      x19, L0079
L0014  ldr      x22, [x19, #0x60]
L0015  cbz      x22, L0079
L0016  ldr      w8, [x22, #0xd0]
L0017  add      w20, w8, w20
L0018  str      w20, [x22, #0xd0]
L0019  ldr      w8, [x19, #0x28]
L0020  cbnz     w8, L0075
L0021  adrp     x21, ext_00001
L0022  ldr      x21, [x21, #0x698]
L0023  ldr      x0, [x21]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      w0, w20
L0028  mov      x1, xzr
L0029  bl       FP::op_Implicit
L0030  ldr      x1, [x22, #0xd8]
L0031  mov      x2, xzr
L0032  bl       FP::op_Multiply
L0033  mov      x20, x0
L0034  mov      w0, #5
L0035  mov      x1, xzr
L0036  bl       FP::op_Implicit
L0037  ldr      x8, [x21]
L0038  mov      x2, xzr
L0039  ldr      x8, [x8, #0xb8]
L0040  ldr      x1, [x8, #0x58]
L0041  bl       FP::op_Multiply
L0042  mov      x1, x0
L0043  mov      x0, x20
L0044  mov      x2, xzr
L0045  bl       FP::op_Addition
L0046  ldr      x8, [x19, #0x38]
L0047  cbz      x8, L0079
L0048  ldr      w9, [x8, #0x10]
L0049  ldr      x22, [x19, #0x40]
L0050  mov      x20, x0
L0051  cmp      w9, #1
L0052  b.ne     L0056
L0053  ldr      x0, [x21]
L0054  add      x8, x8, #0x18
L0055  b        L0063
L0056  ldr      x0, [x21]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0061
L0059  bl       ext_00016
L0060  ldr      x0, [x21]
L0061  ldr      x8, [x0, #0xb8]
L0062  add      x8, x8, #0x30
L0063  ldr      w9, [x0, #0xe0]
L0064  ldr      x19, [x8]
L0065  cbnz     w9, L0067
L0066  bl       ext_00016
L0067  mov      x0, x19
L0068  mov      x1, x20
L0069  mov      x2, xzr
L0070  bl       FP::op_Addition
L0071  cbz      x22, L0079
L0072  mov      w8, #1
L0073  str      x0, [x22, #0x18]
L0074  str      w8, [x22, #0x10]
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  ldr      x22, [sp], #0x30
L0078  ret
L0079  bl       ext_00011

; 99854  SkillBulletMerge::FindFreeEffectData(bulletData)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x0, L0031
L0003  mov      x20, x0
L0004  ldr      x8, [x20, #0x28]!
L0005  mov      x19, x0
L0006  cbz      x8, L0031
L0007  ldr      x0, [x8, #0x10]
L0008  mov      x1, xzr
L0009  bl       ext_00326
L0010  tbnz     w0, #0, L0027
L0011  mov      x20, x19
L0012  ldr      x8, [x20, #0x40]!
L0013  cbz      x8, L0031
L0014  ldr      x0, [x8, #0x10]
L0015  mov      x1, xzr
L0016  bl       ext_00326
L0017  tbz      w0, #0, L0027
L0018  mov      x20, x19
L0019  ldr      x8, [x20, #0x38]!
L0020  cbz      x8, L0031
L0021  ldr      x0, [x8, #0x10]
L0022  mov      x1, xzr
L0023  bl       ext_00326
L0024  add      x8, x19, #0x30
L0025  tst      w0, #1
L0026  csel     x20, x8, x20, ne
L0027  ldr      x0, [x20]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011
