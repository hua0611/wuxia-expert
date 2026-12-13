; 100737  FenceConfigMgr::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  adrp     x24, ext_00137
L0008  adrp     x20, ext_00137
L0009  adrp     x21, ext_00137
L0010  adrp     x29, ext_00137
L0011  adrp     x28, ext_00137
L0012  adrp     x27, ext_00137
L0013  adrp     x26, ext_00137
L0014  adrp     x25, ext_00137
L0015  adrp     x23, ext_00137
L0016  ldr      x24, [x24, #0x9c8]
L0017  ldr      x20, [x20, #0x9d0]
L0018  ldr      x21, [x21, #0x9d8]
L0019  ldr      x29, [x29, #0x9e0]
L0020  ldr      x28, [x28, #0x9e8]
L0021  ldr      x27, [x27, #0x9f0]
L0022  ldr      x26, [x26, #0x9f8]
L0023  ldrb     w8, [x22, #0x7f8]
L0024  ldr      x25, [x25, #0xa00]
L0025  ldr      x23, [x23, #0xa08]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0111
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0xa10]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00137
L0032  ldr      x0, [x0, #0xa18]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00137
L0035  ldr      x0, [x0, #0xa20]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00137
L0038  ldr      x0, [x0, #0xa28]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00137
L0041  ldr      x0, [x0, #0xa30]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00137
L0044  ldr      x0, [x0, #0xa38]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00137
L0047  ldr      x0, [x0, #0xa40]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00137
L0050  ldr      x0, [x0, #0xa48]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00137
L0053  ldr      x0, [x0, #0x9e0]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00137
L0056  ldr      x0, [x0, #0x9f0]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00137
L0059  ldr      x0, [x0, #0x9d8]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00137
L0062  ldr      x0, [x0, #0x9e8]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00137
L0065  ldr      x0, [x0, #0xa50]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00137
L0068  ldr      x0, [x0, #0xa58]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00137
L0071  ldr      x0, [x0, #0xa60]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00137
L0074  ldr      x0, [x0, #0xa00]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00137
L0077  ldr      x0, [x0, #0xa68]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00137
L0080  ldr      x0, [x0, #0x9d0]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00137
L0083  ldr      x0, [x0, #0x9f8]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00137
L0086  ldr      x0, [x0, #0x9c8]
L0087  bl       ext_00002
L0088  adrp     x0, ext_00137
L0089  ldr      x0, [x0, #0xa70]
L0090  bl       ext_00002
L0091  adrp     x0, ext_00137
L0092  ldr      x0, [x0, #0xa78]
L0093  bl       ext_00002
L0094  adrp     x0, ext_00137
L0095  ldr      x0, [x0, #0xa80]
L0096  bl       ext_00002
L0097  adrp     x0, ext_00137
L0098  ldr      x0, [x0, #0xa88]
L0099  bl       ext_00002
L0100  adrp     x0, ext_00137
L0101  ldr      x0, [x0, #0xa90]
L0102  bl       ext_00002
L0103  adrp     x0, ext_00137
L0104  ldr      x0, [x0, #0xa98]
L0105  bl       ext_00002
L0106  adrp     x0, ext_00137
L0107  ldr      x0, [x0, #0xa08]
L0108  bl       ext_00002
L0109  mov      w8, #1
L0110  strb     w8, [x22, #0x7f8]
L0111  ldr      x0, [x24]
L0112  bl       ext_00004
L0113  ldr      x1, [x20]
L0114  mov      x20, x0
L0115  bl       ext_00383
L0116  str      x20, [x19, #0x10]
L0117  ldr      x0, [x21]
L0118  bl       ext_00004
L0119  ldr      x1, [x29]
L0120  mov      x20, x0
L0121  bl       ext_00375
L0122  str      x20, [x19, #0x18]
L0123  ldr      x0, [x28]
L0124  bl       ext_00004
L0125  ldr      x1, [x27]
L0126  mov      x20, x0
L0127  bl       ext_00375
L0128  str      x20, [x19, #0x20]
L0129  ldr      x0, [x26]
L0130  bl       ext_00004
L0131  ldr      x1, [x25]
L0132  mov      x20, x0
L0133  bl       ext_00383
L0134  str      x20, [x19, #0x28]
L0135  adrp     x8, ext_00137
L0136  ldr      x8, [x8, #0xa70]
L0137  ldr      x0, [x8]
L0138  bl       ext_00004
L0139  adrp     x8, ext_00137
L0140  ldr      x8, [x8, #0xa68]
L0141  mov      x20, x0
L0142  ldr      x1, [x8]
L0143  bl       ext_00383
L0144  str      x20, [x19, #0x30]
L0145  adrp     x8, ext_00137
L0146  ldr      x8, [x8, #0xa38]
L0147  mov      x0, x19
L0148  ldr      x1, [x8]
L0149  bl       ext_00167
L0150  ldr      x0, [x23]
L0151  ldr      x20, [x19, #0x10]
L0152  ldr      w8, [x0, #0xe0]
L0153  cbnz     w8, L0156
L0154  bl       ext_00016
L0155  ldr      x0, [x23]
L0156  ldr      x8, [x0, #0xb8]
L0157  ldr      x21, [x8, #8]
L0158  cbnz     x21, L0179
L0159  adrp     x24, ext_00137
L0160  adrp     x21, ext_00137
L0161  ldr      w8, [x0, #0xe0]
L0162  ldr      x24, [x24, #0xa28]
L0163  ldr      x21, [x21, #0xa78]
L0164  cbnz     w8, L0167
L0165  bl       ext_00016
L0166  ldr      x0, [x23]
L0167  ldr      x8, [x0, #0xb8]
L0168  ldr      x0, [x24]
L0169  ldr      x22, [x8]
L0170  bl       ext_00004
L0171  ldr      x2, [x21]
L0172  mov      x1, x22
L0173  mov      x3, xzr
L0174  mov      x21, x0
L0175  bl       ext_00376
L0176  ldr      x8, [x23]
L0177  ldr      x8, [x8, #0xb8]
L0178  str      x21, [x8, #8]
L0179  cbz      x20, L0336
L0180  adrp     x8, ext_00137
L0181  ldr      x8, [x8, #0xa60]
L0182  mov      x0, x20
L0183  mov      x1, x21
L0184  ldr      x2, [x8]
L0185  bl       ext_00385
L0186  ldr      x0, [x23]
L0187  ldr      x20, [x19, #0x18]
L0188  ldr      w8, [x0, #0xe0]
L0189  cbnz     w8, L0192
L0190  bl       ext_00016
L0191  ldr      x0, [x23]
L0192  ldr      x8, [x0, #0xb8]
L0193  ldr      x21, [x8, #0x10]
L0194  cbnz     x21, L0215
L0195  adrp     x24, ext_00137
L0196  adrp     x21, ext_00137
L0197  ldr      w8, [x0, #0xe0]
L0198  ldr      x24, [x24, #0xa10]
L0199  ldr      x21, [x21, #0xa80]
L0200  cbnz     w8, L0203
L0201  bl       ext_00016
L0202  ldr      x0, [x23]
L0203  ldr      x8, [x0, #0xb8]
L0204  ldr      x0, [x24]
L0205  ldr      x22, [x8]
L0206  bl       ext_00004
L0207  ldr      x2, [x21]
L0208  mov      x1, x22
L0209  mov      x3, xzr
L0210  mov      x21, x0
L0211  bl       ext_00376
L0212  ldr      x8, [x23]
L0213  ldr      x8, [x8, #0xb8]
L0214  str      x21, [x8, #0x10]
L0215  cbz      x20, L0336
L0216  adrp     x8, ext_00137
L0217  ldr      x8, [x8, #0xa40]
L0218  mov      x0, x20
L0219  mov      x1, x21
L0220  ldr      x2, [x8]
L0221  bl       ext_00377
L0222  ldr      x0, [x23]
L0223  ldr      x20, [x19, #0x20]
L0224  ldr      w8, [x0, #0xe0]
L0225  cbnz     w8, L0228
L0226  bl       ext_00016
L0227  ldr      x0, [x23]
L0228  ldr      x8, [x0, #0xb8]
L0229  ldr      x21, [x8, #0x18]
L0230  cbnz     x21, L0251
L0231  adrp     x24, ext_00137
L0232  adrp     x21, ext_00137
L0233  ldr      w8, [x0, #0xe0]
L0234  ldr      x24, [x24, #0xa20]
L0235  ldr      x21, [x21, #0xa88]
L0236  cbnz     w8, L0239
L0237  bl       ext_00016
L0238  ldr      x0, [x23]
L0239  ldr      x8, [x0, #0xb8]
L0240  ldr      x0, [x24]
L0241  ldr      x22, [x8]
L0242  bl       ext_00004
L0243  ldr      x2, [x21]
L0244  mov      x1, x22
L0245  mov      x3, xzr
L0246  mov      x21, x0
L0247  bl       ext_00376
L0248  ldr      x8, [x23]
L0249  ldr      x8, [x8, #0xb8]
L0250  str      x21, [x8, #0x18]
L0251  cbz      x20, L0336
L0252  adrp     x8, ext_00137
L0253  ldr      x8, [x8, #0xa48]
L0254  mov      x0, x20
L0255  mov      x1, x21
L0256  ldr      x2, [x8]
L0257  bl       ext_00377
L0258  ldr      x0, [x23]
L0259  ldr      x20, [x19, #0x28]
L0260  ldr      w8, [x0, #0xe0]
L0261  cbnz     w8, L0264
L0262  bl       ext_00016
L0263  ldr      x0, [x23]
L0264  ldr      x8, [x0, #0xb8]
L0265  ldr      x21, [x8, #0x20]
L0266  cbnz     x21, L0287
L0267  adrp     x24, ext_00137
L0268  adrp     x21, ext_00137
L0269  ldr      w8, [x0, #0xe0]
L0270  ldr      x24, [x24, #0xa18]
L0271  ldr      x21, [x21, #0xa90]
L0272  cbnz     w8, L0275
L0273  bl       ext_00016
L0274  ldr      x0, [x23]
L0275  ldr      x8, [x0, #0xb8]
L0276  ldr      x0, [x24]
L0277  ldr      x22, [x8]
L0278  bl       ext_00004
L0279  ldr      x2, [x21]
L0280  mov      x1, x22
L0281  mov      x3, xzr
L0282  mov      x21, x0
L0283  bl       ext_00376
L0284  ldr      x8, [x23]
L0285  ldr      x8, [x8, #0xb8]
L0286  str      x21, [x8, #0x20]
L0287  cbz      x20, L0336
L0288  adrp     x8, ext_00137
L0289  ldr      x8, [x8, #0xa50]
L0290  mov      x0, x20
L0291  mov      x1, x21
L0292  ldr      x2, [x8]
L0293  bl       ext_00385
L0294  ldr      x0, [x23]
L0295  ldr      x19, [x19, #0x30]
L0296  ldr      w8, [x0, #0xe0]
L0297  cbnz     w8, L0300
L0298  bl       ext_00016
L0299  ldr      x0, [x23]
L0300  ldr      x8, [x0, #0xb8]
L0301  ldr      x20, [x8, #0x28]
L0302  cbnz     x20, L0323
L0303  adrp     x22, ext_00137
L0304  adrp     x20, ext_00137
L0305  ldr      w8, [x0, #0xe0]
L0306  ldr      x22, [x22, #0xa30]
L0307  ldr      x20, [x20, #0xa98]
L0308  cbnz     w8, L0311
L0309  bl       ext_00016
L0310  ldr      x0, [x23]
L0311  ldr      x8, [x0, #0xb8]
L0312  ldr      x0, [x22]
L0313  ldr      x21, [x8]
L0314  bl       ext_00004
L0315  ldr      x2, [x20]
L0316  mov      x1, x21
L0317  mov      x3, xzr
L0318  mov      x20, x0
L0319  bl       ext_00376
L0320  ldr      x8, [x23]
L0321  ldr      x8, [x8, #0xb8]
L0322  str      x20, [x8, #0x28]
L0323  cbz      x19, L0336
L0324  adrp     x8, ext_00137
L0325  ldr      x8, [x8, #0xa58]
L0326  mov      x0, x19
L0327  mov      x1, x20
L0328  ldp      x29, x30, [sp, #0x50]
L0329  ldr      x2, [x8]
L0330  ldp      x20, x19, [sp, #0x40]
L0331  ldp      x22, x21, [sp, #0x30]
L0332  ldp      x24, x23, [sp, #0x20]
L0333  ldp      x26, x25, [sp, #0x10]
L0334  ldp      x28, x27, [sp], #0x60
L0335  b        ext_00385
L0336  bl       ext_00011

; 100738  FenceConfigMgr::GetFenceBasicConfig(fenceID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7f9]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xaa0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x7f9]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x10]
L0015  cbz      x0, L0028
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0xaa0]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00387
L0023  ldr      x0, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  bl       ext_00011

; 100739  FenceConfigMgr::GetFenceStarConfig(fenceID, star)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x7fa]
L0006  mov      w19, w2
L0007  mov      w20, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0xaa8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0xab0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0xab8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0xac0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0xac8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0xad0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0x7fa]
L0030  str      xzr, [sp, #0x28]
L0031  stp      xzr, xzr, [sp, #0x10]
L0032  str      xzr, [sp, #8]
L0033  ldr      x0, [x21, #0x18]
L0034  cbz      x0, L0084
L0035  adrp     x8, ext_00137
L0036  ldr      x8, [x8, #0xad0]
L0037  ldr      x1, [x8]
L0038  bl       ext_00378
L0039  cbz      x0, L0084
L0040  adrp     x8, ext_00137
L0041  ldr      x8, [x8, #0xaa8]
L0042  add      x2, sp, #0x28
L0043  mov      w1, w20
L0044  ldr      x3, [x8]
L0045  bl       ext_00032
L0046  tbz      w0, #0, L0069
L0047  ldr      x0, [sp, #0x28]
L0048  cbz      x0, L0084
L0049  adrp     x8, ext_00137
L0050  ldr      x8, [x8, #0xac8]
L0051  adrp     x22, ext_00137
L0052  adrp     x21, ext_00137
L0053  ldr      x1, [x8]
L0054  ldr      x22, [x22, #0xab8]
L0055  ldr      x21, [x21, #0xab0]
L0056  add      x8, sp, #8
L0057  bl       ext_00126
L0058  ldr      x1, [x22]
L0059  add      x0, sp, #8
L0060  bl       ext_00127
L0061  tbz      w0, #0, L0071
L0062  ldr      x20, [sp, #0x18]
L0063  cbz      x20, L0083
L0064  ldrh     w8, [x20, #0x14]
L0065  cmp      w8, w19
L0066  b.ne     L0058
L0067  mov      w19, #5
L0068  b        L0073
L0069  mov      x0, xzr
L0070  b        L0078
L0071  mov      x20, xzr
L0072  mov      w19, #2
L0073  ldr      x1, [x21]
L0074  add      x0, sp, #8
L0075  bl       ext_00128
L0076  cmp      w19, #5
L0077  csel     x0, x20, xzr, eq
L0078  ldp      x19, x30, [sp, #0x40]
L0079  ldp      x21, x20, [sp, #0x30]
L0080  ldr      x22, [sp, #0x20]
L0081  add      sp, sp, #0x50
L0082  ret
L0083  bl       ext_00011
L0084  bl       ext_00011
L0085  b        L0086
L0086  mov      x20, x0
L0087  cmp      w1, #1
L0088  b.ne     L0099
L0089  mov      x0, x20
L0090  bl       ext_00129
L0091  ldr      x19, [x0]
L0092  bl       ext_00130
L0093  ldr      x1, [x21]
L0094  add      x0, sp, #8
L0095  bl       ext_00128
L0096  cbnz     x19, L0101
L0097  mov      x20, xzr
L0098  b        L0076
L0099  mov      x19, xzr
L0100  b        L0104
L0101  mov      x0, x19
L0102  bl       ext_00131
L0103  mov      x20, x0
L0104  ldr      x1, [x21]
L0105  add      x0, sp, #8
L0106  bl       ext_00128
L0107  cbnz     x19, L0110
L0108  mov      x0, x20
L0109  bl       ext_00132
L0110  mov      x0, x19
L0111  bl       ext_00131
L0112  bl       ext_00133

; 100740  FenceConfigMgr::GetFenceTalentConfig(talentID, level)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x7fb]
L0006  mov      w19, w2
L0007  mov      w20, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0xad8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0xae0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0xae8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0xaf0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0xaf8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0xb00]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0x7fb]
L0030  str      xzr, [sp, #0x28]
L0031  stp      xzr, xzr, [sp, #0x10]
L0032  str      xzr, [sp, #8]
L0033  ldr      x0, [x21, #0x20]
L0034  cbz      x0, L0084
L0035  adrp     x8, ext_00137
L0036  ldr      x8, [x8, #0xb00]
L0037  ldr      x1, [x8]
L0038  bl       ext_00378
L0039  cbz      x0, L0084
L0040  adrp     x8, ext_00137
L0041  ldr      x8, [x8, #0xad8]
L0042  add      x2, sp, #0x28
L0043  mov      w1, w20
L0044  ldr      x3, [x8]
L0045  bl       ext_00032
L0046  tbz      w0, #0, L0069
L0047  ldr      x0, [sp, #0x28]
L0048  cbz      x0, L0084
L0049  adrp     x8, ext_00137
L0050  ldr      x8, [x8, #0xaf8]
L0051  adrp     x22, ext_00137
L0052  adrp     x21, ext_00137
L0053  ldr      x1, [x8]
L0054  ldr      x22, [x22, #0xae8]
L0055  ldr      x21, [x21, #0xae0]
L0056  add      x8, sp, #8
L0057  bl       ext_00126
L0058  ldr      x1, [x22]
L0059  add      x0, sp, #8
L0060  bl       ext_00127
L0061  tbz      w0, #0, L0071
L0062  ldr      x20, [sp, #0x18]
L0063  cbz      x20, L0083
L0064  ldr      w8, [x20, #0x14]
L0065  cmp      w8, w19
L0066  b.ne     L0058
L0067  mov      w19, #5
L0068  b        L0073
L0069  mov      x0, xzr
L0070  b        L0078
L0071  mov      x20, xzr
L0072  mov      w19, #2
L0073  ldr      x1, [x21]
L0074  add      x0, sp, #8
L0075  bl       ext_00128
L0076  cmp      w19, #5
L0077  csel     x0, x20, xzr, eq
L0078  ldp      x19, x30, [sp, #0x40]
L0079  ldp      x21, x20, [sp, #0x30]
L0080  ldr      x22, [sp, #0x20]
L0081  add      sp, sp, #0x50
L0082  ret
L0083  bl       ext_00011
L0084  bl       ext_00011
L0085  b        L0086
L0086  mov      x20, x0
L0087  cmp      w1, #1
L0088  b.ne     L0099
L0089  mov      x0, x20
L0090  bl       ext_00129
L0091  ldr      x19, [x0]
L0092  bl       ext_00130
L0093  ldr      x1, [x21]
L0094  add      x0, sp, #8
L0095  bl       ext_00128
L0096  cbnz     x19, L0101
L0097  mov      x20, xzr
L0098  b        L0076
L0099  mov      x19, xzr
L0100  b        L0104
L0101  mov      x0, x19
L0102  bl       ext_00131
L0103  mov      x20, x0
L0104  ldr      x1, [x21]
L0105  add      x0, sp, #8
L0106  bl       ext_00128
L0107  cbnz     x19, L0110
L0108  mov      x0, x20
L0109  bl       ext_00132
L0110  mov      x0, x19
L0111  bl       ext_00131
L0112  bl       ext_00133

; 100741  FenceConfigMgr::GetFenceMoreAnimConfig(fenceID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7fc]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xb08]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x7fc]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x28]
L0015  cbz      x0, L0028
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0xb08]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00387
L0023  ldr      x0, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  bl       ext_00011

; 100742  FenceConfigMgr::GetFenceUpgradeConfig(level)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7fd]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xb10]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x7fd]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x30]
L0015  cbz      x0, L0028
L0016  adrp     x8, ext_00137
L0017  ldr      x8, [x8, #0xb10]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  mov      w3, wzr
L0021  ldr      x4, [x8]
L0022  bl       ext_00387
L0023  ldr      x0, [sp, #8]
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  add      sp, sp, #0x30
L0027  ret
L0028  bl       ext_00011
