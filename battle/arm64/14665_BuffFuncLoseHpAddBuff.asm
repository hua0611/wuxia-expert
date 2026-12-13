; 98846  BuffFuncLoseHpAddBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd26]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa48]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf78]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xd26]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0079
L0022  ldr      x8, [x8, #0x18]
L0023  cbz      x8, L0079
L0024  ldr      w9, [x8, #0x18]
L0025  cbz      w9, L0080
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
L0042  cbz      x8, L0079
L0043  ldr      x8, [x8, #0x18]
L0044  cbz      x8, L0079
L0045  ldr      w9, [x8, #0x18]
L0046  cmp      w9, #1
L0047  b.ls     L0080
L0048  add      x0, x8, #0x28
L0049  mov      x1, xzr
L0050  bl       FP::AsInt
L0051  str      w0, [x19, #0x40]
L0052  mov      x0, x19
L0053  bl       BuffFuncLoseHpAddBuff::TryChangeBuff
L0054  ldr      x8, [x19, #0x20]
L0055  cbz      x8, L0079
L0056  adrp     x9, ext_00184
L0057  ldr      x9, [x9, #0xa40]
L0058  adrp     x21, ext_00184
L0059  ldr      x20, [x8, #0x200]
L0060  ldr      x0, [x9]
L0061  ldr      x21, [x21, #0xf78]
L0062  bl       ext_00004
L0063  ldr      x2, [x21]
L0064  mov      x1, x19
L0065  mov      x3, xzr
L0066  mov      x21, x0
L0067  bl       ext_00206
L0068  cbz      x20, L0079
L0069  adrp     x8, ext_00184
L0070  ldr      x8, [x8, #0xa48]
L0071  ldr      x3, [x19, #0x20]
L0072  ldp      x19, x30, [sp, #0x10]
L0073  mov      w1, #6
L0074  ldr      x4, [x8]
L0075  mov      x0, x20
L0076  mov      x2, x21
L0077  ldp      x21, x20, [sp], #0x20
L0078  b        ext_00207
L0079  bl       ext_00011
L0080  bl       ext_00012

; 98847  BuffFuncLoseHpAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd27]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf78]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd27]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xa40]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xf78]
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
L0035  mov      w1, #6
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00208
L0041  bl       ext_00011

; 98848  BuffFuncLoseHpAddBuff::TryChangeBuff()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x20, #0xd28]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd28]
L0014  ldr      x0, [x21]
L0015  str      xzr, [sp, #8]
L0016  ldr      x20, [x19, #0x38]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0021
L0019  bl       ext_00016
L0020  ldr      x0, [x21]
L0021  ldr      x8, [x0, #0xb8]
L0022  mov      x0, x20
L0023  mov      x2, xzr
L0024  ldr      x1, [x8, #0x30]
L0025  bl       FP::op_Equality
L0026  tbnz     w0, #0, L0066
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0032
L0030  bl       ext_00016
L0031  ldr      x0, [x21]
L0032  ldr      x8, [x19, #0x20]
L0033  cbz      x8, L0084
L0034  ldr      x8, [x8, #0x188]
L0035  cbz      x8, L0084
L0036  ldr      x9, [x0, #0xb8]
L0037  ldr      x1, [x8, #0x50]
L0038  mov      x2, xzr
L0039  ldr      x0, [x9, #0x18]
L0040  bl       FP::op_Subtraction
L0041  ldr      x1, [x19, #0x38]
L0042  mov      x2, xzr
L0043  bl       FP::op_Division
L0044  str      x0, [sp, #8]
L0045  add      x0, sp, #8
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      w8, [x19, #0x44]
L0049  str      w0, [x19, #0x44]
L0050  sub      w20, w0, w8
L0051  cmp      w20, #1
L0052  b.lt     L0070
L0053  ldr      x2, [x19, #0x20]
L0054  cbz      x2, L0084
L0055  ldr      x0, [x2, #0xa0]
L0056  cbz      x0, L0084
L0057  ldr      w1, [x19, #0x40]
L0058  mov      w3, wzr
L0059  mov      w4, wzr
L0060  mov      w5, wzr
L0061  mov      w6, wzr
L0062  mov      x7, xzr
L0063  bl       BuffManger::AddBuff
L0064  subs     w20, w20, #1
L0065  b.ne     L0053
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  add      sp, sp, #0x30
L0069  ret
L0070  cbz      w20, L0066
L0071  neg      w20, w20
L0072  cmp      w20, #1
L0073  b.lt     L0066
L0074  ldr      x8, [x19, #0x20]
L0075  cbz      x8, L0084
L0076  ldr      x0, [x8, #0xa0]
L0077  cbz      x0, L0084
L0078  ldr      w1, [x19, #0x40]
L0079  mov      x2, xzr
L0080  bl       BuffManger::RmvBuffStack
L0081  subs     w20, w20, #1
L0082  b.ne     L0074
L0083  b        L0066
L0084  bl       ext_00011

; 98849  BuffFuncLoseHpAddBuff::OnActorHpChanged(changeHpValue)
L0000  b        BuffFuncLoseHpAddBuff::TryChangeBuff

; 98850  BuffFuncLoseHpAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
