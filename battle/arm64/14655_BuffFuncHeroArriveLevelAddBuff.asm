; 98805  BuffFuncHeroArriveLevelAddBuff::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd0b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf38]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x9c8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xd0b]
L0023  ldr      x8, [x19, #0x20]
L0024  cbz      x8, L0033
L0025  adrp     x9, ext_00001
L0026  ldr      x9, [x9, #0x9c8]
L0027  ldr      x10, [x8]
L0028  ldr      x9, [x9]
L0029  ldrb     w12, [x10, #0x130]
L0030  ldrb     w11, [x9, #0x130]
L0031  cmp      w12, w11
L0032  b.hs     L0035
L0033  mov      x0, xzr
L0034  b        L0040
L0035  ldr      x10, [x10, #0xc8]
L0036  add      x10, x10, x11, lsl #3
L0037  ldur     x10, [x10, #-8]
L0038  cmp      x10, x9
L0039  csel     x0, x8, xzr, eq
L0040  mov      x1, xzr
L0041  mov      x2, xzr
L0042  str      x0, [x19, #0x40]
L0043  bl       ActorEntity::op_Equality
L0044  tbz      w0, #0, L0048
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  ldr      x8, [x19, #0x18]
L0049  cbz      x8, L0108
L0050  ldr      x20, [x8, #0x18]
L0051  cbz      x20, L0108
L0052  adrp     x8, ext_00001
L0053  ldr      x8, [x8, #0x698]
L0054  ldr      x0, [x8]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  ldr      w8, [x20, #0x18]
L0059  cbz      w8, L0109
L0060  add      x0, x20, #0x20
L0061  mov      x1, xzr
L0062  bl       FP::AsInt
L0063  ldr      x8, [x19, #0x18]
L0064  str      w0, [x19, #0x38]
L0065  cbz      x8, L0108
L0066  ldr      x8, [x8, #0x18]
L0067  cbz      x8, L0108
L0068  ldr      w9, [x8, #0x18]
L0069  cmp      w9, #1
L0070  b.ls     L0109
L0071  add      x0, x8, #0x28
L0072  mov      x1, xzr
L0073  bl       FP::AsInt
L0074  ldr      x8, [x19, #0x40]
L0075  str      w0, [x19, #0x3c]
L0076  cbz      x8, L0108
L0077  ldr      w8, [x8, #0x29c]
L0078  ldr      w9, [x19, #0x38]
L0079  cmp      w8, w9
L0080  b.lt     L0083
L0081  mov      x0, x19
L0082  bl       BuffFuncHeroArriveLevelAddBuff::AddBuff
L0083  ldr      x8, [x19, #0x20]
L0084  cbz      x8, L0108
L0085  adrp     x9, ext_00023
L0086  ldr      x9, [x9, #0x508]
L0087  adrp     x21, ext_00184
L0088  ldr      x20, [x8, #0x200]
L0089  ldr      x0, [x9]
L0090  ldr      x21, [x21, #0xf38]
L0091  bl       ext_00004
L0092  ldr      x2, [x21]
L0093  mov      x1, x19
L0094  mov      x3, xzr
L0095  mov      x21, x0
L0096  bl       ext_00199
L0097  cbz      x20, L0108
L0098  adrp     x8, ext_00184
L0099  ldr      x8, [x8, #0xa28]
L0100  ldr      x3, [x19, #0x20]
L0101  ldp      x19, x30, [sp, #0x10]
L0102  mov      w1, #9
L0103  ldr      x4, [x8]
L0104  mov      x0, x20
L0105  mov      x2, x21
L0106  ldp      x21, x20, [sp], #0x20
L0107  b        ext_00200
L0108  bl       ext_00011
L0109  bl       ext_00012

; 98806  BuffFuncHeroArriveLevelAddBuff::AddBuff()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x2, [x0, #0x20]
L0002  cbz      x2, L0014
L0003  ldr      x8, [x2, #0xa0]
L0004  cbz      x8, L0014
L0005  ldr      w1, [x0, #0x3c]
L0006  mov      x0, x8
L0007  mov      w3, wzr
L0008  mov      w4, wzr
L0009  mov      w5, wzr
L0010  mov      w6, wzr
L0011  mov      x7, xzr
L0012  ldr      x30, [sp], #0x10
L0013  b        BuffManger::AddBuff
L0014  bl       ext_00011

; 98807  BuffFuncHeroArriveLevelAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd0c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x508]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa38]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf38]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd0c]
L0017  ldr      x0, [x19, #0x40]
L0018  mov      x1, xzr
L0019  mov      x2, xzr
L0020  bl       ActorEntity::op_Equality
L0021  tbnz     w0, #0, L0045
L0022  ldr      x8, [x19, #0x20]
L0023  cbz      x8, L0048
L0024  adrp     x9, ext_00023
L0025  ldr      x9, [x9, #0x508]
L0026  adrp     x21, ext_00184
L0027  ldr      x20, [x8, #0x200]
L0028  ldr      x0, [x9]
L0029  ldr      x21, [x21, #0xf38]
L0030  bl       ext_00004
L0031  ldr      x2, [x21]
L0032  mov      x1, x19
L0033  mov      x3, xzr
L0034  mov      x21, x0
L0035  bl       ext_00199
L0036  cbz      x20, L0048
L0037  adrp     x8, ext_00184
L0038  ldr      x8, [x8, #0xa38]
L0039  mov      w1, #9
L0040  mov      x0, x20
L0041  mov      x2, x21
L0042  ldr      x3, [x8]
L0043  bl       ext_00201
L0044  str      xzr, [x19, #0x40]
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  ret
L0048  bl       ext_00011

; 98808  BuffFuncHeroArriveLevelAddBuff::OnHeroCompositeGradeChange(heroLevel)
L0000  ldr      w8, [x0, #0x38]
L0001  cmp      w8, w1
L0002  b.ne     L0004
L0003  b        BuffFuncHeroArriveLevelAddBuff::AddBuff
L0004  ret

; 98809  BuffFuncHeroArriveLevelAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
