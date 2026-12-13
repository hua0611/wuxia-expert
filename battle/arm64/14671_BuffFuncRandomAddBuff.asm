; 98869  BuffFuncRandomAddBuff::OnCreate()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xd39]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x558]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x588]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x538]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x548]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0x580]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xd39]
L0030  ldr      x8, [x19, #0x18]
L0031  cbz      x8, L0194
L0032  ldr      x8, [x8, #0x18]
L0033  cbz      x8, L0194
L0034  ldr      w9, [x8, #0x18]
L0035  cbz      w9, L0195
L0036  adrp     x25, ext_00001
L0037  ldr      x25, [x25, #0x698]
L0038  ldr      x20, [x8, #0x20]
L0039  ldr      x0, [x25]
L0040  ldr      w9, [x0, #0xe0]
L0041  cbnz     w9, L0043
L0042  bl       ext_00016
L0043  adrp     x22, ext_00023
L0044  adrp     x21, ext_00023
L0045  adrp     x24, ext_00023
L0046  adrp     x23, ext_00023
L0047  ldr      x22, [x22, #0x558]
L0048  ldr      x21, [x21, #0x580]
L0049  ldr      x24, [x24, #0x588]
L0050  ldr      x23, [x23, #0x548]
L0051  mov      w0, #0x2710
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  mov      x1, x0
L0055  mov      x0, x20
L0056  mov      x2, xzr
L0057  bl       FP::op_Division
L0058  mov      w26, #1
L0059  mov      w27, #0x28
L0060  str      x0, [x19, #0x38]
L0061  ldr      x8, [x19, #0x18]
L0062  cbz      x8, L0194
L0063  ldr      x8, [x8, #0x18]
L0064  cbz      x8, L0194
L0065  ldr      w9, [x8, #0x18]
L0066  cmp      x26, x9
L0067  b.hs     L0195
L0068  ldr      x0, [x25]
L0069  ldr      x20, [x8, x27]
L0070  ldr      w9, [x0, #0xe0]
L0071  cbnz     w9, L0073
L0072  bl       ext_00016
L0073  mov      w0, wzr
L0074  mov      x1, xzr
L0075  bl       FP::op_Implicit
L0076  mov      x1, x0
L0077  mov      x0, x20
L0078  mov      x2, xzr
L0079  bl       FP::op_GreaterThan
L0080  tbz      w0, #0, L0118
L0081  ldr      x8, [x19, #0x18]
L0082  cbz      x8, L0194
L0083  ldr      x28, [x8, #0x18]
L0084  cbz      x28, L0194
L0085  ldr      x0, [x25]
L0086  ldr      x20, [x19, #0x40]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  ldr      w8, [x28, #0x18]
L0091  cmp      x26, x8
L0092  b.hs     L0195
L0093  add      x0, x28, x27
L0094  mov      x1, xzr
L0095  bl       FP::AsInt
L0096  cbz      x20, L0194
L0097  ldr      w10, [x20, #0x1c]
L0098  ldr      x8, [x20, #0x10]
L0099  ldr      x9, [x22]
L0100  add      w10, w10, #1
L0101  str      w10, [x20, #0x1c]
L0102  cbz      x8, L0194
L0103  ldrsw    x10, [x20, #0x18]
L0104  ldr      w11, [x8, #0x18]
L0105  mov      w1, w0
L0106  cmp      w10, w11
L0107  b.hs     L0113
L0108  add      w9, w10, #1
L0109  add      x8, x8, x10, lsl #2
L0110  str      w9, [x20, #0x18]
L0111  str      w1, [x8, #0x20]
L0112  b        L0118
L0113  ldr      x8, [x9, #0x20]
L0114  mov      x0, x20
L0115  ldr      x8, [x8, #0xc0]
L0116  ldr      x2, [x8, #0x70]
L0117  bl       ext_00088
L0118  add      x27, x27, #8
L0119  cmp      x27, #0x58
L0120  add      x26, x26, #1
L0121  b.ne     L0061
L0122  ldr      x0, [x19, #0x20]
L0123  ldr      x1, [x19, #0x38]
L0124  mov      x2, xzr
L0125  bl       BuffFuncHelper::CanTrigger
L0126  tbz      w0, #0, L0168
L0127  ldr      x8, [x19, #0x20]
L0128  cbz      x8, L0194
L0129  ldr      x9, [x8, #0x10]
L0130  cbz      x9, L0194
L0131  ldr      x8, [x19, #0x40]
L0132  cbz      x8, L0194
L0133  ldr      x0, [x9, #0x30]
L0134  cbz      x0, L0194
L0135  ldr      w2, [x8, #0x18]
L0136  mov      w1, wzr
L0137  mov      x3, xzr
L0138  bl       TSRandom::Next
L0139  ldr      x8, [x21]
L0140  mov      w21, w0
L0141  mov      x0, x8
L0142  bl       ext_00004
L0143  ldr      x1, [x24]
L0144  mov      x20, x0
L0145  bl       ext_00095
L0146  ldr      x0, [x19, #0x40]
L0147  cbz      x0, L0194
L0148  ldr      x2, [x23]
L0149  mov      w1, w21
L0150  bl       ext_00193
L0151  cbz      x20, L0194
L0152  ldr      w10, [x20, #0x1c]
L0153  ldr      x8, [x20, #0x10]
L0154  ldr      x9, [x22]
L0155  add      w10, w10, #1
L0156  str      w10, [x20, #0x1c]
L0157  cbz      x8, L0194
L0158  ldrsw    x10, [x20, #0x18]
L0159  ldr      w11, [x8, #0x18]
L0160  mov      w1, w0
L0161  cmp      w10, w11
L0162  b.hs     L0175
L0163  add      w9, w10, #1
L0164  add      x8, x8, x10, lsl #2
L0165  str      w9, [x20, #0x18]
L0166  str      w1, [x8, #0x20]
L0167  b        L0180
L0168  ldp      x19, x30, [sp, #0x50]
L0169  ldp      x21, x20, [sp, #0x40]
L0170  ldp      x23, x22, [sp, #0x30]
L0171  ldp      x25, x24, [sp, #0x20]
L0172  ldp      x27, x26, [sp, #0x10]
L0173  ldr      x28, [sp], #0x60
L0174  ret
L0175  ldr      x8, [x9, #0x20]
L0176  mov      x0, x20
L0177  ldr      x8, [x8, #0xc0]
L0178  ldr      x2, [x8, #0x70]
L0179  bl       ext_00088
L0180  ldr      x2, [x19, #0x20]
L0181  mov      x1, x20
L0182  ldp      x19, x30, [sp, #0x50]
L0183  ldp      x21, x20, [sp, #0x40]
L0184  ldp      x23, x22, [sp, #0x30]
L0185  ldp      x25, x24, [sp, #0x20]
L0186  ldp      x27, x26, [sp, #0x10]
L0187  mov      w0, #1
L0188  mov      x3, xzr
L0189  mov      w4, wzr
L0190  mov      w5, wzr
L0191  mov      x6, xzr
L0192  ldr      x28, [sp], #0x60
L0193  b        BuffFuncHelper::TriggerBuff
L0194  bl       ext_00011
L0195  bl       ext_00012

; 98870  BuffFuncRandomAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xd3a]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd3a]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x40]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
