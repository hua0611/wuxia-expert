; 97756  ActorAabb::.ctor(min, max)
L0000  stp      x1, x2, [x0]
L0001  stp      x3, x4, [x0, #0x10]
L0002  ret

; 97757  ActorAabb::get_Area()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x69c]
L0006  ldr      x20, [x20, #0x778]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x778]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x69c]
L0017  ldr      x0, [x20]
L0018  adrp     x23, ext_00001
L0019  ldp      x22, x20, [x19, #0x10]
L0020  ldp      x21, x19, [x19]
L0021  ldr      w8, [x0, #0xe0]
L0022  ldr      x23, [x23, #0x698]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      x0, x22
L0026  mov      x1, x20
L0027  mov      x2, x21
L0028  mov      x3, x19
L0029  mov      x4, xzr
L0030  bl       TSVector2::op_Subtraction
L0031  mov      x19, x0
L0032  ldr      x0, [x23]
L0033  mov      x20, x1
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x19
L0038  mov      x1, x20
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      x2, xzr
L0042  ldp      x23, x22, [sp], #0x30
L0043  b        FP::op_Multiply

; 97758  ActorAabb::get_Center()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0x69d]
L0006  ldr      x20, [x20, #0x778]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x778]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x69d]
L0017  ldr      x0, [x20]
L0018  adrp     x23, ext_00001
L0019  ldp      x22, x20, [x19]
L0020  ldp      x21, x19, [x19, #0x10]
L0021  ldr      w8, [x0, #0xe0]
L0022  ldr      x23, [x23, #0x698]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      x0, x22
L0026  mov      x1, x20
L0027  mov      x2, x21
L0028  mov      x3, x19
L0029  mov      x4, xzr
L0030  bl       TSVector2::op_Addition
L0031  mov      x19, x0
L0032  ldr      x0, [x23]
L0033  mov      x20, x1
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0038
L0036  bl       ext_00016
L0037  ldr      x0, [x23]
L0038  ldr      x8, [x0, #0xb8]
L0039  mov      x0, x19
L0040  mov      x1, x20
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldr      x2, [x8, #0x28]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  mov      x3, xzr
L0045  ldp      x23, x22, [sp], #0x30
L0046  b        TSVector2::op_Multiply

; 97759  ActorAabb::Overlaps(other)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x21, #0x69e]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x69e]
L0015  ldr      x0, [x23]
L0016  ldr      x21, [x20]
L0017  ldr      x22, [x19, #0x10]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x21
L0022  mov      x1, x22
L0023  mov      x2, xzr
L0024  bl       FP::op_LessThanOrEqual
L0025  tbz      w0, #0, L0061
L0026  ldr      x0, [x23]
L0027  ldr      x21, [x20, #0x10]
L0028  ldr      x22, [x19]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      x0, x21
L0033  mov      x1, x22
L0034  mov      x2, xzr
L0035  bl       FP::op_GreaterThanOrEqual
L0036  tbz      w0, #0, L0061
L0037  ldr      x0, [x23]
L0038  ldr      x21, [x20, #8]
L0039  ldr      x22, [x19, #0x18]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      x0, x21
L0044  mov      x1, x22
L0045  mov      x2, xzr
L0046  bl       FP::op_LessThanOrEqual
L0047  tbz      w0, #0, L0061
L0048  ldr      x0, [x23]
L0049  ldr      x20, [x20, #0x18]
L0050  ldr      x19, [x19, #8]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  mov      x0, x20
L0055  mov      x1, x19
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      x2, xzr
L0059  ldp      x23, x22, [sp], #0x30
L0060  b        FP::op_GreaterThanOrEqual
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  mov      w0, wzr
L0064  ldp      x23, x22, [sp], #0x30
L0065  ret

; 97760  ActorAabb::Contains(other)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x21, #0x69f]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x69f]
L0015  ldr      x0, [x23]
L0016  ldr      x21, [x20]
L0017  ldr      x22, [x19]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x21
L0022  mov      x1, x22
L0023  mov      x2, xzr
L0024  bl       FP::op_LessThanOrEqual
L0025  tbz      w0, #0, L0061
L0026  ldr      x0, [x23]
L0027  ldr      x21, [x20, #8]
L0028  ldr      x22, [x19, #8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      x0, x21
L0033  mov      x1, x22
L0034  mov      x2, xzr
L0035  bl       FP::op_LessThanOrEqual
L0036  tbz      w0, #0, L0061
L0037  ldr      x0, [x23]
L0038  ldr      x21, [x20, #0x10]
L0039  ldr      x22, [x19, #0x10]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      x0, x21
L0044  mov      x1, x22
L0045  mov      x2, xzr
L0046  bl       FP::op_GreaterThanOrEqual
L0047  tbz      w0, #0, L0061
L0048  ldr      x0, [x23]
L0049  ldr      x20, [x20, #0x18]
L0050  ldr      x19, [x19, #0x18]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  mov      x0, x20
L0055  mov      x1, x19
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      x2, xzr
L0059  ldp      x23, x22, [sp], #0x30
L0060  b        FP::op_GreaterThanOrEqual
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  mov      w0, wzr
L0064  ldp      x23, x22, [sp], #0x30
L0065  ret

; 97761  ActorAabb::Combine(left, right)
L0000  sub      sp, sp, #0x60
L0001  str      x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x23, ext_00000
L0006  adrp     x22, ext_00001
L0007  mov      x19, x8
L0008  ldrb     w8, [x23, #0x6a0]
L0009  ldr      x22, [x22, #0xaa0]
L0010  mov      x20, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xaa0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x778]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x23, #0x6a0]
L0021  ldr      x0, [x22]
L0022  stp      xzr, xzr, [sp, #0x10]
L0023  stp      xzr, xzr, [sp]
L0024  adrp     x24, ext_00001
L0025  ldr      x22, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x23, [x20]
L0028  ldr      x24, [x24, #0x778]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      x0, x22
L0032  mov      x1, x23
L0033  mov      x2, xzr
L0034  bl       TSMath::Min
L0035  ldr      x8, [x21, #8]
L0036  ldr      x1, [x20, #8]
L0037  mov      x22, x0
L0038  mov      x2, xzr
L0039  mov      x0, x8
L0040  bl       TSMath::Min
L0041  ldr      x8, [x24]
L0042  mov      x23, x0
L0043  ldr      w9, [x8, #0xe0]
L0044  cbnz     w9, L0047
L0045  mov      x0, x8
L0046  bl       ext_00016
L0047  add      x0, sp, #0x10
L0048  mov      x1, x22
L0049  mov      x2, x23
L0050  mov      x3, xzr
L0051  bl       TSVector2::.ctor
L0052  ldr      x0, [x21, #0x10]
L0053  ldr      x1, [x20, #0x10]
L0054  mov      x2, xzr
L0055  bl       TSMath::Max
L0056  ldr      x8, [x21, #0x18]
L0057  ldr      x1, [x20, #0x18]
L0058  mov      x20, x0
L0059  mov      x2, xzr
L0060  mov      x0, x8
L0061  bl       TSMath::Max
L0062  mov      x2, x0
L0063  mov      x0, sp
L0064  mov      x1, x20
L0065  mov      x3, xzr
L0066  bl       TSVector2::.ctor
L0067  ldp      q1, q0, [sp]
L0068  ldp      x21, x20, [sp, #0x40]
L0069  ldp      x23, x22, [sp, #0x30]
L0070  ldr      x24, [sp, #0x20]
L0071  stp      q0, q1, [x19]
L0072  ldp      x19, x30, [sp, #0x50]
L0073  add      sp, sp, #0x60
L0074  ret

; 97762  ActorAabb::CreateFat(bounds, displacement)
L0000  sub      sp, sp, #0x70
L0001  stp      x27, x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x21, ext_00000
L0007  adrp     x20, ext_00001
L0008  mov      x19, x8
L0009  ldrb     w8, [x21, #0x6a1]
L0010  ldr      x20, [x20, #0x778]
L0011  mov      x22, x1
L0012  mov      x23, x0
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
L0024  strb     w8, [x21, #0x6a1]
L0025  ldr      x0, [x20]
L0026  adrp     x26, ext_00001
L0027  ldp      x25, x21, [x23, #0x10]
L0028  ldp      x24, x20, [x23]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x26, [x26, #0x698]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  adrp     x27, ext_00001
L0034  ldr      x27, [x27, #0xaa0]
L0035  mov      x0, x25
L0036  mov      x1, x21
L0037  mov      x2, x24
L0038  mov      x3, x20
L0039  mov      x4, xzr
L0040  bl       TSVector2::op_Subtraction
L0041  mov      x21, x0
L0042  ldr      x0, [x26]
L0043  mov      x24, x1
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0048
L0046  bl       ext_00016
L0047  ldr      x0, [x26]
L0048  ldr      x8, [x27]
L0049  ldr      x9, [x0, #0xb8]
L0050  ldr      w10, [x8, #0xe0]
L0051  ldr      x20, [x9, #0x50]
L0052  cbnz     w10, L0055
L0053  mov      x0, x8
L0054  bl       ext_00016
L0055  mov      x0, x21
L0056  mov      x1, x24
L0057  mov      x2, xzr
L0058  bl       TSMath::Min
L0059  ldr      x8, [x26]
L0060  mov      x2, xzr
L0061  ldr      x8, [x8, #0xb8]
L0062  ldr      x1, [x8, #0x28]
L0063  bl       FP::op_Multiply
L0064  ldr      x8, [x26]
L0065  mov      x2, xzr
L0066  ldr      x8, [x8, #0xb8]
L0067  ldr      x1, [x8, #0x28]
L0068  bl       FP::op_Multiply
L0069  mov      x1, x0
L0070  mov      x0, x20
L0071  mov      x2, xzr
L0072  bl       TSMath::Max
L0073  ldp      x20, x21, [x23]
L0074  mov      x24, x0
L0075  add      x0, sp, #0x10
L0076  mov      x1, x24
L0077  mov      x2, x24
L0078  mov      x3, xzr
L0079  stp      xzr, xzr, [sp, #0x10]
L0080  bl       TSVector2::.ctor
L0081  ldp      x2, x3, [sp, #0x10]
L0082  mov      x0, x20
L0083  mov      x1, x21
L0084  mov      x4, xzr
L0085  bl       TSVector2::op_Subtraction
L0086  ldp      x25, x23, [x23, #0x10]
L0087  mov      x20, x0
L0088  mov      x21, x1
L0089  mov      x0, sp
L0090  mov      x1, x24
L0091  mov      x2, x24
L0092  mov      x3, xzr
L0093  stp      xzr, xzr, [sp]
L0094  bl       TSVector2::.ctor
L0095  ldp      x2, x3, [sp]
L0096  mov      x0, x25
L0097  mov      x1, x23
L0098  mov      x4, xzr
L0099  bl       TSVector2::op_Addition
L0100  ldp      x24, x25, [x22]
L0101  mov      x23, x0
L0102  mov      x22, x1
L0103  mov      w0, #2
L0104  mov      x1, xzr
L0105  bl       FP::op_Implicit
L0106  mov      x2, x0
L0107  mov      x0, x24
L0108  mov      x1, x25
L0109  mov      x3, xzr
L0110  bl       TSVector2::op_Multiply
L0111  ldr      x8, [x26]
L0112  mov      x24, x1
L0113  mov      x2, xzr
L0114  mov      x25, x0
L0115  ldr      x8, [x8, #0xb8]
L0116  ldr      x8, [x8, #0x30]
L0117  mov      x1, x8
L0118  bl       FP::op_LessThan
L0119  ldr      x8, [x26]
L0120  ldr      w9, [x8, #0xe0]
L0121  tbz      w0, #0, L0131
L0122  cbnz     w9, L0125
L0123  mov      x0, x8
L0124  bl       ext_00016
L0125  mov      x0, x20
L0126  mov      x1, x25
L0127  mov      x2, xzr
L0128  bl       FP::op_Addition
L0129  mov      x20, x0
L0130  b        L0139
L0131  cbnz     w9, L0134
L0132  mov      x0, x8
L0133  bl       ext_00016
L0134  mov      x0, x23
L0135  mov      x1, x25
L0136  mov      x2, xzr
L0137  bl       FP::op_Addition
L0138  mov      x23, x0
L0139  ldr      x0, [x26]
L0140  ldr      w8, [x0, #0xe0]
L0141  cbnz     w8, L0144
L0142  bl       ext_00016
L0143  ldr      x0, [x26]
L0144  ldr      x8, [x0, #0xb8]
L0145  mov      x0, x24
L0146  mov      x2, xzr
L0147  ldr      x1, [x8, #0x30]
L0148  bl       FP::op_LessThan
L0149  ldr      x8, [x26]
L0150  ldr      w9, [x8, #0xe0]
L0151  tbz      w0, #0, L0161
L0152  cbnz     w9, L0155
L0153  mov      x0, x8
L0154  bl       ext_00016
L0155  mov      x0, x21
L0156  mov      x1, x24
L0157  mov      x2, xzr
L0158  bl       FP::op_Addition
L0159  mov      x21, x0
L0160  b        L0169
L0161  cbnz     w9, L0164
L0162  mov      x0, x8
L0163  bl       ext_00016
L0164  mov      x0, x22
L0165  mov      x1, x24
L0166  mov      x2, xzr
L0167  bl       FP::op_Addition
L0168  mov      x22, x0
L0169  stp      x20, x21, [x19]
L0170  stp      x23, x22, [x19, #0x10]
L0171  ldp      x19, x30, [sp, #0x60]
L0172  ldp      x21, x20, [sp, #0x50]
L0173  ldp      x23, x22, [sp, #0x40]
L0174  ldp      x25, x24, [sp, #0x30]
L0175  ldp      x27, x26, [sp, #0x20]
L0176  add      sp, sp, #0x70
L0177  ret
