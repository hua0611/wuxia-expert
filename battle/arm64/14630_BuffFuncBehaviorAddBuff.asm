; 98682  BuffFuncBehaviorAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xcbb]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x558]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xcbb]
L0015  ldr      x8, [x19, #0x18]
L0016  cbz      x8, L0384
L0017  ldr      x20, [x8, #0x18]
L0018  cbz      x20, L0384
L0019  adrp     x21, ext_00001
L0020  ldr      x21, [x21, #0x698]
L0021  ldr      x0, [x21]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      w8, [x20, #0x18]
L0026  cbz      w8, L0385
L0027  add      x0, x20, #0x20
L0028  mov      x1, xzr
L0029  bl       FP::AsInt
L0030  ldr      x8, [x19, #0x18]
L0031  str      w0, [x19, #0x38]
L0032  cbz      x8, L0384
L0033  ldr      x8, [x8, #0x18]
L0034  cbz      x8, L0384
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w9, #1
L0037  b.ls     L0385
L0038  add      x0, x8, #0x28
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  ldr      x8, [x19, #0x18]
L0042  str      w0, [x19, #0x3c]
L0043  cbz      x8, L0384
L0044  ldr      x8, [x8, #0x18]
L0045  cbz      x8, L0384
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      w9, #2
L0048  b.ls     L0385
L0049  ldr      x20, [x8, #0x30]
L0050  mov      w0, #0x2710
L0051  mov      x1, xzr
L0052  bl       FP::op_Implicit
L0053  mov      x1, x0
L0054  mov      x0, x20
L0055  mov      x2, xzr
L0056  bl       FP::op_Division
L0057  ldr      x8, [x19, #0x18]
L0058  str      x0, [x19, #0x40]
L0059  cbz      x8, L0384
L0060  ldr      x8, [x8, #0x18]
L0061  cbz      x8, L0384
L0062  ldr      w9, [x8, #0x18]
L0063  cmp      w9, #3
L0064  b.ls     L0385
L0065  adrp     x20, ext_00023
L0066  ldr      x20, [x20, #0x558]
L0067  add      x0, x8, #0x38
L0068  mov      x1, xzr
L0069  bl       FP::AsInt
L0070  cmp      w0, #1
L0071  b.lt     L0094
L0072  mov      w1, w0
L0073  ldr      x0, [x19, #0x48]
L0074  cbz      x0, L0384
L0075  ldr      w10, [x0, #0x1c]
L0076  ldr      x8, [x0, #0x10]
L0077  ldr      x9, [x20]
L0078  add      w10, w10, #1
L0079  str      w10, [x0, #0x1c]
L0080  cbz      x8, L0384
L0081  ldrsw    x10, [x0, #0x18]
L0082  ldr      w11, [x8, #0x18]
L0083  cmp      w10, w11
L0084  b.hs     L0090
L0085  add      w9, w10, #1
L0086  add      x8, x8, x10, lsl #2
L0087  str      w9, [x0, #0x18]
L0088  str      w1, [x8, #0x20]
L0089  b        L0094
L0090  ldr      x8, [x9, #0x20]
L0091  ldr      x8, [x8, #0xc0]
L0092  ldr      x2, [x8, #0x70]
L0093  bl       ext_00088
L0094  ldr      x8, [x19, #0x18]
L0095  cbz      x8, L0384
L0096  ldr      x22, [x8, #0x18]
L0097  cbz      x22, L0384
L0098  ldr      x0, [x21]
L0099  ldr      w8, [x0, #0xe0]
L0100  cbnz     w8, L0102
L0101  bl       ext_00016
L0102  ldr      w8, [x22, #0x18]
L0103  cmp      w8, #4
L0104  b.ls     L0385
L0105  add      x0, x22, #0x40
L0106  mov      x1, xzr
L0107  bl       FP::AsInt
L0108  cmp      w0, #1
L0109  b.lt     L0132
L0110  mov      w1, w0
L0111  ldr      x0, [x19, #0x48]
L0112  cbz      x0, L0384
L0113  ldr      w10, [x0, #0x1c]
L0114  ldr      x8, [x0, #0x10]
L0115  ldr      x9, [x20]
L0116  add      w10, w10, #1
L0117  str      w10, [x0, #0x1c]
L0118  cbz      x8, L0384
L0119  ldrsw    x10, [x0, #0x18]
L0120  ldr      w11, [x8, #0x18]
L0121  cmp      w10, w11
L0122  b.hs     L0128
L0123  add      w9, w10, #1
L0124  add      x8, x8, x10, lsl #2
L0125  str      w9, [x0, #0x18]
L0126  str      w1, [x8, #0x20]
L0127  b        L0132
L0128  ldr      x8, [x9, #0x20]
L0129  ldr      x8, [x8, #0xc0]
L0130  ldr      x2, [x8, #0x70]
L0131  bl       ext_00088
L0132  ldr      x8, [x19, #0x18]
L0133  cbz      x8, L0384
L0134  ldr      x22, [x8, #0x18]
L0135  cbz      x22, L0384
L0136  ldr      x0, [x21]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  ldr      w8, [x22, #0x18]
L0141  cmp      w8, #5
L0142  b.ls     L0385
L0143  add      x0, x22, #0x48
L0144  mov      x1, xzr
L0145  bl       FP::AsInt
L0146  cmp      w0, #1
L0147  b.lt     L0170
L0148  mov      w1, w0
L0149  ldr      x0, [x19, #0x48]
L0150  cbz      x0, L0384
L0151  ldr      w10, [x0, #0x1c]
L0152  ldr      x8, [x0, #0x10]
L0153  ldr      x9, [x20]
L0154  add      w10, w10, #1
L0155  str      w10, [x0, #0x1c]
L0156  cbz      x8, L0384
L0157  ldrsw    x10, [x0, #0x18]
L0158  ldr      w11, [x8, #0x18]
L0159  cmp      w10, w11
L0160  b.hs     L0166
L0161  add      w9, w10, #1
L0162  add      x8, x8, x10, lsl #2
L0163  str      w9, [x0, #0x18]
L0164  str      w1, [x8, #0x20]
L0165  b        L0170
L0166  ldr      x8, [x9, #0x20]
L0167  ldr      x8, [x8, #0xc0]
L0168  ldr      x2, [x8, #0x70]
L0169  bl       ext_00088
L0170  ldr      x8, [x19, #0x18]
L0171  cbz      x8, L0384
L0172  ldr      x22, [x8, #0x18]
L0173  cbz      x22, L0384
L0174  ldr      x0, [x21]
L0175  ldr      w8, [x0, #0xe0]
L0176  cbnz     w8, L0178
L0177  bl       ext_00016
L0178  ldr      w8, [x22, #0x18]
L0179  cmp      w8, #6
L0180  b.ls     L0385
L0181  add      x0, x22, #0x50
L0182  mov      x1, xzr
L0183  bl       FP::AsInt
L0184  cmp      w0, #1
L0185  b.lt     L0208
L0186  mov      w1, w0
L0187  ldr      x0, [x19, #0x48]
L0188  cbz      x0, L0384
L0189  ldr      w10, [x0, #0x1c]
L0190  ldr      x8, [x0, #0x10]
L0191  ldr      x9, [x20]
L0192  add      w10, w10, #1
L0193  str      w10, [x0, #0x1c]
L0194  cbz      x8, L0384
L0195  ldrsw    x10, [x0, #0x18]
L0196  ldr      w11, [x8, #0x18]
L0197  cmp      w10, w11
L0198  b.hs     L0204
L0199  add      w9, w10, #1
L0200  add      x8, x8, x10, lsl #2
L0201  str      w9, [x0, #0x18]
L0202  str      w1, [x8, #0x20]
L0203  b        L0208
L0204  ldr      x8, [x9, #0x20]
L0205  ldr      x8, [x8, #0xc0]
L0206  ldr      x2, [x8, #0x70]
L0207  bl       ext_00088
L0208  ldr      x8, [x19, #0x18]
L0209  cbz      x8, L0384
L0210  ldr      x22, [x8, #0x18]
L0211  cbz      x22, L0384
L0212  ldr      x0, [x21]
L0213  ldr      w8, [x0, #0xe0]
L0214  cbnz     w8, L0216
L0215  bl       ext_00016
L0216  ldr      w8, [x22, #0x18]
L0217  cmp      w8, #7
L0218  b.ls     L0385
L0219  add      x0, x22, #0x58
L0220  mov      x1, xzr
L0221  bl       FP::AsInt
L0222  cmp      w0, #1
L0223  b.lt     L0246
L0224  mov      w1, w0
L0225  ldr      x0, [x19, #0x48]
L0226  cbz      x0, L0384
L0227  ldr      w10, [x0, #0x1c]
L0228  ldr      x8, [x0, #0x10]
L0229  ldr      x9, [x20]
L0230  add      w10, w10, #1
L0231  str      w10, [x0, #0x1c]
L0232  cbz      x8, L0384
L0233  ldrsw    x10, [x0, #0x18]
L0234  ldr      w11, [x8, #0x18]
L0235  cmp      w10, w11
L0236  b.hs     L0242
L0237  add      w9, w10, #1
L0238  add      x8, x8, x10, lsl #2
L0239  str      w9, [x0, #0x18]
L0240  str      w1, [x8, #0x20]
L0241  b        L0246
L0242  ldr      x8, [x9, #0x20]
L0243  ldr      x8, [x8, #0xc0]
L0244  ldr      x2, [x8, #0x70]
L0245  bl       ext_00088
L0246  ldr      x8, [x19, #0x18]
L0247  cbz      x8, L0384
L0248  ldr      x9, [x8, #0x18]
L0249  cbz      x9, L0384
L0250  ldr      w10, [x9, #0x18]
L0251  cmp      w10, #8
L0252  b.ls     L0385
L0253  ldr      x9, [x9, #0x60]
L0254  str      x9, [x19, #0x50]
L0255  ldr      x8, [x8, #0x18]
L0256  cbz      x8, L0384
L0257  ldr      w9, [x8, #0x18]
L0258  cmp      w9, #9
L0259  b.ls     L0385
L0260  ldr      x0, [x21]
L0261  ldr      x20, [x8, #0x68]
L0262  ldr      w9, [x0, #0xe0]
L0263  cbnz     w9, L0265
L0264  bl       ext_00016
L0265  mov      w0, #0x2710
L0266  mov      x1, xzr
L0267  bl       FP::op_Implicit
L0268  mov      x1, x0
L0269  mov      x0, x20
L0270  mov      x2, xzr
L0271  bl       FP::op_Division
L0272  ldr      x8, [x19, #0x18]
L0273  str      x0, [x19, #0x60]
L0274  cbz      x8, L0384
L0275  ldr      x8, [x8, #0x18]
L0276  cbz      x8, L0384
L0277  ldr      w9, [x8, #0x18]
L0278  cmp      w9, #9
L0279  b.ls     L0385
L0280  add      x0, x8, #0x68
L0281  mov      x1, xzr
L0282  bl       FP::AsInt
L0283  ldr      x8, [x19, #0x18]
L0284  str      w0, [x19, #0x90]
L0285  cbz      x8, L0384
L0286  ldr      x8, [x8, #0x18]
L0287  cbz      x8, L0384
L0288  ldr      w9, [x8, #0x18]
L0289  cmp      w9, #0xa
L0290  b.ls     L0385
L0291  add      x0, x8, #0x70
L0292  mov      x1, xzr
L0293  bl       FP::AsInt
L0294  ldr      x8, [x19, #0x18]
L0295  str      w0, [x19, #0x68]
L0296  cbz      x8, L0384
L0297  ldr      x8, [x8, #0x18]
L0298  cbz      x8, L0384
L0299  ldr      w9, [x8, #0x18]
L0300  cmp      w9, #0xb
L0301  b.ls     L0385
L0302  ldr      x20, [x8, #0x78]
L0303  mov      w0, #0x2710
L0304  mov      x1, xzr
L0305  bl       FP::op_Implicit
L0306  mov      x1, x0
L0307  mov      x0, x20
L0308  mov      x2, xzr
L0309  bl       FP::op_Division
L0310  ldr      x8, [x19, #0x18]
L0311  str      x0, [x19, #0x70]
L0312  cbz      x8, L0384
L0313  ldr      x8, [x8, #0x18]
L0314  cbz      x8, L0384
L0315  ldr      w9, [x8, #0x18]
L0316  cmp      w9, #0xc
L0317  b.ls     L0385
L0318  ldr      x20, [x8, #0x80]
L0319  mov      w0, #0x2710
L0320  mov      x1, xzr
L0321  bl       FP::op_Implicit
L0322  mov      x1, x0
L0323  mov      x0, x20
L0324  mov      x2, xzr
L0325  bl       FP::op_Division
L0326  ldr      x8, [x19, #0x18]
L0327  str      x0, [x19, #0x78]
L0328  cbz      x8, L0384
L0329  ldr      x8, [x8, #0x18]
L0330  cbz      x8, L0384
L0331  ldr      w9, [x8, #0x18]
L0332  cmp      w9, #0xd
L0333  b.ls     L0385
L0334  ldr      x20, [x8, #0x88]
L0335  mov      w0, #0x2710
L0336  mov      x1, xzr
L0337  bl       FP::op_Implicit
L0338  mov      x1, x0
L0339  mov      x0, x20
L0340  mov      x2, xzr
L0341  bl       FP::op_Division
L0342  ldr      x8, [x19, #0x18]
L0343  str      x0, [x19, #0x80]
L0344  cbz      x8, L0384
L0345  ldr      x20, [x8, #0x18]
L0346  cbz      x20, L0384
L0347  ldr      w9, [x20, #0x18]
L0348  cmp      w9, #0xf
L0349  b.lt     L0363
L0350  ldr      x0, [x21]
L0351  ldr      w8, [x0, #0xe0]
L0352  cbnz     w8, L0357
L0353  bl       ext_00016
L0354  ldr      w8, [x20, #0x18]
L0355  cmp      w8, #0xe
L0356  b.ls     L0385
L0357  add      x0, x20, #0x90
L0358  mov      x1, xzr
L0359  bl       FP::AsInt
L0360  ldr      x8, [x19, #0x18]
L0361  str      w0, [x19, #0x88]
L0362  cbz      x8, L0384
L0363  ldr      x20, [x8, #0x18]
L0364  cbz      x20, L0384
L0365  ldr      w8, [x20, #0x18]
L0366  cmp      w8, #0x10
L0367  b.lt     L0379
L0368  ldr      x0, [x21]
L0369  ldr      w8, [x0, #0xe0]
L0370  cbnz     w8, L0375
L0371  bl       ext_00016
L0372  ldr      w8, [x20, #0x18]
L0373  cmp      w8, #0xf
L0374  b.ls     L0385
L0375  add      x0, x20, #0x98
L0376  mov      x1, xzr
L0377  bl       FP::AsInt
L0378  str      w0, [x19, #0x8c]
L0379  mov      x0, x19
L0380  ldp      x19, x30, [sp, #0x20]
L0381  ldp      x21, x20, [sp, #0x10]
L0382  ldr      x22, [sp], #0x30
L0383  b        BuffFuncBehaviorAddBuff::RegisterEvent
L0384  bl       ext_00011
L0385  bl       ext_00012

; 98683  BuffFuncBehaviorAddBuff::CanTrigger()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xcbc]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xcbc]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x50]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x30]
L0023  bl       FP::op_LessThanOrEqual
L0024  tbnz     w0, #0, L0037
L0025  ldr      x0, [x21]
L0026  ldr      x20, [x19, #0x58]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x21]
L0031  ldr      x8, [x0, #0xb8]
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  ldr      x1, [x8, #0x30]
L0035  bl       FP::op_Equality
L0036  tbz      w0, #0, L0041
L0037  ldp      x19, x30, [sp, #0x10]
L0038  mov      w0, #1
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret
L0041  mov      x0, x19
L0042  mov      x1, xzr
L0043  bl       BuffBaseFunc::get_Context
L0044  cbz      x0, L0062
L0045  ldr      x8, [x21]
L0046  ldr      x20, [x0, #0x20]
L0047  ldp      x21, x19, [x19, #0x50]
L0048  ldr      w9, [x8, #0xe0]
L0049  cbnz     w9, L0052
L0050  mov      x0, x8
L0051  bl       ext_00016
L0052  mov      x0, x19
L0053  mov      x1, x21
L0054  mov      x2, xzr
L0055  bl       FP::op_Addition
L0056  ldp      x19, x30, [sp, #0x10]
L0057  mov      x1, x0
L0058  mov      x0, x20
L0059  mov      x2, xzr
L0060  ldp      x21, x20, [sp], #0x20
L0061  b        FP::op_GreaterThanOrEqual
L0062  bl       ext_00011

; 98684  BuffFuncBehaviorAddBuff::RegisterEvent()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xcbd]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0106
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x318]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xcf8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xb28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0xb08]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0xb28]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0xb10]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0xb30]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00184
L0033  ldr      x0, [x0, #0xb38]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00184
L0036  ldr      x0, [x0, #0xb40]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00137
L0039  ldr      x0, [x0, #0x320]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00184
L0042  ldr      x0, [x0, #0xb48]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00184
L0045  ldr      x0, [x0, #0xb50]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00184
L0048  ldr      x0, [x0, #0xb58]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00184
L0051  ldr      x0, [x0, #0xb60]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00184
L0054  ldr      x0, [x0, #0xb68]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00184
L0057  ldr      x0, [x0, #0xb70]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00184
L0060  ldr      x0, [x0, #0xb78]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00184
L0063  ldr      x0, [x0, #0xb80]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00184
L0066  ldr      x0, [x0, #0xb88]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00184
L0069  ldr      x0, [x0, #0xb90]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00184
L0072  ldr      x0, [x0, #0xb98]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00184
L0075  ldr      x0, [x0, #0xba0]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00184
L0078  ldr      x0, [x0, #0xba8]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00184
L0081  ldr      x0, [x0, #0xbb0]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00184
L0084  ldr      x0, [x0, #0xbb8]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00184
L0087  ldr      x0, [x0, #0xbc0]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00184
L0090  ldr      x0, [x0, #0xbc8]
L0091  bl       ext_00002
L0092  adrp     x0, ext_00184
L0093  ldr      x0, [x0, #0xbd0]
L0094  bl       ext_00002
L0095  adrp     x0, ext_00184
L0096  ldr      x0, [x0, #0xbd8]
L0097  bl       ext_00002
L0098  adrp     x0, ext_00184
L0099  ldr      x0, [x0, #0xbe0]
L0100  bl       ext_00002
L0101  adrp     x0, ext_00184
L0102  ldr      x0, [x0, #0xbe8]
L0103  bl       ext_00002
L0104  mov      w8, #1
L0105  strb     w8, [x20, #0xcbd]
L0106  ldr      w8, [x19, #0x38]
L0107  sub      w13, w8, #1
L0108  cmp      w13, #0x17
L0109  b.hi     L0497
L0110  adrp     x14, ext_00114
L0111  adrp     x8, ext_00001
L0112  adrp     x22, ext_00184
L0113  adrp     x11, ext_00137
L0114  adrp     x24, ext_00137
L0115  adrp     x12, ext_00191
L0116  adrp     x25, ext_00184
L0117  adrp     x9, ext_00023
L0118  adrp     x10, ext_00184
L0119  add      x14, x14, #0xbc6
L0120  adrp     x23, ext_00184
L0121  ldr      x8, [x8, #0x980]
L0122  ldr      x22, [x22, #0xb40]
L0123  ldr      x11, [x11, #0x318]
L0124  ldr      x24, [x24, #0x320]
L0125  ldr      x12, [x12, #0xcf8]
L0126  ldr      x25, [x25, #0xb38]
L0127  ldr      x9, [x9, #0xb28]
L0128  ldr      x10, [x10, #0xb28]
L0129  adr      x15, L0134
L0130  ldrh     w16, [x14, x13, lsl #1]
L0131  add      x15, x15, x16, lsl #2
L0132  ldr      x23, [x23, #0xb30]
L0133  br       x15
L0134  ldr      x8, [x19, #0x20]
L0135  cbz      x8, L0502
L0136  adrp     x21, ext_00184
L0137  ldr      x20, [x8, #0x200]
L0138  ldr      x0, [x10]
L0139  ldr      x21, [x21, #0xb68]
L0140  b        L0276
L0141  ldr      x9, [x19, #0x20]
L0142  cbz      x9, L0502
L0143  ldr      x0, [x8]
L0144  adrp     x21, ext_00184
L0145  ldr      x20, [x9, #0x200]
L0146  ldr      x21, [x21, #0xb98]
L0147  bl       ext_00004
L0148  ldr      x2, [x21]
L0149  mov      x1, x19
L0150  mov      x3, xzr
L0151  mov      x21, x0
L0152  bl       ext_00028
L0153  cbz      x20, L0502
L0154  ldr      x3, [x19, #0x20]
L0155  ldr      x4, [x22]
L0156  mov      w1, #0x1a
L0157  b        L0490
L0158  ldr      x8, [x19, #0x20]
L0159  cbz      x8, L0502
L0160  ldr      x0, [x9]
L0161  adrp     x21, ext_00184
L0162  ldr      x20, [x8, #0x200]
L0163  ldr      x21, [x21, #0xb48]
L0164  bl       ext_00004
L0165  ldr      x2, [x21]
L0166  mov      x1, x19
L0167  mov      x3, xzr
L0168  mov      x21, x0
L0169  bl       ext_00024
L0170  cbz      x20, L0502
L0171  ldr      x3, [x19, #0x20]
L0172  mov      w1, #0x1f
L0173  b        L0308
L0174  ldr      x8, [x19, #0x20]
L0175  cbz      x8, L0502
L0176  adrp     x21, ext_00184
L0177  ldr      x20, [x8, #0x200]
L0178  ldr      x0, [x10]
L0179  ldr      x21, [x21, #0xb60]
L0180  b        L0276
L0181  ldr      x8, [x19, #0x20]
L0182  cbz      x8, L0502
L0183  ldr      x0, [x9]
L0184  adrp     x21, ext_00184
L0185  ldr      x20, [x8, #0x200]
L0186  ldr      x21, [x21, #0xbe0]
L0187  bl       ext_00004
L0188  ldr      x2, [x21]
L0189  mov      x1, x19
L0190  mov      x3, xzr
L0191  mov      x21, x0
L0192  bl       ext_00024
L0193  cbz      x20, L0502
L0194  ldr      x3, [x19, #0x20]
L0195  mov      w1, #0x2f
L0196  b        L0308
L0197  ldr      x8, [x19, #0x20]
L0198  cbz      x8, L0502
L0199  ldr      x0, [x9]
L0200  adrp     x21, ext_00184
L0201  ldr      x20, [x8, #0x200]
L0202  ldr      x21, [x21, #0xbe8]
L0203  bl       ext_00004
L0204  ldr      x2, [x21]
L0205  mov      x1, x19
L0206  mov      x3, xzr
L0207  mov      x21, x0
L0208  bl       ext_00024
L0209  cbz      x20, L0502
L0210  ldr      x3, [x19, #0x20]
L0211  mov      w1, #0x30
L0212  b        L0308
L0213  ldr      x8, [x19, #0x20]
L0214  cbz      x8, L0502
L0215  ldr      x0, [x12]
L0216  adrp     x21, ext_00184
L0217  ldr      x20, [x8, #0x200]
L0218  ldr      x21, [x21, #0xbc0]
L0219  bl       ext_00004
L0220  ldr      x2, [x21]
L0221  mov      x1, x19
L0222  mov      x3, xzr
L0223  mov      x21, x0
L0224  bl       ext_00196
L0225  cbz      x20, L0502
L0226  ldr      x3, [x19, #0x20]
L0227  ldr      x4, [x25]
L0228  mov      w1, #0x21
L0229  b        L0450
L0230  ldr      x9, [x19, #0x20]
L0231  cbz      x9, L0502
L0232  adrp     x21, ext_00184
L0233  ldr      x20, [x9, #0x200]
L0234  ldr      x0, [x8]
L0235  ldr      x21, [x21, #0xb78]
L0236  b        L0339
L0237  ldr      x9, [x19, #0x20]
L0238  cbz      x9, L0502
L0239  ldr      x0, [x8]
L0240  adrp     x21, ext_00184
L0241  ldr      x20, [x9, #0x200]
L0242  ldr      x21, [x21, #0xb88]
L0243  bl       ext_00004
L0244  ldr      x2, [x21]
L0245  mov      x1, x19
L0246  mov      x3, xzr
L0247  mov      x21, x0
L0248  bl       ext_00028
L0249  cbz      x20, L0502
L0250  ldr      x3, [x19, #0x20]
L0251  ldr      x4, [x22]
L0252  mov      w1, #0x1b
L0253  b        L0490
L0254  ldr      x8, [x19, #0x20]
L0255  cbz      x8, L0502
L0256  ldr      x0, [x9]
L0257  adrp     x21, ext_00184
L0258  ldr      x20, [x8, #0x200]
L0259  ldr      x21, [x21, #0xb50]
L0260  bl       ext_00004
L0261  ldr      x2, [x21]
L0262  mov      x1, x19
L0263  mov      x3, xzr
L0264  mov      x21, x0
L0265  bl       ext_00024
L0266  cbz      x20, L0502
L0267  ldr      x3, [x19, #0x20]
L0268  mov      w1, #0x1d
L0269  b        L0308
L0270  ldr      x8, [x19, #0x20]
L0271  cbz      x8, L0502
L0272  adrp     x21, ext_00184
L0273  ldr      x20, [x8, #0x200]
L0274  ldr      x0, [x10]
L0275  ldr      x21, [x21, #0xb58]
L0276  bl       ext_00004
L0277  ldr      x2, [x21]
L0278  mov      x1, x19
L0279  mov      x3, xzr
L0280  mov      x21, x0
L0281  bl       ext_00029
L0282  cbz      x20, L0502
L0283  ldr      x3, [x19, #0x20]
L0284  ldr      x4, [x23]
L0285  mov      x0, x20
L0286  mov      x2, x21
L0287  ldp      x19, x30, [sp, #0x30]
L0288  ldp      x21, x20, [sp, #0x20]
L0289  ldp      x23, x22, [sp, #0x10]
L0290  mov      w1, #0x16
L0291  ldp      x25, x24, [sp], #0x40
L0292  b        ext_00217
L0293  ldr      x8, [x19, #0x20]
L0294  cbz      x8, L0502
L0295  ldr      x0, [x9]
L0296  adrp     x21, ext_00184
L0297  ldr      x20, [x8, #0x200]
L0298  ldr      x21, [x21, #0xbd0]
L0299  bl       ext_00004
L0300  ldr      x2, [x21]
L0301  mov      x1, x19
L0302  mov      x3, xzr
L0303  mov      x21, x0
L0304  bl       ext_00024
L0305  cbz      x20, L0502
L0306  ldr      x3, [x19, #0x20]
L0307  mov      w1, #0x1c
L0308  mov      x0, x20
L0309  mov      x2, x21
L0310  ldp      x19, x30, [sp, #0x30]
L0311  ldp      x21, x20, [sp, #0x20]
L0312  ldp      x23, x22, [sp, #0x10]
L0313  mov      x4, xzr
L0314  ldp      x25, x24, [sp], #0x40
L0315  b        ActorEntityEventDispatcher::AddEventListener
L0316  ldr      x8, [x19, #0x20]
L0317  cbz      x8, L0502
L0318  ldr      x0, [x11]
L0319  adrp     x21, ext_00184
L0320  ldr      x20, [x8, #0x200]
L0321  ldr      x21, [x21, #0xbb0]
L0322  bl       ext_00004
L0323  ldr      x2, [x21]
L0324  mov      x1, x19
L0325  mov      x3, xzr
L0326  mov      x21, x0
L0327  bl       ext_00177
L0328  cbz      x20, L0502
L0329  ldr      x3, [x19, #0x20]
L0330  ldr      x4, [x24]
L0331  mov      w1, #0x28
L0332  b        L0400
L0333  ldr      x9, [x19, #0x20]
L0334  cbz      x9, L0502
L0335  adrp     x21, ext_00184
L0336  ldr      x20, [x9, #0x200]
L0337  ldr      x0, [x8]
L0338  ldr      x21, [x21, #0xb70]
L0339  bl       ext_00004
L0340  ldr      x2, [x21]
L0341  mov      x1, x19
L0342  mov      x3, xzr
L0343  mov      x21, x0
L0344  bl       ext_00028
L0345  cbz      x20, L0502
L0346  ldr      x3, [x19, #0x20]
L0347  ldr      x4, [x22]
L0348  mov      w1, #0x18
L0349  b        L0490
L0350  ldr      x9, [x19, #0x20]
L0351  cbz      x9, L0502
L0352  ldr      x0, [x8]
L0353  adrp     x21, ext_00184
L0354  ldr      x20, [x9, #0x200]
L0355  ldr      x21, [x21, #0xbc8]
L0356  bl       ext_00004
L0357  ldr      x2, [x21]
L0358  mov      x1, x19
L0359  mov      x3, xzr
L0360  mov      x21, x0
L0361  bl       ext_00028
L0362  cbz      x20, L0502
L0363  ldr      x3, [x19, #0x20]
L0364  ldr      x4, [x22]
L0365  mov      w1, #0x23
L0366  b        L0490
L0367  ldr      x9, [x19, #0x20]
L0368  cbz      x9, L0502
L0369  ldr      x0, [x8]
L0370  adrp     x21, ext_00184
L0371  ldr      x20, [x9, #0x200]
L0372  ldr      x21, [x21, #0xb90]
L0373  bl       ext_00004
L0374  ldr      x2, [x21]
L0375  mov      x1, x19
L0376  mov      x3, xzr
L0377  mov      x21, x0
L0378  bl       ext_00028
L0379  cbz      x20, L0502
L0380  ldr      x3, [x19, #0x20]
L0381  ldr      x4, [x22]
L0382  mov      w1, #0x2e
L0383  b        L0490
L0384  ldr      x8, [x19, #0x20]
L0385  cbz      x8, L0502
L0386  ldr      x0, [x11]
L0387  adrp     x21, ext_00184
L0388  ldr      x20, [x8, #0x200]
L0389  ldr      x21, [x21, #0xba0]
L0390  bl       ext_00004
L0391  ldr      x2, [x21]
L0392  mov      x1, x19
L0393  mov      x3, xzr
L0394  mov      x21, x0
L0395  bl       ext_00177
L0396  cbz      x20, L0502
L0397  ldr      x3, [x19, #0x20]
L0398  ldr      x4, [x24]
L0399  mov      w1, #0xe
L0400  mov      x0, x20
L0401  mov      x2, x21
L0402  ldp      x19, x30, [sp, #0x30]
L0403  ldp      x21, x20, [sp, #0x20]
L0404  ldp      x23, x22, [sp, #0x10]
L0405  ldp      x25, x24, [sp], #0x40
L0406  b        ext_00178
L0407  ldr      x8, [x19, #0x20]
L0408  cbz      x8, L0502
L0409  adrp     x9, ext_00184
L0410  ldr      x9, [x9, #0xb08]
L0411  adrp     x21, ext_00184
L0412  ldr      x20, [x8, #0x200]
L0413  ldr      x0, [x9]
L0414  ldr      x21, [x21, #0xb80]
L0415  bl       ext_00004
L0416  ldr      x2, [x21]
L0417  mov      x1, x19
L0418  mov      x3, xzr
L0419  mov      x21, x0
L0420  bl       ext_00214
L0421  cbz      x20, L0502
L0422  adrp     x8, ext_00184
L0423  ldr      x8, [x8, #0xb10]
L0424  ldr      x3, [x19, #0x20]
L0425  mov      x0, x20
L0426  mov      x2, x21
L0427  ldr      x4, [x8]
L0428  ldp      x19, x30, [sp, #0x30]
L0429  ldp      x21, x20, [sp, #0x20]
L0430  ldp      x23, x22, [sp, #0x10]
L0431  mov      w1, #0x12
L0432  ldp      x25, x24, [sp], #0x40
L0433  b        ext_00215
L0434  ldr      x8, [x19, #0x20]
L0435  cbz      x8, L0502
L0436  ldr      x0, [x12]
L0437  adrp     x21, ext_00184
L0438  ldr      x20, [x8, #0x200]
L0439  ldr      x21, [x21, #0xba8]
L0440  bl       ext_00004
L0441  ldr      x2, [x21]
L0442  mov      x1, x19
L0443  mov      x3, xzr
L0444  mov      x21, x0
L0445  bl       ext_00196
L0446  cbz      x20, L0502
L0447  ldr      x3, [x19, #0x20]
L0448  ldr      x4, [x25]
L0449  mov      w1, #0x22
L0450  mov      x0, x20
L0451  mov      x2, x21
L0452  ldp      x19, x30, [sp, #0x30]
L0453  ldp      x21, x20, [sp, #0x20]
L0454  ldp      x23, x22, [sp, #0x10]
L0455  ldp      x25, x24, [sp], #0x40
L0456  b        ext_00218
L0457  ldr      x9, [x19, #0x20]
L0458  cbz      x9, L0502
L0459  ldr      x0, [x8]
L0460  adrp     x21, ext_00184
L0461  ldr      x20, [x9, #0x200]
L0462  ldr      x21, [x21, #0xbd8]
L0463  bl       ext_00004
L0464  ldr      x2, [x21]
L0465  mov      x1, x19
L0466  mov      x3, xzr
L0467  mov      x21, x0
L0468  bl       ext_00028
L0469  cbz      x20, L0502
L0470  ldr      x3, [x19, #0x20]
L0471  ldr      x4, [x22]
L0472  mov      w1, #0x24
L0473  b        L0490
L0474  ldr      x9, [x19, #0x20]
L0475  cbz      x9, L0502
L0476  ldr      x0, [x8]
L0477  adrp     x21, ext_00184
L0478  ldr      x20, [x9, #0x200]
L0479  ldr      x21, [x21, #0xbb8]
L0480  bl       ext_00004
L0481  ldr      x2, [x21]
L0482  mov      x1, x19
L0483  mov      x3, xzr
L0484  mov      x21, x0
L0485  bl       ext_00028
L0486  cbz      x20, L0502
L0487  ldr      x3, [x19, #0x20]
L0488  ldr      x4, [x22]
L0489  mov      w1, #0x29
L0490  mov      x0, x20
L0491  mov      x2, x21
L0492  ldp      x19, x30, [sp, #0x30]
L0493  ldp      x21, x20, [sp, #0x20]
L0494  ldp      x23, x22, [sp, #0x10]
L0495  ldp      x25, x24, [sp], #0x40
L0496  b        ext_00211
L0497  ldp      x19, x30, [sp, #0x30]
L0498  ldp      x21, x20, [sp, #0x20]
L0499  ldp      x23, x22, [sp, #0x10]
L0500  ldp      x25, x24, [sp], #0x40
L0501  ret
L0502  bl       ext_00011

; 98685  BuffFuncBehaviorAddBuff::OnDestroy()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xcbe]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0103
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x318]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xcf8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xb28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0xb08]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0xb28]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0xb20]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0xbf0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00184
L0033  ldr      x0, [x0, #0xbf8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00184
L0036  ldr      x0, [x0, #0xc00]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00137
L0039  ldr      x0, [x0, #0x338]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00184
L0042  ldr      x0, [x0, #0xb48]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00184
L0045  ldr      x0, [x0, #0xb50]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00184
L0048  ldr      x0, [x0, #0xb58]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00184
L0051  ldr      x0, [x0, #0xb60]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00184
L0054  ldr      x0, [x0, #0xb68]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00184
L0057  ldr      x0, [x0, #0xb70]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00184
L0060  ldr      x0, [x0, #0xb78]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00184
L0063  ldr      x0, [x0, #0xb80]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00184
L0066  ldr      x0, [x0, #0xb88]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00184
L0069  ldr      x0, [x0, #0xb90]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00184
L0072  ldr      x0, [x0, #0xb98]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00184
L0075  ldr      x0, [x0, #0xba0]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00184
L0078  ldr      x0, [x0, #0xba8]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00184
L0081  ldr      x0, [x0, #0xbb0]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00184
L0084  ldr      x0, [x0, #0xbb8]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00184
L0087  ldr      x0, [x0, #0xbc0]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00184
L0090  ldr      x0, [x0, #0xbc8]
L0091  bl       ext_00002
L0092  adrp     x0, ext_00184
L0093  ldr      x0, [x0, #0xbd8]
L0094  bl       ext_00002
L0095  adrp     x0, ext_00184
L0096  ldr      x0, [x0, #0xbe0]
L0097  bl       ext_00002
L0098  adrp     x0, ext_00184
L0099  ldr      x0, [x0, #0xbe8]
L0100  bl       ext_00002
L0101  mov      w8, #1
L0102  strb     w8, [x20, #0xcbe]
L0103  ldr      w8, [x19, #0x38]
L0104  sub      w13, w8, #1
L0105  cmp      w13, #0x17
L0106  b.hi     L0385
L0107  adrp     x14, ext_00114
L0108  adrp     x8, ext_00001
L0109  adrp     x22, ext_00184
L0110  adrp     x11, ext_00137
L0111  adrp     x24, ext_00137
L0112  adrp     x12, ext_00191
L0113  adrp     x25, ext_00184
L0114  adrp     x9, ext_00023
L0115  adrp     x10, ext_00184
L0116  add      x14, x14, #0xbf6
L0117  adrp     x23, ext_00184
L0118  ldr      x8, [x8, #0x980]
L0119  ldr      x22, [x22, #0xc00]
L0120  ldr      x11, [x11, #0x318]
L0121  ldr      x24, [x24, #0x338]
L0122  ldr      x12, [x12, #0xcf8]
L0123  ldr      x25, [x25, #0xbf8]
L0124  ldr      x9, [x9, #0xb28]
L0125  ldr      x10, [x10, #0xb28]
L0126  adr      x15, L0131
L0127  ldrh     w16, [x14, x13, lsl #1]
L0128  add      x15, x15, x16, lsl #2
L0129  ldr      x23, [x23, #0xbf0]
L0130  br       x15
L0131  ldr      x8, [x19, #0x20]
L0132  cbz      x8, L0466
L0133  adrp     x21, ext_00184
L0134  ldr      x20, [x8, #0x200]
L0135  ldr      x0, [x10]
L0136  ldr      x21, [x21, #0xb68]
L0137  b        L0369
L0138  ldr      x9, [x19, #0x20]
L0139  cbz      x9, L0466
L0140  ldr      x0, [x8]
L0141  adrp     x21, ext_00184
L0142  ldr      x20, [x9, #0x200]
L0143  ldr      x21, [x21, #0xb98]
L0144  bl       ext_00004
L0145  ldr      x2, [x21]
L0146  mov      x1, x19
L0147  mov      x3, xzr
L0148  mov      x21, x0
L0149  bl       ext_00028
L0150  cbz      x20, L0466
L0151  ldr      x3, [x22]
L0152  mov      w1, #0x1a
L0153  b        L0459
L0154  ldr      x8, [x19, #0x20]
L0155  cbz      x8, L0466
L0156  ldr      x0, [x9]
L0157  adrp     x21, ext_00184
L0158  ldr      x20, [x8, #0x200]
L0159  ldr      x21, [x21, #0xbe0]
L0160  bl       ext_00004
L0161  ldr      x2, [x21]
L0162  mov      x1, x19
L0163  mov      x3, xzr
L0164  mov      x21, x0
L0165  bl       ext_00024
L0166  cbz      x20, L0466
L0167  mov      w1, #0x2f
L0168  b        L0262
L0169  ldr      x8, [x19, #0x20]
L0170  cbz      x8, L0466
L0171  ldr      x0, [x9]
L0172  adrp     x21, ext_00184
L0173  ldr      x20, [x8, #0x200]
L0174  ldr      x21, [x21, #0xbe8]
L0175  bl       ext_00004
L0176  ldr      x2, [x21]
L0177  mov      x1, x19
L0178  mov      x3, xzr
L0179  mov      x21, x0
L0180  bl       ext_00024
L0181  cbz      x20, L0466
L0182  mov      w1, #0x30
L0183  b        L0262
L0184  ldr      x8, [x19, #0x20]
L0185  cbz      x8, L0466
L0186  adrp     x9, ext_00184
L0187  ldr      x9, [x9, #0xb08]
L0188  adrp     x21, ext_00184
L0189  ldr      x20, [x8, #0x200]
L0190  ldr      x0, [x9]
L0191  ldr      x21, [x21, #0xb80]
L0192  bl       ext_00004
L0193  ldr      x2, [x21]
L0194  mov      x1, x19
L0195  mov      x3, xzr
L0196  mov      x21, x0
L0197  bl       ext_00214
L0198  cbz      x20, L0466
L0199  adrp     x8, ext_00184
L0200  ldr      x8, [x8, #0xb20]
L0201  mov      x0, x20
L0202  mov      x2, x21
L0203  ldp      x19, x30, [sp, #0x30]
L0204  ldr      x3, [x8]
L0205  ldp      x21, x20, [sp, #0x20]
L0206  ldp      x23, x22, [sp, #0x10]
L0207  mov      w1, #0x12
L0208  ldp      x25, x24, [sp], #0x40
L0209  b        ext_00216
L0210  ldr      x9, [x19, #0x20]
L0211  cbz      x9, L0466
L0212  ldr      x0, [x8]
L0213  adrp     x21, ext_00184
L0214  ldr      x20, [x9, #0x200]
L0215  ldr      x21, [x21, #0xbb8]
L0216  bl       ext_00004
L0217  ldr      x2, [x21]
L0218  mov      x1, x19
L0219  mov      x3, xzr
L0220  mov      x21, x0
L0221  bl       ext_00028
L0222  cbz      x20, L0466
L0223  ldr      x3, [x22]
L0224  mov      w1, #0x29
L0225  b        L0459
L0226  ldr      x9, [x19, #0x20]
L0227  cbz      x9, L0466
L0228  adrp     x21, ext_00184
L0229  ldr      x20, [x9, #0x200]
L0230  ldr      x0, [x8]
L0231  ldr      x21, [x21, #0xb78]
L0232  b        L0412
L0233  ldr      x8, [x19, #0x20]
L0234  cbz      x8, L0466
L0235  ldr      x0, [x9]
L0236  adrp     x21, ext_00184
L0237  ldr      x20, [x8, #0x200]
L0238  ldr      x21, [x21, #0xb50]
L0239  bl       ext_00004
L0240  ldr      x2, [x21]
L0241  mov      x1, x19
L0242  mov      x3, xzr
L0243  mov      x21, x0
L0244  bl       ext_00024
L0245  cbz      x20, L0466
L0246  mov      w1, #0x1d
L0247  b        L0262
L0248  ldr      x8, [x19, #0x20]
L0249  cbz      x8, L0466
L0250  ldr      x0, [x9]
L0251  adrp     x21, ext_00184
L0252  ldr      x20, [x8, #0x200]
L0253  ldr      x21, [x21, #0xb48]
L0254  bl       ext_00004
L0255  ldr      x2, [x21]
L0256  mov      x1, x19
L0257  mov      x3, xzr
L0258  mov      x21, x0
L0259  bl       ext_00024
L0260  cbz      x20, L0466
L0261  mov      w1, #0x1f
L0262  mov      x0, x20
L0263  mov      x2, x21
L0264  ldp      x19, x30, [sp, #0x30]
L0265  ldp      x21, x20, [sp, #0x20]
L0266  ldp      x23, x22, [sp, #0x10]
L0267  mov      x3, xzr
L0268  ldp      x25, x24, [sp], #0x40
L0269  b        ActorEntityEventDispatcher::RemoveEventListener
L0270  ldr      x8, [x19, #0x20]
L0271  cbz      x8, L0466
L0272  adrp     x21, ext_00184
L0273  ldr      x20, [x8, #0x200]
L0274  ldr      x0, [x10]
L0275  ldr      x21, [x21, #0xb58]
L0276  b        L0369
L0277  ldr      x8, [x19, #0x20]
L0278  cbz      x8, L0466
L0279  ldr      x0, [x12]
L0280  adrp     x21, ext_00184
L0281  ldr      x20, [x8, #0x200]
L0282  ldr      x21, [x21, #0xbc0]
L0283  bl       ext_00004
L0284  ldr      x2, [x21]
L0285  mov      x1, x19
L0286  mov      x3, xzr
L0287  mov      x21, x0
L0288  bl       ext_00196
L0289  cbz      x20, L0466
L0290  ldr      x3, [x25]
L0291  mov      w1, #0x21
L0292  b        L0308
L0293  ldr      x8, [x19, #0x20]
L0294  cbz      x8, L0466
L0295  ldr      x0, [x12]
L0296  adrp     x21, ext_00184
L0297  ldr      x20, [x8, #0x200]
L0298  ldr      x21, [x21, #0xba8]
L0299  bl       ext_00004
L0300  ldr      x2, [x21]
L0301  mov      x1, x19
L0302  mov      x3, xzr
L0303  mov      x21, x0
L0304  bl       ext_00196
L0305  cbz      x20, L0466
L0306  ldr      x3, [x25]
L0307  mov      w1, #0x22
L0308  mov      x0, x20
L0309  mov      x2, x21
L0310  ldp      x19, x30, [sp, #0x30]
L0311  ldp      x21, x20, [sp, #0x20]
L0312  ldp      x23, x22, [sp, #0x10]
L0313  ldp      x25, x24, [sp], #0x40
L0314  b        ext_00219
L0315  ldr      x9, [x19, #0x20]
L0316  cbz      x9, L0466
L0317  ldr      x0, [x8]
L0318  adrp     x21, ext_00184
L0319  ldr      x20, [x9, #0x200]
L0320  ldr      x21, [x21, #0xbc8]
L0321  bl       ext_00004
L0322  ldr      x2, [x21]
L0323  mov      x1, x19
L0324  mov      x3, xzr
L0325  mov      x21, x0
L0326  bl       ext_00028
L0327  cbz      x20, L0466
L0328  ldr      x3, [x22]
L0329  mov      w1, #0x23
L0330  b        L0459
L0331  ldr      x9, [x19, #0x20]
L0332  cbz      x9, L0466
L0333  ldr      x0, [x8]
L0334  adrp     x21, ext_00184
L0335  ldr      x20, [x9, #0x200]
L0336  ldr      x21, [x21, #0xb90]
L0337  bl       ext_00004
L0338  ldr      x2, [x21]
L0339  mov      x1, x19
L0340  mov      x3, xzr
L0341  mov      x21, x0
L0342  bl       ext_00028
L0343  cbz      x20, L0466
L0344  ldr      x3, [x22]
L0345  mov      w1, #0x2e
L0346  b        L0459
L0347  ldr      x9, [x19, #0x20]
L0348  cbz      x9, L0466
L0349  ldr      x0, [x8]
L0350  adrp     x21, ext_00184
L0351  ldr      x20, [x9, #0x200]
L0352  ldr      x21, [x21, #0xb88]
L0353  bl       ext_00004
L0354  ldr      x2, [x21]
L0355  mov      x1, x19
L0356  mov      x3, xzr
L0357  mov      x21, x0
L0358  bl       ext_00028
L0359  cbz      x20, L0466
L0360  ldr      x3, [x22]
L0361  mov      w1, #0x1b
L0362  b        L0459
L0363  ldr      x8, [x19, #0x20]
L0364  cbz      x8, L0466
L0365  adrp     x21, ext_00184
L0366  ldr      x20, [x8, #0x200]
L0367  ldr      x0, [x10]
L0368  ldr      x21, [x21, #0xb60]
L0369  bl       ext_00004
L0370  ldr      x2, [x21]
L0371  mov      x1, x19
L0372  mov      x3, xzr
L0373  mov      x21, x0
L0374  bl       ext_00029
L0375  cbz      x20, L0466
L0376  ldr      x3, [x23]
L0377  mov      x0, x20
L0378  mov      x2, x21
L0379  ldp      x19, x30, [sp, #0x30]
L0380  ldp      x21, x20, [sp, #0x20]
L0381  ldp      x23, x22, [sp, #0x10]
L0382  mov      w1, #0x16
L0383  ldp      x25, x24, [sp], #0x40
L0384  b        ext_00220
L0385  ldp      x19, x30, [sp, #0x30]
L0386  ldp      x21, x20, [sp, #0x20]
L0387  ldp      x23, x22, [sp, #0x10]
L0388  ldp      x25, x24, [sp], #0x40
L0389  ret
L0390  ldr      x8, [x19, #0x20]
L0391  cbz      x8, L0466
L0392  ldr      x0, [x11]
L0393  adrp     x21, ext_00184
L0394  ldr      x20, [x8, #0x200]
L0395  ldr      x21, [x21, #0xbb0]
L0396  bl       ext_00004
L0397  ldr      x2, [x21]
L0398  mov      x1, x19
L0399  mov      x3, xzr
L0400  mov      x21, x0
L0401  bl       ext_00177
L0402  cbz      x20, L0466
L0403  ldr      x3, [x24]
L0404  mov      w1, #0x28
L0405  b        L0437
L0406  ldr      x9, [x19, #0x20]
L0407  cbz      x9, L0466
L0408  adrp     x21, ext_00184
L0409  ldr      x20, [x9, #0x200]
L0410  ldr      x0, [x8]
L0411  ldr      x21, [x21, #0xb70]
L0412  bl       ext_00004
L0413  ldr      x2, [x21]
L0414  mov      x1, x19
L0415  mov      x3, xzr
L0416  mov      x21, x0
L0417  bl       ext_00028
L0418  cbz      x20, L0466
L0419  ldr      x3, [x22]
L0420  mov      w1, #0x18
L0421  b        L0459
L0422  ldr      x8, [x19, #0x20]
L0423  cbz      x8, L0466
L0424  ldr      x0, [x11]
L0425  adrp     x21, ext_00184
L0426  ldr      x20, [x8, #0x200]
L0427  ldr      x21, [x21, #0xba0]
L0428  bl       ext_00004
L0429  ldr      x2, [x21]
L0430  mov      x1, x19
L0431  mov      x3, xzr
L0432  mov      x21, x0
L0433  bl       ext_00177
L0434  cbz      x20, L0466
L0435  ldr      x3, [x24]
L0436  mov      w1, #0xe
L0437  mov      x0, x20
L0438  mov      x2, x21
L0439  ldp      x19, x30, [sp, #0x30]
L0440  ldp      x21, x20, [sp, #0x20]
L0441  ldp      x23, x22, [sp, #0x10]
L0442  ldp      x25, x24, [sp], #0x40
L0443  b        ext_00179
L0444  ldr      x9, [x19, #0x20]
L0445  cbz      x9, L0466
L0446  ldr      x0, [x8]
L0447  adrp     x21, ext_00184
L0448  ldr      x20, [x9, #0x200]
L0449  ldr      x21, [x21, #0xbd8]
L0450  bl       ext_00004
L0451  ldr      x2, [x21]
L0452  mov      x1, x19
L0453  mov      x3, xzr
L0454  mov      x21, x0
L0455  bl       ext_00028
L0456  cbz      x20, L0466
L0457  ldr      x3, [x22]
L0458  mov      w1, #0x24
L0459  mov      x0, x20
L0460  mov      x2, x21
L0461  ldp      x19, x30, [sp, #0x30]
L0462  ldp      x21, x20, [sp, #0x20]
L0463  ldp      x23, x22, [sp, #0x10]
L0464  ldp      x25, x24, [sp], #0x40
L0465  b        ext_00212
L0466  bl       ext_00011

; 98686  BuffFuncBehaviorAddBuff::OnAttackTarget(target, damageInfo)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x38]
L0003  mov      x19, x0
L0004  mov      x20, x1
L0005  cmp      w8, #0x18
L0006  b.eq     L0023
L0007  cmp      w8, #0xa
L0008  b.ne     L0038
L0009  mov      x0, x20
L0010  mov      x1, xzr
L0011  mov      x2, xzr
L0012  bl       ActorEntity::op_Equality
L0013  tbnz     w0, #0, L0066
L0014  cbz      x20, L0069
L0015  ldr      x0, [x20, #0xa0]
L0016  cbz      x0, L0069
L0017  mov      w1, #0x76
L0018  mov      x2, xzr
L0019  bl       BuffManger::GetBuffStackCount
L0020  cmp      w0, #0
L0021  b.gt     L0038
L0022  b        L0066
L0023  mov      x0, x20
L0024  mov      x1, xzr
L0025  mov      x2, xzr
L0026  bl       ActorEntity::op_Equality
L0027  tbnz     w0, #0, L0066
L0028  ldr      w1, [x19, #0x90]
L0029  cmp      w1, #1
L0030  b.lt     L0066
L0031  cbz      x20, L0069
L0032  ldr      x0, [x20, #0xa0]
L0033  cbz      x0, L0069
L0034  mov      x2, xzr
L0035  bl       BuffManger::GetBuffFlagCount
L0036  cmp      w0, #1
L0037  b.lt     L0066
L0038  ldr      x1, [x19, #0x40]
L0039  mov      x0, x19
L0040  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0041  ldr      x8, [x19, #0x20]
L0042  mov      x1, x0
L0043  mov      x0, x8
L0044  bl       BuffFuncHelper::CanTrigger
L0045  tbz      w0, #0, L0066
L0046  mov      x0, x19
L0047  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0048  tbz      w0, #0, L0066
L0049  mov      x0, x19
L0050  mov      x1, xzr
L0051  bl       BuffBaseFunc::get_Context
L0052  cbz      x0, L0069
L0053  ldr      x8, [x0, #0x20]
L0054  ldr      w0, [x19, #0x3c]
L0055  ldr      x1, [x19, #0x48]
L0056  ldr      x2, [x19, #0x20]
L0057  mov      w4, #0xfab
L0058  mov      x3, x20
L0059  mov      w5, wzr
L0060  str      x8, [x19, #0x58]
L0061  bl       BuffFuncHelper::TriggerBuff
L0062  mov      x0, x19
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldr      x20, [sp], #0x20
L0065  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldr      x20, [sp], #0x20
L0068  ret
L0069  bl       ext_00011

; 98687  BuffFuncBehaviorAddBuff::OnKillEntity(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x38]
L0003  mov      x19, x0
L0004  mov      x20, x1
L0005  cmp      w8, #0x17
L0006  b.ne     L0022
L0007  mov      x0, x20
L0008  mov      x1, xzr
L0009  mov      x2, xzr
L0010  bl       ActorEntity::op_Equality
L0011  tbnz     w0, #0, L0050
L0012  ldr      w1, [x19, #0x90]
L0013  cmp      w1, #1
L0014  b.lt     L0050
L0015  cbz      x20, L0053
L0016  ldr      x0, [x20, #0xa0]
L0017  cbz      x0, L0053
L0018  mov      x2, xzr
L0019  bl       BuffManger::GetBuffFlagCount
L0020  cmp      w0, #1
L0021  b.lt     L0050
L0022  ldr      x1, [x19, #0x40]
L0023  mov      x0, x19
L0024  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0025  ldr      x8, [x19, #0x20]
L0026  mov      x1, x0
L0027  mov      x0, x8
L0028  bl       BuffFuncHelper::CanTrigger
L0029  tbz      w0, #0, L0050
L0030  mov      x0, x19
L0031  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0032  tbz      w0, #0, L0050
L0033  mov      x0, x19
L0034  mov      x1, xzr
L0035  bl       BuffBaseFunc::get_Context
L0036  cbz      x0, L0053
L0037  ldr      x8, [x0, #0x20]
L0038  ldr      w0, [x19, #0x3c]
L0039  ldr      x1, [x19, #0x48]
L0040  ldr      x2, [x19, #0x20]
L0041  mov      w4, #0xfab
L0042  mov      x3, x20
L0043  mov      w5, wzr
L0044  str      x8, [x19, #0x58]
L0045  bl       BuffFuncHelper::TriggerBuff
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldr      x20, [sp], #0x20
L0049  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldr      x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 98688  BuffFuncBehaviorAddBuff::OnBeAttack(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0042
L0003  ldr      x8, [x0, #0x20]
L0004  mov      x19, x0
L0005  cbz      x8, L0042
L0006  ldr      w9, [x1, #0x58]
L0007  ldr      w8, [x8, #0x58]
L0008  mov      x20, x1
L0009  cmp      w9, w8
L0010  b.eq     L0039
L0011  ldr      x1, [x19, #0x40]
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0014  ldr      x8, [x19, #0x20]
L0015  mov      x1, x0
L0016  mov      x0, x8
L0017  bl       BuffFuncHelper::CanTrigger
L0018  tbz      w0, #0, L0039
L0019  mov      x0, x19
L0020  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0021  tbz      w0, #0, L0039
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  bl       BuffBaseFunc::get_Context
L0025  cbz      x0, L0042
L0026  ldr      x8, [x0, #0x20]
L0027  ldr      w0, [x19, #0x3c]
L0028  ldr      x1, [x19, #0x48]
L0029  ldr      x2, [x19, #0x20]
L0030  mov      w4, #0xfab
L0031  mov      x3, x20
L0032  mov      w5, wzr
L0033  str      x8, [x19, #0x58]
L0034  bl       BuffFuncHelper::TriggerBuff
L0035  mov      x0, x19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldr      x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 98689  BuffFuncBehaviorAddBuff::OnBeAttackAndNotInReload(target)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x20]
L0002  cbz      x8, L0015
L0003  ldr      w9, [x8, #0x84]
L0004  and      w9, w9, #0xfffffffe
L0005  cmp      w9, #8
L0006  b.eq     L0011
L0007  ldr      x8, [x8, #0xa0]
L0008  cbz      x8, L0015
L0009  ldrb     w8, [x8, #0x83]
L0010  cbz      w8, L0013
L0011  ldr      x30, [sp], #0x10
L0012  ret
L0013  ldr      x30, [sp], #0x10
L0014  b        BuffFuncBehaviorAddBuff::OnBeAttack
L0015  bl       ext_00011

; 98690  BuffFuncBehaviorAddBuff::OnBeKill(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98691  BuffFuncBehaviorAddBuff::OnActorReload()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  mov      x19, x0
L0003  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0004  ldr      x8, [x19, #0x20]
L0005  mov      x1, x0
L0006  mov      x0, x8
L0007  bl       BuffFuncHelper::CanTrigger
L0008  tbz      w0, #0, L0028
L0009  mov      x0, x19
L0010  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0011  tbz      w0, #0, L0028
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0030
L0016  ldr      x8, [x0, #0x20]
L0017  ldr      w0, [x19, #0x3c]
L0018  ldr      x1, [x19, #0x48]
L0019  ldr      x2, [x19, #0x20]
L0020  mov      w4, #0xfab
L0021  mov      x3, xzr
L0022  mov      w5, wzr
L0023  str      x8, [x19, #0x58]
L0024  bl       BuffFuncHelper::TriggerBuff
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98692  BuffFuncBehaviorAddBuff::OnActorReloadEnd()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  mov      x19, x0
L0003  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0004  ldr      x8, [x19, #0x20]
L0005  mov      x1, x0
L0006  mov      x0, x8
L0007  bl       BuffFuncHelper::CanTrigger
L0008  tbz      w0, #0, L0028
L0009  mov      x0, x19
L0010  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0011  tbz      w0, #0, L0028
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0030
L0016  ldr      x8, [x0, #0x20]
L0017  ldr      w0, [x19, #0x3c]
L0018  ldr      x1, [x19, #0x48]
L0019  ldr      x2, [x19, #0x20]
L0020  mov      w4, #0xfab
L0021  mov      x3, xzr
L0022  mov      w5, wzr
L0023  str      x8, [x19, #0x58]
L0024  bl       BuffFuncHelper::TriggerBuff
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98693  BuffFuncBehaviorAddBuff::OnAttackTargetMakeCrit(target, damageInfo)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x2, L0037
L0003  ldrb     w8, [x2, #0x20]
L0004  cbz      w8, L0034
L0005  mov      x20, x1
L0006  ldr      x1, [x0, #0x40]
L0007  mov      x19, x0
L0008  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0009  ldr      x8, [x19, #0x20]
L0010  mov      x1, x0
L0011  mov      x0, x8
L0012  bl       BuffFuncHelper::CanTrigger
L0013  tbz      w0, #0, L0034
L0014  mov      x0, x19
L0015  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0016  tbz      w0, #0, L0034
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       BuffBaseFunc::get_Context
L0020  cbz      x0, L0037
L0021  ldr      x8, [x0, #0x20]
L0022  ldr      w0, [x19, #0x3c]
L0023  ldr      x1, [x19, #0x48]
L0024  ldr      x2, [x19, #0x20]
L0025  mov      w4, #0xfab
L0026  mov      x3, x20
L0027  mov      w5, wzr
L0028  str      x8, [x19, #0x58]
L0029  bl       BuffFuncHelper::TriggerBuff
L0030  mov      x0, x19
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 98694  BuffFuncBehaviorAddBuff::OnAttackTargetMakeProfoundMeaning(target, damageInfo)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x2, L0037
L0003  ldrb     w8, [x2, #0x21]
L0004  cbz      w8, L0034
L0005  mov      x20, x1
L0006  ldr      x1, [x0, #0x40]
L0007  mov      x19, x0
L0008  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0009  ldr      x8, [x19, #0x20]
L0010  mov      x1, x0
L0011  mov      x0, x8
L0012  bl       BuffFuncHelper::CanTrigger
L0013  tbz      w0, #0, L0034
L0014  mov      x0, x19
L0015  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0016  tbz      w0, #0, L0034
L0017  mov      x0, x19
L0018  mov      x1, xzr
L0019  bl       BuffBaseFunc::get_Context
L0020  cbz      x0, L0037
L0021  ldr      x8, [x0, #0x20]
L0022  ldr      w0, [x19, #0x3c]
L0023  ldr      x1, [x19, #0x48]
L0024  ldr      x2, [x19, #0x20]
L0025  mov      w4, #0xfab
L0026  mov      x3, x20
L0027  mov      w5, wzr
L0028  str      x8, [x19, #0x58]
L0029  bl       BuffFuncHelper::TriggerBuff
L0030  mov      x0, x19
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 98695  BuffFuncBehaviorAddBuff::OnRelive()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  mov      x19, x0
L0003  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0004  ldr      x8, [x19, #0x20]
L0005  mov      x1, x0
L0006  mov      x0, x8
L0007  bl       BuffFuncHelper::CanTrigger
L0008  tbz      w0, #0, L0028
L0009  mov      x0, x19
L0010  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0011  tbz      w0, #0, L0028
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0030
L0016  ldr      x8, [x0, #0x20]
L0017  ldr      w0, [x19, #0x3c]
L0018  ldr      x1, [x19, #0x48]
L0019  ldr      x2, [x19, #0x20]
L0020  mov      w4, #0xfab
L0021  mov      x3, xzr
L0022  mov      w5, wzr
L0023  str      x8, [x19, #0x58]
L0024  bl       BuffFuncHelper::TriggerBuff
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98696  BuffFuncBehaviorAddBuff::OnWarSoulEnter()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  mov      x19, x0
L0003  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0004  ldr      x8, [x19, #0x20]
L0005  mov      x1, x0
L0006  mov      x0, x8
L0007  bl       BuffFuncHelper::CanTrigger
L0008  tbz      w0, #0, L0028
L0009  mov      x0, x19
L0010  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0011  tbz      w0, #0, L0028
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0030
L0016  ldr      x8, [x0, #0x20]
L0017  ldr      w0, [x19, #0x3c]
L0018  ldr      x1, [x19, #0x48]
L0019  ldr      x2, [x19, #0x20]
L0020  mov      w4, #0xfab
L0021  mov      x3, xzr
L0022  mov      w5, wzr
L0023  str      x8, [x19, #0x58]
L0024  bl       BuffFuncHelper::TriggerBuff
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98697  BuffFuncBehaviorAddBuff::OnWarSoulExit()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  mov      x19, x0
L0003  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0004  ldr      x8, [x19, #0x20]
L0005  mov      x1, x0
L0006  mov      x0, x8
L0007  bl       BuffFuncHelper::CanTrigger
L0008  tbz      w0, #0, L0028
L0009  mov      x0, x19
L0010  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0011  tbz      w0, #0, L0028
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0030
L0016  ldr      x8, [x0, #0x20]
L0017  ldr      w0, [x19, #0x3c]
L0018  ldr      x1, [x19, #0x48]
L0019  ldr      x2, [x19, #0x20]
L0020  mov      w4, #0xfab
L0021  mov      x3, xzr
L0022  mov      w5, wzr
L0023  str      x8, [x19, #0x58]
L0024  bl       BuffFuncHelper::TriggerBuff
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98698  BuffFuncBehaviorAddBuff::OnPlayChargedEnergySkill(skillId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x40]
L0002  mov      x19, x0
L0003  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0004  ldr      x8, [x19, #0x20]
L0005  mov      x1, x0
L0006  mov      x0, x8
L0007  bl       BuffFuncHelper::CanTrigger
L0008  tbz      w0, #0, L0028
L0009  mov      x0, x19
L0010  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0011  tbz      w0, #0, L0028
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       BuffBaseFunc::get_Context
L0015  cbz      x0, L0030
L0016  ldr      x8, [x0, #0x20]
L0017  ldr      w0, [x19, #0x3c]
L0018  ldr      x1, [x19, #0x48]
L0019  ldr      x2, [x19, #0x20]
L0020  mov      w4, #0xfab
L0021  mov      x3, xzr
L0022  mov      w5, wzr
L0023  str      x8, [x19, #0x58]
L0024  bl       BuffFuncHelper::TriggerBuff
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp], #0x10
L0027  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret
L0030  bl       ext_00011

; 98699  BuffFuncBehaviorAddBuff::OnRecoverHp(target, recoverHp)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98700  BuffFuncBehaviorAddBuff::OnMakeTargetRecoverHp(target, recoverHp)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98701  BuffFuncBehaviorAddBuff::OnRecoverShield(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98702  BuffFuncBehaviorAddBuff::OnShieldDisappears(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98703  BuffFuncBehaviorAddBuff::OnDieByBuff33(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98704  BuffFuncBehaviorAddBuff::OnLastAttackBeforeReload(skillId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcbf]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xc38]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9c8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf08]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcbf]
L0017  ldr      x0, [x19, #0x20]
L0018  cbz      x0, L0089
L0019  adrp     x9, ext_00001
L0020  ldr      x9, [x9, #0x9c8]
L0021  ldr      x8, [x0]
L0022  ldr      x10, [x9]
L0023  ldrb     w9, [x8, #0x130]
L0024  ldrb     w11, [x10, #0x130]
L0025  cmp      w9, w11
L0026  b.lo     L0032
L0027  ldr      x12, [x8, #0xc8]
L0028  add      x11, x12, x11, lsl #3
L0029  ldur     x11, [x11, #-8]
L0030  cmp      x11, x10
L0031  b.eq     L0043
L0032  adrp     x10, ext_00001
L0033  ldr      x10, [x10, #0xf08]
L0034  ldr      x10, [x10]
L0035  ldrb     w11, [x10, #0x130]
L0036  cmp      w9, w11
L0037  b.lo     L0089
L0038  ldr      x8, [x8, #0xc8]
L0039  add      x8, x8, x11, lsl #3
L0040  ldur     x8, [x8, #-8]
L0041  cmp      x8, x10
L0042  b.ne     L0089
L0043  adrp     x8, ext_00001
L0044  ldr      x8, [x8, #0xc38]
L0045  ldr      x1, [x8]
L0046  bl       ext_00051
L0047  cbz      x0, L0089
L0048  ldr      x8, [x0, #0x20]
L0049  mov      x20, x0
L0050  cbz      x8, L0089
L0051  ldr      x0, [x19, #0x20]
L0052  cbz      x0, L0092
L0053  mov      x1, xzr
L0054  bl       ActorEntity::get_IsDontConsumeBullets
L0055  tbnz     w0, #0, L0089
L0056  ldr      x8, [x20, #0x20]
L0057  cbz      x8, L0092
L0058  ldr      w8, [x8, #0xac]
L0059  cmp      w8, #1
L0060  b.ne     L0089
L0061  ldr      x1, [x19, #0x40]
L0062  mov      x0, x19
L0063  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0064  ldr      x8, [x19, #0x20]
L0065  mov      x1, x0
L0066  mov      x0, x8
L0067  bl       BuffFuncHelper::CanTrigger
L0068  tbz      w0, #0, L0089
L0069  mov      x0, x19
L0070  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0071  tbz      w0, #0, L0089
L0072  mov      x0, x19
L0073  mov      x1, xzr
L0074  bl       BuffBaseFunc::get_Context
L0075  cbz      x0, L0092
L0076  ldr      x8, [x0, #0x20]
L0077  ldr      w0, [x19, #0x3c]
L0078  ldr      x1, [x19, #0x48]
L0079  ldr      x2, [x19, #0x20]
L0080  mov      w4, #0xfab
L0081  mov      x3, xzr
L0082  mov      w5, wzr
L0083  str      x8, [x19, #0x58]
L0084  bl       BuffFuncHelper::TriggerBuff
L0085  mov      x0, x19
L0086  ldp      x19, x30, [sp, #0x10]
L0087  ldr      x20, [sp], #0x20
L0088  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0089  ldp      x19, x30, [sp, #0x10]
L0090  ldr      x20, [sp], #0x20
L0091  ret
L0092  bl       ext_00011

; 98705  BuffFuncBehaviorAddBuff::OnBeDamageGreaterThanMaxHpPercent(caster, damageInfo, impactData, source)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xcc0]
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xcc0]
L0015  ldr      x8, [x20, #0x20]
L0016  cbz      x8, L0077
L0017  ldr      x0, [x8, #0x188]
L0018  cbz      x0, L0077
L0019  adrp     x23, ext_00001
L0020  ldr      x23, [x23, #0xa50]
L0021  mov      x1, xzr
L0022  bl       ActorData::get_SingleHpRealMaxHp
L0023  mov      x22, x0
L0024  ldr      x0, [x23]
L0025  ldr      x23, [x20, #0x60]
L0026  mov      x24, x1
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x22
L0031  mov      x1, x24
L0032  mov      x2, x23
L0033  mov      x3, xzr
L0034  bl       Int128::op_Multiply
L0035  cbz      x21, L0077
L0036  mov      x2, x0
L0037  mov      x3, x1
L0038  ldp      x0, x1, [x21, #0x10]
L0039  mov      x4, xzr
L0040  bl       Int128::op_LessThan
L0041  tbnz     w0, #0, L0072
L0042  ldr      x1, [x20, #0x40]
L0043  mov      x0, x20
L0044  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0045  ldr      x8, [x20, #0x20]
L0046  mov      x1, x0
L0047  mov      x0, x8
L0048  bl       BuffFuncHelper::CanTrigger
L0049  tbz      w0, #0, L0072
L0050  mov      x0, x20
L0051  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0052  tbz      w0, #0, L0072
L0053  mov      x0, x20
L0054  mov      x1, xzr
L0055  bl       BuffBaseFunc::get_Context
L0056  cbz      x0, L0077
L0057  ldr      x8, [x0, #0x20]
L0058  ldr      w0, [x20, #0x3c]
L0059  ldr      x1, [x20, #0x48]
L0060  ldr      x2, [x20, #0x20]
L0061  mov      w4, #0xfab
L0062  mov      x3, x19
L0063  mov      w5, wzr
L0064  str      x8, [x20, #0x58]
L0065  bl       BuffFuncHelper::TriggerBuff
L0066  mov      x0, x20
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  ldr      x24, [sp], #0x40
L0071  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0072  ldp      x19, x30, [sp, #0x30]
L0073  ldp      x21, x20, [sp, #0x20]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  ldr      x24, [sp], #0x40
L0076  ret
L0077  bl       ext_00011

; 98706  BuffFuncBehaviorAddBuff::OnPlaySuperSkill(target)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x40]
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x1, x8
L0006  bl       BuffFuncBehaviorAddBuff::CalculatRateByAttr
L0007  ldr      x8, [x19, #0x20]
L0008  mov      x1, x0
L0009  mov      x0, x8
L0010  bl       BuffFuncHelper::CanTrigger
L0011  tbz      w0, #0, L0032
L0012  mov      x0, x19
L0013  bl       BuffFuncBehaviorAddBuff::CanTrigger
L0014  tbz      w0, #0, L0032
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       BuffBaseFunc::get_Context
L0018  cbz      x0, L0035
L0019  ldr      x8, [x0, #0x20]
L0020  ldr      w0, [x19, #0x3c]
L0021  ldr      x1, [x19, #0x48]
L0022  ldr      x2, [x19, #0x20]
L0023  mov      w4, #0xfab
L0024  mov      x3, x20
L0025  mov      w5, wzr
L0026  str      x8, [x19, #0x58]
L0027  bl       BuffFuncHelper::TriggerBuff
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  b        BuffFuncBehaviorAddBuff::TryTriggerPlaySkill
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 98707  BuffFuncBehaviorAddBuff::CalculatRateByAttr(rate)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xcc1]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xaa0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xcc1]
L0016  ldr      w1, [x19, #0x68]
L0017  cmp      w1, #1
L0018  b.lt     L0061
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0066
L0021  ldr      x8, [x8, #0x188]
L0022  cbz      x8, L0066
L0023  ldr      x0, [x8, #0x28]
L0024  cbz      x0, L0066
L0025  adrp     x21, ext_00001
L0026  adrp     x23, ext_00001
L0027  ldr      x21, [x21, #0x698]
L0028  ldr      x23, [x23, #0xaa0]
L0029  mov      x2, xzr
L0030  bl       ActorAttrData::GetAttr
L0031  ldr      x8, [x21]
L0032  ldr      x21, [x19, #0x70]
L0033  mov      x22, x0
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x22
L0039  mov      x1, x21
L0040  mov      x2, xzr
L0041  bl       FP::op_Multiply
L0042  mov      x1, x0
L0043  mov      x0, x20
L0044  mov      x2, xzr
L0045  bl       FP::op_Addition
L0046  ldr      x8, [x23]
L0047  ldp      x20, x19, [x19, #0x78]
L0048  mov      x21, x0
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x21
L0054  mov      x1, x20
L0055  mov      x2, x19
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      x3, xzr
L0059  ldp      x23, x22, [sp], #0x30
L0060  b        TSMath::Clamp
L0061  mov      x0, x20
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  ldp      x23, x22, [sp], #0x30
L0065  ret
L0066  bl       ext_00011

; 98708  BuffFuncBehaviorAddBuff::TryTriggerPlaySkill()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x88]
L0002  mov      x19, x0
L0003  cmp      w8, #1
L0004  b.lt     L0020
L0005  ldr      x8, [x19, #0x20]
L0006  cbz      x8, L0041
L0007  ldr      x0, [x8, #0x90]
L0008  cbz      x0, L0041
L0009  mov      x1, xzr
L0010  bl       BattlePlayer::get_Context
L0011  cbz      x0, L0041
L0012  ldr      x8, [x19, #0x20]
L0013  cbz      x8, L0041
L0014  ldr      x0, [x0, #0x78]
L0015  cbz      x0, L0041
L0016  ldr      w1, [x19, #0x88]
L0017  ldr      x2, [x8, #0x90]
L0018  mov      x3, xzr
L0019  bl       BattleLevelLogic::AddPlaySkillCfg
L0020  ldr      w8, [x19, #0x8c]
L0021  cmp      w8, #1
L0022  b.lt     L0039
L0023  ldr      x8, [x19, #0x20]
L0024  cbz      x8, L0041
L0025  ldr      x0, [x8, #0x90]
L0026  cbz      x0, L0041
L0027  mov      x1, xzr
L0028  bl       BattlePlayer::get_Context
L0029  cbz      x0, L0041
L0030  ldr      x8, [x19, #0x20]
L0031  cbz      x8, L0041
L0032  ldr      x0, [x0, #0x78]
L0033  cbz      x0, L0041
L0034  ldr      w1, [x19, #0x8c]
L0035  ldr      x2, [x8, #0x90]
L0036  mov      x3, xzr
L0037  ldp      x19, x30, [sp], #0x10
L0038  b        BattleLevelLogic::AddPlaySkillCfg
L0039  ldp      x19, x30, [sp], #0x10
L0040  ret
L0041  bl       ext_00011

; 98709  BuffFuncBehaviorAddBuff::.ctor()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00023
L0005  adrp     x20, ext_00194
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0xcc2]
L0008  ldr      x23, [x23, #0x580]
L0009  ldr      x20, [x20, #0x1a0]
L0010  ldr      x21, [x21, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0024
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00194
L0017  ldr      x0, [x0, #0x1a0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x580]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x22, #0xcc2]
L0024  ldr      x0, [x23]
L0025  bl       ext_00004
L0026  ldr      x2, [x20]
L0027  mov      w1, #3
L0028  mov      x20, x0
L0029  bl       ext_00195
L0030  str      x20, [x19, #0x48]
L0031  ldr      x0, [x21]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x21]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x0, x19
L0038  mov      x1, xzr
L0039  ldr      x8, [x8, #0x30]
L0040  str      x8, [x19, #0x58]
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  b        BuffBaseFunc::.ctor
