; 98831  BuffFuncImmediatelyAddBullets::OnCreate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd1c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9c8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xf08]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd1c]
L0017  ldr      x0, [x19, #0x20]
L0018  cbz      x0, L0132
L0019  ldr      x8, [x0]
L0020  adrp     x21, ext_00001
L0021  ldp      x9, x1, [x8, #0x1e8]
L0022  ldr      x21, [x21, #0x698]
L0023  blr      x9
L0024  ldr      x8, [x19, #0x20]
L0025  cmp      w0, #1
L0026  b.ne     L0038
L0027  cbz      x8, L0036
L0028  adrp     x9, ext_00001
L0029  ldr      x9, [x9, #0x9c8]
L0030  ldr      x10, [x8]
L0031  ldr      x9, [x9]
L0032  ldrb     w12, [x10, #0x130]
L0033  ldrb     w11, [x9, #0x130]
L0034  cmp      w12, w11
L0035  b.hs     L0057
L0036  mov      x20, xzr
L0037  b        L0062
L0038  cbz      x8, L0132
L0039  ldr      x9, [x8]
L0040  mov      x0, x8
L0041  ldp      x10, x1, [x9, #0x1e8]
L0042  blr      x10
L0043  cmp      w0, #5
L0044  b.ne     L0107
L0045  ldr      x8, [x19, #0x20]
L0046  cbz      x8, L0055
L0047  adrp     x9, ext_00001
L0048  ldr      x9, [x9, #0xf08]
L0049  ldr      x10, [x8]
L0050  ldr      x9, [x9]
L0051  ldrb     w12, [x10, #0x130]
L0052  ldrb     w11, [x9, #0x130]
L0053  cmp      w12, w11
L0054  b.hs     L0090
L0055  mov      x20, xzr
L0056  b        L0095
L0057  ldr      x10, [x10, #0xc8]
L0058  add      x10, x10, x11, lsl #3
L0059  ldur     x10, [x10, #-8]
L0060  cmp      x10, x9
L0061  csel     x20, x8, xzr, eq
L0062  mov      x0, x20
L0063  mov      x1, xzr
L0064  mov      x2, xzr
L0065  bl       ActorEntity::op_Equality
L0066  tbnz     w0, #0, L0107
L0067  cbz      x20, L0132
L0068  ldr      x8, [x20, #0x248]
L0069  cbz      x8, L0132
L0070  ldr      x8, [x8, #0x20]
L0071  cbz      x8, L0132
L0072  ldrb     w8, [x8, #0x90]
L0073  cbnz     w8, L0107
L0074  ldr      x8, [x19, #0x18]
L0075  cbz      x8, L0132
L0076  ldr      x19, [x8, #0x18]
L0077  cbz      x19, L0132
L0078  ldr      x0, [x21]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  ldr      w8, [x19, #0x18]
L0083  cbz      w8, L0133
L0084  add      x0, x19, #0x20
L0085  mov      x1, xzr
L0086  bl       FP::AsInt
L0087  ldr      x8, [x20, #0x248]
L0088  cbnz     x8, L0125
L0089  b        L0132
L0090  ldr      x10, [x10, #0xc8]
L0091  add      x10, x10, x11, lsl #3
L0092  ldur     x10, [x10, #-8]
L0093  cmp      x10, x9
L0094  csel     x20, x8, xzr, eq
L0095  mov      x0, x20
L0096  mov      x1, xzr
L0097  mov      x2, xzr
L0098  bl       ActorEntity::op_Equality
L0099  tbnz     w0, #0, L0107
L0100  cbz      x20, L0132
L0101  ldr      x8, [x20, #0x250]
L0102  cbz      x8, L0132
L0103  ldr      x8, [x8, #0x20]
L0104  cbz      x8, L0132
L0105  ldrb     w8, [x8, #0x90]
L0106  cbz      w8, L0110
L0107  ldp      x19, x30, [sp, #0x10]
L0108  ldp      x21, x20, [sp], #0x20
L0109  ret
L0110  ldr      x8, [x19, #0x18]
L0111  cbz      x8, L0132
L0112  ldr      x19, [x8, #0x18]
L0113  cbz      x19, L0132
L0114  ldr      x0, [x21]
L0115  ldr      w8, [x0, #0xe0]
L0116  cbnz     w8, L0118
L0117  bl       ext_00016
L0118  ldr      w8, [x19, #0x18]
L0119  cbz      w8, L0133
L0120  add      x0, x19, #0x20
L0121  mov      x1, xzr
L0122  bl       FP::AsInt
L0123  ldr      x8, [x20, #0x250]
L0124  cbz      x8, L0132
L0125  mov      w1, w0
L0126  ldr      x0, [x8, #0x20]
L0127  cbz      x0, L0132
L0128  ldp      x19, x30, [sp, #0x10]
L0129  mov      x2, xzr
L0130  ldp      x21, x20, [sp], #0x20
L0131  b        HeroSkill::ActiveAddMagazines
L0132  bl       ext_00011
L0133  bl       ext_00012

; 98832  BuffFuncImmediatelyAddBullets::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
