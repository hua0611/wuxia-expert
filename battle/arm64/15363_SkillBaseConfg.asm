; 102890  SkillBaseConfg::.ctor()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x20, ext_00018
L0006  adrp     x24, ext_00184
L0007  adrp     x22, ext_00184
L0008  ldrb     w8, [x21, #0xc0b]
L0009  ldr      x20, [x20, #0xf00]
L0010  ldr      x24, [x24, #0x850]
L0011  ldr      x22, [x22, #0x858]
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xea8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x850]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x858]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xc0b]
L0028  mov      x0, x19
L0029  mov      x1, xzr
L0030  bl       ext_00015
L0031  ldr      x0, [x20]
L0032  mov      w1, #2
L0033  bl       ext_00007
L0034  str      x0, [x19, #0x18]
L0035  ldr      x0, [x24]
L0036  mov      w1, #0xa
L0037  bl       ext_00007
L0038  str      x0, [x19, #0x50]
L0039  mov      x20, x0
L0040  ldr      x0, [x22]
L0041  bl       ext_00004
L0042  mov      x1, xzr
L0043  mov      x21, x0
L0044  bl       ext_00015
L0045  cbz      x20, L0104
L0046  adrp     x23, ext_00018
L0047  ldr      x23, [x23, #0xea8]
L0048  mov      w25, #4
L0049  cbz      x21, L0055
L0050  ldr      x8, [x20]
L0051  mov      x0, x21
L0052  ldr      x1, [x8, #0x40]
L0053  bl       ext_00019
L0054  cbz      x0, L0115
L0055  ldr      w8, [x20, #0x18]
L0056  sub      x9, x25, #4
L0057  cmp      x9, x8
L0058  b.hs     L0114
L0059  cmp      x25, #0xd
L0060  str      x21, [x20, x25, lsl #3]
L0061  b.eq     L0071
L0062  ldr      x0, [x22]
L0063  ldr      x20, [x19, #0x50]
L0064  bl       ext_00004
L0065  mov      x1, xzr
L0066  mov      x21, x0
L0067  bl       ext_00015
L0068  add      x25, x25, #1
L0069  cbnz     x20, L0049
L0070  b        L0104
L0071  ldr      x0, [x24]
L0072  mov      w1, #0xa
L0073  bl       ext_00007
L0074  str      x0, [x19, #0x58]
L0075  mov      x20, x0
L0076  ldr      x0, [x22]
L0077  bl       ext_00004
L0078  mov      x1, xzr
L0079  mov      x21, x0
L0080  bl       ext_00015
L0081  cbz      x20, L0104
L0082  mov      w24, #4
L0083  cbz      x21, L0089
L0084  ldr      x8, [x20]
L0085  mov      x0, x21
L0086  ldr      x1, [x8, #0x40]
L0087  bl       ext_00019
L0088  cbz      x0, L0115
L0089  ldr      w8, [x20, #0x18]
L0090  sub      x9, x24, #4
L0091  cmp      x9, x8
L0092  b.hs     L0114
L0093  cmp      x24, #0xd
L0094  str      x21, [x20, x24, lsl #3]
L0095  b.eq     L0105
L0096  ldr      x0, [x22]
L0097  ldr      x20, [x19, #0x58]
L0098  bl       ext_00004
L0099  mov      x1, xzr
L0100  mov      x21, x0
L0101  bl       ext_00015
L0102  add      x24, x24, #1
L0103  cbnz     x20, L0083
L0104  bl       ext_00011
L0105  ldr      x0, [x23]
L0106  mov      w1, #0xa
L0107  bl       ext_00007
L0108  str      x0, [x19, #0x60]
L0109  ldp      x19, x30, [sp, #0x30]
L0110  ldp      x21, x20, [sp, #0x20]
L0111  ldp      x23, x22, [sp, #0x10]
L0112  ldp      x25, x24, [sp], #0x40
L0113  ret
L0114  bl       ext_00012
L0115  bl       ext_00020
L0116  mov      x1, xzr
L0117  bl       ext_00021

; 102891  SkillBaseConfg::pack(destBuf, cutVer, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc0c]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc0c]
L0013  cbz      x19, L0170
L0014  ldr      w1, [x20, #0x10]
L0015  mov      x0, x19
L0016  mov      x2, xzr
L0017  bl       ext_00558
L0018  cbnz     w0, L0159
L0019  adrp     x21, ext_00001
L0020  ldr      x21, [x21, #0x698]
L0021  mov      x22, xzr
L0022  ldr      x8, [x20, #0x18]
L0023  cbz      x8, L0170
L0024  ldr      w9, [x8, #0x18]
L0025  cmp      x22, x9
L0026  b.hs     L0171
L0027  add      x8, x8, x22
L0028  ldrb     w1, [x8, #0x20]
L0029  mov      x0, x19
L0030  mov      x2, xzr
L0031  bl       ext_00557
L0032  cbnz     w0, L0159
L0033  add      x22, x22, #1
L0034  cmp      x22, #2
L0035  b.ne     L0022
L0036  ldr      w1, [x20, #0x20]
L0037  mov      x0, x19
L0038  mov      x2, xzr
L0039  bl       ext_00558
L0040  cbnz     w0, L0159
L0041  ldrb     w1, [x20, #0x24]
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00557
L0045  cbnz     w0, L0159
L0046  ldrb     w1, [x20, #0x25]
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  bl       ext_00557
L0050  cbnz     w0, L0159
L0051  ldr      x0, [x21]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      x1, [x20, #0x28]
L0056  mov      x0, x19
L0057  mov      x2, xzr
L0058  bl       ext_00563
L0059  cbnz     w0, L0159
L0060  ldr      w1, [x20, #0x30]
L0061  mov      x0, x19
L0062  mov      x2, xzr
L0063  bl       ext_00558
L0064  cbnz     w0, L0159
L0065  ldrb     w1, [x20, #0x34]
L0066  mov      x0, x19
L0067  mov      x2, xzr
L0068  bl       ext_00557
L0069  cbnz     w0, L0159
L0070  ldr      x0, [x21]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0074
L0073  bl       ext_00016
L0074  ldr      x1, [x20, #0x38]
L0075  mov      x0, x19
L0076  mov      x2, xzr
L0077  bl       ext_00563
L0078  cbnz     w0, L0159
L0079  ldr      w1, [x20, #0x40]
L0080  mov      x0, x19
L0081  mov      x2, xzr
L0082  bl       ext_00558
L0083  cbnz     w0, L0159
L0084  ldr      x0, [x21]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0088
L0087  bl       ext_00016
L0088  ldr      x1, [x20, #0x48]
L0089  mov      x0, x19
L0090  mov      x2, xzr
L0091  bl       ext_00563
L0092  cbnz     w0, L0159
L0093  mov      w22, wzr
L0094  ldr      x8, [x20, #0x50]
L0095  cbz      x8, L0170
L0096  ldr      w9, [x8, #0x18]
L0097  cmp      w22, w9
L0098  b.hs     L0171
L0099  add      x8, x8, w22, sxtw #3
L0100  ldr      x0, [x8, #0x20]
L0101  cbz      x0, L0170
L0102  mov      w2, #1
L0103  mov      x1, x19
L0104  bl       SkillAttrDamageData::pack
L0105  cbnz     w0, L0159
L0106  add      w22, w22, #1
L0107  cmp      w22, #0xa
L0108  b.ne     L0094
L0109  mov      w22, #4
L0110  ldr      x8, [x20, #0x58]
L0111  cbz      x8, L0170
L0112  ldr      w9, [x8, #0x18]
L0113  sub      x10, x22, #4
L0114  cmp      w10, w9
L0115  b.hs     L0171
L0116  ldr      x0, [x8, x22, lsl #3]
L0117  cbz      x0, L0170
L0118  mov      w2, #1
L0119  mov      x1, x19
L0120  bl       SkillAttrDamageData::pack
L0121  cbnz     w0, L0159
L0122  add      x22, x22, #1
L0123  cmp      w22, #0xe
L0124  b.ne     L0110
L0125  mov      x22, xzr
L0126  ldr      x8, [x20, #0x60]
L0127  cbz      x8, L0170
L0128  ldr      w9, [x8, #0x18]
L0129  cmp      x22, x9
L0130  b.hs     L0171
L0131  add      x8, x8, x22, lsl #2
L0132  ldr      w1, [x8, #0x20]
L0133  mov      x0, x19
L0134  mov      x2, xzr
L0135  bl       ext_00560
L0136  cbnz     w0, L0159
L0137  add      x22, x22, #1
L0138  cmp      x22, #0xa
L0139  b.ne     L0126
L0140  ldr      x0, [x21]
L0141  ldr      w8, [x0, #0xe0]
L0142  cbnz     w8, L0144
L0143  bl       ext_00016
L0144  ldr      x1, [x20, #0x68]
L0145  mov      x0, x19
L0146  mov      x2, xzr
L0147  bl       ext_00563
L0148  cbnz     w0, L0159
L0149  ldr      w1, [x20, #0x70]
L0150  mov      x0, x19
L0151  mov      x2, xzr
L0152  bl       ext_00560
L0153  cbnz     w0, L0159
L0154  ldr      w1, [x20, #0x74]
L0155  mov      x0, x19
L0156  mov      x2, xzr
L0157  bl       ext_00560
L0158  cbz      w0, L0163
L0159  ldp      x19, x30, [sp, #0x20]
L0160  ldp      x21, x20, [sp, #0x10]
L0161  ldr      x22, [sp], #0x30
L0162  ret
L0163  ldrb     w1, [x20, #0x78]
L0164  mov      x0, x19
L0165  ldp      x19, x30, [sp, #0x20]
L0166  ldp      x21, x20, [sp, #0x10]
L0167  mov      x2, xzr
L0168  ldr      x22, [sp], #0x30
L0169  b        ext_00557
L0170  bl       ext_00011
L0171  bl       ext_00012

; 102892  SkillBaseConfg::unpack(srcBuf, cutVer, stack)
L0000  sub      sp, sp, #0x50
L0001  stp      x22, xzr, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  stp      xzr, xzr, [sp, #0x10]
L0005  str      xzr, [sp, #8]
L0006  cbz      x1, L0154
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  add      x1, x0, #0x10
L0010  mov      x0, x19
L0011  mov      x2, xzr
L0012  bl       ext_00373
L0013  cbnz     w0, L0149
L0014  mov      x21, xzr
L0015  ldr      x8, [x20, #0x18]
L0016  cbz      x8, L0154
L0017  ldr      w9, [x8, #0x18]
L0018  cmp      x21, x9
L0019  b.hs     L0155
L0020  add      x8, x8, x21
L0021  add      x1, x8, #0x20
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00559
L0025  cbnz     w0, L0149
L0026  add      x21, x21, #1
L0027  cmp      x21, #2
L0028  b.ne     L0015
L0029  add      x1, x20, #0x20
L0030  mov      x0, x19
L0031  mov      x2, xzr
L0032  bl       ext_00373
L0033  cbnz     w0, L0149
L0034  add      x1, x20, #0x24
L0035  mov      x0, x19
L0036  mov      x2, xzr
L0037  bl       ext_00559
L0038  cbnz     w0, L0149
L0039  add      x1, x20, #0x25
L0040  mov      x0, x19
L0041  mov      x2, xzr
L0042  bl       ext_00559
L0043  cbnz     w0, L0149
L0044  add      x1, sp, #0x28
L0045  mov      x0, x19
L0046  mov      x2, xzr
L0047  bl       ext_00564
L0048  ldr      x8, [sp, #0x28]
L0049  str      x8, [x20, #0x28]
L0050  cbnz     w0, L0149
L0051  add      x1, x20, #0x30
L0052  mov      x0, x19
L0053  mov      x2, xzr
L0054  bl       ext_00373
L0055  cbnz     w0, L0149
L0056  add      x1, x20, #0x34
L0057  mov      x0, x19
L0058  mov      x2, xzr
L0059  bl       ext_00559
L0060  cbnz     w0, L0149
L0061  add      x1, sp, #0x18
L0062  mov      x0, x19
L0063  mov      x2, xzr
L0064  bl       ext_00564
L0065  ldr      x8, [sp, #0x18]
L0066  str      x8, [x20, #0x38]
L0067  cbnz     w0, L0149
L0068  add      x1, x20, #0x40
L0069  mov      x0, x19
L0070  mov      x2, xzr
L0071  bl       ext_00373
L0072  cbnz     w0, L0149
L0073  add      x1, sp, #0x10
L0074  mov      x0, x19
L0075  mov      x2, xzr
L0076  bl       ext_00564
L0077  ldr      x8, [sp, #0x10]
L0078  str      x8, [x20, #0x48]
L0079  cbnz     w0, L0149
L0080  mov      w21, wzr
L0081  ldr      x8, [x20, #0x50]
L0082  cbz      x8, L0154
L0083  ldr      w9, [x8, #0x18]
L0084  cmp      w21, w9
L0085  b.hs     L0155
L0086  add      x8, x8, w21, sxtw #3
L0087  ldr      x0, [x8, #0x20]
L0088  cbz      x0, L0154
L0089  mov      w2, #1
L0090  mov      x1, x19
L0091  bl       SkillAttrDamageData::unpack
L0092  cbnz     w0, L0149
L0093  add      w21, w21, #1
L0094  cmp      w21, #0xa
L0095  b.ne     L0081
L0096  mov      w21, #4
L0097  ldr      x8, [x20, #0x58]
L0098  cbz      x8, L0154
L0099  ldr      w9, [x8, #0x18]
L0100  sub      x10, x21, #4
L0101  cmp      w10, w9
L0102  b.hs     L0155
L0103  ldr      x0, [x8, x21, lsl #3]
L0104  cbz      x0, L0154
L0105  mov      w2, #1
L0106  mov      x1, x19
L0107  bl       SkillAttrDamageData::unpack
L0108  cbnz     w0, L0149
L0109  add      x21, x21, #1
L0110  cmp      w21, #0xe
L0111  b.ne     L0097
L0112  mov      x21, xzr
L0113  mov      w22, #0x20
L0114  ldr      x8, [x20, #0x60]
L0115  cbz      x8, L0154
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      x21, x9
L0118  b.hs     L0155
L0119  add      x1, x8, x22
L0120  mov      x0, x19
L0121  mov      x2, xzr
L0122  bl       ext_00561
L0123  cbnz     w0, L0149
L0124  add      x21, x21, #1
L0125  cmp      x21, #0xa
L0126  add      x22, x22, #4
L0127  b.ne     L0114
L0128  add      x1, sp, #8
L0129  mov      x0, x19
L0130  mov      x2, xzr
L0131  bl       ext_00564
L0132  ldr      x8, [sp, #8]
L0133  str      x8, [x20, #0x68]
L0134  cbnz     w0, L0149
L0135  add      x1, x20, #0x70
L0136  mov      x0, x19
L0137  mov      x2, xzr
L0138  bl       ext_00561
L0139  cbnz     w0, L0149
L0140  add      x1, x20, #0x74
L0141  mov      x0, x19
L0142  mov      x2, xzr
L0143  bl       ext_00561
L0144  cbnz     w0, L0149
L0145  add      x1, x20, #0x78
L0146  mov      x0, x19
L0147  mov      x2, xzr
L0148  bl       ext_00559
L0149  ldp      x19, x30, [sp, #0x40]
L0150  ldp      x21, x20, [sp, #0x30]
L0151  ldr      x22, [sp, #0x20]
L0152  add      sp, sp, #0x50
L0153  ret
L0154  bl       ext_00011
L0155  bl       ext_00012
