; 28534  C4Game.CommResultWinRewardCom::Init
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_0000
L0005  ldrb     w8, [x21, #0x23]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0050
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xe00]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0003
L0013  ldr      x0, [x0, #0x68]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xe10]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0003
L0019  ldr      x0, [x0, #0xe8]
L0020  bl       ext_0002
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xe18]
L0023  bl       ext_0002
L0024  adrp     x0, ext_0003
L0025  ldr      x0, [x0, #0x80]
L0026  bl       ext_0002
L0027  adrp     x0, ext_0005
L0028  ldr      x0, [x0, #0xbf0]
L0029  bl       ext_0002
L0030  adrp     x0, ext_0004
L0031  ldr      x0, [x0, #0xe20]
L0032  bl       ext_0002
L0033  adrp     x0, ext_0003
L0034  ldr      x0, [x0, #0xe0]
L0035  bl       ext_0002
L0036  adrp     x0, ext_0004
L0037  ldr      x0, [x0, #0xe28]
L0038  bl       ext_0002
L0039  adrp     x0, ext_0004
L0040  ldr      x0, [x0, #0xe30]
L0041  bl       ext_0002
L0042  adrp     x0, ext_0004
L0043  ldr      x0, [x0, #0xe38]
L0044  bl       ext_0002
L0045  adrp     x0, ext_0006
L0046  ldr      x0, [x0, #0xc70]
L0047  bl       ext_0002
L0048  mov      w8, #1
L0049  strb     w8, [x21, #0x23]
L0050  mov      x0, x19
L0051  str      x20, [x19, #0xc0]
L0052  bl       CommResultWinRewardCom::SetTip@M28536
L0053  ldr      x8, [x19, #0xc0]
L0054  cbz      x8, L0212
L0055  ldr      x0, [x8, #0x68]
L0056  mov      x1, xzr
L0057  bl       ext_0007
L0058  ldr      x8, [x19, #0x100]
L0059  tbz      w0, #0, L0070
L0060  cbz      x8, L0212
L0061  adrp     x10, ext_0006
L0062  ldr      x9, [x8]
L0063  ldr      x10, [x10, #0xc70]
L0064  mov      x0, x8
L0065  ldr      x2, [x9, #0x5f0]
L0066  ldr      x1, [x10]
L0067  ldr      x10, [x9, #0x5e8]
L0068  blr      x10
L0069  b        L0079
L0070  ldr      x9, [x19, #0xc0]
L0071  cbz      x9, L0212
L0072  cbz      x8, L0212
L0073  ldr      x10, [x8]
L0074  ldr      x1, [x9, #0x68]
L0075  mov      x0, x8
L0076  ldr      x9, [x10, #0x5e8]
L0077  ldr      x2, [x10, #0x5f0]
L0078  blr      x9
L0079  adrp     x8, ext_0003
L0080  ldr      x8, [x8, #0xe0]
L0081  adrp     x21, ext_0003
L0082  ldr      x0, [x8]
L0083  ldr      x21, [x21, #0xe8]
L0084  bl       ext_0008
L0085  ldr      x1, [x21]
L0086  mov      x21, x0
L0087  bl       ext_0009
L0088  str      x21, [x19, #0xb8]
L0089  str      wzr, [x19, #0xe0]
L0090  cbz      x20, L0212
L0091  adrp     x23, ext_0005
L0092  ldr      x0, [x20, #0x30]
L0093  ldr      x23, [x23, #0xbf0]
L0094  cbz      x0, L0138
L0095  mov      w1, #1
L0096  mov      x2, xzr
L0097  bl       BootyHelper::GetBootyBaseShowDataList@M22047
L0098  cbz      x0, L0212
L0099  mov      x20, x0
L0100  ldr      x0, [x0, #0x10]
L0101  cbz      x0, L0212
L0102  adrp     x24, ext_0003
L0103  ldr      x24, [x24, #0x68]
L0104  mov      w22, wzr
L0105  ldr      w8, [x0, #0x18]
L0106  ldr      x21, [x19, #0xb8]
L0107  cmp      w22, w8
L0108  b.ge     L0138
L0109  ldr      x2, [x23]
L0110  mov      w1, w22
L0111  bl       ext_0010
L0112  cbz      x21, L0212
L0113  ldr      w10, [x21, #0x1c]
L0114  ldr      x8, [x21, #0x10]
L0115  ldr      x9, [x24]
L0116  add      w10, w10, #1
L0117  str      w10, [x21, #0x1c]
L0118  cbz      x8, L0212
L0119  ldrsw    x10, [x21, #0x18]
L0120  ldr      w11, [x8, #0x18]
L0121  mov      x1, x0
L0122  cmp      w10, w11
L0123  b.hs     L0129
L0124  add      w9, w10, #1
L0125  add      x8, x8, x10, lsl #3
L0126  str      w9, [x21, #0x18]
L0127  str      x1, [x8, #0x20]
L0128  b        L0134
L0129  ldr      x8, [x9, #0x20]
L0130  mov      x0, x21
L0131  ldr      x8, [x8, #0xc0]
L0132  ldr      x2, [x8, #0x70]
L0133  bl       ext_0011
L0134  ldr      x0, [x20, #0x10]
L0135  add      w22, w22, #1
L0136  cbnz     x0, L0105
L0137  b        L0212
L0138  adrp     x24, ext_0004
L0139  ldr      x24, [x24, #0xe30]
L0140  ldr      x0, [x24]
L0141  ldr      w8, [x0, #0xe0]
L0142  cbnz     w8, L0145
L0143  bl       ext_0012
L0144  ldr      x0, [x24]
L0145  ldr      x8, [x0, #0xb8]
L0146  ldr      x20, [x8, #8]
L0147  cbnz     x20, L0168
L0148  adrp     x25, ext_0001
L0149  adrp     x20, ext_0004
L0150  ldr      w8, [x0, #0xe0]
L0151  ldr      x25, [x25, #0xe00]
L0152  ldr      x20, [x20, #0xe28]
L0153  cbnz     w8, L0156
L0154  bl       ext_0012
L0155  ldr      x0, [x24]
L0156  ldr      x8, [x0, #0xb8]
L0157  ldr      x0, [x25]
L0158  ldr      x22, [x8]
L0159  bl       ext_0008
L0160  ldr      x2, [x20]
L0161  mov      x1, x22
L0162  mov      x3, xzr
L0163  mov      x20, x0
L0164  bl       ext_0013
L0165  ldr      x8, [x24]
L0166  ldr      x8, [x8, #0xb8]
L0167  str      x20, [x8, #8]
L0168  cbz      x21, L0212
L0169  adrp     x8, ext_0001
L0170  ldr      x8, [x8, #0xe10]
L0171  mov      x0, x21
L0172  mov      x1, x20
L0173  ldr      x2, [x8]
L0174  bl       ext_0014
L0175  ldr      x8, [x19, #0xb8]
L0176  cbz      x8, L0212
L0177  adrp     x9, ext_0004
L0178  ldr      x9, [x9, #0xe38]
L0179  ldr      x1, [x19, #0xb0]
L0180  ldr      w2, [x8, #0x18]
L0181  ldp      x3, x4, [x19, #0xf0]
L0182  ldr      x5, [x9]
L0183  mov      x0, x19
L0184  bl       ext_0015
L0185  ldr      x0, [x19, #0xb0]
L0186  cbz      x0, L0212
L0187  adrp     x22, ext_0004
L0188  ldr      x22, [x22, #0xe20]
L0189  mov      w20, wzr
L0190  ldr      w8, [x0, #0x18]
L0191  cmp      w20, w8
L0192  b.ge     L0213
L0193  ldr      x2, [x22]
L0194  mov      w1, w20
L0195  bl       ext_0010
L0196  ldr      x8, [x19, #0xb8]
L0197  cbz      x8, L0212
L0198  ldr      x2, [x23]
L0199  mov      x21, x0
L0200  mov      x0, x8
L0201  mov      w1, w20
L0202  bl       ext_0010
L0203  cbz      x21, L0212
L0204  ldr      w3, [x19, #0xe0]
L0205  mov      x1, x0
L0206  mov      x0, x21
L0207  mov      w2, w20
L0208  bl       CommResultWinRewardItem::Init@M28548
L0209  ldr      x0, [x19, #0xb0]
L0210  add      w20, w20, #1
L0211  cbnz     x0, L0190
L0212  bl       ext_0016
L0213  mov      w8, #1
L0214  strb     w8, [x19, #0xdc]
L0215  ldp      x19, x30, [sp, #0x30]
L0216  ldp      x21, x20, [sp, #0x20]
L0217  ldp      x23, x22, [sp, #0x10]
L0218  ldp      x25, x24, [sp], #0x40
L0219  ret
