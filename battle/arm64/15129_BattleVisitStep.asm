; 101856  BattleVisitStep::BindSource(source)
L0000  str      x1, [x0, #0x30]
L0001  ret

; 101857  BattleVisitStep::OnInit()
L0000  ret

; 101858  BattleVisitStep::UpdateStep()
L0000  stp      d9, d8, [sp, #-0x40]!
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa42]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9d0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xa42]
L0016  adrp     x20, ext_00000
L0017  ldrb     w8, [x20, #0x6ec]
L0018  str      xzr, [sp, #0x18]
L0019  cbnz     w8, L0025
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa00]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x6ec]
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0xa00]
L0027  ldr      x8, [x8]
L0028  ldr      x8, [x8, #0xb8]
L0029  ldr      x20, [x8]
L0030  cbz      x20, L0126
L0031  adrp     x10, ext_00001
L0032  ldr      x8, [x20]
L0033  ldr      x10, [x10, #0x9d0]
L0034  ldrh     w9, [x8, #0x12e]
L0035  ldr      x1, [x10]
L0036  cbz      x9, L0045
L0037  ldr      x10, [x8, #0xb0]
L0038  add      x10, x10, #8
L0039  ldur     x11, [x10, #-8]
L0040  cmp      x11, x1
L0041  b.eq     L0049
L0042  subs     x9, x9, #1
L0043  add      x10, x10, #0x10
L0044  b.ne     L0039
L0045  mov      w2, #2
L0046  mov      x0, x20
L0047  bl       ext_00042
L0048  b        L0053
L0049  ldr      w9, [x10]
L0050  add      w9, w9, #2
L0051  add      x8, x8, w9, sxtw #4
L0052  add      x0, x8, #0x138
L0053  ldp      x8, x1, [x0]
L0054  mov      x0, x20
L0055  blr      x8
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0126
L0058  ldr      x8, [x8, #0x10]
L0059  cbz      x8, L0126
L0060  adrp     x22, ext_00001
L0061  ldr      x22, [x22, #0x698]
L0062  ldr      x8, [x8, #0x10]
L0063  mov      v8.16b, v0.16b
L0064  ldr      x0, [x22]
L0065  str      x8, [sp, #0x18]
L0066  ldr      x20, [x19, #0x20]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0071
L0069  bl       ext_00016
L0070  ldr      x0, [x22]
L0071  ldr      x8, [x0, #0xb8]
L0072  mov      x0, x20
L0073  mov      x2, xzr
L0074  ldr      x1, [x8, #0x30]
L0075  bl       FP::op_Inequality
L0076  tbz      w0, #0, L0092
L0077  ldr      x8, [x19, #0x10]
L0078  cbz      x8, L0126
L0079  ldr      x8, [x8, #0x10]
L0080  cbz      x8, L0126
L0081  ldr      x0, [x22]
L0082  ldr      x20, [x8, #0x10]
L0083  ldr      x21, [x19, #0x20]
L0084  ldr      w8, [x0, #0xe0]
L0085  cbnz     w8, L0087
L0086  bl       ext_00016
L0087  mov      x0, x20
L0088  mov      x1, x21
L0089  mov      x2, xzr
L0090  bl       FP::op_Division
L0091  str      x0, [sp, #0x18]
L0092  ldr      x8, [x19, #0x30]
L0093  cbz      x8, L0126
L0094  mov      w20, #0xb
L0095  ldr      w9, [x19, #0x1c]
L0096  ldr      w8, [x8, #0x18]
L0097  cmp      w9, w8
L0098  b.hs     L0128
L0099  subs     w20, w20, #1
L0100  b.eq     L0127
L0101  ldr      x0, [x22]
L0102  ldr      s9, [x19, #0x18]
L0103  ldr      w8, [x0, #0xe0]
L0104  cbnz     w8, L0106
L0105  bl       ext_00016
L0106  add      x0, sp, #0x18
L0107  mov      x1, xzr
L0108  bl       FP::AsFloat
L0109  fadd     s9, s9, s0
L0110  fcmp     s9, s8
L0111  b.hi     L0128
L0112  ldr      x8, [x19, #0x10]
L0113  cbz      x8, L0126
L0114  ldr      x8, [x8, #0x10]
L0115  cbz      x8, L0126
L0116  ldrb     w8, [x8, #0xa8]
L0117  cbnz     w8, L0128
L0118  ldr      w8, [x19, #0x1c]
L0119  mov      x0, x19
L0120  add      w1, w8, #1
L0121  str      w1, [x19, #0x1c]
L0122  bl       BattleStep::Simulate
L0123  ldr      x8, [x19, #0x30]
L0124  str      s9, [x19, #0x18]
L0125  cbnz     x8, L0095
L0126  bl       ext_00011
L0127  str      s8, [x19, #0x18]
L0128  ldp      x19, x30, [sp, #0x30]
L0129  ldp      x21, x20, [sp, #0x20]
L0130  ldr      x22, [sp, #0x10]
L0131  ldp      d9, d8, [sp], #0x40
L0132  ret

; 101859  BattleVisitStep::.ctor()
L0000  b        BattleStep::.ctor
