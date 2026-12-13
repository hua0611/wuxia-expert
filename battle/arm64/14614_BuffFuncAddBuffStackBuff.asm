; 98643  BuffFuncAddBuffStackBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc9e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xc9e]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0093
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0093
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0094
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0093
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0093
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0094
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x3c]
L0039  cbz      x8, L0093
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0093
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0094
L0045  add      x0, x8, #0x30
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      w2, [x19, #0x3c]
L0049  str      w0, [x19, #0x40]
L0050  cbz      w2, L0080
L0051  ldr      x8, [x19, #0x20]
L0052  cbz      x8, L0093
L0053  ldr      x0, [x8, #0xa0]
L0054  cbz      x0, L0093
L0055  ldr      w1, [x19, #0x38]
L0056  mov      x3, xzr
L0057  bl       BuffManger::IncreaseBuffStackUpperLimit
L0058  ldr      x8, [x19, #0x20]
L0059  cbz      x8, L0093
L0060  ldr      x0, [x8, #0xa0]
L0061  cbz      x0, L0093
L0062  ldr      w1, [x19, #0x38]
L0063  mov      x2, xzr
L0064  bl       BuffManger::GetBuffItem
L0065  cbz      x0, L0079
L0066  ldr      w21, [x0, #0x10]
L0067  mov      x1, xzr
L0068  mov      x20, x0
L0069  bl       BufferItem::get_StackMaxNum
L0070  cmp      w21, w0
L0071  b.le     L0079
L0072  mov      x0, x20
L0073  mov      x1, xzr
L0074  bl       BufferItem::get_StackMaxNum
L0075  mov      w1, w0
L0076  mov      x0, x20
L0077  mov      x2, xzr
L0078  bl       BufferItem::set_BuffStackNum
L0079  ldr      w0, [x19, #0x40]
L0080  cbz      w0, L0090
L0081  ldr      x8, [x19, #0x20]
L0082  cbz      x8, L0093
L0083  ldr      x0, [x8, #0xa0]
L0084  cbz      x0, L0093
L0085  ldp      w1, w2, [x19, #0x38]
L0086  ldp      x19, x30, [sp, #0x10]
L0087  mov      x3, xzr
L0088  ldp      x21, x20, [sp], #0x20
L0089  b        BuffManger::ChangeBuffStackParamValue
L0090  ldp      x19, x30, [sp, #0x10]
L0091  ldp      x21, x20, [sp], #0x20
L0092  ret
L0093  bl       ext_00011
L0094  bl       ext_00012

; 98644  BuffFuncAddBuffStackBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
