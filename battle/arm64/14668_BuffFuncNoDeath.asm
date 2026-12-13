; 98857  BuffFuncNoDeath::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd2f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd2f]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0059
L0013  ldr      x9, [x8, #0x18]
L0014  cbz      x9, L0059
L0015  ldr      w10, [x9, #0x18]
L0016  cbz      w10, L0060
L0017  ldr      x9, [x9, #0x20]
L0018  str      x9, [x19, #0x38]
L0019  ldr      x20, [x8, #0x18]
L0020  cbz      x20, L0059
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0x698]
L0023  ldr      x0, [x8]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x20, #0x18]
L0028  cmp      w8, #1
L0029  b.ls     L0060
L0030  add      x0, x20, #0x28
L0031  mov      x1, xzr
L0032  bl       FP::AsInt
L0033  ldr      x8, [x19, #0x18]
L0034  str      w0, [x19, #0x40]
L0035  cbz      x8, L0059
L0036  ldr      x8, [x8, #0x18]
L0037  cbz      x8, L0059
L0038  ldr      w9, [x8, #0x18]
L0039  cmp      w9, #2
L0040  b.ls     L0060
L0041  add      x0, x8, #0x30
L0042  mov      x1, xzr
L0043  bl       FP::AsInt
L0044  ldr      x8, [x19, #0x18]
L0045  str      w0, [x19, #0x44]
L0046  cbz      x8, L0059
L0047  ldr      x8, [x8, #0x18]
L0048  cbz      x8, L0059
L0049  ldr      w9, [x8, #0x18]
L0050  cmp      w9, #3
L0051  b.ls     L0060
L0052  add      x0, x8, #0x38
L0053  mov      x1, xzr
L0054  bl       FP::AsInt
L0055  str      w0, [x19, #0x54]
L0056  ldp      x19, x30, [sp, #0x10]
L0057  ldr      x20, [sp], #0x20
L0058  ret
L0059  bl       ext_00011
L0060  bl       ext_00012

; 98858  BuffFuncNoDeath::GetNoDeathSortID()
L0000  ldr      w0, [x0, #0x54]
L0001  ret

; 98859  BuffFuncNoDeath::CanDied(caster)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd30]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd30]
L0016  mov      x0, x19
L0017  mov      x1, xzr
L0018  bl       BuffBaseFunc::get_Context
L0019  cbz      x0, L0139
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  ldr      x21, [x0, #0x20]
L0023  ldr      x22, [x19, #0x48]
L0024  ldr      x8, [x8]
L0025  ldr      w9, [x8, #0xe0]
L0026  cbnz     w9, L0029
L0027  mov      x0, x8
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x22
L0031  mov      x2, xzr
L0032  bl       FP::op_Subtraction
L0033  ldr      x1, [x19, #0x38]
L0034  mov      x2, xzr
L0035  bl       FP::op_LessThanOrEqual
L0036  tbz      w0, #0, L0085
L0037  ldrb     w8, [x19, #0x50]
L0038  cbz      w8, L0085
L0039  ldr      x8, [x19, #0x20]
L0040  cbz      x8, L0139
L0041  ldr      x0, [x8, #0x188]
L0042  cbz      x0, L0139
L0043  adrp     x22, ext_00001
L0044  ldr      x22, [x22, #0xa50]
L0045  mov      x1, xzr
L0046  bl       ActorData::get_RealHp
L0047  mov      x20, x0
L0048  ldr      x0, [x22]
L0049  mov      x21, x1
L0050  ldr      w8, [x0, #0xe0]
L0051  cbnz     w8, L0053
L0052  bl       ext_00016
L0053  mov      w0, wzr
L0054  mov      x1, xzr
L0055  bl       Int128::op_Implicit
L0056  mov      x2, x0
L0057  mov      x3, x1
L0058  mov      x0, x20
L0059  mov      x1, x21
L0060  mov      x4, xzr
L0061  bl       Int128::op_LessThanOrEqual
L0062  mov      w8, w0
L0063  mov      w0, wzr
L0064  tbz      w8, #0, L0096
L0065  ldr      x8, [x19, #0x20]
L0066  cbz      x8, L0139
L0067  ldr      x0, [x22]
L0068  ldr      x19, [x8, #0x188]
L0069  ldr      w9, [x0, #0xe0]
L0070  cbnz     w9, L0072
L0071  bl       ext_00016
L0072  mov      w0, #1
L0073  mov      x1, xzr
L0074  bl       Int128::op_Implicit
L0075  cbz      x19, L0139
L0076  mov      x2, x0
L0077  mov      x3, x1
L0078  mov      x0, x19
L0079  mov      x1, x2
L0080  mov      x2, x3
L0081  mov      x3, xzr
L0082  bl       ActorData::set_HP
L0083  mov      w0, wzr
L0084  b        L0096
L0085  ldr      x2, [x19, #0x20]
L0086  cbz      x2, L0139
L0087  ldrb     w8, [x19, #0x50]
L0088  ldr      x0, [x2, #0xa0]
L0089  cbz      w8, L0100
L0090  ldr      x8, [x19, #0x10]
L0091  cbz      x8, L0139
L0092  cbz      x0, L0139
L0093  ldr      w1, [x8, #0x14]
L0094  bl       BuffManger::RmvBuff
L0095  mov      w0, #1
L0096  ldp      x19, x30, [sp, #0x20]
L0097  ldp      x21, x20, [sp, #0x10]
L0098  ldr      x22, [sp], #0x30
L0099  ret
L0100  cbz      x0, L0139
L0101  ldr      w1, [x19, #0x40]
L0102  mov      w3, wzr
L0103  mov      w4, wzr
L0104  mov      w5, wzr
L0105  mov      w6, wzr
L0106  bl       BuffManger::AddBuff
L0107  mov      x0, x19
L0108  mov      x1, xzr
L0109  bl       BuffBaseFunc::get_Context
L0110  cbz      x0, L0139
L0111  ldr      x8, [x0, #0x20]
L0112  mov      w9, #1
L0113  mov      x0, x20
L0114  mov      x1, xzr
L0115  mov      x2, xzr
L0116  str      x8, [x19, #0x48]
L0117  strb     w9, [x19, #0x50]
L0118  bl       ActorEntity::op_Inequality
L0119  tbz      w0, #0, L0130
L0120  cbz      x20, L0139
L0121  ldr      x0, [x20, #0xa0]
L0122  cbz      x0, L0139
L0123  ldr      x2, [x19, #0x20]
L0124  ldr      w1, [x19, #0x44]
L0125  mov      w3, wzr
L0126  mov      w4, wzr
L0127  mov      w5, wzr
L0128  mov      w6, wzr
L0129  bl       BuffManger::AddBuff
L0130  ldr      x8, [x19]
L0131  mov      x0, x19
L0132  mov      x1, x20
L0133  ldp      x19, x30, [sp, #0x20]
L0134  ldr      x3, [x8, #0x308]
L0135  ldr      x2, [x8, #0x310]
L0136  ldp      x21, x20, [sp, #0x10]
L0137  ldr      x22, [sp], #0x30
L0138  br       x3
L0139  bl       ext_00011

; 98860  BuffFuncNoDeath::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
