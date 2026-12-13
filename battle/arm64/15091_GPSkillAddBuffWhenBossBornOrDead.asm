; 101658  GPSkillAddBuffWhenBossBornOrDead::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9c4]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9c4]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0053
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0053
L0015  ldr      w9, [x8, #0x18]
L0016  cbz      w9, L0054
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0x698]
L0019  ldr      x20, [x8, #0x20]
L0020  ldr      x0, [x9]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      x0, x20
L0025  mov      x1, xzr
L0026  bl       FP::op_Explicit
L0027  ldr      x8, [x19, #0x18]
L0028  strb     w0, [x19, #0x20]
L0029  cbz      x8, L0053
L0030  ldr      x8, [x8, #0x18]
L0031  cbz      x8, L0053
L0032  ldr      w9, [x8, #0x18]
L0033  cmp      w9, #1
L0034  b.ls     L0054
L0035  ldr      x0, [x8, #0x28]
L0036  mov      x1, xzr
L0037  bl       FP::op_Explicit
L0038  ldr      x8, [x19, #0x18]
L0039  strb     w0, [x19, #0x21]
L0040  cbz      x8, L0053
L0041  ldr      x8, [x8, #0x18]
L0042  cbz      x8, L0053
L0043  ldr      w9, [x8, #0x18]
L0044  cmp      w9, #2
L0045  b.ls     L0054
L0046  ldr      x0, [x8, #0x30]
L0047  mov      x1, xzr
L0048  bl       FP::op_Explicit
L0049  str      w0, [x19, #0x24]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldr      x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011
L0054  bl       ext_00012

; 101659  GPSkillAddBuffWhenBossBornOrDead::OnStart()
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00023
L0006  adrp     x19, ext_00194
L0007  ldrb     w8, [x22, #0x9c5]
L0008  ldr      x21, [x21, #0x580]
L0009  ldr      x19, [x19, #0x1a0]
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x558]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x500]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00194
L0019  ldr      x0, [x0, #0x1a0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x580]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x22, #0x9c5]
L0026  ldr      x0, [x21]
L0027  str      wzr, [sp, #0x1c]
L0028  stur     wzr, [sp, #0x1f]
L0029  strh     wzr, [sp, #0x18]
L0030  strb     wzr, [sp, #0x1a]
L0031  bl       ext_00004
L0032  ldr      x2, [x19]
L0033  mov      w1, #1
L0034  mov      x19, x0
L0035  bl       ext_00195
L0036  cbz      x19, L0201
L0037  adrp     x9, ext_00023
L0038  ldr      x9, [x9, #0x558]
L0039  ldr      w10, [x19, #0x1c]
L0040  ldr      w1, [x20, #0x24]
L0041  ldr      x8, [x19, #0x10]
L0042  ldr      x9, [x9]
L0043  add      w10, w10, #1
L0044  str      w10, [x19, #0x1c]
L0045  cbz      x8, L0201
L0046  ldrsw    x10, [x19, #0x18]
L0047  ldr      w11, [x8, #0x18]
L0048  cmp      w10, w11
L0049  b.hs     L0055
L0050  add      w9, w10, #1
L0051  add      x8, x8, x10, lsl #2
L0052  str      w9, [x19, #0x18]
L0053  str      w1, [x8, #0x20]
L0054  b        L0060
L0055  ldr      x8, [x9, #0x20]
L0056  mov      x0, x19
L0057  ldr      x8, [x8, #0xc0]
L0058  ldr      x2, [x8, #0x70]
L0059  bl       ext_00088
L0060  ldrb     w10, [x20, #0x20]
L0061  adrp     x9, ext_00202
L0062  ldrb     w8, [x20, #0x21]
L0063  ldr      x9, [x9, #0x500]
L0064  cmp      w10, #2
L0065  b.eq     L0109
L0066  cmp      w10, #1
L0067  b.ne     L0196
L0068  ldr      x10, [x20, #0x10]
L0069  cbz      x10, L0201
L0070  ldr      x10, [x10, #0x58]
L0071  cbz      x10, L0201
L0072  ldr      x0, [x10, #0x78]
L0073  ldr      w10, [sp, #0x1c]
L0074  ldur     w11, [sp, #0x1f]
L0075  ldrh     w12, [sp, #0x18]
L0076  ldrb     w13, [sp, #0x1a]
L0077  str      w10, [sp, #0x10]
L0078  stur     w11, [sp, #0x13]
L0079  strh     w12, [sp, #0xc]
L0080  strb     w13, [sp, #0xe]
L0081  cbz      x0, L0201
L0082  ldr      w10, [sp, #0x10]
L0083  ldur     w11, [sp, #0x13]
L0084  ldrh     w12, [sp, #0xc]
L0085  ldrb     w13, [sp, #0xe]
L0086  str      w10, [sp, #0x48]
L0087  stur     w11, [sp, #0x4b]
L0088  strh     w12, [sp, #0x24]
L0089  strb     w13, [sp, #0x26]
L0090  ldr      w12, [x0, #0x1c]
L0091  ldr      x10, [x0, #0x10]
L0092  ldr      x11, [x9]
L0093  add      w9, w12, #1
L0094  str      w9, [x0, #0x1c]
L0095  cbz      x10, L0201
L0096  ldrsw    x9, [x0, #0x18]
L0097  ldr      w12, [x10, #0x18]
L0098  cmp      w9, w12
L0099  b.hs     L0160
L0100  add      w11, w9, #1
L0101  str      w11, [x0, #0x18]
L0102  mov      w11, #0x18
L0103  mov      w12, #1
L0104  madd     x9, x9, x11, x10
L0105  str      x19, [x9, #0x20]
L0106  str      w12, [x9, #0x28]
L0107  strb     w12, [x9, #0x2c]
L0108  b        L0150
L0109  ldr      x10, [x20, #0x10]
L0110  cbz      x10, L0201
L0111  ldr      x10, [x10, #0x58]
L0112  cbz      x10, L0201
L0113  ldr      x0, [x10, #0x80]
L0114  ldr      w10, [sp, #0x1c]
L0115  ldur     w11, [sp, #0x1f]
L0116  ldrh     w12, [sp, #0x18]
L0117  ldrb     w13, [sp, #0x1a]
L0118  str      w10, [sp, #0x10]
L0119  stur     w11, [sp, #0x13]
L0120  strh     w12, [sp, #0xc]
L0121  strb     w13, [sp, #0xe]
L0122  cbz      x0, L0201
L0123  ldr      w10, [sp, #0x10]
L0124  ldur     w11, [sp, #0x13]
L0125  ldrh     w12, [sp, #0xc]
L0126  ldrb     w13, [sp, #0xe]
L0127  str      w10, [sp, #0x48]
L0128  stur     w11, [sp, #0x4b]
L0129  strh     w12, [sp, #0x24]
L0130  strb     w13, [sp, #0x26]
L0131  ldr      w12, [x0, #0x1c]
L0132  ldr      x10, [x0, #0x10]
L0133  ldr      x11, [x9]
L0134  add      w9, w12, #1
L0135  str      w9, [x0, #0x1c]
L0136  cbz      x10, L0201
L0137  ldrsw    x9, [x0, #0x18]
L0138  ldr      w12, [x10, #0x18]
L0139  cmp      w9, w12
L0140  b.hs     L0177
L0141  add      w11, w9, #1
L0142  str      w11, [x0, #0x18]
L0143  mov      w11, #0x18
L0144  mov      w12, #1
L0145  madd     x9, x9, x11, x10
L0146  mov      w10, #2
L0147  str      x19, [x9, #0x20]
L0148  str      w12, [x9, #0x28]
L0149  strb     w10, [x9, #0x2c]
L0150  ldur     w10, [sp, #0x4b]
L0151  ldr      w11, [sp, #0x48]
L0152  strb     w8, [x9, #0x34]
L0153  str      w10, [x9, #0x30]
L0154  stur     w11, [x9, #0x2d]
L0155  ldrb     w8, [sp, #0x26]
L0156  ldrh     w10, [sp, #0x24]
L0157  strb     w8, [x9, #0x37]
L0158  sturh    w10, [x9, #0x35]
L0159  b        L0196
L0160  ldr      x9, [x11, #0x20]
L0161  ldr      w11, [sp, #0x48]
L0162  mov      w10, #1
L0163  ldr      x9, [x9, #0xc0]
L0164  ldr      x2, [x9, #0x70]
L0165  ldur     w9, [sp, #0x4b]
L0166  str      w10, [sp, #0x30]
L0167  strb     w10, [sp, #0x34]
L0168  ldrh     w10, [sp, #0x24]
L0169  stur     w11, [sp, #0x35]
L0170  ldrb     w11, [sp, #0x26]
L0171  str      x19, [sp, #0x28]
L0172  str      w9, [sp, #0x38]
L0173  strb     w8, [sp, #0x3c]
L0174  sturh    w10, [sp, #0x3d]
L0175  strb     w11, [sp, #0x3f]
L0176  b        L0194
L0177  ldr      x9, [x11, #0x20]
L0178  mov      w10, #1
L0179  mov      w11, #2
L0180  ldr      x9, [x9, #0xc0]
L0181  ldr      x2, [x9, #0x70]
L0182  ldr      w9, [sp, #0x48]
L0183  str      w10, [sp, #0x30]
L0184  ldur     w10, [sp, #0x4b]
L0185  strb     w11, [sp, #0x34]
L0186  ldrh     w11, [sp, #0x24]
L0187  stur     w9, [sp, #0x35]
L0188  ldrb     w9, [sp, #0x26]
L0189  str      x19, [sp, #0x28]
L0190  str      w10, [sp, #0x38]
L0191  strb     w8, [sp, #0x3c]
L0192  sturh    w11, [sp, #0x3d]
L0193  strb     w9, [sp, #0x3f]
L0194  add      x1, sp, #0x28
L0195  bl       ext_00474
L0196  ldp      x19, x30, [sp, #0x60]
L0197  ldp      x21, x20, [sp, #0x50]
L0198  ldr      x22, [sp, #0x40]
L0199  add      sp, sp, #0x70
L0200  ret
L0201  bl       ext_00011

; 101660  GPSkillAddBuffWhenBossBornOrDead::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
