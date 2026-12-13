; 98236  AICondition::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00137
L0006  adrp     x23, ext_00137
L0007  ldrb     w8, [x20, #0x761]
L0008  ldr      x21, [x21, #0x198]
L0009  ldr      x23, [x23, #0x1a0]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0065
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x1a8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x198]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x1b0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x1b8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00137
L0025  ldr      x0, [x0, #0x1c0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x1c8]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00137
L0031  ldr      x0, [x0, #0x1d0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00137
L0034  ldr      x0, [x0, #0x1d8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00137
L0037  ldr      x0, [x0, #0x1e0]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00137
L0040  ldr      x0, [x0, #0x1e8]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00137
L0043  ldr      x0, [x0, #0x1f0]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00137
L0046  ldr      x0, [x0, #0x1f8]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00137
L0049  ldr      x0, [x0, #0x200]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00137
L0052  ldr      x0, [x0, #0x208]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00137
L0055  ldr      x0, [x0, #0x210]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00137
L0058  ldr      x0, [x0, #0x218]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00137
L0061  ldr      x0, [x0, #0x1a0]
L0062  bl       ext_00002
L0063  mov      w8, #1
L0064  strb     w8, [x20, #0x761]
L0065  ldr      x0, [x21]
L0066  mov      w1, #6
L0067  bl       ext_00007
L0068  ldr      x8, [x23]
L0069  mov      x20, x0
L0070  ldr      w9, [x8, #0xe0]
L0071  cbnz     w9, L0075
L0072  mov      x0, x8
L0073  bl       ext_00016
L0074  ldr      x8, [x23]
L0075  ldr      x9, [x8, #0xb8]
L0076  adrp     x24, ext_00137
L0077  ldr      x21, [x9, #8]
L0078  ldr      x24, [x24, #0x1b0]
L0079  cbnz     x21, L0099
L0080  adrp     x21, ext_00137
L0081  ldr      w9, [x8, #0xe0]
L0082  ldr      x21, [x21, #0x1c0]
L0083  cbnz     w9, L0087
L0084  mov      x0, x8
L0085  bl       ext_00016
L0086  ldr      x8, [x23]
L0087  ldr      x8, [x8, #0xb8]
L0088  ldr      x0, [x24]
L0089  ldr      x22, [x8]
L0090  bl       ext_00004
L0091  ldr      x2, [x21]
L0092  mov      x1, x22
L0093  mov      x3, xzr
L0094  mov      x21, x0
L0095  bl       ext_00172
L0096  ldr      x8, [x23]
L0097  ldr      x8, [x8, #0xb8]
L0098  str      x21, [x8, #8]
L0099  cbz      x20, L0454
L0100  ldr      w8, [x20, #0x18]
L0101  cbz      w8, L0453
L0102  str      x21, [x20, #0x20]
L0103  ldr      x0, [x23]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0108
L0106  bl       ext_00016
L0107  ldr      x0, [x23]
L0108  ldr      x8, [x0, #0xb8]
L0109  ldr      x21, [x8, #0x10]
L0110  cbnz     x21, L0129
L0111  adrp     x21, ext_00137
L0112  ldr      w8, [x0, #0xe0]
L0113  ldr      x21, [x21, #0x1d8]
L0114  cbnz     w8, L0117
L0115  bl       ext_00016
L0116  ldr      x0, [x23]
L0117  ldr      x8, [x0, #0xb8]
L0118  ldr      x0, [x24]
L0119  ldr      x22, [x8]
L0120  bl       ext_00004
L0121  ldr      x2, [x21]
L0122  mov      x1, x22
L0123  mov      x3, xzr
L0124  mov      x21, x0
L0125  bl       ext_00172
L0126  ldr      x8, [x23]
L0127  ldr      x8, [x8, #0xb8]
L0128  str      x21, [x8, #0x10]
L0129  ldr      w8, [x20, #0x18]
L0130  cmp      w8, #1
L0131  b.ls     L0453
L0132  str      x21, [x20, #0x28]
L0133  ldr      x0, [x23]
L0134  ldr      w8, [x0, #0xe0]
L0135  cbnz     w8, L0138
L0136  bl       ext_00016
L0137  ldr      x0, [x23]
L0138  ldr      x8, [x0, #0xb8]
L0139  ldr      x21, [x8, #0x18]
L0140  cbnz     x21, L0159
L0141  adrp     x21, ext_00137
L0142  ldr      w8, [x0, #0xe0]
L0143  ldr      x21, [x21, #0x1e0]
L0144  cbnz     w8, L0147
L0145  bl       ext_00016
L0146  ldr      x0, [x23]
L0147  ldr      x8, [x0, #0xb8]
L0148  ldr      x0, [x24]
L0149  ldr      x22, [x8]
L0150  bl       ext_00004
L0151  ldr      x2, [x21]
L0152  mov      x1, x22
L0153  mov      x3, xzr
L0154  mov      x21, x0
L0155  bl       ext_00172
L0156  ldr      x8, [x23]
L0157  ldr      x8, [x8, #0xb8]
L0158  str      x21, [x8, #0x18]
L0159  ldr      w8, [x20, #0x18]
L0160  cmp      w8, #2
L0161  b.ls     L0453
L0162  str      x21, [x20, #0x30]
L0163  ldr      x0, [x23]
L0164  ldr      w8, [x0, #0xe0]
L0165  cbnz     w8, L0168
L0166  bl       ext_00016
L0167  ldr      x0, [x23]
L0168  ldr      x8, [x0, #0xb8]
L0169  ldr      x21, [x8, #0x20]
L0170  cbnz     x21, L0189
L0171  adrp     x21, ext_00137
L0172  ldr      w8, [x0, #0xe0]
L0173  ldr      x21, [x21, #0x1e8]
L0174  cbnz     w8, L0177
L0175  bl       ext_00016
L0176  ldr      x0, [x23]
L0177  ldr      x8, [x0, #0xb8]
L0178  ldr      x0, [x24]
L0179  ldr      x22, [x8]
L0180  bl       ext_00004
L0181  ldr      x2, [x21]
L0182  mov      x1, x22
L0183  mov      x3, xzr
L0184  mov      x21, x0
L0185  bl       ext_00172
L0186  ldr      x8, [x23]
L0187  ldr      x8, [x8, #0xb8]
L0188  str      x21, [x8, #0x20]
L0189  ldr      w8, [x20, #0x18]
L0190  cmp      w8, #3
L0191  b.ls     L0453
L0192  str      x21, [x20, #0x38]
L0193  ldr      x0, [x23]
L0194  ldr      w8, [x0, #0xe0]
L0195  cbnz     w8, L0198
L0196  bl       ext_00016
L0197  ldr      x0, [x23]
L0198  ldr      x8, [x0, #0xb8]
L0199  ldr      x21, [x8, #0x28]
L0200  cbnz     x21, L0219
L0201  adrp     x21, ext_00137
L0202  ldr      w8, [x0, #0xe0]
L0203  ldr      x21, [x21, #0x1f0]
L0204  cbnz     w8, L0207
L0205  bl       ext_00016
L0206  ldr      x0, [x23]
L0207  ldr      x8, [x0, #0xb8]
L0208  ldr      x0, [x24]
L0209  ldr      x22, [x8]
L0210  bl       ext_00004
L0211  ldr      x2, [x21]
L0212  mov      x1, x22
L0213  mov      x3, xzr
L0214  mov      x21, x0
L0215  bl       ext_00172
L0216  ldr      x8, [x23]
L0217  ldr      x8, [x8, #0xb8]
L0218  str      x21, [x8, #0x28]
L0219  ldr      w8, [x20, #0x18]
L0220  cmp      w8, #4
L0221  b.ls     L0453
L0222  str      x21, [x20, #0x40]
L0223  ldr      x0, [x23]
L0224  ldr      w8, [x0, #0xe0]
L0225  cbnz     w8, L0228
L0226  bl       ext_00016
L0227  ldr      x0, [x23]
L0228  ldr      x8, [x0, #0xb8]
L0229  ldr      x21, [x8, #0x30]
L0230  cbnz     x21, L0249
L0231  adrp     x21, ext_00137
L0232  ldr      w8, [x0, #0xe0]
L0233  ldr      x21, [x21, #0x1f8]
L0234  cbnz     w8, L0237
L0235  bl       ext_00016
L0236  ldr      x0, [x23]
L0237  ldr      x8, [x0, #0xb8]
L0238  ldr      x0, [x24]
L0239  ldr      x22, [x8]
L0240  bl       ext_00004
L0241  ldr      x2, [x21]
L0242  mov      x1, x22
L0243  mov      x3, xzr
L0244  mov      x21, x0
L0245  bl       ext_00172
L0246  ldr      x8, [x23]
L0247  ldr      x8, [x8, #0xb8]
L0248  str      x21, [x8, #0x30]
L0249  ldr      w8, [x20, #0x18]
L0250  cmp      w8, #5
L0251  b.ls     L0453
L0252  str      x21, [x20, #0x48]
L0253  cbz      x19, L0454
L0254  adrp     x8, ext_00137
L0255  ldr      x8, [x8, #0x1a8]
L0256  str      x20, [x19, #0x10]
L0257  mov      w1, #6
L0258  ldr      x0, [x8]
L0259  bl       ext_00007
L0260  ldr      x8, [x23]
L0261  mov      x20, x0
L0262  ldr      w9, [x8, #0xe0]
L0263  cbnz     w9, L0267
L0264  mov      x0, x8
L0265  bl       ext_00016
L0266  ldr      x8, [x23]
L0267  ldr      x9, [x8, #0xb8]
L0268  adrp     x24, ext_00137
L0269  ldr      x21, [x9, #0x38]
L0270  ldr      x24, [x24, #0x1b8]
L0271  cbnz     x21, L0291
L0272  adrp     x21, ext_00137
L0273  ldr      w9, [x8, #0xe0]
L0274  ldr      x21, [x21, #0x200]
L0275  cbnz     w9, L0279
L0276  mov      x0, x8
L0277  bl       ext_00016
L0278  ldr      x8, [x23]
L0279  ldr      x8, [x8, #0xb8]
L0280  ldr      x0, [x24]
L0281  ldr      x22, [x8]
L0282  bl       ext_00004
L0283  ldr      x2, [x21]
L0284  mov      x1, x22
L0285  mov      x3, xzr
L0286  mov      x21, x0
L0287  bl       ext_00173
L0288  ldr      x8, [x23]
L0289  ldr      x8, [x8, #0xb8]
L0290  str      x21, [x8, #0x38]
L0291  cbz      x20, L0454
L0292  ldr      w8, [x20, #0x18]
L0293  cbz      w8, L0453
L0294  str      x21, [x20, #0x20]
L0295  ldr      x0, [x23]
L0296  ldr      w8, [x0, #0xe0]
L0297  cbnz     w8, L0300
L0298  bl       ext_00016
L0299  ldr      x0, [x23]
L0300  ldr      x8, [x0, #0xb8]
L0301  ldr      x21, [x8, #0x40]
L0302  cbnz     x21, L0321
L0303  adrp     x21, ext_00137
L0304  ldr      w8, [x0, #0xe0]
L0305  ldr      x21, [x21, #0x208]
L0306  cbnz     w8, L0309
L0307  bl       ext_00016
L0308  ldr      x0, [x23]
L0309  ldr      x8, [x0, #0xb8]
L0310  ldr      x0, [x24]
L0311  ldr      x22, [x8]
L0312  bl       ext_00004
L0313  ldr      x2, [x21]
L0314  mov      x1, x22
L0315  mov      x3, xzr
L0316  mov      x21, x0
L0317  bl       ext_00173
L0318  ldr      x8, [x23]
L0319  ldr      x8, [x8, #0xb8]
L0320  str      x21, [x8, #0x40]
L0321  ldr      w8, [x20, #0x18]
L0322  cmp      w8, #1
L0323  b.ls     L0453
L0324  str      x21, [x20, #0x28]
L0325  ldr      x0, [x23]
L0326  ldr      w8, [x0, #0xe0]
L0327  cbnz     w8, L0330
L0328  bl       ext_00016
L0329  ldr      x0, [x23]
L0330  ldr      x8, [x0, #0xb8]
L0331  ldr      x21, [x8, #0x48]
L0332  cbnz     x21, L0351
L0333  adrp     x21, ext_00137
L0334  ldr      w8, [x0, #0xe0]
L0335  ldr      x21, [x21, #0x210]
L0336  cbnz     w8, L0339
L0337  bl       ext_00016
L0338  ldr      x0, [x23]
L0339  ldr      x8, [x0, #0xb8]
L0340  ldr      x0, [x24]
L0341  ldr      x22, [x8]
L0342  bl       ext_00004
L0343  ldr      x2, [x21]
L0344  mov      x1, x22
L0345  mov      x3, xzr
L0346  mov      x21, x0
L0347  bl       ext_00173
L0348  ldr      x8, [x23]
L0349  ldr      x8, [x8, #0xb8]
L0350  str      x21, [x8, #0x48]
L0351  ldr      w8, [x20, #0x18]
L0352  cmp      w8, #2
L0353  b.ls     L0453
L0354  str      x21, [x20, #0x30]
L0355  ldr      x0, [x23]
L0356  ldr      w8, [x0, #0xe0]
L0357  cbnz     w8, L0360
L0358  bl       ext_00016
L0359  ldr      x0, [x23]
L0360  ldr      x8, [x0, #0xb8]
L0361  ldr      x21, [x8, #0x50]
L0362  cbnz     x21, L0381
L0363  adrp     x21, ext_00137
L0364  ldr      w8, [x0, #0xe0]
L0365  ldr      x21, [x21, #0x218]
L0366  cbnz     w8, L0369
L0367  bl       ext_00016
L0368  ldr      x0, [x23]
L0369  ldr      x8, [x0, #0xb8]
L0370  ldr      x0, [x24]
L0371  ldr      x22, [x8]
L0372  bl       ext_00004
L0373  ldr      x2, [x21]
L0374  mov      x1, x22
L0375  mov      x3, xzr
L0376  mov      x21, x0
L0377  bl       ext_00173
L0378  ldr      x8, [x23]
L0379  ldr      x8, [x8, #0xb8]
L0380  str      x21, [x8, #0x50]
L0381  ldr      w8, [x20, #0x18]
L0382  cmp      w8, #3
L0383  b.ls     L0453
L0384  str      x21, [x20, #0x38]
L0385  ldr      x0, [x23]
L0386  ldr      w8, [x0, #0xe0]
L0387  cbnz     w8, L0390
L0388  bl       ext_00016
L0389  ldr      x0, [x23]
L0390  ldr      x8, [x0, #0xb8]
L0391  ldr      x21, [x8, #0x58]
L0392  cbnz     x21, L0411
L0393  adrp     x21, ext_00137
L0394  ldr      w8, [x0, #0xe0]
L0395  ldr      x21, [x21, #0x1c8]
L0396  cbnz     w8, L0399
L0397  bl       ext_00016
L0398  ldr      x0, [x23]
L0399  ldr      x8, [x0, #0xb8]
L0400  ldr      x0, [x24]
L0401  ldr      x22, [x8]
L0402  bl       ext_00004
L0403  ldr      x2, [x21]
L0404  mov      x1, x22
L0405  mov      x3, xzr
L0406  mov      x21, x0
L0407  bl       ext_00173
L0408  ldr      x8, [x23]
L0409  ldr      x8, [x8, #0xb8]
L0410  str      x21, [x8, #0x58]
L0411  ldr      w8, [x20, #0x18]
L0412  cmp      w8, #4
L0413  b.ls     L0453
L0414  str      x21, [x20, #0x40]
L0415  ldr      x0, [x23]
L0416  ldr      w8, [x0, #0xe0]
L0417  cbnz     w8, L0420
L0418  bl       ext_00016
L0419  ldr      x0, [x23]
L0420  ldr      x8, [x0, #0xb8]
L0421  ldr      x21, [x8, #0x60]
L0422  cbnz     x21, L0441
L0423  adrp     x21, ext_00137
L0424  ldr      w8, [x0, #0xe0]
L0425  ldr      x21, [x21, #0x1d0]
L0426  cbnz     w8, L0429
L0427  bl       ext_00016
L0428  ldr      x0, [x23]
L0429  ldr      x8, [x0, #0xb8]
L0430  ldr      x0, [x24]
L0431  ldr      x22, [x8]
L0432  bl       ext_00004
L0433  ldr      x2, [x21]
L0434  mov      x1, x22
L0435  mov      x3, xzr
L0436  mov      x21, x0
L0437  bl       ext_00173
L0438  ldr      x8, [x23]
L0439  ldr      x8, [x8, #0xb8]
L0440  str      x21, [x8, #0x60]
L0441  ldr      w8, [x20, #0x18]
L0442  cmp      w8, #5
L0443  b.ls     L0453
L0444  str      x21, [x20, #0x48]
L0445  str      x20, [x19, #0x18]
L0446  mov      x0, x19
L0447  ldp      x19, x30, [sp, #0x30]
L0448  ldp      x21, x20, [sp, #0x20]
L0449  ldp      x23, x22, [sp, #0x10]
L0450  mov      x1, xzr
L0451  ldr      x24, [sp], #0x40
L0452  b        ext_00015
L0453  bl       ext_00012
L0454  bl       ext_00011

; 98237  AICondition::Init(config)
L0000  str      x1, [x0, #0x20]
L0001  ret

; 98238  AICondition::Check(context)
L0000  ldr      x8, [x0]
L0001  ldp      x4, x3, [x8, #0x178]
L0002  br       x4

; 98239  AICondition::OnCheck(context)
L0000  mov      w0, #1
L0001  ret
