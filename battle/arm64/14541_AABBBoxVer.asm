; 98199  AABBBoxVer::Set(center, width, length, forward)
L0000  sub      sp, sp, #0x90
L0001  stp      xzr, x22, [sp, #0x58]
L0002  stp      x21, x20, [sp, #0x70]
L0003  stp      x19, x30, [sp, #0x80]
L0004  stp      xzr, xzr, [sp, #0x48]
L0005  stp      xzr, xzr, [sp, #0x38]
L0006  stp      xzr, xzr, [sp, #0x28]
L0007  ldr      x8, [x1]
L0008  mov      x21, x2
L0009  ldr      x2, [x1, #0x10]
L0010  mov      x20, x3
L0011  mov      x22, x0
L0012  add      x0, sp, #0x20
L0013  mov      x1, x8
L0014  mov      x3, xzr
L0015  mov      x19, x4
L0016  str      xzr, [sp, #0x20]
L0017  bl       TSVector2::.ctor
L0018  ldr      q0, [sp, #0x20]
L0019  add      x0, sp, #0x10
L0020  mov      x1, x21
L0021  mov      x2, x20
L0022  mov      x3, xzr
L0023  str      q0, [sp, #0x50]
L0024  stp      xzr, xzr, [sp, #0x10]
L0025  bl       TSVector2::.ctor
L0026  ldr      q0, [sp, #0x10]
L0027  mov      x0, sp
L0028  mov      x3, xzr
L0029  str      q0, [sp, #0x40]
L0030  ldr      x1, [x19]
L0031  ldr      x2, [x19, #0x10]
L0032  stp      xzr, xzr, [sp]
L0033  bl       TSVector2::.ctor
L0034  ldr      q0, [sp]
L0035  add      x1, sp, #0x50
L0036  add      x2, sp, #0x40
L0037  add      x3, sp, #0x30
L0038  mov      x0, x22
L0039  str      q0, [sp, #0x30]
L0040  bl       AABBBoxVer::Set
L0041  ldp      x19, x30, [sp, #0x80]
L0042  ldp      x21, x20, [sp, #0x70]
L0043  ldr      x22, [sp, #0x60]
L0044  add      sp, sp, #0x90
L0045  ret

; 98200  AABBBoxVer::Set(center, size, forward)
L0000  sub      sp, sp, #0x70
L0001  stp      x25, x24, [sp, #0x30]
L0002  stp      x23, x22, [sp, #0x40]
L0003  stp      x21, x20, [sp, #0x50]
L0004  stp      x19, x30, [sp, #0x60]
L0005  adrp     x23, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x23, #0x74d]
L0008  ldr      x25, [x25, #0x698]
L0009  mov      x22, x3
L0010  mov      x20, x2
L0011  mov      x21, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x778]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x74d]
L0025  ldr      x0, [x25]
L0026  stp      xzr, xzr, [sp, #0x20]
L0027  ldr      x23, [x22]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x25]
L0032  ldr      x8, [x0, #0xb8]
L0033  mov      x0, x23
L0034  mov      x2, xzr
L0035  ldr      x1, [x8, #0x30]
L0036  bl       FP::op_Equality
L0037  tbz      w0, #0, L0043
L0038  mov      w3, #1
L0039  mov      x0, x19
L0040  mov      x1, x21
L0041  mov      x2, x20
L0042  b        L0059
L0043  ldr      x0, [x25]
L0044  ldr      x23, [x22, #8]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0049
L0047  bl       ext_00016
L0048  ldr      x0, [x25]
L0049  ldr      x8, [x0, #0xb8]
L0050  mov      x0, x23
L0051  mov      x2, xzr
L0052  ldr      x1, [x8, #0x30]
L0053  bl       FP::op_Equality
L0054  tbz      w0, #0, L0061
L0055  mov      x0, x19
L0056  mov      x1, x21
L0057  mov      x2, x20
L0058  mov      w3, wzr
L0059  bl       AABBBoxVer::Set
L0060  b        L0239
L0061  strb     wzr, [x19]
L0062  ldr      q0, [x21]
L0063  adrp     x8, ext_00001
L0064  stur     q0, [x19, #8]
L0065  ldr      q0, [x20]
L0066  ldr      x8, [x8, #0x778]
L0067  stur     q0, [x19, #0x18]
L0068  ldr      q0, [x22]
L0069  ldr      x0, [x8]
L0070  str      q0, [sp, #0x20]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0074
L0073  bl       ext_00016
L0074  adrp     x24, ext_00001
L0075  ldr      x24, [x24, #0xaa0]
L0076  add      x0, sp, #0x20
L0077  mov      x1, xzr
L0078  bl       TSVector2::get_normalized
L0079  stp      x0, x1, [x19, #0x28]
L0080  bl       ActorPhysics::GetNormalVector
L0081  stp      x0, x1, [x19, #0x38]
L0082  ldr      x0, [x25]
L0083  ldr      x20, [x19, #0x18]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0088
L0086  bl       ext_00016
L0087  ldr      x0, [x25]
L0088  ldr      x8, [x0, #0xb8]
L0089  mov      x0, x20
L0090  mov      x2, xzr
L0091  ldr      x1, [x8, #0x28]
L0092  bl       FP::op_Multiply
L0093  ldp      x1, x2, [x19, #0x38]
L0094  mov      x3, xzr
L0095  bl       TSVector2::op_Multiply
L0096  ldr      x8, [x25]
L0097  mov      x20, x0
L0098  ldr      x0, [x19, #0x20]
L0099  mov      x21, x1
L0100  ldr      x8, [x8, #0xb8]
L0101  mov      x2, xzr
L0102  ldr      x8, [x8, #0x28]
L0103  mov      x1, x8
L0104  bl       FP::op_Multiply
L0105  ldp      x1, x2, [x19, #0x28]
L0106  mov      x3, xzr
L0107  bl       TSVector2::op_Multiply
L0108  mov      x22, x0
L0109  ldp      x0, x8, [x19, #8]
L0110  mov      x23, x1
L0111  mov      x2, x20
L0112  mov      x3, x21
L0113  mov      x1, x8
L0114  mov      x4, xzr
L0115  bl       TSVector2::op_Subtraction
L0116  mov      x2, x22
L0117  mov      x3, x23
L0118  mov      x4, xzr
L0119  bl       TSVector2::op_Subtraction
L0120  ldp      x8, x9, [x19, #8]
L0121  stp      x0, x1, [x19, #0x48]
L0122  mov      x2, x20
L0123  mov      x3, x21
L0124  mov      x0, x8
L0125  mov      x1, x9
L0126  mov      x4, xzr
L0127  bl       TSVector2::op_Addition
L0128  mov      x2, x22
L0129  mov      x3, x23
L0130  mov      x4, xzr
L0131  bl       TSVector2::op_Subtraction
L0132  ldp      x8, x9, [x19, #8]
L0133  stp      x0, x1, [x19, #0x58]
L0134  mov      x2, x20
L0135  mov      x3, x21
L0136  mov      x0, x8
L0137  mov      x1, x9
L0138  mov      x4, xzr
L0139  bl       TSVector2::op_Addition
L0140  mov      x2, x22
L0141  mov      x3, x23
L0142  mov      x4, xzr
L0143  bl       TSVector2::op_Addition
L0144  ldp      x8, x9, [x19, #8]
L0145  stp      x0, x1, [x19, #0x68]
L0146  mov      x2, x20
L0147  mov      x3, x21
L0148  mov      x0, x8
L0149  mov      x1, x9
L0150  mov      x4, xzr
L0151  bl       TSVector2::op_Subtraction
L0152  mov      x2, x22
L0153  mov      x3, x23
L0154  mov      x4, xzr
L0155  bl       TSVector2::op_Addition
L0156  stp      x0, x1, [x19, #0x78]
L0157  ldr      x0, [x24]
L0158  ldr      x20, [x19, #0x48]
L0159  ldr      x21, [x19, #0x58]
L0160  ldr      w8, [x0, #0xe0]
L0161  cbnz     w8, L0163
L0162  bl       ext_00016
L0163  mov      x0, x20
L0164  mov      x1, x21
L0165  mov      x2, xzr
L0166  bl       TSMath::Min
L0167  ldr      x8, [x19, #0x68]
L0168  ldr      x1, [x19, #0x78]
L0169  mov      x20, x0
L0170  mov      x2, xzr
L0171  mov      x0, x8
L0172  bl       TSMath::Min
L0173  mov      x1, x0
L0174  mov      x0, x20
L0175  mov      x2, xzr
L0176  bl       TSMath::Min
L0177  ldr      x8, [x19, #0x50]
L0178  ldr      x1, [x19, #0x60]
L0179  mov      x20, x0
L0180  mov      x2, xzr
L0181  mov      x0, x8
L0182  bl       TSMath::Min
L0183  ldr      x8, [x19, #0x70]
L0184  ldr      x1, [x19, #0x80]
L0185  mov      x21, x0
L0186  mov      x2, xzr
L0187  mov      x0, x8
L0188  bl       TSMath::Min
L0189  mov      x1, x0
L0190  mov      x0, x21
L0191  mov      x2, xzr
L0192  bl       TSMath::Min
L0193  mov      x2, x0
L0194  add      x0, sp, #0x10
L0195  mov      x1, x20
L0196  mov      x3, xzr
L0197  stp      xzr, xzr, [sp, #0x10]
L0198  bl       TSVector2::.ctor
L0199  ldr      q0, [sp, #0x10]
L0200  ldr      x0, [x19, #0x48]
L0201  ldr      x1, [x19, #0x58]
L0202  mov      x2, xzr
L0203  stur     q0, [x19, #0x88]
L0204  bl       TSMath::Max
L0205  ldr      x8, [x19, #0x68]
L0206  ldr      x1, [x19, #0x78]
L0207  mov      x20, x0
L0208  mov      x2, xzr
L0209  mov      x0, x8
L0210  bl       TSMath::Max
L0211  mov      x1, x0
L0212  mov      x0, x20
L0213  mov      x2, xzr
L0214  bl       TSMath::Max
L0215  ldr      x8, [x19, #0x50]
L0216  ldr      x1, [x19, #0x60]
L0217  mov      x20, x0
L0218  mov      x2, xzr
L0219  mov      x0, x8
L0220  bl       TSMath::Max
L0221  ldr      x8, [x19, #0x70]
L0222  ldr      x1, [x19, #0x80]
L0223  mov      x21, x0
L0224  mov      x2, xzr
L0225  mov      x0, x8
L0226  bl       TSMath::Max
L0227  mov      x1, x0
L0228  mov      x0, x21
L0229  mov      x2, xzr
L0230  bl       TSMath::Max
L0231  mov      x2, x0
L0232  mov      x0, sp
L0233  mov      x1, x20
L0234  mov      x3, xzr
L0235  stp      xzr, xzr, [sp]
L0236  bl       TSVector2::.ctor
L0237  ldr      q0, [sp]
L0238  stur     q0, [x19, #0x98]
L0239  ldp      x19, x30, [sp, #0x60]
L0240  ldp      x21, x20, [sp, #0x50]
L0241  ldp      x23, x22, [sp, #0x40]
L0242  ldp      x25, x24, [sp, #0x30]
L0243  add      sp, sp, #0x70
L0244  ret

; 98201  AABBBoxVer::Set(center, size, isForwardY)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x74e]
L0006  mov      w22, w3
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x778]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x74e]
L0019  mov      w8, #1
L0020  strb     w8, [x19]
L0021  ldr      q0, [x20]
L0022  adrp     x20, ext_00001
L0023  ldr      x20, [x20, #0x778]
L0024  stur     q0, [x19, #8]
L0025  tbz      w22, #0, L0028
L0026  ldr      q0, [x21]
L0027  b        L0034
L0028  ldp      x2, x1, [x21]
L0029  add      x0, sp, #0x10
L0030  mov      x3, xzr
L0031  stp      xzr, xzr, [sp, #0x10]
L0032  bl       TSVector2::.ctor
L0033  ldr      q0, [sp, #0x10]
L0034  stur     q0, [x19, #0x18]
L0035  ldr      x0, [x20]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  adrp     x21, ext_00000
L0040  ldrb     w8, [x21, #0x7c3]
L0041  cbnz     w8, L0047
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0x778]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x21, #0x7c3]
L0047  ldr      x0, [x20]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0052
L0050  bl       ext_00016
L0051  ldr      x0, [x20]
L0052  ldr      x8, [x0, #0xb8]
L0053  adrp     x21, ext_00000
L0054  ldr      q0, [x8, #0x40]
L0055  stur     q0, [x19, #0x28]
L0056  ldrb     w8, [x21, #0x7c4]
L0057  cbnz     w8, L0063
L0058  mov      x0, x20
L0059  bl       ext_00002
L0060  ldr      x0, [x20]
L0061  mov      w8, #1
L0062  strb     w8, [x21, #0x7c4]
L0063  adrp     x22, ext_00001
L0064  ldr      w8, [x0, #0xe0]
L0065  ldr      x22, [x22, #0x698]
L0066  cbnz     w8, L0069
L0067  bl       ext_00016
L0068  ldr      x0, [x20]
L0069  ldr      x8, [x0, #0xb8]
L0070  ldp      x21, x20, [x19, #0x18]
L0071  ldr      q0, [x8, #0x20]
L0072  stur     q0, [x19, #0x38]
L0073  ldr      x0, [x22]
L0074  ldr      w8, [x0, #0xe0]
L0075  cbnz     w8, L0078
L0076  bl       ext_00016
L0077  ldr      x0, [x22]
L0078  ldr      x8, [x0, #0xb8]
L0079  mov      x0, x21
L0080  mov      x1, x20
L0081  mov      x3, xzr
L0082  ldr      x2, [x8, #0x28]
L0083  bl       TSVector2::op_Multiply
L0084  mov      x20, x0
L0085  ldp      x0, x8, [x19, #8]
L0086  mov      x21, x1
L0087  mov      x2, x20
L0088  mov      x3, x21
L0089  mov      x1, x8
L0090  mov      x4, xzr
L0091  bl       TSVector2::op_Subtraction
L0092  mov      x22, x0
L0093  ldp      x0, x8, [x19, #8]
L0094  mov      x23, x1
L0095  mov      x2, x20
L0096  mov      x3, x21
L0097  mov      x1, x8
L0098  mov      x4, xzr
L0099  bl       TSVector2::op_Addition
L0100  mov      x20, x0
L0101  mov      x21, x1
L0102  add      x0, sp, #0x10
L0103  mov      x1, x20
L0104  mov      x2, x23
L0105  mov      x3, xzr
L0106  stp      x22, x23, [x19, #0x48]
L0107  stp      xzr, xzr, [sp, #0x10]
L0108  bl       TSVector2::.ctor
L0109  ldr      q0, [sp, #0x10]
L0110  mov      x0, sp
L0111  mov      x1, x22
L0112  mov      x2, x21
L0113  mov      x3, xzr
L0114  stp      x20, x21, [x19, #0x68]
L0115  stur     q0, [x19, #0x58]
L0116  stp      xzr, xzr, [sp]
L0117  bl       TSVector2::.ctor
L0118  ldr      q0, [sp]
L0119  stp      x22, x23, [x19, #0x88]
L0120  stp      x20, x21, [x19, #0x98]
L0121  stur     q0, [x19, #0x78]
L0122  ldp      x19, x30, [sp, #0x40]
L0123  ldp      x21, x20, [sp, #0x30]
L0124  ldp      x23, x22, [sp, #0x20]
L0125  add      sp, sp, #0x50
L0126  ret
