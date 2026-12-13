; 98651  BuffFuncAddShieldByTreatBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xca5]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa48]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xad0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xca5]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0077
L0022  ldr      x8, [x8, #0x18]
L0023  cbz      x8, L0077
L0024  ldr      w9, [x8, #0x18]
L0025  cbz      w9, L0078
L0026  adrp     x9, ext_00001
L0027  ldr      x9, [x9, #0x698]
L0028  ldr      x20, [x8, #0x20]
L0029  ldr      x0, [x9]
L0030  ldr      w9, [x0, #0xe0]
L0031  cbnz     w9, L0033
L0032  bl       ext_00016
L0033  mov      w0, #0x2710
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  mov      x1, x0
L0037  mov      x0, x20
L0038  mov      x2, xzr
L0039  bl       FP::op_Division
L0040  ldr      x8, [x19, #0x18]
L0041  str      x0, [x19, #0x38]
L0042  cbz      x8, L0077
L0043  ldr      x8, [x8, #0x18]
L0044  cbz      x8, L0077
L0045  ldr      w9, [x8, #0x18]
L0046  cmp      w9, #1
L0047  b.ls     L0078
L0048  add      x0, x8, #0x28
L0049  mov      x1, xzr
L0050  bl       FP::AsInt
L0051  ldr      x8, [x19, #0x20]
L0052  str      w0, [x19, #0x40]
L0053  cbz      x8, L0077
L0054  adrp     x9, ext_00184
L0055  ldr      x9, [x9, #0xa40]
L0056  adrp     x21, ext_00184
L0057  ldr      x20, [x8, #0x200]
L0058  ldr      x0, [x9]
L0059  ldr      x21, [x21, #0xad0]
L0060  bl       ext_00004
L0061  ldr      x2, [x21]
L0062  mov      x1, x19
L0063  mov      x3, xzr
L0064  mov      x21, x0
L0065  bl       ext_00206
L0066  cbz      x20, L0077
L0067  adrp     x8, ext_00184
L0068  ldr      x8, [x8, #0xa48]
L0069  ldr      x3, [x19, #0x20]
L0070  ldp      x19, x30, [sp, #0x10]
L0071  mov      w1, #7
L0072  ldr      x4, [x8]
L0073  mov      x0, x20
L0074  mov      x2, x21
L0075  ldp      x21, x20, [sp], #0x20
L0076  b        ext_00207
L0077  bl       ext_00011
L0078  bl       ext_00012

; 98652  BuffFuncAddShieldByTreatBuff::CanTriggerAdd()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0xca6]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xca6]
L0012  ldr      w8, [x20, #0x40]
L0013  cmp      w8, #1
L0014  b.ne     L0046
L0015  ldr      x8, [x20, #0x20]
L0016  cbz      x8, L0051
L0017  ldr      x0, [x8, #0x188]
L0018  cbz      x0, L0051
L0019  mov      x1, xzr
L0020  bl       ActorData::get_RealHp
L0021  ldr      x8, [x20, #0x20]
L0022  cbz      x8, L0051
L0023  mov      x19, x0
L0024  ldr      x0, [x8, #0x188]
L0025  cbz      x0, L0051
L0026  adrp     x22, ext_00001
L0027  ldr      x22, [x22, #0xa50]
L0028  mov      x20, x1
L0029  mov      x1, xzr
L0030  bl       ActorData::get_SingleHpRealMaxHp
L0031  mov      x21, x0
L0032  ldr      x0, [x22]
L0033  mov      x22, x1
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x19
L0038  mov      x1, x20
L0039  mov      x2, x21
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  mov      x3, x22
L0043  mov      x4, xzr
L0044  ldr      x22, [sp], #0x30
L0045  b        Int128::op_GreaterThanOrEqual
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  mov      w0, #1
L0049  ldr      x22, [sp], #0x30
L0050  ret
L0051  bl       ext_00011

; 98653  BuffFuncAddShieldByTreatBuff::AddSheildByTreat(changeValue)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xca7]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xca7]
L0015  mov      x0, x22
L0016  bl       BuffFuncAddShieldByTreatBuff::CanTriggerAdd
L0017  tbz      w0, #0, L0052
L0018  ldr      x8, [x22, #0x20]
L0019  cbz      x8, L0057
L0020  ldr      x21, [x8, #0x188]
L0021  cbz      x21, L0057
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xa50]
L0024  ldp      x24, x23, [x21, #0x88]
L0025  ldr      x22, [x22, #0x38]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x20
L0031  mov      x1, x19
L0032  mov      x2, x22
L0033  mov      x3, xzr
L0034  bl       Int128::op_Multiply
L0035  mov      x2, x0
L0036  mov      x3, x1
L0037  mov      x0, x24
L0038  mov      x1, x23
L0039  mov      x4, xzr
L0040  bl       Int128::op_Addition
L0041  mov      x2, x0
L0042  mov      x0, x21
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x3, x1
L0047  mov      x1, x2
L0048  mov      x2, x3
L0049  mov      x3, xzr
L0050  ldr      x24, [sp], #0x40
L0051  b        ActorData::set_Shield
L0052  ldp      x19, x30, [sp, #0x30]
L0053  ldp      x21, x20, [sp, #0x20]
L0054  ldp      x23, x22, [sp, #0x10]
L0055  ldr      x24, [sp], #0x40
L0056  ret
L0057  bl       ext_00011

; 98654  BuffFuncAddShieldByTreatBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xca8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xad0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xca8]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xa40]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xad0]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00206
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa58]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #7
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00208
L0041  bl       ext_00011

; 98655  BuffFuncAddShieldByTreatBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
