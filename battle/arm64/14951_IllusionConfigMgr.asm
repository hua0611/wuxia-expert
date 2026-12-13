; 100795  IllusionConfigMgr::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x26, ext_00137
L0007  adrp     x20, ext_00137
L0008  adrp     x24, ext_00137
L0009  adrp     x22, ext_00137
L0010  adrp     x21, ext_00137
L0011  adrp     x23, ext_00137
L0012  ldr      x26, [x26, #0xea8]
L0013  ldrb     w8, [x25, #0x818]
L0014  ldr      x20, [x20, #0xeb0]
L0015  ldr      x24, [x24, #0xeb8]
L0016  ldr      x22, [x22, #0xec0]
L0017  ldr      x21, [x21, #0xec8]
L0018  ldr      x23, [x23, #0xed0]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0059
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0xed8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00137
L0025  ldr      x0, [x0, #0xee0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0xec8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00137
L0031  ldr      x0, [x0, #0xee8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00137
L0034  ldr      x0, [x0, #0xef0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0xeb0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00137
L0040  ldr      x0, [x0, #0xec0]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00137
L0043  ldr      x0, [x0, #0xea8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00137
L0046  ldr      x0, [x0, #0xeb8]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00137
L0049  ldr      x0, [x0, #0xef8]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00137
L0052  ldr      x0, [x0, #0xf00]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00137
L0055  ldr      x0, [x0, #0xed0]
L0056  bl       ext_00002
L0057  mov      w8, #1
L0058  strb     w8, [x25, #0x818]
L0059  ldr      x0, [x26]
L0060  bl       ext_00004
L0061  ldr      x1, [x20]
L0062  mov      x20, x0
L0063  bl       ext_00395
L0064  str      x20, [x19, #0x10]
L0065  ldr      x0, [x24]
L0066  bl       ext_00004
L0067  ldr      x1, [x22]
L0068  mov      x20, x0
L0069  bl       ext_00383
L0070  str      x20, [x19, #0x18]
L0071  ldr      x1, [x21]
L0072  mov      x0, x19
L0073  bl       ext_00167
L0074  ldr      x0, [x23]
L0075  ldr      x20, [x19, #0x10]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0080
L0078  bl       ext_00016
L0079  ldr      x0, [x23]
L0080  ldr      x8, [x0, #0xb8]
L0081  ldr      x21, [x8, #8]
L0082  cbnz     x21, L0103
L0083  adrp     x24, ext_00137
L0084  adrp     x21, ext_00137
L0085  ldr      w8, [x0, #0xe0]
L0086  ldr      x24, [x24, #0xee0]
L0087  ldr      x21, [x21, #0xef8]
L0088  cbnz     w8, L0091
L0089  bl       ext_00016
L0090  ldr      x0, [x23]
L0091  ldr      x8, [x0, #0xb8]
L0092  ldr      x0, [x24]
L0093  ldr      x22, [x8]
L0094  bl       ext_00004
L0095  ldr      x2, [x21]
L0096  mov      x1, x22
L0097  mov      x3, xzr
L0098  mov      x21, x0
L0099  bl       ext_00391
L0100  ldr      x8, [x23]
L0101  ldr      x8, [x8, #0xb8]
L0102  str      x21, [x8, #8]
L0103  cbz      x20, L0151
L0104  adrp     x8, ext_00137
L0105  ldr      x8, [x8, #0xef0]
L0106  mov      x0, x20
L0107  mov      x1, x21
L0108  ldr      x2, [x8]
L0109  bl       ext_00401
L0110  ldr      x0, [x23]
L0111  ldr      x19, [x19, #0x18]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0116
L0114  bl       ext_00016
L0115  ldr      x0, [x23]
L0116  ldr      x8, [x0, #0xb8]
L0117  ldr      x20, [x8, #0x10]
L0118  cbnz     x20, L0139
L0119  adrp     x22, ext_00137
L0120  adrp     x20, ext_00137
L0121  ldr      w8, [x0, #0xe0]
L0122  ldr      x22, [x22, #0xed8]
L0123  ldr      x20, [x20, #0xf00]
L0124  cbnz     w8, L0127
L0125  bl       ext_00016
L0126  ldr      x0, [x23]
L0127  ldr      x8, [x0, #0xb8]
L0128  ldr      x0, [x22]
L0129  ldr      x21, [x8]
L0130  bl       ext_00004
L0131  ldr      x2, [x20]
L0132  mov      x1, x21
L0133  mov      x3, xzr
L0134  mov      x20, x0
L0135  bl       ext_00376
L0136  ldr      x8, [x23]
L0137  ldr      x8, [x8, #0xb8]
L0138  str      x20, [x8, #0x10]
L0139  cbz      x19, L0151
L0140  adrp     x8, ext_00137
L0141  ldr      x8, [x8, #0xee8]
L0142  mov      x0, x19
L0143  mov      x1, x20
L0144  ldp      x19, x30, [sp, #0x40]
L0145  ldr      x2, [x8]
L0146  ldp      x21, x20, [sp, #0x30]
L0147  ldp      x23, x22, [sp, #0x20]
L0148  ldp      x25, x24, [sp, #0x10]
L0149  ldr      x26, [sp], #0x50
L0150  b        ext_00385
L0151  bl       ext_00011

; 100796  IllusionConfigMgr::GetIllusionUpStarConfig(illusionID, star)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00137
L0006  ldrb     w8, [x23, #0x819]
L0007  ldr      x22, [x22, #0x480]
L0008  mov      w19, w2
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x480]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0xf08]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x819]
L0020  ldr      x0, [x22]
L0021  str      xzr, [sp, #8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      x0, [x21, #0x10]
L0026  cbz      x0, L0041
L0027  adrp     x8, ext_00137
L0028  ldr      x8, [x8, #0xf08]
L0029  mov      w1, w19
L0030  bfi      x1, x20, #0x20, #0x20
L0031  add      x2, sp, #8
L0032  ldr      x4, [x8]
L0033  mov      w3, wzr
L0034  bl       ext_00398
L0035  ldr      x0, [sp, #8]
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  add      sp, sp, #0x40
L0040  ret
L0041  bl       ext_00011

; 100797  IllusionConfigMgr::GetOpenAnimTime(illusionId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x81a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0xf10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x81a]
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0x698]
L0018  str      xzr, [sp, #8]
L0019  cbz      w19, L0034
L0020  ldr      x0, [x20, #0x18]
L0021  cbz      x0, L0046
L0022  adrp     x8, ext_00137
L0023  ldr      x8, [x8, #0xf10]
L0024  add      x2, sp, #8
L0025  mov      w1, w19
L0026  mov      w3, wzr
L0027  ldr      x4, [x8]
L0028  bl       ext_00387
L0029  tbz      w0, #0, L0034
L0030  ldr      x8, [sp, #8]
L0031  cbz      x8, L0046
L0032  add      x8, x8, #0x18
L0033  b        L0041
L0034  ldr      x0, [x21]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x21]
L0039  ldr      x8, [x0, #0xb8]
L0040  add      x8, x8, #0x30
L0041  ldr      x0, [x8]
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  add      sp, sp, #0x30
L0045  ret
L0046  bl       ext_00011
