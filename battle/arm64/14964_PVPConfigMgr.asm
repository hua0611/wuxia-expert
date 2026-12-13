; 100842  PVPConfigMgr::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  adrp     x22, ext_00191
L0008  adrp     x20, ext_00191
L0009  adrp     x21, ext_00191
L0010  adrp     x29, ext_00191
L0011  adrp     x28, ext_00191
L0012  adrp     x27, ext_00191
L0013  adrp     x26, ext_00191
L0014  adrp     x25, ext_00191
L0015  adrp     x23, ext_00191
L0016  ldr      x22, [x22, #0x1d0]
L0017  ldr      x20, [x20, #0x1d8]
L0018  ldr      x21, [x21, #0x1e0]
L0019  ldr      x29, [x29, #0x1e8]
L0020  ldr      x28, [x28, #0x1f0]
L0021  ldr      x27, [x27, #0x1f8]
L0022  ldr      x26, [x26, #0x200]
L0023  ldrb     w8, [x24, #0x834]
L0024  ldr      x25, [x25, #0x208]
L0025  ldr      x23, [x23, #0x210]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0111
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0x218]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0x220]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0x228]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0x230]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00191
L0041  ldr      x0, [x0, #0x238]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00191
L0044  ldr      x0, [x0, #0x240]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00191
L0047  ldr      x0, [x0, #0x248]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00191
L0050  ldr      x0, [x0, #0x250]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00191
L0053  ldr      x0, [x0, #0x258]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00191
L0056  ldr      x0, [x0, #0x260]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00191
L0059  ldr      x0, [x0, #0x268]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00191
L0062  ldr      x0, [x0, #0x208]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00191
L0065  ldr      x0, [x0, #0x1e8]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00191
L0068  ldr      x0, [x0, #0x270]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00191
L0071  ldr      x0, [x0, #0x1f8]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00191
L0074  ldr      x0, [x0, #0x1d8]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00191
L0077  ldr      x0, [x0, #0x278]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00191
L0080  ldr      x0, [x0, #0x200]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00191
L0083  ldr      x0, [x0, #0x1f0]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00191
L0086  ldr      x0, [x0, #0x1e0]
L0087  bl       ext_00002
L0088  adrp     x0, ext_00191
L0089  ldr      x0, [x0, #0x1d0]
L0090  bl       ext_00002
L0091  adrp     x0, ext_00191
L0092  ldr      x0, [x0, #0x280]
L0093  bl       ext_00002
L0094  adrp     x0, ext_00191
L0095  ldr      x0, [x0, #0x288]
L0096  bl       ext_00002
L0097  adrp     x0, ext_00191
L0098  ldr      x0, [x0, #0x290]
L0099  bl       ext_00002
L0100  adrp     x0, ext_00191
L0101  ldr      x0, [x0, #0x298]
L0102  bl       ext_00002
L0103  adrp     x0, ext_00191
L0104  ldr      x0, [x0, #0x2a0]
L0105  bl       ext_00002
L0106  adrp     x0, ext_00191
L0107  ldr      x0, [x0, #0x210]
L0108  bl       ext_00002
L0109  mov      w8, #1
L0110  strb     w8, [x24, #0x834]
L0111  adrp     x8, ext_00160
L0112  ldr      d0, [x8, #0xb68]
L0113  str      d0, [x19, #0x10]
L0114  ldr      x0, [x22]
L0115  bl       ext_00004
L0116  ldr      x1, [x20]
L0117  mov      x20, x0
L0118  bl       ext_00423
L0119  str      x20, [x19, #0x18]
L0120  ldr      x0, [x21]
L0121  bl       ext_00004
L0122  ldr      x1, [x29]
L0123  mov      x20, x0
L0124  bl       ext_00395
L0125  str      x20, [x19, #0x20]
L0126  ldr      x0, [x28]
L0127  bl       ext_00004
L0128  ldr      x1, [x27]
L0129  mov      x20, x0
L0130  bl       ext_00395
L0131  str      x20, [x19, #0x28]
L0132  ldr      x0, [x26]
L0133  bl       ext_00004
L0134  ldr      x1, [x25]
L0135  mov      x20, x0
L0136  bl       ext_00379
L0137  str      x20, [x19, #0x30]
L0138  adrp     x8, ext_00191
L0139  ldr      x8, [x8, #0x278]
L0140  ldr      x0, [x8]
L0141  bl       ext_00004
L0142  adrp     x8, ext_00191
L0143  ldr      x8, [x8, #0x270]
L0144  mov      x20, x0
L0145  ldr      x1, [x8]
L0146  bl       ext_00379
L0147  str      x20, [x19, #0x38]
L0148  adrp     x8, ext_00191
L0149  ldr      x8, [x8, #0x240]
L0150  mov      x0, x19
L0151  ldr      x1, [x8]
L0152  bl       ext_00167
L0153  ldr      x0, [x23]
L0154  ldr      x20, [x19, #0x18]
L0155  ldr      w8, [x0, #0xe0]
L0156  cbnz     w8, L0159
L0157  bl       ext_00016
L0158  ldr      x0, [x23]
L0159  ldr      x8, [x0, #0xb8]
L0160  ldr      x21, [x8, #8]
L0161  cbnz     x21, L0182
L0162  adrp     x24, ext_00191
L0163  adrp     x21, ext_00191
L0164  ldr      w8, [x0, #0xe0]
L0165  ldr      x24, [x24, #0x220]
L0166  ldr      x21, [x21, #0x280]
L0167  cbnz     w8, L0170
L0168  bl       ext_00016
L0169  ldr      x0, [x23]
L0170  ldr      x8, [x0, #0xb8]
L0171  ldr      x0, [x24]
L0172  ldr      x22, [x8]
L0173  bl       ext_00004
L0174  ldr      x2, [x21]
L0175  mov      x1, x22
L0176  mov      x3, xzr
L0177  mov      x21, x0
L0178  bl       ext_00424
L0179  ldr      x8, [x23]
L0180  ldr      x8, [x8, #0xb8]
L0181  str      x21, [x8, #8]
L0182  cbz      x20, L0339
L0183  adrp     x8, ext_00191
L0184  ldr      x8, [x8, #0x250]
L0185  mov      x0, x20
L0186  mov      x1, x21
L0187  ldr      x2, [x8]
L0188  bl       ext_00425
L0189  ldr      x0, [x23]
L0190  ldr      x20, [x19, #0x20]
L0191  ldr      w8, [x0, #0xe0]
L0192  cbnz     w8, L0195
L0193  bl       ext_00016
L0194  ldr      x0, [x23]
L0195  ldr      x8, [x0, #0xb8]
L0196  ldr      x21, [x8, #0x10]
L0197  cbnz     x21, L0218
L0198  adrp     x24, ext_00191
L0199  adrp     x21, ext_00191
L0200  ldr      w8, [x0, #0xe0]
L0201  ldr      x24, [x24, #0x228]
L0202  ldr      x21, [x21, #0x288]
L0203  cbnz     w8, L0206
L0204  bl       ext_00016
L0205  ldr      x0, [x23]
L0206  ldr      x8, [x0, #0xb8]
L0207  ldr      x0, [x24]
L0208  ldr      x22, [x8]
L0209  bl       ext_00004
L0210  ldr      x2, [x21]
L0211  mov      x1, x22
L0212  mov      x3, xzr
L0213  mov      x21, x0
L0214  bl       ext_00391
L0215  ldr      x8, [x23]
L0216  ldr      x8, [x8, #0xb8]
L0217  str      x21, [x8, #0x10]
L0218  cbz      x20, L0339
L0219  adrp     x8, ext_00191
L0220  ldr      x8, [x8, #0x268]
L0221  mov      x0, x20
L0222  mov      x1, x21
L0223  ldr      x2, [x8]
L0224  bl       ext_00401
L0225  ldr      x0, [x23]
L0226  ldr      x20, [x19, #0x28]
L0227  ldr      w8, [x0, #0xe0]
L0228  cbnz     w8, L0231
L0229  bl       ext_00016
L0230  ldr      x0, [x23]
L0231  ldr      x8, [x0, #0xb8]
L0232  ldr      x21, [x8, #0x18]
L0233  cbnz     x21, L0254
L0234  adrp     x24, ext_00191
L0235  adrp     x21, ext_00191
L0236  ldr      w8, [x0, #0xe0]
L0237  ldr      x24, [x24, #0x230]
L0238  ldr      x21, [x21, #0x290]
L0239  cbnz     w8, L0242
L0240  bl       ext_00016
L0241  ldr      x0, [x23]
L0242  ldr      x8, [x0, #0xb8]
L0243  ldr      x0, [x24]
L0244  ldr      x22, [x8]
L0245  bl       ext_00004
L0246  ldr      x2, [x21]
L0247  mov      x1, x22
L0248  mov      x3, xzr
L0249  mov      x21, x0
L0250  bl       ext_00391
L0251  ldr      x8, [x23]
L0252  ldr      x8, [x8, #0xb8]
L0253  str      x21, [x8, #0x18]
L0254  cbz      x20, L0339
L0255  adrp     x8, ext_00191
L0256  ldr      x8, [x8, #0x260]
L0257  mov      x0, x20
L0258  mov      x1, x21
L0259  ldr      x2, [x8]
L0260  bl       ext_00401
L0261  ldr      x0, [x23]
L0262  ldr      x20, [x19, #0x30]
L0263  ldr      w8, [x0, #0xe0]
L0264  cbnz     w8, L0267
L0265  bl       ext_00016
L0266  ldr      x0, [x23]
L0267  ldr      x8, [x0, #0xb8]
L0268  ldr      x21, [x8, #0x20]
L0269  cbnz     x21, L0290
L0270  adrp     x24, ext_00191
L0271  adrp     x21, ext_00191
L0272  ldr      w8, [x0, #0xe0]
L0273  ldr      x24, [x24, #0x218]
L0274  ldr      x21, [x21, #0x298]
L0275  cbnz     w8, L0278
L0276  bl       ext_00016
L0277  ldr      x0, [x23]
L0278  ldr      x8, [x0, #0xb8]
L0279  ldr      x0, [x24]
L0280  ldr      x22, [x8]
L0281  bl       ext_00004
L0282  ldr      x2, [x21]
L0283  mov      x1, x22
L0284  mov      x3, xzr
L0285  mov      x21, x0
L0286  bl       ext_00380
L0287  ldr      x8, [x23]
L0288  ldr      x8, [x8, #0xb8]
L0289  str      x21, [x8, #0x20]
L0290  cbz      x20, L0339
L0291  adrp     x8, ext_00191
L0292  ldr      x8, [x8, #0x248]
L0293  mov      x0, x20
L0294  mov      x1, x21
L0295  ldr      x2, [x8]
L0296  bl       ext_00381
L0297  ldr      x0, [x23]
L0298  ldr      x19, [x19, #0x38]
L0299  ldr      w8, [x0, #0xe0]
L0300  cbnz     w8, L0303
L0301  bl       ext_00016
L0302  ldr      x0, [x23]
L0303  ldr      x8, [x0, #0xb8]
L0304  ldr      x20, [x8, #0x28]
L0305  cbnz     x20, L0326
L0306  adrp     x22, ext_00191
L0307  adrp     x20, ext_00191
L0308  ldr      w8, [x0, #0xe0]
L0309  ldr      x22, [x22, #0x238]
L0310  ldr      x20, [x20, #0x2a0]
L0311  cbnz     w8, L0314
L0312  bl       ext_00016
L0313  ldr      x0, [x23]
L0314  ldr      x8, [x0, #0xb8]
L0315  ldr      x0, [x22]
L0316  ldr      x21, [x8]
L0317  bl       ext_00004
L0318  ldr      x2, [x20]
L0319  mov      x1, x21
L0320  mov      x3, xzr
L0321  mov      x20, x0
L0322  bl       ext_00380
L0323  ldr      x8, [x23]
L0324  ldr      x8, [x8, #0xb8]
L0325  str      x20, [x8, #0x28]
L0326  cbz      x19, L0339
L0327  adrp     x8, ext_00191
L0328  ldr      x8, [x8, #0x258]
L0329  mov      x0, x19
L0330  mov      x1, x20
L0331  ldp      x29, x30, [sp, #0x50]
L0332  ldr      x2, [x8]
L0333  ldp      x20, x19, [sp, #0x40]
L0334  ldp      x22, x21, [sp, #0x30]
L0335  ldp      x24, x23, [sp, #0x20]
L0336  ldp      x26, x25, [sp, #0x10]
L0337  ldp      x28, x27, [sp], #0x60
L0338  b        ext_00381
L0339  bl       ext_00011

; 100843  PVPConfigMgr::GetPvpGongFaBattleConfigList()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x835]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0x2a8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x2b0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x2b8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x835]
L0017  ldr      x0, [x19, #0x18]
L0018  cbz      x0, L0034
L0019  adrp     x8, ext_00191
L0020  ldr      x8, [x8, #0x2b8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00426
L0023  cbz      x0, L0034
L0024  adrp     x8, ext_00191
L0025  ldr      x8, [x8, #0x2a8]
L0026  adrp     x19, ext_00191
L0027  ldr      x1, [x8]
L0028  ldr      x19, [x19, #0x2b0]
L0029  bl       ext_00427
L0030  ldr      x1, [x19]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  b        ext_00248
L0034  bl       ext_00011

; 100844  PVPConfigMgr::GetPVPParam(pvpParamID, chapterType)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x836]
L0005  mov      w21, w2
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x2c0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x836]
L0017  cmp      w21, #0x11
L0018  str      xzr, [sp, #8]
L0019  b.eq     L0024
L0020  cmp      w21, #0xf
L0021  b.ne     L0026
L0022  ldr      w8, [x20, #0x10]
L0023  b        L0025
L0024  ldr      w8, [x20, #0x14]
L0025  add      w19, w8, w19
L0026  ldr      x0, [x20, #0x30]
L0027  cbz      x0, L0054
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0x2c0]
L0030  add      x2, sp, #8
L0031  mov      w1, w19
L0032  mov      w3, wzr
L0033  ldr      x4, [x8]
L0034  bl       ext_00382
L0035  tbz      w0, #0, L0040
L0036  ldr      x8, [sp, #8]
L0037  cbz      x8, L0054
L0038  add      x8, x8, #0x18
L0039  b        L0049
L0040  adrp     x19, ext_00001
L0041  ldr      x19, [x19, #0x698]
L0042  ldr      x0, [x19]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0047
L0045  bl       ext_00016
L0046  ldr      x0, [x19]
L0047  ldr      x8, [x0, #0xb8]
L0048  add      x8, x8, #0x30
L0049  ldr      x0, [x8]
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret
L0054  bl       ext_00011

; 100845  PVPConfigMgr::GetWarPartnerPvpHpRatioConfig(quality, star, isCrosvrPVP)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00137
L0006  ldrb     w8, [x24, #0x837]
L0007  ldr      x23, [x23, #0x480]
L0008  mov      w21, w3
L0009  mov      w19, w2
L0010  mov      w20, w1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x480]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x2c8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x837]
L0021  ldr      x0, [x23]
L0022  str      xzr, [sp, #8]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  ldr      x0, [x22, #0x28]
L0027  cbz      x0, L0049
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0x2c8]
L0030  tst      w21, #1
L0031  mov      x9, #0x100000000
L0032  mov      x10, #0x200000000
L0033  ldr      x4, [x8]
L0034  mov      w8, w19
L0035  csel     x9, x10, x9, ne
L0036  bfi      x8, x20, #0x30, #0x10
L0037  orr      x1, x8, x9
L0038  add      x2, sp, #8
L0039  mov      w3, wzr
L0040  bl       ext_00398
L0041  ldr      x8, [sp, #8]
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  tst      w0, #1
L0046  csel     x0, x8, xzr, ne
L0047  ldr      x24, [sp], #0x40
L0048  ret
L0049  bl       ext_00011

; 100846  PVPConfigMgr::GetPvpBattleType(isCrosvrPVP)
L0000  tst      w1, #1
L0001  mov      w8, #1
L0002  cinc     w0, w8, ne
L0003  ret

; 100847  PVPConfigMgr::GetPvpHpRatioConfig(starLv, isCrosvrPVP)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x838]
L0006  mov      w21, w2
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0x2d0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0x2d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0x2e0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0x2e8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0x2f0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0x838]
L0027  ldr      x0, [x20, #0x20]
L0028  cbz      x0, L0097
L0029  adrp     x8, ext_00191
L0030  ldr      x8, [x8, #0x2f0]
L0031  ldr      x1, [x8]
L0032  bl       ext_00402
L0033  cbz      x0, L0097
L0034  adrp     x8, ext_00191
L0035  ldr      x8, [x8, #0x2d0]
L0036  adrp     x20, ext_00191
L0037  ldr      x1, [x8]
L0038  ldr      x20, [x20, #0x2d8]
L0039  bl       ext_00428
L0040  ldr      x1, [x20]
L0041  bl       ext_00248
L0042  cbz      x0, L0097
L0043  ldr      w8, [x0, #0x18]
L0044  tst      w21, #1
L0045  mov      w9, #1
L0046  mov      x20, x0
L0047  cinc     w23, w9, ne
L0048  cmp      w8, #1
L0049  b.lt     L0090
L0050  adrp     x24, ext_00191
L0051  ldr      x24, [x24, #0x2e8]
L0052  mov      w21, wzr
L0053  mov      x22, xzr
L0054  ldr      x2, [x24]
L0055  mov      x0, x20
L0056  mov      w1, w21
L0057  bl       ext_00039
L0058  cbz      x0, L0097
L0059  ldrb     w8, [x0, #0x10]
L0060  cmp      w8, w23, uxtb
L0061  b.ne     L0085
L0062  ldr      x2, [x24]
L0063  mov      x0, x20
L0064  mov      w1, w21
L0065  bl       ext_00039
L0066  cbz      x0, L0097
L0067  ldr      w8, [x0, #0x14]
L0068  cmp      w8, w19
L0069  b.ge     L0085
L0070  cbz      x22, L0080
L0071  ldr      x2, [x24]
L0072  mov      x0, x20
L0073  mov      w1, w21
L0074  bl       ext_00039
L0075  cbz      x0, L0097
L0076  ldr      w8, [x0, #0x14]
L0077  ldr      w9, [x22, #0x14]
L0078  cmp      w8, w9
L0079  b.lt     L0085
L0080  ldr      x2, [x24]
L0081  mov      x0, x20
L0082  mov      w1, w21
L0083  bl       ext_00039
L0084  mov      x22, x0
L0085  ldr      w8, [x20, #0x18]
L0086  add      w21, w21, #1
L0087  cmp      w21, w8
L0088  b.lt     L0054
L0089  b        L0091
L0090  mov      x22, xzr
L0091  mov      x0, x22
L0092  ldp      x19, x30, [sp, #0x30]
L0093  ldp      x21, x20, [sp, #0x20]
L0094  ldp      x23, x22, [sp, #0x10]
L0095  ldr      x24, [sp], #0x40
L0096  ret
L0097  bl       ext_00011

; 100848  PVPConfigMgr::GetPvpBattleHeroLevelConfigByPlayerLv(playerLv)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x839]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x2f8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0x300]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x308]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0x310]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0x318]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0x320]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0x328]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x21, #0x839]
L0032  stp      xzr, xzr, [sp, #0x10]
L0033  str      xzr, [sp, #8]
L0034  ldr      x0, [x20, #0x38]
L0035  cbz      x0, L0087
L0036  adrp     x8, ext_00191
L0037  ldr      x8, [x8, #0x328]
L0038  ldr      x1, [x8]
L0039  bl       ext_00388
L0040  cbz      x0, L0087
L0041  adrp     x8, ext_00191
L0042  ldr      x8, [x8, #0x2f8]
L0043  adrp     x20, ext_00191
L0044  ldr      x1, [x8]
L0045  ldr      x20, [x20, #0x300]
L0046  bl       ext_00247
L0047  ldr      x1, [x20]
L0048  bl       ext_00248
L0049  cbz      x0, L0087
L0050  adrp     x8, ext_00191
L0051  ldr      x8, [x8, #0x320]
L0052  adrp     x21, ext_00191
L0053  adrp     x22, ext_00191
L0054  ldr      x1, [x8]
L0055  ldr      x21, [x21, #0x310]
L0056  ldr      x22, [x22, #0x308]
L0057  add      x8, sp, #8
L0058  bl       ext_00126
L0059  mov      x20, xzr
L0060  mov      w23, #-1
L0061  ldr      x1, [x21]
L0062  add      x0, sp, #8
L0063  bl       ext_00127
L0064  tbz      w0, #0, L0077
L0065  ldr      x8, [sp, #0x18]
L0066  cbz      x8, L0086
L0067  ldr      w9, [x8, #0x18]
L0068  cmp      w9, w19
L0069  cset     w10, gt
L0070  cmp      w9, w23
L0071  cset     w11, lt
L0072  orr      w10, w10, w11
L0073  cmp      w10, #0
L0074  csel     w23, w23, w9, ne
L0075  csel     x20, x20, x8, ne
L0076  b        L0061
L0077  ldr      x1, [x22]
L0078  add      x0, sp, #8
L0079  bl       ext_00128
L0080  mov      x0, x20
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  add      sp, sp, #0x50
L0085  ret
L0086  bl       ext_00011
L0087  bl       ext_00011
L0088  b        L0089
L0089  mov      x21, x0
L0090  cmp      w1, #1
L0091  b.ne     L0102
L0092  mov      x0, x21
L0093  bl       ext_00129
L0094  ldr      x19, [x0]
L0095  bl       ext_00130
L0096  ldr      x1, [x22]
L0097  add      x0, sp, #8
L0098  bl       ext_00128
L0099  cbz      x19, L0080
L0100  mov      x0, x19
L0101  bl       ext_00131
L0102  mov      x19, xzr
L0103  b        L0105
L0104  mov      x21, x0
L0105  ldr      x1, [x22]
L0106  add      x0, sp, #8
L0107  bl       ext_00128
L0108  cbnz     x19, L0111
L0109  mov      x0, x21
L0110  bl       ext_00132
L0111  mov      x0, x19
L0112  bl       ext_00131
L0113  bl       ext_00133
