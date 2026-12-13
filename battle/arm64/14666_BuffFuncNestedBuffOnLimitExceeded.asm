; 98851  BuffFuncNestedBuffOnLimitExceeded::OnCreate()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd29]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x558]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00017
L0016  ldr      x0, [x0, #0x508]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00023
L0019  ldr      x0, [x0, #0x538]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x548]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xd29]
L0026  ldr      x8, [x19, #0x38]
L0027  cbz      x8, L0173
L0028  ldr      w9, [x8, #0x1c]
L0029  add      w9, w9, #1
L0030  stp      wzr, w9, [x8, #0x18]
L0031  ldr      x8, [x19, #0x40]
L0032  cbz      x8, L0173
L0033  adrp     x23, ext_00001
L0034  adrp     x24, ext_00023
L0035  ldr      x23, [x23, #0x698]
L0036  ldr      x24, [x24, #0x558]
L0037  ldr      w9, [x8, #0x1c]
L0038  adrp     x22, ext_00023
L0039  ldr      x22, [x22, #0x548]
L0040  mov      w25, #0x28
L0041  add      w9, w9, #1
L0042  mov      w26, #1
L0043  stp      wzr, w9, [x8, #0x18]
L0044  ldr      x8, [x19, #0x18]
L0045  cbz      x8, L0173
L0046  ldr      x20, [x8, #0x18]
L0047  cbz      x20, L0173
L0048  ldr      x0, [x23]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  ldr      w8, [x20, #0x18]
L0053  sub      x9, x26, #1
L0054  cmp      x9, x8
L0055  b.hs     L0174
L0056  add      x8, x20, x25
L0057  sub      x0, x8, #8
L0058  mov      x1, xzr
L0059  bl       FP::AsInt
L0060  cmp      w0, #1
L0061  b.lt     L0123
L0062  ldr      x8, [x19, #0x18]
L0063  cbz      x8, L0173
L0064  ldr      x20, [x8, #0x18]
L0065  cbz      x20, L0173
L0066  mov      w21, w0
L0067  ldr      x0, [x23]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0071
L0070  bl       ext_00016
L0071  ldr      w8, [x20, #0x18]
L0072  cmp      x26, x8
L0073  b.hs     L0174
L0074  add      x0, x20, x25
L0075  mov      x1, xzr
L0076  bl       FP::AsInt
L0077  ldr      x8, [x19, #0x38]
L0078  cbz      x8, L0173
L0079  ldr      w11, [x8, #0x1c]
L0080  ldr      x9, [x8, #0x10]
L0081  ldr      x10, [x24]
L0082  add      w11, w11, #1
L0083  str      w11, [x8, #0x1c]
L0084  cbz      x9, L0173
L0085  ldrsw    x11, [x8, #0x18]
L0086  ldr      w12, [x9, #0x18]
L0087  mov      w20, w0
L0088  cmp      w11, w12
L0089  b.hs     L0095
L0090  add      w10, w11, #1
L0091  add      x9, x9, x11, lsl #2
L0092  str      w10, [x8, #0x18]
L0093  str      w21, [x9, #0x20]
L0094  b        L0101
L0095  ldr      x9, [x10, #0x20]
L0096  mov      x0, x8
L0097  mov      w1, w21
L0098  ldr      x9, [x9, #0xc0]
L0099  ldr      x2, [x9, #0x70]
L0100  bl       ext_00088
L0101  ldr      x0, [x19, #0x40]
L0102  cbz      x0, L0173
L0103  ldr      w10, [x0, #0x1c]
L0104  ldr      x8, [x0, #0x10]
L0105  ldr      x9, [x24]
L0106  add      w10, w10, #1
L0107  str      w10, [x0, #0x1c]
L0108  cbz      x8, L0173
L0109  ldrsw    x10, [x0, #0x18]
L0110  ldr      w11, [x8, #0x18]
L0111  cmp      w10, w11
L0112  b.hs     L0118
L0113  add      w9, w10, #1
L0114  add      x8, x8, x10, lsl #2
L0115  str      w9, [x0, #0x18]
L0116  str      w20, [x8, #0x20]
L0117  b        L0123
L0118  ldr      x8, [x9, #0x20]
L0119  mov      w1, w20
L0120  ldr      x8, [x8, #0xc0]
L0121  ldr      x2, [x8, #0x70]
L0122  bl       ext_00088
L0123  add      x26, x26, #2
L0124  cmp      x26, #0xb
L0125  add      x25, x25, #0x10
L0126  b.ne     L0044
L0127  ldr      x0, [x19, #0x38]
L0128  cbz      x0, L0173
L0129  ldr      w8, [x0, #0x18]
L0130  cmp      w8, #1
L0131  b.lt     L0167
L0132  mov      w20, wzr
L0133  ldr      x2, [x22]
L0134  mov      w1, w20
L0135  bl       ext_00193
L0136  ldr      x8, [x19, #0x40]
L0137  cbz      x8, L0173
L0138  ldr      w9, [x8, #0x18]
L0139  mov      w21, w0
L0140  cmp      w20, w9
L0141  b.ge     L0148
L0142  ldr      x2, [x22]
L0143  mov      x0, x8
L0144  mov      w1, w20
L0145  bl       ext_00193
L0146  mov      w4, w0
L0147  b        L0149
L0148  mov      w4, wzr
L0149  cmp      w21, #1
L0150  b.lt     L0161
L0151  ldr      x2, [x19, #0x20]
L0152  cbz      x2, L0173
L0153  ldr      x0, [x2, #0xa0]
L0154  cbz      x0, L0173
L0155  mov      w6, #1
L0156  mov      w1, w21
L0157  mov      w3, wzr
L0158  mov      w5, wzr
L0159  mov      x7, xzr
L0160  bl       BuffManger::AddBuff
L0161  ldr      x0, [x19, #0x38]
L0162  cbz      x0, L0173
L0163  ldr      w8, [x0, #0x18]
L0164  add      w20, w20, #1
L0165  cmp      w20, w8
L0166  b.lt     L0133
L0167  ldp      x19, x30, [sp, #0x40]
L0168  ldp      x21, x20, [sp, #0x30]
L0169  ldp      x23, x22, [sp, #0x20]
L0170  ldp      x25, x24, [sp, #0x10]
L0171  ldr      x26, [sp], #0x50
L0172  ret
L0173  bl       ext_00011
L0174  bl       ext_00012

; 98852  BuffFuncNestedBuffOnLimitExceeded::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x21, ext_00194
L0006  ldrb     w8, [x20, #0xd2a]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x21, [x21, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xd2a]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x21]
L0022  mov      w1, #5
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x38]
L0026  ldr      x0, [x22]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      w1, #5
L0030  mov      x20, x0
L0031  bl       ext_00195
L0032  str      x20, [x19, #0x40]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  mov      x1, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        BuffBaseFunc::.ctor
