; 98820  BuffFuncHeroUpLevelAddBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd13]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0020
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf50]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x20, #0xd13]
L0020  ldr      x8, [x19, #0x18]
L0021  cbz      x8, L0061
L0022  ldr      x20, [x8, #0x18]
L0023  cbz      x20, L0061
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0x698]
L0026  ldr      x0, [x8]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  ldr      w8, [x20, #0x18]
L0031  cbz      w8, L0062
L0032  add      x0, x20, #0x20
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  ldr      x8, [x19, #0x20]
L0036  str      w0, [x19, #0x38]
L0037  cbz      x8, L0061
L0038  adrp     x9, ext_00023
L0039  ldr      x9, [x9, #0x508]
L0040  adrp     x21, ext_00184
L0041  ldr      x20, [x8, #0x200]
L0042  ldr      x0, [x9]
L0043  ldr      x21, [x21, #0xf50]
L0044  bl       ext_00004
L0045  ldr      x2, [x21]
L0046  mov      x1, x19
L0047  mov      x3, xzr
L0048  mov      x21, x0
L0049  bl       ext_00199
L0050  cbz      x20, L0061
L0051  adrp     x8, ext_00184
L0052  ldr      x8, [x8, #0xa28]
L0053  ldr      x3, [x19, #0x20]
L0054  ldp      x19, x30, [sp, #0x10]
L0055  mov      w1, #9
L0056  ldr      x4, [x8]
L0057  mov      x0, x20
L0058  mov      x2, x21
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        ext_00200
L0061  bl       ext_00011
L0062  bl       ext_00012

; 98821  BuffFuncHeroUpLevelAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd14]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf50]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd14]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00023
L0020  ldr      x9, [x9, #0x508]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xf50]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00199
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa38]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #9
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00201
L0041  bl       ext_00011

; 98822  BuffFuncHeroUpLevelAddBuff::OnHeroCompositeGradeChange(heroLevel)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x2, [x0, #0x20]
L0002  cbz      x2, L0014
L0003  ldr      x8, [x2, #0xa0]
L0004  cbz      x8, L0014
L0005  ldr      w1, [x0, #0x38]
L0006  mov      x0, x8
L0007  mov      w3, wzr
L0008  mov      w4, wzr
L0009  mov      w5, wzr
L0010  mov      w6, wzr
L0011  mov      x7, xzr
L0012  ldr      x30, [sp], #0x10
L0013  b        BuffManger::AddBuff
L0014  bl       ext_00011

; 98823  BuffFuncHeroUpLevelAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
