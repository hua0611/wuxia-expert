; 98908  BuffFuncReviseMonsterDamage::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd55]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd55]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0057
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0057
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0058
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0057
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0057
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0058
L0034  ldr      x20, [x8, #0x28]
L0035  mov      w0, #0x2710
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x20
L0040  mov      x2, xzr
L0041  bl       FP::op_Division
L0042  ldr      x8, [x19, #0x18]
L0043  str      x0, [x19, #0x40]
L0044  cbz      x8, L0057
L0045  ldr      x8, [x8, #0x18]
L0046  cbz      x8, L0057
L0047  ldr      w9, [x8, #0x18]
L0048  cmp      w9, #2
L0049  b.ls     L0058
L0050  add      x0, x8, #0x30
L0051  mov      x1, xzr
L0052  bl       FP::AsInt
L0053  str      w0, [x19, #0x48]
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldr      x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011
L0058  bl       ext_00012

; 98909  BuffFuncReviseMonsterDamage::ReviseDamage(damageInfo)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd56]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xd56]
L0017  cbz      x19, L0050
L0018  adrp     x24, ext_00001
L0019  ldr      x24, [x24, #0x698]
L0020  adrp     x23, ext_00001
L0021  ldp      x22, x21, [x19, #0x10]
L0022  ldr      x0, [x24]
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x23, [x23, #0xa50]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x24]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      x1, [x20, #0x40]
L0030  mov      x2, xzr
L0031  ldr      x0, [x8, #0x18]
L0032  bl       FP::op_Addition
L0033  ldr      x8, [x23]
L0034  mov      x20, x0
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_00016
L0039  mov      x0, x22
L0040  mov      x1, x21
L0041  mov      x2, x20
L0042  mov      x3, xzr
L0043  bl       Int128::op_Multiply
L0044  stp      x0, x1, [x19, #0x10]
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldp      x23, x22, [sp, #0x10]
L0048  ldr      x24, [sp], #0x40
L0049  ret
L0050  bl       ext_00011

; 98910  BuffFuncReviseMonsterDamage::ProcessDamage(target, damageInfo)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xd57]
L0005  mov      x21, x2
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xe20]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xd57]
L0014  cbz      x20, L0029
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xe20]
L0017  ldr      x9, [x20]
L0018  ldr      x8, [x8]
L0019  ldrb     w11, [x9, #0x130]
L0020  ldrb     w10, [x8, #0x130]
L0021  cmp      w11, w10
L0022  b.lo     L0029
L0023  ldr      x9, [x9, #0xc8]
L0024  add      x9, x9, x10, lsl #3
L0025  ldur     x9, [x9, #-8]
L0026  cmp      x9, x8
L0027  csel     x0, x20, xzr, eq
L0028  b.eq     L0033
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  ldr      w8, [x19, #0x38]
L0034  cmp      w8, #3
L0035  b.eq     L0046
L0036  cmp      w8, #2
L0037  b.eq     L0041
L0038  cmp      w8, #1
L0039  b.ne     L0029
L0040  b        L0052
L0041  cbz      x0, L0067
L0042  ldr      x8, [x0]
L0043  ldr      x9, [x8, #0x248]
L0044  ldr      x1, [x8, #0x250]
L0045  b        L0050
L0046  cbz      x0, L0067
L0047  ldr      x8, [x0]
L0048  ldr      x9, [x8, #0x258]
L0049  ldr      x1, [x8, #0x260]
L0050  blr      x9
L0051  tbz      w0, #0, L0029
L0052  mov      x0, x19
L0053  mov      x1, x21
L0054  bl       BuffFuncReviseMonsterDamage::ReviseDamage
L0055  ldr      x0, [x20, #0xa0]
L0056  cbz      x0, L0067
L0057  ldr      x2, [x19, #0x20]
L0058  ldr      w1, [x19, #0x48]
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      w3, wzr
L0062  mov      w4, wzr
L0063  mov      w5, wzr
L0064  mov      w6, wzr
L0065  ldr      x22, [sp], #0x30
L0066  b        BuffManger::AddBuff
L0067  bl       ext_00011

; 98911  BuffFuncReviseMonsterDamage::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
