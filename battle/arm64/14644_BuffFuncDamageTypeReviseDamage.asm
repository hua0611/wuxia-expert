; 98763  BuffFuncDamageTypeReviseDamage::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcec]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcec]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0073
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0073
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0074
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0073
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0073
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0074
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x3c]
L0039  cbz      x8, L0073
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0073
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0074
L0045  ldr      x20, [x8, #0x30]
L0046  mov      w0, #0x2710
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  mov      x1, x0
L0050  mov      x0, x20
L0051  mov      x2, xzr
L0052  bl       FP::op_Division
L0053  ldr      x8, [x19, #0x18]
L0054  str      x0, [x19, #0x40]
L0055  cbz      x8, L0073
L0056  ldr      x8, [x8, #0x18]
L0057  cbz      x8, L0073
L0058  ldr      w9, [x8, #0x18]
L0059  cmp      w9, #3
L0060  b.ls     L0074
L0061  ldr      x20, [x8, #0x38]
L0062  mov      w0, #0x2710
L0063  mov      x1, xzr
L0064  bl       FP::op_Implicit
L0065  mov      x1, x0
L0066  mov      x0, x20
L0067  mov      x2, xzr
L0068  bl       FP::op_Division
L0069  str      x0, [x19, #0x48]
L0070  ldp      x19, x30, [sp, #0x10]
L0071  ldr      x20, [sp], #0x20
L0072  ret
L0073  bl       ext_00011
L0074  bl       ext_00012

; 98764  BuffFuncDamageTypeReviseDamage::ReviseDamage(target, damageInfo)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xced]
L0006  mov      x19, x2
L0007  mov      x21, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xced]
L0018  ldr      x8, [x20, #0x20]
L0019  cbz      x8, L0102
L0020  cbz      x21, L0102
L0021  ldr      x9, [x21, #0x188]
L0022  cbz      x9, L0102
L0023  ldr      x0, [x8, #0xa0]
L0024  cbz      x0, L0102
L0025  ldr      x1, [x9, #0x50]
L0026  adrp     x24, ext_00001
L0027  ldr      x24, [x24, #0x698]
L0028  mov      x2, xzr
L0029  bl       BuffManger::GetTargetHPJudgePercent
L0030  ldr      w8, [x20, #0x38]
L0031  mov      x21, x0
L0032  cmp      w8, #2
L0033  b.eq     L0044
L0034  cmp      w8, #1
L0035  b.ne     L0100
L0036  ldr      x0, [x24]
L0037  ldr      x22, [x20, #0x40]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  mov      x0, x21
L0042  mov      x1, x22
L0043  b        L0055
L0044  ldr      x0, [x24]
L0045  ldr      w8, [x0, #0xe0]
L0046  cbnz     w8, L0048
L0047  bl       ext_00016
L0048  mov      w0, #1
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  mov      x1, x21
L0052  mov      x2, xzr
L0053  bl       FP::op_Subtraction
L0054  ldr      x1, [x20, #0x40]
L0055  mov      x2, xzr
L0056  bl       FP::op_Division
L0057  mov      x1, xzr
L0058  bl       FP::op_Explicit
L0059  mov      x23, x0
L0060  cbz      x19, L0102
L0061  ldr      x0, [x24]
L0062  adrp     x25, ext_00001
L0063  ldp      x22, x21, [x19, #0x10]
L0064  ldr      w8, [x0, #0xe0]
L0065  ldr      x25, [x25, #0xa50]
L0066  cbnz     w8, L0069
L0067  bl       ext_00016
L0068  ldr      x0, [x24]
L0069  ldr      x8, [x0, #0xb8]
L0070  ldr      x20, [x20, #0x48]
L0071  mov      w0, w23
L0072  mov      x1, xzr
L0073  ldr      x24, [x8, #0x18]
L0074  bl       FP::op_Implicit
L0075  mov      x1, x0
L0076  mov      x0, x20
L0077  mov      x2, xzr
L0078  bl       FP::op_Multiply
L0079  mov      x1, x0
L0080  mov      x0, x24
L0081  mov      x2, xzr
L0082  bl       FP::op_Addition
L0083  ldr      x8, [x25]
L0084  mov      x20, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x22
L0090  mov      x1, x21
L0091  mov      x2, x20
L0092  mov      x3, xzr
L0093  bl       Int128::op_Multiply
L0094  stp      x0, x1, [x19, #0x10]
L0095  ldp      x19, x30, [sp, #0x30]
L0096  ldp      x21, x20, [sp, #0x20]
L0097  ldp      x23, x22, [sp, #0x10]
L0098  ldp      x25, x24, [sp], #0x40
L0099  ret
L0100  mov      w23, wzr
L0101  cbnz     x19, L0061
L0102  bl       ext_00011

; 98765  BuffFuncDamageTypeReviseDamage::ProcessDamage(target, damageInfo)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      w8, [x0, #0x3c]
L0002  cmp      w8, #3
L0003  b.eq     L0015
L0004  cmp      w8, #2
L0005  b.eq     L0010
L0006  cmp      w8, #1
L0007  b.eq     L0013
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  cbz      x2, L0019
L0011  ldrb     w8, [x2, #0x20]
L0012  cbz      w8, L0008
L0013  ldr      x30, [sp], #0x10
L0014  b        BuffFuncDamageTypeReviseDamage::ReviseDamage
L0015  cbz      x2, L0019
L0016  ldrb     w8, [x2, #0x21]
L0017  cbnz     w8, L0013
L0018  b        L0008
L0019  bl       ext_00011

; 98766  BuffFuncDamageTypeReviseDamage::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
