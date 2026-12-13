; 101654  GPSkillAddBuffToMonster::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9c0]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x558]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x508]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x9c0]
L0018  ldr      x8, [x19, #0x28]
L0019  cbz      x8, L0160
L0020  ldr      w9, [x8, #0x1c]
L0021  add      w9, w9, #1
L0022  stp      wzr, w9, [x8, #0x18]
L0023  ldr      x8, [x19, #0x18]
L0024  cbz      x8, L0160
L0025  ldr      x8, [x8, #0x18]
L0026  cbz      x8, L0160
L0027  ldr      w9, [x8, #0x18]
L0028  cbz      w9, L0161
L0029  adrp     x21, ext_00001
L0030  ldr      x21, [x21, #0x698]
L0031  ldr      x20, [x8, #0x20]
L0032  ldr      x0, [x21]
L0033  ldr      w9, [x0, #0xe0]
L0034  cbnz     w9, L0036
L0035  bl       ext_00016
L0036  mov      x0, x20
L0037  mov      x1, xzr
L0038  bl       FP::op_Explicit
L0039  ldr      x8, [x19, #0x18]
L0040  strb     w0, [x19, #0x20]
L0041  cbz      x8, L0160
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0160
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0161
L0047  ldr      x0, [x8, #0x28]
L0048  adrp     x22, ext_00023
L0049  ldr      x22, [x22, #0x558]
L0050  mov      x1, xzr
L0051  bl       FP::op_Explicit
L0052  mov      x1, x0
L0053  cmp      w1, #1
L0054  b.lt     L0076
L0055  ldr      x0, [x19, #0x28]
L0056  cbz      x0, L0160
L0057  ldr      w10, [x0, #0x1c]
L0058  ldr      x8, [x0, #0x10]
L0059  ldr      x9, [x22]
L0060  add      w10, w10, #1
L0061  str      w10, [x0, #0x1c]
L0062  cbz      x8, L0160
L0063  ldrsw    x10, [x0, #0x18]
L0064  ldr      w11, [x8, #0x18]
L0065  cmp      w10, w11
L0066  b.hs     L0072
L0067  add      w9, w10, #1
L0068  add      x8, x8, x10, lsl #2
L0069  str      w9, [x0, #0x18]
L0070  str      w1, [x8, #0x20]
L0071  b        L0076
L0072  ldr      x8, [x9, #0x20]
L0073  ldr      x8, [x8, #0xc0]
L0074  ldr      x2, [x8, #0x70]
L0075  bl       ext_00088
L0076  ldr      x8, [x19, #0x18]
L0077  cbz      x8, L0160
L0078  ldr      x8, [x8, #0x18]
L0079  cbz      x8, L0160
L0080  ldr      w9, [x8, #0x18]
L0081  cmp      w9, #2
L0082  b.ls     L0161
L0083  ldr      x0, [x21]
L0084  ldr      x20, [x8, #0x30]
L0085  ldr      w9, [x0, #0xe0]
L0086  cbnz     w9, L0088
L0087  bl       ext_00016
L0088  mov      x0, x20
L0089  mov      x1, xzr
L0090  bl       FP::op_Explicit
L0091  mov      x1, x0
L0092  cmp      w1, #1
L0093  b.lt     L0115
L0094  ldr      x0, [x19, #0x28]
L0095  cbz      x0, L0160
L0096  ldr      w10, [x0, #0x1c]
L0097  ldr      x8, [x0, #0x10]
L0098  ldr      x9, [x22]
L0099  add      w10, w10, #1
L0100  str      w10, [x0, #0x1c]
L0101  cbz      x8, L0160
L0102  ldrsw    x10, [x0, #0x18]
L0103  ldr      w11, [x8, #0x18]
L0104  cmp      w10, w11
L0105  b.hs     L0111
L0106  add      w9, w10, #1
L0107  add      x8, x8, x10, lsl #2
L0108  str      w9, [x0, #0x18]
L0109  str      w1, [x8, #0x20]
L0110  b        L0115
L0111  ldr      x8, [x9, #0x20]
L0112  ldr      x8, [x8, #0xc0]
L0113  ldr      x2, [x8, #0x70]
L0114  bl       ext_00088
L0115  ldr      x8, [x19, #0x18]
L0116  cbz      x8, L0160
L0117  ldr      x8, [x8, #0x18]
L0118  cbz      x8, L0160
L0119  ldr      w9, [x8, #0x18]
L0120  cmp      w9, #3
L0121  b.ls     L0161
L0122  ldr      x0, [x21]
L0123  ldr      x20, [x8, #0x38]
L0124  ldr      w9, [x0, #0xe0]
L0125  cbnz     w9, L0127
L0126  bl       ext_00016
L0127  mov      x0, x20
L0128  mov      x1, xzr
L0129  bl       FP::op_Explicit
L0130  mov      x1, x0
L0131  cmp      w1, #1
L0132  b.lt     L0149
L0133  ldr      x0, [x19, #0x28]
L0134  cbz      x0, L0160
L0135  ldr      w10, [x0, #0x1c]
L0136  ldr      x8, [x0, #0x10]
L0137  ldr      x9, [x22]
L0138  add      w10, w10, #1
L0139  str      w10, [x0, #0x1c]
L0140  cbz      x8, L0160
L0141  ldrsw    x10, [x0, #0x18]
L0142  ldr      w11, [x8, #0x18]
L0143  cmp      w10, w11
L0144  b.hs     L0153
L0145  add      w9, w10, #1
L0146  add      x8, x8, x10, lsl #2
L0147  str      w9, [x0, #0x18]
L0148  str      w1, [x8, #0x20]
L0149  ldp      x19, x30, [sp, #0x20]
L0150  ldp      x21, x20, [sp, #0x10]
L0151  ldr      x22, [sp], #0x30
L0152  ret
L0153  ldr      x8, [x9, #0x20]
L0154  ldp      x19, x30, [sp, #0x20]
L0155  ldp      x21, x20, [sp, #0x10]
L0156  ldr      x8, [x8, #0xc0]
L0157  ldr      x2, [x8, #0x70]
L0158  ldr      x22, [sp], #0x30
L0159  b        ext_00088
L0160  bl       ext_00011
L0161  bl       ext_00012

; 101655  GPSkillAddBuffToMonster::OnStart()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9c1]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x530]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xe20]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x9c1]
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0179
L0023  ldr      x8, [x8, #0x58]
L0024  cbz      x8, L0179
L0025  ldr      x0, [x8, #0xa0]
L0026  cbz      x0, L0179
L0027  adrp     x9, ext_00202
L0028  ldr      x9, [x9, #0x530]
L0029  ldr      w10, [x0, #0x1c]
L0030  ldrb     w1, [x19, #0x20]
L0031  ldr      x2, [x19, #0x28]
L0032  ldr      x8, [x0, #0x10]
L0033  ldr      x9, [x9]
L0034  add      w10, w10, #1
L0035  str      w10, [x0, #0x1c]
L0036  cbz      x8, L0179
L0037  ldrsw    x10, [x0, #0x18]
L0038  ldr      w11, [x8, #0x18]
L0039  cmp      w10, w11
L0040  b.hs     L0046
L0041  add      w9, w10, #1
L0042  add      x8, x8, x10, lsl #4
L0043  str      w9, [x0, #0x18]
L0044  stp      x1, x2, [x8, #0x20]
L0045  b        L0050
L0046  ldr      x8, [x9, #0x20]
L0047  ldr      x8, [x8, #0xc0]
L0048  ldr      x3, [x8, #0x70]
L0049  bl       ext_00476
L0050  ldr      x8, [x19, #0x10]
L0051  cbz      x8, L0179
L0052  ldr      x8, [x8, #0x10]
L0053  cbz      x8, L0179
L0054  ldr      x8, [x8, #0x10]
L0055  cbz      x8, L0179
L0056  ldr      x8, [x8, #0x40]
L0057  cbz      x8, L0179
L0058  adrp     x22, ext_00001
L0059  adrp     x23, ext_00001
L0060  ldrb     w9, [x19, #0x20]
L0061  ldr      x20, [x8, #0x20]
L0062  ldr      x22, [x22, #0xcb8]
L0063  ldr      x23, [x23, #0xe20]
L0064  cbz      w9, L0106
L0065  cmp      w9, #1
L0066  b.eq     L0139
L0067  cmp      w9, #2
L0068  b.ne     L0175
L0069  cbz      x20, L0179
L0070  ldr      w8, [x20, #0x18]
L0071  cmp      w8, #1
L0072  b.lt     L0175
L0073  mov      w21, wzr
L0074  ldr      x2, [x22]
L0075  mov      x0, x20
L0076  mov      w1, w21
L0077  bl       ext_00039
L0078  cbz      x0, L0101
L0079  ldr      x8, [x0]
L0080  ldr      x9, [x23]
L0081  ldrb     w11, [x8, #0x130]
L0082  ldrb     w10, [x9, #0x130]
L0083  cmp      w11, w10
L0084  b.lo     L0101
L0085  ldr      x11, [x8, #0xc8]
L0086  add      x10, x11, x10, lsl #3
L0087  ldur     x10, [x10, #-8]
L0088  cmp      x10, x9
L0089  b.ne     L0101
L0090  ldr      x9, [x8, #0x248]
L0091  ldr      x1, [x8, #0x250]
L0092  blr      x9
L0093  tbz      w0, #0, L0101
L0094  ldr      x2, [x22]
L0095  mov      x0, x20
L0096  mov      w1, w21
L0097  bl       ext_00039
L0098  mov      x1, x0
L0099  mov      x0, x19
L0100  bl       GPSkillAddBuffToMonster::AddBuff
L0101  ldr      w8, [x20, #0x18]
L0102  add      w21, w21, #1
L0103  cmp      w21, w8
L0104  b.lt     L0074
L0105  b        L0175
L0106  cbz      x20, L0179
L0107  ldr      w8, [x20, #0x18]
L0108  cmp      w8, #1
L0109  b.lt     L0175
L0110  mov      w21, wzr
L0111  ldr      x2, [x22]
L0112  mov      x0, x20
L0113  mov      w1, w21
L0114  bl       ext_00039
L0115  cbz      x0, L0134
L0116  ldr      x9, [x0]
L0117  ldr      x8, [x23]
L0118  ldrb     w11, [x9, #0x130]
L0119  ldrb     w10, [x8, #0x130]
L0120  cmp      w11, w10
L0121  b.lo     L0134
L0122  ldr      x9, [x9, #0xc8]
L0123  add      x9, x9, x10, lsl #3
L0124  ldur     x9, [x9, #-8]
L0125  cmp      x9, x8
L0126  b.ne     L0134
L0127  ldr      x2, [x22]
L0128  mov      x0, x20
L0129  mov      w1, w21
L0130  bl       ext_00039
L0131  mov      x1, x0
L0132  mov      x0, x19
L0133  bl       GPSkillAddBuffToMonster::AddBuff
L0134  ldr      w8, [x20, #0x18]
L0135  add      w21, w21, #1
L0136  cmp      w21, w8
L0137  b.lt     L0111
L0138  b        L0175
L0139  cbz      x20, L0179
L0140  ldr      w8, [x20, #0x18]
L0141  cmp      w8, #1
L0142  b.lt     L0175
L0143  mov      w21, wzr
L0144  ldr      x2, [x22]
L0145  mov      x0, x20
L0146  mov      w1, w21
L0147  bl       ext_00039
L0148  cbz      x0, L0171
L0149  ldr      x8, [x0]
L0150  ldr      x9, [x23]
L0151  ldrb     w11, [x8, #0x130]
L0152  ldrb     w10, [x9, #0x130]
L0153  cmp      w11, w10
L0154  b.lo     L0171
L0155  ldr      x11, [x8, #0xc8]
L0156  add      x10, x11, x10, lsl #3
L0157  ldur     x10, [x10, #-8]
L0158  cmp      x10, x9
L0159  b.ne     L0171
L0160  ldr      x9, [x8, #0x248]
L0161  ldr      x1, [x8, #0x250]
L0162  blr      x9
L0163  tbnz     w0, #0, L0171
L0164  ldr      x2, [x22]
L0165  mov      x0, x20
L0166  mov      w1, w21
L0167  bl       ext_00039
L0168  mov      x1, x0
L0169  mov      x0, x19
L0170  bl       GPSkillAddBuffToMonster::AddBuff
L0171  ldr      w8, [x20, #0x18]
L0172  add      w21, w21, #1
L0173  cmp      w21, w8
L0174  b.lt     L0144
L0175  ldp      x19, x30, [sp, #0x20]
L0176  ldp      x21, x20, [sp, #0x10]
L0177  ldp      x23, x22, [sp], #0x30
L0178  ret
L0179  bl       ext_00011

; 101656  GPSkillAddBuffToMonster::AddBuff(actorEntity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9c2]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9c2]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0041
L0018  adrp     x22, ext_00023
L0019  ldr      x22, [x22, #0x548]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0042
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00193
L0027  cbz      x19, L0041
L0028  mov      w1, w0
L0029  ldr      x0, [x19, #0xa0]
L0030  cbz      x0, L0041
L0031  mov      x2, x19
L0032  mov      w3, wzr
L0033  mov      w4, wzr
L0034  mov      w5, wzr
L0035  mov      w6, wzr
L0036  mov      x7, xzr
L0037  bl       BuffManger::AddBuff
L0038  ldr      x0, [x20, #0x28]
L0039  add      w21, w21, #1
L0040  cbnz     x0, L0021
L0041  bl       ext_00011
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  ret

; 101657  GPSkillAddBuffToMonster::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0x9c3]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x9c3]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #3
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x28]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        ext_00015
