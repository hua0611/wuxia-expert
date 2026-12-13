; 98261  AIConditionRunProperty::OnCheck(context)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x770]
L0007  mov      x22, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x770]
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0200
L0021  ldr      x21, [x8, #0x18]
L0022  cbz      x21, L0200
L0023  adrp     x25, ext_00001
L0024  ldr      x25, [x25, #0x698]
L0025  ldr      x0, [x25]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  ldr      w8, [x21, #0x18]
L0030  cbz      w8, L0201
L0031  add      x0, x21, #0x20
L0032  mov      x1, xzr
L0033  bl       FP::AsInt
L0034  cmp      w0, #2
L0035  b.eq     L0040
L0036  cmp      w0, #1
L0037  mov      x22, xzr
L0038  b.ne     L0040
L0039  mov      x22, x20
L0040  mov      x0, x22
L0041  mov      x1, xzr
L0042  mov      x2, xzr
L0043  bl       ActorEntity::op_Equality
L0044  tbz      w0, #0, L0052
L0045  ldp      x19, x30, [sp, #0x40]
L0046  ldp      x21, x20, [sp, #0x30]
L0047  ldp      x23, x22, [sp, #0x20]
L0048  ldp      x25, x24, [sp, #0x10]
L0049  mov      w0, wzr
L0050  ldr      x26, [sp], #0x50
L0051  ret
L0052  ldr      x8, [x19, #0x20]
L0053  cbz      x8, L0200
L0054  ldr      x20, [x8, #0x18]
L0055  cbz      x20, L0200
L0056  ldr      x0, [x25]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  ldr      w8, [x20, #0x18]
L0061  cmp      w8, #1
L0062  b.ls     L0201
L0063  adrp     x26, ext_00001
L0064  ldr      x26, [x26, #0xa50]
L0065  add      x0, x20, #0x28
L0066  mov      x1, xzr
L0067  bl       FP::AsInt
L0068  ldr      x9, [x25]
L0069  ldr      x8, [x26]
L0070  mov      w24, w0
L0071  ldr      x9, [x9, #0xb8]
L0072  ldr      w10, [x8, #0xe0]
L0073  ldr      x23, [x9, #0x30]
L0074  cbnz     w10, L0077
L0075  mov      x0, x8
L0076  bl       ext_00016
L0077  mov      w0, wzr
L0078  mov      x1, xzr
L0079  bl       Int128::op_Implicit
L0080  mov      x20, x0
L0081  cmp      w24, #3
L0082  mov      x21, x1
L0083  b.eq     L0096
L0084  cmp      w24, #2
L0085  b.eq     L0101
L0086  cmp      w24, #1
L0087  b.ne     L0105
L0088  cbz      x22, L0200
L0089  ldr      x0, [x22, #0x188]
L0090  cbz      x0, L0200
L0091  mov      x1, xzr
L0092  bl       ActorData::get_RealHp
L0093  mov      x20, x0
L0094  mov      x21, x1
L0095  b        L0105
L0096  cbz      x22, L0200
L0097  ldr      x8, [x22, #0x188]
L0098  cbz      x8, L0200
L0099  ldr      x23, [x8, #0xa8]
L0100  b        L0105
L0101  cbz      x22, L0200
L0102  ldr      x8, [x22, #0x188]
L0103  cbz      x8, L0200
L0104  ldr      x23, [x8, #0x50]
L0105  ldr      x8, [x19, #0x20]
L0106  cbz      x8, L0200
L0107  ldr      x22, [x8, #0x18]
L0108  cbz      x22, L0200
L0109  ldr      x0, [x25]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  ldr      w8, [x22, #0x18]
L0114  cmp      w8, #2
L0115  b.ls     L0201
L0116  add      x0, x22, #0x30
L0117  mov      x1, xzr
L0118  bl       FP::AsInt
L0119  cmp      w24, #1
L0120  b.ne     L0172
L0121  tbnz     w0, #0x1f, L0045
L0122  ldr      x8, [x19, #0x10]
L0123  cbz      x8, L0200
L0124  ldr      w8, [x8, #0x18]
L0125  cmp      w0, w8
L0126  b.ge     L0045
L0127  ldr      x9, [x19, #0x18]
L0128  cbz      x9, L0200
L0129  ldr      w8, [x9, #0x18]
L0130  cmp      w0, w8
L0131  b.hs     L0201
L0132  ldr      x8, [x19, #0x20]
L0133  cbz      x8, L0200
L0134  ldr      x19, [x8, #0x18]
L0135  cbz      x19, L0200
L0136  ldr      x8, [x25]
L0137  add      x9, x9, w0, sxtw #3
L0138  ldr      x22, [x9, #0x20]
L0139  ldr      w10, [x8, #0xe0]
L0140  cbnz     w10, L0143
L0141  mov      x0, x8
L0142  bl       ext_00016
L0143  ldr      w8, [x19, #0x18]
L0144  cmp      w8, #3
L0145  b.ls     L0201
L0146  add      x0, x19, #0x38
L0147  mov      x1, xzr
L0148  bl       FP::AsLong
L0149  ldr      x8, [x26]
L0150  mov      x19, x0
L0151  ldr      w9, [x8, #0xe0]
L0152  cbnz     w9, L0155
L0153  mov      x0, x8
L0154  bl       ext_00016
L0155  mov      x0, x19
L0156  mov      x1, xzr
L0157  bl       Int128::op_Implicit
L0158  cbz      x22, L0200
L0159  mov      x3, x0
L0160  mov      x4, x1
L0161  ldr      x6, [x22, #0x18]
L0162  ldr      x0, [x22, #0x40]
L0163  ldr      x5, [x22, #0x28]
L0164  mov      x1, x20
L0165  mov      x2, x21
L0166  ldp      x19, x30, [sp, #0x40]
L0167  ldp      x21, x20, [sp, #0x30]
L0168  ldp      x23, x22, [sp, #0x20]
L0169  ldp      x25, x24, [sp, #0x10]
L0170  ldr      x26, [sp], #0x50
L0171  br       x6
L0172  tbnz     w0, #0x1f, L0045
L0173  ldr      x8, [x19, #0x10]
L0174  cbz      x8, L0200
L0175  ldr      w9, [x8, #0x18]
L0176  cmp      w0, w9
L0177  b.ge     L0045
L0178  b.hs     L0201
L0179  ldr      x9, [x19, #0x20]
L0180  cbz      x9, L0200
L0181  ldr      x9, [x9, #0x18]
L0182  cbz      x9, L0200
L0183  ldr      w10, [x9, #0x18]
L0184  cmp      w10, #3
L0185  b.ls     L0201
L0186  add      x8, x8, w0, sxtw #3
L0187  ldr      x8, [x8, #0x20]
L0188  cbz      x8, L0200
L0189  ldr      x2, [x9, #0x38]
L0190  ldr      x4, [x8, #0x18]
L0191  ldr      x0, [x8, #0x40]
L0192  ldr      x3, [x8, #0x28]
L0193  mov      x1, x23
L0194  ldp      x19, x30, [sp, #0x40]
L0195  ldp      x21, x20, [sp, #0x30]
L0196  ldp      x23, x22, [sp, #0x20]
L0197  ldp      x25, x24, [sp, #0x10]
L0198  ldr      x26, [sp], #0x50
L0199  br       x4
L0200  bl       ext_00011
L0201  bl       ext_00012

; 98262  AIConditionRunProperty::.ctor()
L0000  b        AICondition::.ctor
