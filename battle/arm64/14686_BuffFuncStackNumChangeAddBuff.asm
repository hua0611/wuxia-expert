; 98922  BuffFuncStackNumChangeAddBuff::OnCreate()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xd60]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x558]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xd60]
L0016  adrp     x22, ext_00001
L0017  adrp     x23, ext_00023
L0018  ldr      x22, [x22, #0x698]
L0019  ldr      x23, [x23, #0x558]
L0020  mov      x21, xzr
L0021  mov      w24, #0x20
L0022  ldr      x8, [x19, #0x18]
L0023  cbz      x8, L0068
L0024  ldr      x25, [x8, #0x18]
L0025  cbz      x25, L0068
L0026  ldr      x0, [x22]
L0027  ldr      x20, [x19, #0x38]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  ldr      w8, [x25, #0x18]
L0032  cmp      x21, x8
L0033  b.hs     L0069
L0034  add      x0, x25, x24
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  cbz      x20, L0068
L0038  ldr      w10, [x20, #0x1c]
L0039  ldr      x8, [x20, #0x10]
L0040  ldr      x9, [x23]
L0041  add      w10, w10, #1
L0042  str      w10, [x20, #0x1c]
L0043  cbz      x8, L0068
L0044  ldrsw    x10, [x20, #0x18]
L0045  ldr      w11, [x8, #0x18]
L0046  mov      w1, w0
L0047  cmp      w10, w11
L0048  b.hs     L0054
L0049  add      w9, w10, #1
L0050  add      x8, x8, x10, lsl #2
L0051  str      w9, [x20, #0x18]
L0052  str      w1, [x8, #0x20]
L0053  b        L0059
L0054  ldr      x8, [x9, #0x20]
L0055  mov      x0, x20
L0056  ldr      x8, [x8, #0xc0]
L0057  ldr      x2, [x8, #0x70]
L0058  bl       ext_00088
L0059  add      x21, x21, #1
L0060  cmp      x21, #0x11
L0061  add      x24, x24, #8
L0062  b.ne     L0022
L0063  ldp      x19, x30, [sp, #0x30]
L0064  ldp      x21, x20, [sp, #0x20]
L0065  ldp      x23, x22, [sp, #0x10]
L0066  ldp      x25, x24, [sp], #0x40
L0067  ret
L0068  bl       ext_00011
L0069  bl       ext_00012

; 98923  BuffFuncStackNumChangeAddBuff::OnStackNumChange(oldStackNum, newStackNum)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xd61]
L0005  mov      w20, w2
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x538]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x548]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xd61]
L0017  adrp     x22, ext_00023
L0018  ldr      x22, [x22, #0x548]
L0019  sub      w1, w21, #1
L0020  cmp      w1, #0xf
L0021  b.ls     L0031
L0022  cmp      w21, #0x11
L0023  cset     w8, lt
L0024  cmp      w20, #0x11
L0025  cset     w9, lt
L0026  cmp      w20, #1
L0027  b.lt     L0072
L0028  orr      w8, w8, w9
L0029  tbnz     w8, #0, L0045
L0030  b        L0072
L0031  ldr      x0, [x19, #0x38]
L0032  cbz      x0, L0076
L0033  ldr      x2, [x22]
L0034  bl       ext_00193
L0035  cmp      w0, #1
L0036  b.lt     L0043
L0037  ldr      x8, [x19, #0x20]
L0038  cbz      x8, L0076
L0039  mov      w1, w0
L0040  ldr      x0, [x8, #0xa0]
L0041  cbz      x0, L0076
L0042  bl       BuffManger::RmvBuff
L0043  cmp      w20, #1
L0044  b.lt     L0072
L0045  ldr      x0, [x19, #0x38]
L0046  cbz      x0, L0076
L0047  cmp      w20, #0x11
L0048  b.lt     L0050
L0049  ldr      w20, [x0, #0x18]
L0050  ldr      x2, [x22]
L0051  sub      w1, w20, #1
L0052  bl       ext_00193
L0053  cmp      w0, #1
L0054  b.lt     L0072
L0055  ldr      x8, [x19, #0x10]
L0056  cbz      x8, L0076
L0057  ldr      w8, [x8, #0x14]
L0058  mov      w20, w0
L0059  cmp      w0, w8
L0060  b.eq     L0072
L0061  ldr      x2, [x19, #0x20]
L0062  cbz      x2, L0076
L0063  ldr      x0, [x2, #0xa0]
L0064  cbz      x0, L0076
L0065  mov      w1, w20
L0066  mov      w3, wzr
L0067  mov      w4, wzr
L0068  mov      w5, wzr
L0069  mov      w6, wzr
L0070  bl       BuffManger::AddBuff
L0071  str      w20, [x19, #0x40]
L0072  ldp      x19, x30, [sp, #0x20]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  ldr      x22, [sp], #0x30
L0075  ret
L0076  bl       ext_00011

; 98924  BuffFuncStackNumChangeAddBuff::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::OnDestroy
L0004  ldr      x8, [x19, #0x20]
L0005  cbz      x8, L0011
L0006  ldr      x0, [x8, #0xa0]
L0007  cbz      x0, L0011
L0008  ldr      w1, [x19, #0x40]
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        BuffManger::RmvBuff
L0011  bl       ext_00011

; 98925  BuffFuncStackNumChangeAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0xd62]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd62]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x38]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        BuffBaseFunc::.ctor
