; 100712  DropItemConfigMgr::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x25, ext_00000
L0007  adrp     x26, ext_00137
L0008  adrp     x20, ext_00137
L0009  adrp     x24, ext_00137
L0010  adrp     x22, ext_00137
L0011  adrp     x21, ext_00137
L0012  adrp     x29, ext_00137
L0013  adrp     x28, ext_00137
L0014  adrp     x27, ext_00137
L0015  adrp     x23, ext_00137
L0016  ldr      x26, [x26, #0x7d0]
L0017  ldr      x20, [x20, #0x7d8]
L0018  ldr      x24, [x24, #0x7e0]
L0019  ldr      x22, [x22, #0x7e8]
L0020  ldr      x21, [x21, #0x7f0]
L0021  ldr      x29, [x29, #0x7f8]
L0022  ldr      x28, [x28, #0x800]
L0023  ldr      x27, [x27, #0x808]
L0024  ldrb     w8, [x25, #0x7e8]
L0025  ldr      x23, [x23, #0x810]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0126
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x818]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00137
L0032  ldr      x0, [x0, #0x820]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00137
L0035  ldr      x0, [x0, #0x828]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00137
L0038  ldr      x0, [x0, #0x830]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00137
L0041  ldr      x0, [x0, #0x838]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00137
L0044  ldr      x0, [x0, #0x840]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00137
L0047  ldr      x0, [x0, #0x848]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00137
L0050  ldr      x0, [x0, #0x850]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00137
L0053  ldr      x0, [x0, #0x858]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00137
L0056  ldr      x0, [x0, #0x860]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00137
L0059  ldr      x0, [x0, #0x868]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00137
L0062  ldr      x0, [x0, #0x7d8]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00137
L0065  ldr      x0, [x0, #0x808]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00137
L0068  ldr      x0, [x0, #0x800]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00137
L0071  ldr      x0, [x0, #0x870]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00137
L0074  ldr      x0, [x0, #0x7d0]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00137
L0077  ldr      x0, [x0, #0x878]
L0078  bl       ext_00002
L0079  adrp     x0, ext_00137
L0080  ldr      x0, [x0, #0x880]
L0081  bl       ext_00002
L0082  adrp     x0, ext_00137
L0083  ldr      x0, [x0, #0x888]
L0084  bl       ext_00002
L0085  adrp     x0, ext_00137
L0086  ldr      x0, [x0, #0x7f8]
L0087  bl       ext_00002
L0088  adrp     x0, ext_00137
L0089  ldr      x0, [x0, #0x7e8]
L0090  bl       ext_00002
L0091  adrp     x0, ext_00137
L0092  ldr      x0, [x0, #0x890]
L0093  bl       ext_00002
L0094  adrp     x0, ext_00137
L0095  ldr      x0, [x0, #0x7f0]
L0096  bl       ext_00002
L0097  adrp     x0, ext_00137
L0098  ldr      x0, [x0, #0x898]
L0099  bl       ext_00002
L0100  adrp     x0, ext_00137
L0101  ldr      x0, [x0, #0x7e0]
L0102  bl       ext_00002
L0103  adrp     x0, ext_00137
L0104  ldr      x0, [x0, #0x8a0]
L0105  bl       ext_00002
L0106  adrp     x0, ext_00137
L0107  ldr      x0, [x0, #0x8a8]
L0108  bl       ext_00002
L0109  adrp     x0, ext_00137
L0110  ldr      x0, [x0, #0x8b0]
L0111  bl       ext_00002
L0112  adrp     x0, ext_00137
L0113  ldr      x0, [x0, #0x8b8]
L0114  bl       ext_00002
L0115  adrp     x0, ext_00137
L0116  ldr      x0, [x0, #0x8c0]
L0117  bl       ext_00002
L0118  adrp     x0, ext_00137
L0119  ldr      x0, [x0, #0x8c8]
L0120  bl       ext_00002
L0121  adrp     x0, ext_00137
L0122  ldr      x0, [x0, #0x810]
L0123  bl       ext_00002
L0124  mov      w8, #1
L0125  strb     w8, [x25, #0x7e8]
L0126  ldr      x0, [x26]
L0127  bl       ext_00004
L0128  ldr      x1, [x20]
L0129  mov      x20, x0
L0130  bl       ext_00375
L0131  str      x20, [x19, #0x10]
L0132  ldr      x0, [x24]
L0133  bl       ext_00004
L0134  ldr      x1, [x22]
L0135  mov      x20, x0
L0136  bl       ext_00383
L0137  str      x20, [x19, #0x18]
L0138  ldr      x0, [x21]
L0139  bl       ext_00004
L0140  ldr      x1, [x29]
L0141  mov      x20, x0
L0142  bl       ext_00383
L0143  mov      w8, #0x2710
L0144  str      x20, [x19, #0x20]
L0145  str      w8, [x19, #0x28]
L0146  ldr      x0, [x28]
L0147  bl       ext_00004
L0148  ldr      x1, [x27]
L0149  mov      x20, x0
L0150  bl       ext_00394
L0151  str      x20, [x19, #0x30]
L0152  adrp     x8, ext_00137
L0153  ldr      x8, [x8, #0x870]
L0154  ldr      x0, [x8]
L0155  bl       ext_00004
L0156  adrp     x8, ext_00137
L0157  ldr      x8, [x8, #0x868]
L0158  mov      x20, x0
L0159  ldr      x1, [x8]
L0160  bl       ext_00375
L0161  str      x20, [x19, #0x38]
L0162  adrp     x8, ext_00137
L0163  ldr      x8, [x8, #0x898]
L0164  ldr      x0, [x8]
L0165  bl       ext_00004
L0166  adrp     x8, ext_00137
L0167  ldr      x8, [x8, #0x890]
L0168  mov      x20, x0
L0169  ldr      x1, [x8]
L0170  bl       ext_00395
L0171  str      x20, [x19, #0x40]
L0172  adrp     x8, ext_00137
L0173  ldr      x8, [x8, #0x848]
L0174  mov      x0, x19
L0175  ldr      x1, [x8]
L0176  bl       ext_00167
L0177  ldr      x0, [x23]
L0178  ldr      x20, [x19, #0x10]
L0179  ldr      w8, [x0, #0xe0]
L0180  cbnz     w8, L0183
L0181  bl       ext_00016
L0182  ldr      x0, [x23]
L0183  ldr      x8, [x0, #0xb8]
L0184  ldr      x21, [x8, #8]
L0185  cbnz     x21, L0206
L0186  adrp     x24, ext_00137
L0187  adrp     x21, ext_00137
L0188  ldr      w8, [x0, #0xe0]
L0189  ldr      x24, [x24, #0x818]
L0190  ldr      x21, [x21, #0x8a0]
L0191  cbnz     w8, L0194
L0192  bl       ext_00016
L0193  ldr      x0, [x23]
L0194  ldr      x8, [x0, #0xb8]
L0195  ldr      x0, [x24]
L0196  ldr      x22, [x8]
L0197  bl       ext_00004
L0198  ldr      x2, [x21]
L0199  mov      x1, x22
L0200  mov      x3, xzr
L0201  mov      x21, x0
L0202  bl       ext_00376
L0203  ldr      x8, [x23]
L0204  ldr      x8, [x8, #0xb8]
L0205  str      x21, [x8, #8]
L0206  cbz      x20, L0401
L0207  adrp     x8, ext_00137
L0208  ldr      x8, [x8, #0x860]
L0209  mov      x0, x20
L0210  mov      x1, x21
L0211  ldr      x2, [x8]
L0212  bl       ext_00377
L0213  ldr      x0, [x23]
L0214  ldr      x20, [x19, #0x18]
L0215  ldr      w8, [x0, #0xe0]
L0216  cbnz     w8, L0219
L0217  bl       ext_00016
L0218  ldr      x0, [x23]
L0219  ldr      x8, [x0, #0xb8]
L0220  ldr      x21, [x8, #0x10]
L0221  cbnz     x21, L0242
L0222  adrp     x24, ext_00137
L0223  adrp     x21, ext_00137
L0224  ldr      w8, [x0, #0xe0]
L0225  ldr      x24, [x24, #0x828]
L0226  ldr      x21, [x21, #0x8a8]
L0227  cbnz     w8, L0230
L0228  bl       ext_00016
L0229  ldr      x0, [x23]
L0230  ldr      x8, [x0, #0xb8]
L0231  ldr      x0, [x24]
L0232  ldr      x22, [x8]
L0233  bl       ext_00004
L0234  ldr      x2, [x21]
L0235  mov      x1, x22
L0236  mov      x3, xzr
L0237  mov      x21, x0
L0238  bl       ext_00376
L0239  ldr      x8, [x23]
L0240  ldr      x8, [x8, #0xb8]
L0241  str      x21, [x8, #0x10]
L0242  cbz      x20, L0401
L0243  adrp     x8, ext_00137
L0244  ldr      x8, [x8, #0x878]
L0245  mov      x0, x20
L0246  mov      x1, x21
L0247  ldr      x2, [x8]
L0248  bl       ext_00385
L0249  ldr      x0, [x23]
L0250  ldr      x20, [x19, #0x20]
L0251  ldr      w8, [x0, #0xe0]
L0252  cbnz     w8, L0255
L0253  bl       ext_00016
L0254  ldr      x0, [x23]
L0255  ldr      x8, [x0, #0xb8]
L0256  ldr      x21, [x8, #0x18]
L0257  cbnz     x21, L0278
L0258  adrp     x24, ext_00137
L0259  adrp     x21, ext_00137
L0260  ldr      w8, [x0, #0xe0]
L0261  ldr      x24, [x24, #0x838]
L0262  ldr      x21, [x21, #0x8b0]
L0263  cbnz     w8, L0266
L0264  bl       ext_00016
L0265  ldr      x0, [x23]
L0266  ldr      x8, [x0, #0xb8]
L0267  ldr      x0, [x24]
L0268  ldr      x22, [x8]
L0269  bl       ext_00004
L0270  ldr      x2, [x21]
L0271  mov      x1, x22
L0272  mov      x3, xzr
L0273  mov      x21, x0
L0274  bl       ext_00376
L0275  ldr      x8, [x23]
L0276  ldr      x8, [x8, #0xb8]
L0277  str      x21, [x8, #0x18]
L0278  cbz      x20, L0401
L0279  adrp     x8, ext_00137
L0280  ldr      x8, [x8, #0x880]
L0281  mov      x0, x20
L0282  mov      x1, x21
L0283  ldr      x2, [x8]
L0284  bl       ext_00385
L0285  ldr      x0, [x23]
L0286  ldr      x20, [x19, #0x30]
L0287  ldr      w8, [x0, #0xe0]
L0288  cbnz     w8, L0291
L0289  bl       ext_00016
L0290  ldr      x0, [x23]
L0291  ldr      x8, [x0, #0xb8]
L0292  ldr      x21, [x8, #0x20]
L0293  cbnz     x21, L0314
L0294  adrp     x24, ext_00137
L0295  adrp     x21, ext_00137
L0296  ldr      w8, [x0, #0xe0]
L0297  ldr      x24, [x24, #0x840]
L0298  ldr      x21, [x21, #0x8b8]
L0299  cbnz     w8, L0302
L0300  bl       ext_00016
L0301  ldr      x0, [x23]
L0302  ldr      x8, [x0, #0xb8]
L0303  ldr      x0, [x24]
L0304  ldr      x22, [x8]
L0305  bl       ext_00004
L0306  ldr      x2, [x21]
L0307  mov      x1, x22
L0308  mov      x3, xzr
L0309  mov      x21, x0
L0310  bl       ext_00380
L0311  ldr      x8, [x23]
L0312  ldr      x8, [x8, #0xb8]
L0313  str      x21, [x8, #0x20]
L0314  cbz      x20, L0401
L0315  adrp     x8, ext_00137
L0316  ldr      x8, [x8, #0x850]
L0317  mov      x0, x20
L0318  mov      x1, x21
L0319  ldr      x2, [x8]
L0320  bl       ext_00396
L0321  ldr      x0, [x23]
L0322  ldr      x20, [x19, #0x38]
L0323  ldr      w8, [x0, #0xe0]
L0324  cbnz     w8, L0327
L0325  bl       ext_00016
L0326  ldr      x0, [x23]
L0327  ldr      x8, [x0, #0xb8]
L0328  ldr      x21, [x8, #0x28]
L0329  cbnz     x21, L0350
L0330  adrp     x24, ext_00137
L0331  adrp     x21, ext_00137
L0332  ldr      w8, [x0, #0xe0]
L0333  ldr      x24, [x24, #0x820]
L0334  ldr      x21, [x21, #0x8c0]
L0335  cbnz     w8, L0338
L0336  bl       ext_00016
L0337  ldr      x0, [x23]
L0338  ldr      x8, [x0, #0xb8]
L0339  ldr      x0, [x24]
L0340  ldr      x22, [x8]
L0341  bl       ext_00004
L0342  ldr      x2, [x21]
L0343  mov      x1, x22
L0344  mov      x3, xzr
L0345  mov      x21, x0
L0346  bl       ext_00376
L0347  ldr      x8, [x23]
L0348  ldr      x8, [x8, #0xb8]
L0349  str      x21, [x8, #0x28]
L0350  cbz      x20, L0401
L0351  adrp     x8, ext_00137
L0352  ldr      x8, [x8, #0x858]
L0353  mov      x0, x20
L0354  mov      x1, x21
L0355  ldr      x2, [x8]
L0356  bl       ext_00377
L0357  ldr      x0, [x23]
L0358  ldp      x20, x19, [x19, #0x38]
L0359  ldr      w8, [x0, #0xe0]
L0360  cbnz     w8, L0363
L0361  bl       ext_00016
L0362  ldr      x0, [x23]
L0363  ldr      x8, [x0, #0xb8]
L0364  ldr      x21, [x8, #0x30]
L0365  cbnz     x21, L0386
L0366  adrp     x24, ext_00137
L0367  adrp     x21, ext_00137
L0368  ldr      w8, [x0, #0xe0]
L0369  ldr      x24, [x24, #0x830]
L0370  ldr      x21, [x21, #0x8c8]
L0371  cbnz     w8, L0374
L0372  bl       ext_00016
L0373  ldr      x0, [x23]
L0374  ldr      x8, [x0, #0xb8]
L0375  ldr      x0, [x24]
L0376  ldr      x22, [x8]
L0377  bl       ext_00004
L0378  ldr      x2, [x21]
L0379  mov      x1, x22
L0380  mov      x3, xzr
L0381  mov      x21, x0
L0382  bl       ext_00391
L0383  ldr      x8, [x23]
L0384  ldr      x8, [x8, #0xb8]
L0385  str      x21, [x8, #0x30]
L0386  cbz      x19, L0401
L0387  adrp     x8, ext_00137
L0388  ldr      x8, [x8, #0x888]
L0389  mov      x0, x19
L0390  mov      x1, x20
L0391  mov      x2, x21
L0392  ldr      x4, [x8]
L0393  ldp      x29, x30, [sp, #0x50]
L0394  ldp      x20, x19, [sp, #0x40]
L0395  ldp      x22, x21, [sp, #0x30]
L0396  ldp      x24, x23, [sp, #0x20]
L0397  ldp      x26, x25, [sp, #0x10]
L0398  mov      x3, xzr
L0399  ldp      x28, x27, [sp], #0x60
L0400  b        ext_00397
L0401  bl       ext_00011

; 100713  DropItemConfigMgr::GetBattleRougeConfig(libId, id)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00137
L0006  ldrb     w8, [x23, #0x7e9]
L0007  ldr      x22, [x22, #0x480]
L0008  mov      w19, w2
L0009  mov      w20, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x480]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x8d0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x7e9]
L0020  ldr      x0, [x22]
L0021  str      xzr, [sp, #8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      x0, [x21, #0x40]
L0026  cbz      x0, L0041
L0027  adrp     x8, ext_00137
L0028  ldr      x8, [x8, #0x8d0]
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

; 100714  DropItemConfigMgr::GetBattleRougeConfigList(libId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7ea]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x8d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x8e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7ea]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x38]
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0x8e0]
L0021  ldr      x1, [x8]
L0022  bl       ext_00378
L0023  cbz      x0, L0037
L0024  adrp     x8, ext_00137
L0025  ldr      x8, [x8, #0x8d8]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00032
L0030  ldr      x8, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  tst      w0, #1
L0034  csel     x0, x8, xzr, ne
L0035  add      sp, sp, #0x30
L0036  ret
L0037  bl       ext_00011

; 100715  DropItemConfigMgr::GetDropItemLibCfgs(libId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7eb]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x8e8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x8f0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7eb]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x10]
L0018  cbz      x0, L0035
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0x8f0]
L0021  ldr      x1, [x8]
L0022  bl       ext_00378
L0023  cbz      x0, L0035
L0024  adrp     x8, ext_00137
L0025  ldr      x8, [x8, #0x8e8]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00032
L0030  ldr      x0, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 100716  DropItemConfigMgr::GetDropItemCfg(itemId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7ec]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x8f8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x900]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7ec]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x18]
L0018  cbz      x0, L0035
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0x900]
L0021  ldr      x1, [x8]
L0022  bl       ext_00399
L0023  cbz      x0, L0035
L0024  adrp     x8, ext_00137
L0025  ldr      x8, [x8, #0x8f8]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00032
L0030  ldr      x0, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 100717  DropItemConfigMgr::GetDropCfg(dropId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7ed]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x908]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x910]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7ed]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x20]
L0018  cbz      x0, L0035
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0x910]
L0021  ldr      x1, [x8]
L0022  bl       ext_00399
L0023  cbz      x0, L0035
L0024  adrp     x8, ext_00137
L0025  ldr      x8, [x8, #0x908]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00032
L0030  ldr      x0, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 100718  DropItemConfigMgr::GetBootyConfigByBootyID(bootyID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x7ee]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x918]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x920]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x7ee]
L0016  str      xzr, [sp, #8]
L0017  ldr      x0, [x20, #0x30]
L0018  cbz      x0, L0037
L0019  adrp     x8, ext_00137
L0020  ldr      x8, [x8, #0x920]
L0021  ldr      x1, [x8]
L0022  bl       ext_00400
L0023  cbz      x0, L0037
L0024  adrp     x8, ext_00137
L0025  ldr      x8, [x8, #0x918]
L0026  add      x2, sp, #8
L0027  mov      w1, w19
L0028  ldr      x3, [x8]
L0029  bl       ext_00013
L0030  ldr      x8, [sp, #8]
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  tst      w0, #1
L0034  csel     x0, x8, xzr, ne
L0035  add      sp, sp, #0x30
L0036  ret
L0037  bl       ext_00011
