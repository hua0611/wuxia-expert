; 98715  BuffFuncBuffStateAddBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcc7]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xc10]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc20]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xcc7]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0087
L0022  ldr      x20, [x8, #0x18]
L0023  cbz      x20, L0087
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0x698]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      w8, [x20, #0x18]
L0031  cbz      w8, L0088
L0032  add      x0, x20, #0x20
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  ldr      x8, [x19, #0x18]
L0036  str      w0, [x19, #0x38]
L0037  cbz      x8, L0087
L0038  ldr      x8, [x8, #0x18]
L0039  cbz      x8, L0087
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      w9, #1
L0042  b.ls     L0088
L0043  add      x0, x8, #0x28
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  ldr      x8, [x19, #0x20]
L0047  str      w0, [x19, #0x3c]
L0048  cbz      x8, L0087
L0049  adrp     x9, ext_00184
L0050  ldr      x9, [x9, #0xc10]
L0051  adrp     x21, ext_00184
L0052  ldr      x20, [x8, #0x200]
L0053  ldr      x0, [x9]
L0054  ldr      x21, [x21, #0xc20]
L0055  bl       ext_00004
L0056  ldr      x2, [x21]
L0057  mov      x1, x19
L0058  mov      x3, xzr
L0059  mov      x21, x0
L0060  bl       ext_00221
L0061  cbz      x20, L0087
L0062  adrp     x8, ext_00184
L0063  ldr      x8, [x8, #0xc18]
L0064  mov      w1, #2
L0065  mov      x0, x20
L0066  mov      x2, x21
L0067  ldr      x4, [x8]
L0068  mov      x3, x19
L0069  bl       ext_00222
L0070  ldr      x8, [x19, #0x20]
L0071  cbz      x8, L0087
L0072  ldr      x0, [x8, #0xa0]
L0073  cbz      x0, L0087
L0074  ldr      w1, [x19, #0x38]
L0075  mov      x2, xzr
L0076  bl       BuffManger::IsBuffStateSet
L0077  tbz      w0, #0, L0084
L0078  ldr      w1, [x19, #0x38]
L0079  mov      x0, x19
L0080  ldp      x19, x30, [sp, #0x10]
L0081  mov      w2, #1
L0082  ldp      x21, x20, [sp], #0x20
L0083  b        BuffFuncBuffStateAddBuff::OnBuffStateChange
L0084  ldp      x19, x30, [sp, #0x10]
L0085  ldp      x21, x20, [sp], #0x20
L0086  ret
L0087  bl       ext_00011
L0088  bl       ext_00012

; 98716  BuffFuncBuffStateAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xcc8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xc10]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xc28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xc20]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xcc8]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xc10]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xc20]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00221
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xc28]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #2
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00223
L0041  bl       ext_00011

; 98717  BuffFuncBuffStateAddBuff::OnBuffStateChange(stateID, status)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      w9, [x0, #0x38]
L0002  cmp      w9, w1, uxtb
L0003  b.ne     L0019
L0004  mov      w9, w2
L0005  ldr      x2, [x0, #0x20]
L0006  mov      x8, x0
L0007  cbz      x2, L0025
L0008  ldr      x0, [x2, #0xa0]
L0009  ldr      w1, [x8, #0x3c]
L0010  tbz      w9, #0, L0021
L0011  cbz      x0, L0025
L0012  mov      w3, wzr
L0013  mov      w4, wzr
L0014  mov      w5, wzr
L0015  mov      w6, wzr
L0016  mov      x7, xzr
L0017  ldr      x30, [sp], #0x10
L0018  b        BuffManger::AddBuff
L0019  ldr      x30, [sp], #0x10
L0020  ret
L0021  cbz      x0, L0025
L0022  mov      x2, xzr
L0023  ldr      x30, [sp], #0x10
L0024  b        BuffManger::RmvBuff
L0025  bl       ext_00011

; 98718  BuffFuncBuffStateAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
