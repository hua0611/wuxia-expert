; 51070  C4Game.AnniversaryFlipSignMainUI::RefreshUI
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x20, ext_0000
L0008  adrp     x21, ext_0001
L0009  ldrb     w8, [x20, #0x727]
L0010  ldr      x21, [x21, #0xfa8]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0078
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xfa8]
L0015  bl       ext_0002
L0016  adrp     x0, ext_0003
L0017  ldr      x0, [x0, #0x890]
L0018  bl       ext_0002
L0019  adrp     x0, ext_0003
L0020  ldr      x0, [x0, #0x898]
L0021  bl       ext_0002
L0022  adrp     x0, ext_0003
L0023  ldr      x0, [x0, #0x8a0]
L0024  bl       ext_0002
L0025  adrp     x0, ext_0003
L0026  ldr      x0, [x0, #0x8a8]
L0027  bl       ext_0002
L0028  adrp     x0, ext_0003
L0029  ldr      x0, [x0, #0x8b0]
L0030  bl       ext_0002
L0031  adrp     x0, ext_0003
L0032  ldr      x0, [x0, #0x8b8]
L0033  bl       ext_0002
L0034  adrp     x0, ext_0003
L0035  ldr      x0, [x0, #0x8c0]
L0036  bl       ext_0002
L0037  adrp     x0, ext_0004
L0038  ldr      x0, [x0, #0x790]
L0039  bl       ext_0002
L0040  adrp     x0, ext_0003
L0041  ldr      x0, [x0, #0x8c8]
L0042  bl       ext_0002
L0043  adrp     x0, ext_0005
L0044  ldr      x0, [x0, #0x68]
L0045  bl       ext_0002
L0046  adrp     x0, ext_0006
L0047  ldr      x0, [x0, #0x2b8]
L0048  bl       ext_0002
L0049  adrp     x0, ext_0006
L0050  ldr      x0, [x0, #0x2c0]
L0051  bl       ext_0002
L0052  adrp     x0, ext_0004
L0053  ldr      x0, [x0, #0x798]
L0054  bl       ext_0002
L0055  adrp     x0, ext_0003
L0056  ldr      x0, [x0, #0x8d0]
L0057  bl       ext_0002
L0058  adrp     x0, ext_0003
L0059  ldr      x0, [x0, #0x8d8]
L0060  bl       ext_0002
L0061  adrp     x0, ext_0003
L0062  ldr      x0, [x0, #0x8e0]
L0063  bl       ext_0002
L0064  adrp     x0, ext_0007
L0065  ldr      x0, [x0, #0xb30]
L0066  bl       ext_0002
L0067  adrp     x0, ext_0003
L0068  ldr      x0, [x0, #0x8e8]
L0069  bl       ext_0002
L0070  adrp     x0, ext_0003
L0071  ldr      x0, [x0, #0x8f0]
L0072  bl       ext_0002
L0073  adrp     x0, ext_0003
L0074  ldr      x0, [x0, #0x8f8]
L0075  bl       ext_0002
L0076  mov      w8, #1
L0077  strb     w8, [x20, #0x727]
L0078  ldr      x0, [x21]
L0079  stp      xzr, xzr, [sp, #0x28]
L0080  str      xzr, [sp, #0x20]
L0081  bl       ext_0008
L0082  cbz      x0, L0249
L0083  mov      x1, xzr
L0084  bl       AnniversaryActDataMgr::GetAnniversaryFlipTaskCfg@M12790
L0085  str      x0, [x19, #0x198]
L0086  cbz      x0, L0272
L0087  ldr      w2, [x0, #0x18]
L0088  cbz      w2, L0272
L0089  adrp     x8, ext_0003
L0090  ldr      x8, [x8, #0x8e8]
L0091  ldr      x1, [x19, #0x1a8]
L0092  ldp      x3, x4, [x19, #0x120]
L0093  mov      x0, x19
L0094  ldr      x5, [x8]
L0095  bl       ext_0009
L0096  ldr      x8, [x19, #0x198]
L0097  cbz      x8, L0249
L0098  adrp     x22, ext_0003
L0099  adrp     x24, ext_0007
L0100  adrp     x26, ext_0003
L0101  adrp     x23, ext_0003
L0102  adrp     x29, ext_0003
L0103  adrp     x27, ext_0003
L0104  adrp     x28, ext_0004
L0105  adrp     x25, ext_0006
L0106  ldr      x22, [x22, #0x8d8]
L0107  ldr      x24, [x24, #0xb30]
L0108  ldr      x26, [x26, #0x8e0]
L0109  ldr      x23, [x23, #0x8a0]
L0110  ldr      x29, [x29, #0x8b0]
L0111  ldr      x27, [x27, #0x8d0]
L0112  ldr      x28, [x28, #0x798]
L0113  ldr      x25, [x25, #0x2c0]
L0114  mov      w20, wzr
L0115  ldr      w8, [x8, #0x18]
L0116  cmp      w20, w8
L0117  b.ge     L0130
L0118  ldr      x0, [x19, #0x1a8]
L0119  cbz      x0, L0249
L0120  ldr      x2, [x22]
L0121  mov      w1, w20
L0122  bl       ext_0010
L0123  cbz      x0, L0249
L0124  add      w20, w20, #1
L0125  mov      w1, w20
L0126  bl       AnniversaryFlipSignTaskItem::SetValue@M51084
L0127  ldr      x8, [x19, #0x198]
L0128  cbnz     x8, L0115
L0129  b        L0249
L0130  ldr      x0, [x24]
L0131  bl       ext_0011
L0132  ldr      x8, [x21]
L0133  mov      x20, x0
L0134  mov      x0, x8
L0135  bl       ext_0008
L0136  cbz      x0, L0249
L0137  cbz      x20, L0249
L0138  ldr      w1, [x0, #0x60]
L0139  mov      x0, x20
L0140  mov      x2, xzr
L0141  bl       ActivityDataMgr::GetActTaskGroupCfgByActId@M2728
L0142  str      x0, [x19, #0x1a0]
L0143  cbz      x0, L0272
L0144  ldr      w8, [x0, #0x18]
L0145  cbz      w8, L0272
L0146  ldr      x0, [x26]
L0147  bl       ext_0012
L0148  adrp     x8, ext_0003
L0149  ldr      x8, [x8, #0x8c0]
L0150  mov      x21, x0
L0151  ldr      x1, [x8]
L0152  bl       ext_0013
L0153  adrp     x8, ext_0003
L0154  ldr      x8, [x8, #0x890]
L0155  ldr      x0, [x8]
L0156  bl       ext_0012
L0157  mov      x1, xzr
L0158  mov      x20, x0
L0159  bl       ext_0014
L0160  ldr      x0, [x19, #0x1a0]
L0161  cbz      x0, L0249
L0162  adrp     x8, ext_0003
L0163  ldr      x8, [x8, #0x8b8]
L0164  ldr      x1, [x8]
L0165  add      x8, sp, #8
L0166  bl       ext_0015
L0167  ldur     q0, [sp, #8]
L0168  ldr      x8, [sp, #0x18]
L0169  str      q0, [sp, #0x20]
L0170  str      x8, [sp, #0x30]
L0171  ldr      x1, [x23]
L0172  add      x0, sp, #0x20
L0173  bl       ext_0016
L0174  tbz      w0, #0, L0206
L0175  ldr      x8, [sp, #0x30]
L0176  cbz      x8, L0283
L0177  ldr      w9, [x8, #0x18]
L0178  cmp      w9, #1
L0179  b.ne     L0203
L0180  cbz      x21, L0286
L0181  ldr      w11, [x21, #0x1c]
L0182  ldr      x9, [x21, #0x10]
L0183  ldr      x10, [x29]
L0184  add      w11, w11, #1
L0185  str      w11, [x21, #0x1c]
L0186  cbz      x9, L0280
L0187  ldrsw    x11, [x21, #0x18]
L0188  ldr      w12, [x9, #0x18]
L0189  cmp      w11, w12
L0190  b.hs     L0196
L0191  add      w10, w11, #1
L0192  add      x9, x9, x11, lsl #3
L0193  str      w10, [x21, #0x18]
L0194  str      x8, [x9, #0x20]
L0195  b        L0171
L0196  ldr      x9, [x10, #0x20]
L0197  ldr      x9, [x9, #0xc0]
L0198  ldr      x2, [x9, #0x70]
L0199  mov      x0, x21
L0200  mov      x1, x8
L0201  bl       ext_0017
L0202  b        L0171
L0203  cmp      w9, #2
L0204  csel     x20, x8, x20, eq
L0205  b        L0171
L0206  adrp     x8, ext_0003
L0207  ldr      x8, [x8, #0x898]
L0208  add      x0, sp, #0x20
L0209  ldr      x1, [x8]
L0210  bl       ext_0018
L0211  cbz      x21, L0249
L0212  adrp     x8, ext_0003
L0213  ldr      x1, [x19, #0x1b0]
L0214  ldr      w2, [x21, #0x18]
L0215  ldp      x3, x4, [x19, #0x138]
L0216  ldr      x8, [x8, #0x8f0]
L0217  mov      x0, x19
L0218  ldr      x5, [x8]
L0219  bl       ext_0009
L0220  ldr      x0, [x19, #0x1b0]
L0221  cbz      x0, L0249
L0222  mov      w22, wzr
L0223  ldr      w8, [x0, #0x18]
L0224  cmp      w22, w8
L0225  b.ge     L0250
L0226  ldr      x2, [x27]
L0227  mov      w1, w22
L0228  bl       ext_0010
L0229  ldr      x2, [x28]
L0230  mov      x23, x0
L0231  mov      x0, x21
L0232  mov      w1, w22
L0233  bl       ext_0010
L0234  ldr      x8, [x19, #0x1c8]
L0235  cbz      x8, L0249
L0236  ldr      x2, [x25]
L0237  mov      x24, x0
L0238  mov      x0, x8
L0239  mov      w1, w22
L0240  bl       ext_0019
L0241  cbz      x23, L0249
L0242  mov      x0, x23
L0243  mov      x1, x24
L0244  mov      w2, wzr
L0245  bl       AnnversaryFlipSignAwardItem::SetValue@M51093
L0246  ldr      x0, [x19, #0x1b0]
L0247  add      w22, w22, #1
L0248  cbnz     x0, L0223
L0249  bl       ext_0020
L0250  ldr      x21, [x19, #0x1b8]
L0251  cbnz     x21, L0261
L0252  adrp     x8, ext_0003
L0253  ldp      x1, x2, [x19, #0x140]
L0254  ldr      x8, [x8, #0x8f8]
L0255  mov      w3, #1
L0256  mov      x0, x19
L0257  ldr      x4, [x8]
L0258  bl       ext_0021
L0259  mov      x21, x0
L0260  str      x0, [x19, #0x1b8]
L0261  ldr      x0, [x19, #0x1c8]
L0262  cbz      x0, L0249
L0263  ldr      w8, [x0, #0x18]
L0264  ldr      x2, [x25]
L0265  sub      w1, w8, #1
L0266  bl       ext_0019
L0267  cbz      x21, L0249
L0268  mov      w2, #1
L0269  mov      x0, x21
L0270  mov      x1, x20
L0271  bl       AnnversaryFlipSignAwardItem::SetValue@M51093
L0272  ldp      x29, x30, [sp, #0x90]
L0273  ldp      x20, x19, [sp, #0x80]
L0274  ldp      x22, x21, [sp, #0x70]
L0275  ldp      x24, x23, [sp, #0x60]
L0276  ldp      x26, x25, [sp, #0x50]
L0277  ldp      x28, x27, [sp, #0x40]
L0278  add      sp, sp, #0xa0
L0279  ret
L0280  adrp     x24, ext_0003
L0281  ldr      x24, [x24, #0x898]
L0282  bl       ext_0020
L0283  adrp     x24, ext_0003
L0284  ldr      x24, [x24, #0x898]
L0285  bl       ext_0020
L0286  adrp     x24, ext_0003
L0287  ldr      x24, [x24, #0x898]
L0288  bl       ext_0020
L0289  b        L0294
L0290  b        L0294
L0291  b        L0292
L0292  adrp     x24, ext_0003
L0293  ldr      x24, [x24, #0x898]
L0294  mov      x22, x0
L0295  cmp      w1, #1
L0296  b.ne     L0307
L0297  mov      x0, x22
L0298  bl       ext_0022
L0299  ldr      x23, [x0]
L0300  bl       ext_0023
L0301  ldr      x1, [x24]
L0302  add      x0, sp, #0x20
L0303  bl       ext_0018
L0304  cbz      x23, L0211
L0305  mov      x0, x23
L0306  bl       ext_0024
L0307  mov      x23, xzr
L0308  b        L0310
L0309  mov      x22, x0
L0310  ldr      x1, [x24]
L0311  add      x0, sp, #0x20
L0312  bl       ext_0018
L0313  cbnz     x23, L0316
L0314  mov      x0, x22
L0315  bl       ext_0025
L0316  mov      x0, x23
L0317  bl       ext_0024
L0318  bl       ext_0026
