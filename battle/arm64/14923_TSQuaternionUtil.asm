; 100659  TSQuaternionUtil::RotateYAxis(dir, degree)
L0000  sub      sp, sp, #0x60
L0001  stp      x23, x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00001
L0006  mov      x19, x8
L0007  ldrb     w8, [x23, #0x7ca]
L0008  ldr      x22, [x22, #0x698]
L0009  mov      x21, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x23, #0x7ca]
L0017  ldr      x0, [x22]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x22]
L0022  ldr      x8, [x0, #0xb8]
L0023  mov      x0, x21
L0024  mov      x2, xzr
L0025  ldr      x1, [x8, #0xc8]
L0026  bl       FP::op_Multiply
L0027  ldr      x8, [x20, #0x10]
L0028  ldr      q0, [x20]
L0029  mov      x1, x0
L0030  mov      x0, sp
L0031  str      x8, [sp, #0x10]
L0032  add      x8, sp, #0x18
L0033  str      q0, [sp]
L0034  bl       TSQuaternionUtil::RotateYAxisRad
L0035  ldr      x8, [sp, #0x28]
L0036  ldur     q0, [sp, #0x18]
L0037  ldp      x21, x20, [sp, #0x40]
L0038  ldp      x23, x22, [sp, #0x30]
L0039  str      x8, [x19, #0x10]
L0040  str      q0, [x19]
L0041  ldp      x19, x30, [sp, #0x50]
L0042  add      sp, sp, #0x60
L0043  ret

; 100660  TSQuaternionUtil::RotateYAxisRad(dir, rad)
L0000  sub      sp, sp, #0xa0
L0001  str      x24, [sp, #0x60]
L0002  stp      x23, x22, [sp, #0x70]
L0003  stp      x21, x20, [sp, #0x80]
L0004  stp      x19, x30, [sp, #0x90]
L0005  adrp     x22, ext_00000
L0006  adrp     x23, ext_00001
L0007  mov      x19, x8
L0008  ldrb     w8, [x22, #0x7cb]
L0009  ldr      x23, [x23, #0x698]
L0010  mov      x21, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0x7cb]
L0021  ldr      x0, [x23]
L0022  adrp     x24, ext_00001
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x24, [x24, #0x688]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x21
L0028  mov      x1, xzr
L0029  bl       FP::FastSin
L0030  mov      x22, x0
L0031  mov      x0, x21
L0032  mov      x1, xzr
L0033  bl       FP::FastCos
L0034  ldr      x9, [x20, #0x10]
L0035  ldr      q0, [x20]
L0036  ldr      x8, [x24]
L0037  mov      x21, x0
L0038  str      x9, [sp, #0x50]
L0039  str      q0, [sp, #0x40]
L0040  ldr      w9, [x8, #0xe0]
L0041  cbnz     w9, L0045
L0042  mov      x0, x8
L0043  bl       ext_00016
L0044  ldr      x8, [x24]
L0045  ldr      x8, [x8, #0xb8]
L0046  ldr      q0, [sp, #0x40]
L0047  add      x0, sp, #0x20
L0048  mov      x1, sp
L0049  ldr      x9, [x8, #0xd8]
L0050  ldur     q1, [x8, #0xc8]
L0051  ldr      x8, [sp, #0x50]
L0052  mov      x2, xzr
L0053  str      q0, [sp, #0x20]
L0054  str      x9, [sp, #0x10]
L0055  str      q1, [sp]
L0056  str      x8, [sp, #0x30]
L0057  bl       TSVector::op_Equality
L0058  tbz      w0, #0, L0074
L0059  ldr      x0, [x23]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0064
L0062  bl       ext_00016
L0063  ldr      x0, [x23]
L0064  ldr      x8, [x0, #0xb8]
L0065  mov      x0, x19
L0066  mov      x1, x22
L0067  mov      x3, x21
L0068  ldr      x2, [x8, #0x30]
L0069  mov      x4, xzr
L0070  stp      xzr, xzr, [x19]
L0071  str      xzr, [x19, #0x10]
L0072  bl       TSVector::.ctor
L0073  b        L0111
L0074  ldr      x0, [x23]
L0075  ldr      x23, [x20]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  mov      x0, x21
L0080  mov      x1, x23
L0081  mov      x2, xzr
L0082  bl       FP::op_Multiply
L0083  ldr      x1, [x20, #0x10]
L0084  mov      x23, x0
L0085  mov      x0, x22
L0086  mov      x2, xzr
L0087  bl       FP::op_Multiply
L0088  mov      x1, x0
L0089  mov      x0, x23
L0090  mov      x2, xzr
L0091  bl       FP::op_Addition
L0092  ldr      x24, [x20, #8]
L0093  mov      x23, x0
L0094  mov      x0, x22
L0095  mov      x1, xzr
L0096  bl       FP::op_UnaryNegation
L0097  ldr      x1, [x20]
L0098  mov      x2, xzr
L0099  bl       FP::op_Multiply
L0100  ldr      x1, [x20, #0x10]
L0101  mov      x20, x0
L0102  mov      x0, x21
L0103  mov      x2, xzr
L0104  bl       FP::op_Multiply
L0105  mov      x1, x0
L0106  mov      x0, x20
L0107  mov      x2, xzr
L0108  bl       FP::op_Addition
L0109  stp      x23, x24, [x19]
L0110  str      x0, [x19, #0x10]
L0111  ldp      x19, x30, [sp, #0x90]
L0112  ldp      x21, x20, [sp, #0x80]
L0113  ldp      x23, x22, [sp, #0x70]
L0114  ldr      x24, [sp, #0x60]
L0115  add      sp, sp, #0xa0
L0116  ret

; 100661  TSQuaternionUtil::DirToYAxisDegree(dir)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x20, #0x7cc]
L0007  ldr      x21, [x21, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x7cc]
L0018  ldr      x0, [x21]
L0019  adrp     x22, ext_00023
L0020  ldr      x20, [x19, #8]
L0021  ldr      w8, [x0, #0xe0]
L0022  ldr      x22, [x22, #0x498]
L0023  cbnz     w8, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x21]
L0026  ldr      x8, [x0, #0xb8]
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  ldr      x1, [x8, #0x30]
L0030  bl       FP::op_Equality
L0031  ldr      x8, [x22]
L0032  mov      w20, w0
L0033  ldr      w9, [x8, #0xe0]
L0034  cbnz     w9, L0037
L0035  mov      x0, x8
L0036  bl       ext_00016
L0037  and      w0, w20, #1
L0038  mov      x1, xzr
L0039  bl       ext_00333
L0040  ldr      x8, [x19, #0x10]
L0041  ldr      q0, [x19]
L0042  mov      x0, sp
L0043  str      x8, [sp, #0x10]
L0044  str      q0, [sp]
L0045  bl       TSQuaternionUtil::DirToYAxisDag
L0046  ldr      x8, [x21]
L0047  ldp      x19, x30, [sp, #0x40]
L0048  ldp      x21, x20, [sp, #0x30]
L0049  ldr      x22, [sp, #0x20]
L0050  ldr      x8, [x8, #0xb8]
L0051  mov      x2, xzr
L0052  ldr      x1, [x8, #0xd0]
L0053  add      sp, sp, #0x50
L0054  b        FP::op_Multiply

; 100662  TSQuaternionUtil::DirToYAxisDag(dir)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0x7cd]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x7cd]
L0017  ldr      x0, [x21]
L0018  adrp     x22, ext_00023
L0019  ldr      x20, [x19, #8]
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x22, [x22, #0x498]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x21]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  ldr      x1, [x8, #0x30]
L0029  bl       FP::op_Equality
L0030  ldr      x8, [x22]
L0031  mov      w20, w0
L0032  ldr      w9, [x8, #0xe0]
L0033  cbnz     w9, L0036
L0034  mov      x0, x8
L0035  bl       ext_00016
L0036  and      w0, w20, #1
L0037  mov      x1, xzr
L0038  bl       ext_00333
L0039  ldr      x0, [x19, #0x10]
L0040  ldr      x1, [x19]
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  mov      x2, xzr
L0044  ldr      x22, [sp], #0x30
L0045  b        FP::Atan2

; 100663  TSQuaternionUtil::LookRotation(forward)
L0000  sub      sp, sp, #0xd0
L0001  str      x22, [sp, #0xa0]
L0002  stp      x21, x20, [sp, #0xb0]
L0003  stp      x19, x30, [sp, #0xc0]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  mov      x19, x8
L0007  ldrb     w8, [x22, #0x7ce]
L0008  ldr      x21, [x21, #0x688]
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x488]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x7ce]
L0019  ldr      x8, [x20, #0x10]
L0020  ldr      q0, [x20]
L0021  ldr      x0, [x21]
L0022  str      x8, [sp, #0x30]
L0023  str      q0, [sp, #0x20]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x21]
L0028  ldr      x8, [x0, #0xb8]
L0029  adrp     x21, ext_00137
L0030  ldr      x21, [x21, #0x488]
L0031  ldr      q0, [sp, #0x20]
L0032  ldr      x9, [x8, #0x48]
L0033  ldur     q1, [x8, #0x38]
L0034  ldr      x8, [sp, #0x30]
L0035  add      x0, sp, #0x80
L0036  add      x1, sp, #0x60
L0037  mov      x2, xzr
L0038  str      q0, [sp, #0x80]
L0039  str      x9, [sp, #0x70]
L0040  str      q1, [sp, #0x60]
L0041  str      x8, [sp, #0x90]
L0042  bl       TSVector::op_Inequality
L0043  tbz      w0, #0, L0063
L0044  ldr      x8, [x20, #0x10]
L0045  ldr      q0, [x20]
L0046  ldr      x0, [x21]
L0047  str      x8, [sp, #0x50]
L0048  str      q0, [sp, #0x40]
L0049  ldr      w8, [x0, #0xe0]
L0050  cbnz     w8, L0052
L0051  bl       ext_00016
L0052  ldr      x8, [sp, #0x50]
L0053  ldr      q0, [sp, #0x40]
L0054  mov      x0, sp
L0055  mov      x1, xzr
L0056  str      x8, [sp, #0x10]
L0057  add      x8, sp, #0x20
L0058  str      q0, [sp]
L0059  bl       TSQuaternion::LookRotation
L0060  ldp      q1, q0, [sp, #0x20]
L0061  stp      q1, q0, [x19]
L0062  b        L0071
L0063  ldr      x0, [x21]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x21]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldp      q0, q1, [x8]
L0070  stp      q0, q1, [x19]
L0071  ldp      x19, x30, [sp, #0xc0]
L0072  ldp      x21, x20, [sp, #0xb0]
L0073  ldr      x22, [sp, #0xa0]
L0074  add      sp, sp, #0xd0
L0075  ret
