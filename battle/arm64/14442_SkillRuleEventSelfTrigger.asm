; 97653  SkillRuleEventSelfTrigger::Clone(src)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x652]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x898]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x8a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x652]
L0015  cbz      x19, L0098
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x898]
L0018  ldr      x9, [x19]
L0019  ldr      x8, [x8]
L0020  ldrb     w11, [x9, #0x130]
L0021  ldrb     w10, [x8, #0x130]
L0022  cmp      w11, w10
L0023  b.lo     L0098
L0024  ldr      x9, [x9, #0xc8]
L0025  add      x9, x9, x10, lsl #3
L0026  ldur     x9, [x9, #-8]
L0027  cmp      x9, x8
L0028  b.ne     L0098
L0029  ldr      w8, [x19, #0x10]
L0030  str      w8, [x20, #0x10]
L0031  ldr      x8, [x19, #0x48]
L0032  str      x8, [x20, #0x48]
L0033  ldr      x8, [x19, #0x70]
L0034  str      x8, [x20, #0x70]
L0035  ldr      w8, [x19, #0x78]
L0036  str      w8, [x20, #0x78]
L0037  ldur     x8, [x19, #0x14]
L0038  stur     x8, [x20, #0x14]
L0039  ldrb     w8, [x19, #0x2d]
L0040  strb     w8, [x20, #0x2d]
L0041  ldrb     w8, [x19, #0x1c]
L0042  strb     w8, [x20, #0x1c]
L0043  ldrb     w8, [x19, #0x1e]
L0044  strb     w8, [x20, #0x1e]
L0045  ldrb     w8, [x19, #0x1d]
L0046  strb     w8, [x20, #0x1d]
L0047  ldr      x8, [x19, #0x20]
L0048  str      x8, [x20, #0x20]
L0049  ldr      w8, [x19, #0x28]
L0050  str      w8, [x20, #0x28]
L0051  ldrb     w8, [x19, #0x2c]
L0052  strb     w8, [x20, #0x2c]
L0053  ldr      x8, [x19, #0x30]
L0054  str      x8, [x20, #0x30]
L0055  ldr      x8, [x19, #0x38]
L0056  str      x8, [x20, #0x38]
L0057  ldr      x8, [x19, #0x50]
L0058  str      x8, [x20, #0x50]
L0059  ldrb     w8, [x19, #0x40]
L0060  strb     w8, [x20, #0x40]
L0061  ldr      w8, [x19, #0x68]
L0062  str      w8, [x20, #0x68]
L0063  ldr      w8, [x19, #0x7c]
L0064  str      w8, [x20, #0x7c]
L0065  ldrb     w8, [x19, #0x80]
L0066  strb     w8, [x20, #0x80]
L0067  ldr      x8, [x19, #0x88]
L0068  cbz      x8, L0098
L0069  adrp     x9, ext_00001
L0070  ldr      x9, [x9, #0x8a0]
L0071  ldr      w1, [x8, #0x18]
L0072  ldr      x0, [x9]
L0073  bl       ext_00007
L0074  str      x0, [x20, #0x88]
L0075  ldr      x8, [x19, #0x88]
L0076  cbz      x8, L0098
L0077  mov      w21, #4
L0078  ldr      w9, [x8, #0x18]
L0079  sub      x10, x21, #4
L0080  cmp      w10, w9
L0081  b.ge     L0099
L0082  ldr      x11, [x20, #0x88]
L0083  cbz      x11, L0098
L0084  ldr      w12, [x11, #0x18]
L0085  cmp      w10, w12
L0086  b.hs     L0102
L0087  cmp      w10, w9
L0088  b.hs     L0102
L0089  ldr      x0, [x11, x21, lsl #3]
L0090  cbz      x0, L0098
L0091  ldr      x9, [x0]
L0092  ldr      x1, [x8, x21, lsl #3]
L0093  ldp      x8, x2, [x9, #0x178]
L0094  blr      x8
L0095  ldr      x8, [x19, #0x88]
L0096  add      x21, x21, #1
L0097  cbnz     x8, L0078
L0098  bl       ext_00011
L0099  ldp      x19, x30, [sp, #0x10]
L0100  ldp      x21, x20, [sp], #0x20
L0101  ret
L0102  bl       ext_00012

; 97654  SkillRuleEventSelfTrigger::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x653]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x653]
L0013  mov      w8, #-1
L0014  mov      w9, #1
L0015  str      w8, [x19, #0x18]
L0016  strb     w9, [x19, #0x1c]
L0017  str      w9, [x19, #0x28]
L0018  ldr      x0, [x20]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0023
L0021  bl       ext_00016
L0022  ldr      x0, [x20]
L0023  ldr      x8, [x0, #0xb8]
L0024  mov      w0, #-1
L0025  mov      x1, xzr
L0026  ldr      x8, [x8, #0x30]
L0027  str      x8, [x19, #0x30]
L0028  bl       FP::op_Implicit
L0029  str      x0, [x19, #0x38]
L0030  ldr      x8, [x20]
L0031  mov      x0, x19
L0032  mov      x1, xzr
L0033  ldr      x9, [x8, #0xb8]
L0034  ldr      x9, [x9, #0x18]
L0035  str      x9, [x19, #0x48]
L0036  ldr      x9, [x8, #0xb8]
L0037  ldr      x9, [x9, #0x30]
L0038  str      x9, [x19, #0x50]
L0039  ldr      x9, [x8, #0xb8]
L0040  ldr      x9, [x9, #0x50]
L0041  str      x9, [x19, #0x60]
L0042  ldr      x8, [x8, #0xb8]
L0043  ldr      x8, [x8, #0x18]
L0044  str      x8, [x19, #0x70]
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldp      x21, x20, [sp], #0x20
L0047  b        ext_00015
