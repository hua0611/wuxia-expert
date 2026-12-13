; 100288  SkillTriggleShootData::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  adrp     x20, ext_00332
L0006  ldrb     w8, [x21, #0x8a]
L0007  ldr      x22, [x22, #0x5b8]
L0008  ldr      x20, [x20, #0x5c0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x5c0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x5b8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x8a]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00055
L0024  str      x20, [x19, #0x10]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015

; 100289  SkillTriggleShootData::InitFromPool()
L0000  mov      w1, wzr
L0001  b        SkillTriggleShootData::Reset

; 100290  SkillTriggleShootData::Destroy()
L0000  mov      w1, wzr
L0001  b        SkillTriggleShootData::Reset

; 100291  SkillTriggleShootData::Set(target, shootId, shootInDir, dmgInfo)
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  adrp     x24, ext_00336
L0008  ldrb     w8, [x24, #0x8b]
L0009  mov      x22, x4
L0010  mov      x20, x3
L0011  mov      w23, w2
L0012  mov      x19, x1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0047
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x5c8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x5d0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x5d8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x5f8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00332
L0028  ldr      x0, [x0, #0x5e0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x698]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00332
L0034  ldr      x0, [x0, #0x5e8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00332
L0037  ldr      x0, [x0, #0x2a0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00332
L0040  ldr      x0, [x0, #0x2a8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00332
L0043  ldr      x0, [x0, #0x5f0]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x24, #0x8b]
L0047  stp      xzr, xzr, [sp, #0x48]
L0048  str      xzr, [sp, #0x40]
L0049  str      w23, [x21, #0x18]
L0050  cbz      x22, L0058
L0051  ldrb     w8, [x22, #0x26]
L0052  ldrb     w9, [x22, #0x27]
L0053  cmp      w8, #0
L0054  cset     w23, ne
L0055  cmp      w9, #0
L0056  cset     w22, ne
L0057  b        L0059
L0058  mov      w23, wzr
L0059  ldr      x21, [x21, #0x10]
L0060  cbz      x21, L0169
L0061  adrp     x8, ext_00332
L0062  ldr      x8, [x8, #0x5f0]
L0063  adrp     x26, ext_00332
L0064  adrp     x29, ext_00332
L0065  adrp     x28, ext_00332
L0066  ldr      x26, [x26, #0x5d0]
L0067  ldr      x29, [x29, #0x5e8]
L0068  ldr      x28, [x28, #0x5e0]
L0069  ldr      x1, [x8]
L0070  adrp     x27, ext_00001
L0071  adrp     x25, ext_00332
L0072  ldr      x27, [x27, #0x698]
L0073  ldr      x25, [x25, #0x5c8]
L0074  add      x8, sp, #0x20
L0075  mov      x0, x21
L0076  bl       ext_00126
L0077  ldr      q0, [sp, #0x20]
L0078  ldr      x8, [sp, #0x30]
L0079  str      q0, [sp, #0x40]
L0080  str      x8, [sp, #0x50]
L0081  ldr      x1, [x26]
L0082  add      x0, sp, #0x40
L0083  bl       ext_00127
L0084  tbz      w0, #0, L0093
L0085  ldr      x24, [sp, #0x50]
L0086  ldr      x0, [x29]
L0087  bl       ext_00030
L0088  cbz      x0, L0168
L0089  ldr      x2, [x28]
L0090  mov      x1, x24
L0091  bl       ext_00065
L0092  b        L0081
L0093  ldr      x1, [x25]
L0094  add      x0, sp, #0x40
L0095  bl       ext_00128
L0096  ldp      w2, w8, [x21, #0x18]
L0097  add      w8, w8, #1
L0098  cmp      w2, #1
L0099  stp      wzr, w8, [x21, #0x18]
L0100  b.lt     L0105
L0101  ldr      x0, [x21, #0x10]
L0102  mov      w1, wzr
L0103  mov      x3, xzr
L0104  bl       ext_00059
L0105  ldr      x0, [x29]
L0106  bl       ext_00030
L0107  cbz      x0, L0169
L0108  adrp     x8, ext_00332
L0109  ldr      x8, [x8, #0x5f8]
L0110  ldr      x1, [x8]
L0111  bl       ext_00058
L0112  ldr      x9, [x20, #0x10]
L0113  ldr      q0, [x20]
L0114  ldr      x8, [x27]
L0115  mov      x20, x0
L0116  str      x9, [sp, #0x30]
L0117  str      q0, [sp, #0x20]
L0118  ldr      w9, [x8, #0xe0]
L0119  cbnz     w9, L0122
L0120  mov      x0, x8
L0121  bl       ext_00016
L0122  cbz      x20, L0169
L0123  ldr      x8, [x27]
L0124  ldr      q0, [sp, #0x20]
L0125  ldr      x9, [sp, #0x30]
L0126  mov      x4, sp
L0127  ldr      x8, [x8, #0xb8]
L0128  mov      x0, x20
L0129  mov      x1, x19
L0130  mov      w2, w23
L0131  ldr      x5, [x8, #0x18]
L0132  mov      w3, w22
L0133  mov      x6, xzr
L0134  str      q0, [sp]
L0135  str      x9, [sp, #0x10]
L0136  bl       SkillShootTargetData::Set
L0137  adrp     x9, ext_00332
L0138  ldr      w10, [x21, #0x1c]
L0139  ldr      x8, [x21, #0x10]
L0140  ldr      x9, [x9, #0x2a0]
L0141  add      w10, w10, #1
L0142  ldr      x9, [x9]
L0143  str      w10, [x21, #0x1c]
L0144  cbz      x8, L0169
L0145  ldrsw    x10, [x21, #0x18]
L0146  ldr      w11, [x8, #0x18]
L0147  cmp      w10, w11
L0148  b.hs     L0154
L0149  add      w9, w10, #1
L0150  add      x8, x8, x10, lsl #3
L0151  str      w9, [x21, #0x18]
L0152  str      x20, [x8, #0x20]
L0153  b        L0160
L0154  ldr      x8, [x9, #0x20]
L0155  mov      x0, x21
L0156  mov      x1, x20
L0157  ldr      x8, [x8, #0xc0]
L0158  ldr      x2, [x8, #0x70]
L0159  bl       ext_00075
L0160  ldp      x29, x30, [sp, #0xb0]
L0161  ldp      x20, x19, [sp, #0xa0]
L0162  ldp      x22, x21, [sp, #0x90]
L0163  ldp      x24, x23, [sp, #0x80]
L0164  ldp      x26, x25, [sp, #0x70]
L0165  ldp      x28, x27, [sp, #0x60]
L0166  add      sp, sp, #0xc0
L0167  ret
L0168  bl       ext_00011
L0169  bl       ext_00011
L0170  b        L0173
L0171  b        L0173
L0172  b        L0173
L0173  mov      x26, x0
L0174  cmp      w1, #1
L0175  b.ne     L0186
L0176  mov      x0, x26
L0177  bl       ext_00129
L0178  ldr      x24, [x0]
L0179  bl       ext_00130
L0180  ldr      x1, [x25]
L0181  add      x0, sp, #0x40
L0182  bl       ext_00128
L0183  cbz      x24, L0096
L0184  mov      x0, x24
L0185  bl       ext_00131
L0186  mov      x24, xzr
L0187  b        L0189
L0188  mov      x26, x0
L0189  ldr      x1, [x25]
L0190  add      x0, sp, #0x40
L0191  bl       ext_00128
L0192  cbnz     x24, L0195
L0193  mov      x0, x26
L0194  bl       ext_00132
L0195  mov      x0, x24
L0196  bl       ext_00131
L0197  bl       ext_00133

; 100292  SkillTriggleShootData::get_IsHaveTargetData()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0x8c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x178]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8c]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0019
L0013  ldr      w8, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  cmp      w8, #0
L0016  cset     w0, gt
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 100293  SkillTriggleShootData::Reset(shootId)
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x21, ext_00336
L0006  ldrb     w8, [x21, #0x8d]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00332
L0011  ldr      x0, [x0, #0x5c8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00332
L0014  ldr      x0, [x0, #0x5d0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x5d8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x5e0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x5e8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x2a8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x5f0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0x688]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0x8d]
L0036  stp      xzr, xzr, [sp, #0x10]
L0037  str      xzr, [sp, #8]
L0038  ldr      x0, [x19, #0x10]
L0039  str      w20, [x19, #0x18]
L0040  cbz      x0, L0105
L0041  adrp     x8, ext_00332
L0042  ldr      x8, [x8, #0x5f0]
L0043  adrp     x23, ext_00332
L0044  adrp     x24, ext_00332
L0045  ldr      x23, [x23, #0x5d0]
L0046  ldr      x24, [x24, #0x5e8]
L0047  ldr      x1, [x8]
L0048  adrp     x25, ext_00332
L0049  adrp     x22, ext_00001
L0050  adrp     x21, ext_00332
L0051  ldr      x25, [x25, #0x5e0]
L0052  ldr      x22, [x22, #0x688]
L0053  ldr      x21, [x21, #0x5c8]
L0054  add      x8, sp, #8
L0055  bl       ext_00126
L0056  ldr      x1, [x23]
L0057  add      x0, sp, #8
L0058  bl       ext_00127
L0059  tbz      w0, #0, L0068
L0060  ldr      x20, [sp, #0x18]
L0061  ldr      x0, [x24]
L0062  bl       ext_00030
L0063  cbz      x0, L0104
L0064  ldr      x2, [x25]
L0065  mov      x1, x20
L0066  bl       ext_00065
L0067  b        L0056
L0068  ldr      x1, [x21]
L0069  add      x0, sp, #8
L0070  bl       ext_00128
L0071  ldr      x8, [x19, #0x10]
L0072  cbz      x8, L0105
L0073  ldp      w2, w9, [x8, #0x18]
L0074  add      w9, w9, #1
L0075  cmp      w2, #1
L0076  stp      wzr, w9, [x8, #0x18]
L0077  b.lt     L0082
L0078  ldr      x0, [x8, #0x10]
L0079  mov      w1, wzr
L0080  mov      x3, xzr
L0081  bl       ext_00059
L0082  ldr      x0, [x22]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0087
L0085  bl       ext_00016
L0086  ldr      x0, [x22]
L0087  ldr      x8, [x0, #0xb8]
L0088  ldr      x9, [x8, #0x48]
L0089  ldur     q0, [x8, #0x38]
L0090  str      x9, [x19, #0x30]
L0091  str      q0, [x19, #0x20]
L0092  ldr      x8, [x0, #0xb8]
L0093  ldr      x9, [x8, #0x48]
L0094  ldur     q0, [x8, #0x38]
L0095  strb     wzr, [x19, #0x50]
L0096  str      x9, [x19, #0x48]
L0097  stur     q0, [x19, #0x38]
L0098  ldp      x19, x30, [sp, #0x50]
L0099  ldp      x21, x20, [sp, #0x40]
L0100  ldp      x23, x22, [sp, #0x30]
L0101  ldp      x25, x24, [sp, #0x20]
L0102  add      sp, sp, #0x60
L0103  ret
L0104  bl       ext_00011
L0105  bl       ext_00011
L0106  b        L0109
L0107  b        L0109
L0108  b        L0109
L0109  mov      x20, x0
L0110  cmp      w1, #1
L0111  b.ne     L0124
L0112  mov      x0, x20
L0113  bl       ext_00129
L0114  ldr      x21, [x0]
L0115  bl       ext_00130
L0116  adrp     x8, ext_00332
L0117  ldr      x8, [x8, #0x5c8]
L0118  add      x0, sp, #8
L0119  ldr      x1, [x8]
L0120  bl       ext_00128
L0121  cbz      x21, L0071
L0122  mov      x0, x21
L0123  bl       ext_00131
L0124  mov      x21, xzr
L0125  b        L0127
L0126  mov      x20, x0
L0127  adrp     x8, ext_00332
L0128  ldr      x8, [x8, #0x5c8]
L0129  ldr      x1, [x8]
L0130  add      x0, sp, #8
L0131  bl       ext_00128
L0132  cbnz     x21, L0135
L0133  mov      x0, x20
L0134  bl       ext_00132
L0135  mov      x0, x21
L0136  bl       ext_00131
L0137  bl       ext_00133

; 100294  SkillTriggleShootData::AddTarget(target, isMiss, isDead, inDir, DamageRatio)
L0000  sub      sp, sp, #0x90
L0001  str      x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x22, ext_00336
L0007  adrp     x26, ext_00332
L0008  ldrb     w8, [x22, #0x8e]
L0009  ldr      x26, [x26, #0x5e8]
L0010  mov      x19, x5
L0011  mov      x25, x4
L0012  mov      w23, w3
L0013  mov      w24, w2
L0014  mov      x21, x1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0028
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x5f8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x5e8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x2a0]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x22, #0x8e]
L0028  ldr      x0, [x26]
L0029  bl       ext_00030
L0030  cbz      x0, L0083
L0031  adrp     x8, ext_00332
L0032  ldr      x8, [x8, #0x5f8]
L0033  ldr      x1, [x8]
L0034  bl       ext_00058
L0035  ldr      x8, [x25, #0x10]
L0036  ldr      q0, [x25]
L0037  str      x8, [sp, #0x30]
L0038  str      q0, [sp, #0x20]
L0039  cbz      x0, L0083
L0040  ldr      q0, [sp, #0x20]
L0041  ldr      x8, [sp, #0x30]
L0042  and      w2, w24, #1
L0043  and      w3, w23, #1
L0044  mov      x4, sp
L0045  mov      x1, x21
L0046  mov      x5, x19
L0047  mov      x6, xzr
L0048  mov      x22, x0
L0049  str      q0, [sp]
L0050  str      x8, [sp, #0x10]
L0051  bl       SkillShootTargetData::Set
L0052  ldr      x0, [x20, #0x10]
L0053  cbz      x0, L0083
L0054  adrp     x9, ext_00332
L0055  ldr      x9, [x9, #0x2a0]
L0056  ldr      w10, [x0, #0x1c]
L0057  ldr      x8, [x0, #0x10]
L0058  ldr      x9, [x9]
L0059  add      w10, w10, #1
L0060  str      w10, [x0, #0x1c]
L0061  cbz      x8, L0083
L0062  ldrsw    x10, [x0, #0x18]
L0063  ldr      w11, [x8, #0x18]
L0064  cmp      w10, w11
L0065  b.hs     L0071
L0066  add      w9, w10, #1
L0067  add      x8, x8, x10, lsl #3
L0068  str      w9, [x0, #0x18]
L0069  str      x22, [x8, #0x20]
L0070  b        L0076
L0071  ldr      x8, [x9, #0x20]
L0072  mov      x1, x22
L0073  ldr      x8, [x8, #0xc0]
L0074  ldr      x2, [x8, #0x70]
L0075  bl       ext_00075
L0076  ldp      x19, x30, [sp, #0x80]
L0077  ldp      x21, x20, [sp, #0x70]
L0078  ldp      x23, x22, [sp, #0x60]
L0079  ldp      x25, x24, [sp, #0x50]
L0080  ldr      x26, [sp, #0x40]
L0081  add      sp, sp, #0x90
L0082  ret
L0083  bl       ext_00011
