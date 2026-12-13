; 98793  BuffFuncGetBuffRemoveOtherBuffStack::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd02]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd02]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0068
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0068
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0069
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  cbz      x8, L0068
L0028  ldr      x8, [x8, #0x18]
L0029  cbz      x8, L0068
L0030  ldr      w9, [x8, #0x18]
L0031  cmp      w9, #1
L0032  b.ls     L0069
L0033  mov      w20, w0
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x20]
L0038  cbz      x8, L0068
L0039  mov      w2, w0
L0040  ldr      x0, [x8, #0xa0]
L0041  cbz      x0, L0068
L0042  mov      w1, w20
L0043  mov      x3, xzr
L0044  bl       BuffManger::RmvBuffStack
L0045  ldr      x8, [x19, #0x18]
L0046  cbz      x8, L0068
L0047  ldr      x8, [x8, #0x18]
L0048  cbz      x8, L0068
L0049  ldr      w9, [x8, #0x18]
L0050  cmp      w9, #2
L0051  b.ls     L0069
L0052  add      x0, x8, #0x30
L0053  mov      x1, xzr
L0054  bl       FP::AsInt
L0055  ldr      x2, [x19, #0x20]
L0056  cbz      x2, L0068
L0057  mov      w1, w0
L0058  ldr      x0, [x2, #0xa0]
L0059  cbz      x0, L0068
L0060  ldp      x19, x30, [sp, #0x10]
L0061  mov      w3, wzr
L0062  mov      w4, wzr
L0063  mov      w5, wzr
L0064  mov      w6, wzr
L0065  mov      x7, xzr
L0066  ldr      x20, [sp], #0x20
L0067  b        BuffManger::AddBuff
L0068  bl       ext_00011
L0069  bl       ext_00012

; 98794  BuffFuncGetBuffRemoveOtherBuffStack::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
