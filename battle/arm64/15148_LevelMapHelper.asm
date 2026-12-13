; 102001  LevelMapHelper::IsLineIntersection(line1BeginPos, line1EndPos, line2BeginPos, line2EndPos)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x27, ext_00001
L0008  ldrb     w8, [x20, #0xa94]
L0009  ldr      x27, [x27, #0x778]
L0010  mov      x23, x4
L0011  mov      x24, x3
L0012  mov      x21, x2
L0013  mov      x19, x1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x778]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xa94]
L0024  ldr      x0, [x27]
L0025  adrp     x29, ext_00001
L0026  ldp      x26, x20, [x19]
L0027  ldp      x25, x19, [x22]
L0028  ldr      w8, [x0, #0xe0]
L0029  ldr      x29, [x29, #0x698]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      x0, x26
L0033  mov      x1, x20
L0034  mov      x2, x25
L0035  mov      x3, x19
L0036  mov      x4, xzr
L0037  bl       TSVector2::op_Subtraction
L0038  ldp      x2, x3, [x21]
L0039  mov      x19, x0
L0040  mov      x20, x1
L0041  mov      x0, x24
L0042  mov      x1, x23
L0043  mov      x4, xzr
L0044  bl       TSVector2::op_Subtraction
L0045  mov      x24, x0
L0046  ldr      x0, [x29]
L0047  mov      x25, x1
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      x0, x19
L0052  mov      x1, x25
L0053  mov      x2, xzr
L0054  bl       FP::op_Multiply
L0055  mov      x23, x0
L0056  mov      x0, x20
L0057  mov      x1, x24
L0058  mov      x2, xzr
L0059  bl       FP::op_Multiply
L0060  mov      x1, x0
L0061  mov      x0, x23
L0062  mov      x2, xzr
L0063  bl       FP::op_Subtraction
L0064  mov      x23, x0
L0065  mov      w0, wzr
L0066  mov      x1, xzr
L0067  bl       FP::op_Implicit
L0068  mov      x1, x0
L0069  mov      x0, x23
L0070  mov      x2, xzr
L0071  bl       FP::op_Equality
L0072  mov      w26, wzr
L0073  tbnz     w0, #0, L0172
L0074  ldr      x0, [x27]
L0075  ldp      x28, x27, [x21]
L0076  ldp      x26, x21, [x22]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  mov      x0, x28
L0081  mov      x1, x27
L0082  mov      x2, x26
L0083  mov      x3, x21
L0084  mov      x4, xzr
L0085  bl       TSVector2::op_Subtraction
L0086  mov      x26, x0
L0087  ldr      x0, [x29]
L0088  mov      x22, x1
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0092
L0091  bl       ext_00016
L0092  mov      x0, x26
L0093  mov      x1, x25
L0094  mov      x2, xzr
L0095  bl       FP::op_Multiply
L0096  mov      x21, x0
L0097  mov      x0, x22
L0098  mov      x1, x24
L0099  mov      x2, xzr
L0100  bl       FP::op_Multiply
L0101  mov      x1, x0
L0102  mov      x0, x21
L0103  mov      x2, xzr
L0104  bl       FP::op_Subtraction
L0105  mov      x1, x23
L0106  mov      x2, xzr
L0107  bl       FP::op_Division
L0108  mov      x21, x0
L0109  mov      x0, x26
L0110  mov      x1, x20
L0111  mov      x2, xzr
L0112  bl       FP::op_Multiply
L0113  mov      x20, x0
L0114  mov      x0, x22
L0115  mov      x1, x19
L0116  mov      x2, xzr
L0117  bl       FP::op_Multiply
L0118  mov      x1, x0
L0119  mov      x0, x20
L0120  mov      x2, xzr
L0121  bl       FP::op_Subtraction
L0122  mov      x1, x23
L0123  mov      x2, xzr
L0124  bl       FP::op_Division
L0125  mov      x19, x0
L0126  mov      w0, wzr
L0127  mov      x1, xzr
L0128  bl       FP::op_Implicit
L0129  mov      x1, x0
L0130  mov      x0, x21
L0131  mov      x2, xzr
L0132  bl       FP::op_GreaterThanOrEqual
L0133  tbz      w0, #0, L0171
L0134  ldr      x0, [x29]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  mov      w0, #1
L0139  mov      x1, xzr
L0140  bl       FP::op_Implicit
L0141  mov      x1, x0
L0142  mov      x0, x21
L0143  mov      x2, xzr
L0144  bl       FP::op_LessThanOrEqual
L0145  tbz      w0, #0, L0171
L0146  ldr      x0, [x29]
L0147  ldr      w8, [x0, #0xe0]
L0148  cbnz     w8, L0150
L0149  bl       ext_00016
L0150  mov      w0, wzr
L0151  mov      x1, xzr
L0152  bl       FP::op_Implicit
L0153  mov      x1, x0
L0154  mov      x0, x19
L0155  mov      x2, xzr
L0156  bl       FP::op_GreaterThanOrEqual
L0157  tbz      w0, #0, L0171
L0158  ldr      x0, [x29]
L0159  ldr      w8, [x0, #0xe0]
L0160  cbnz     w8, L0162
L0161  bl       ext_00016
L0162  mov      w0, #1
L0163  mov      x1, xzr
L0164  mov      w26, #1
L0165  bl       FP::op_Implicit
L0166  mov      x1, x0
L0167  mov      x0, x19
L0168  mov      x2, xzr
L0169  bl       FP::op_LessThanOrEqual
L0170  tbnz     w0, #0, L0172
L0171  mov      w26, wzr
L0172  mov      w0, w26
L0173  ldp      x29, x30, [sp, #0x50]
L0174  ldp      x20, x19, [sp, #0x40]
L0175  ldp      x22, x21, [sp, #0x30]
L0176  ldp      x24, x23, [sp, #0x20]
L0177  ldp      x26, x25, [sp, #0x10]
L0178  ldp      x28, x27, [sp], #0x60
L0179  ret
