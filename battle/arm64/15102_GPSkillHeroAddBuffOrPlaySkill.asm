; 101691  GPSkillHeroAddBuffOrPlaySkill::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9dc]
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
L0017  strb     w8, [x20, #0x9dc]
L0018  ldr      x8, [x19, #0x18]
L0019  cbz      x8, L0209
L0020  ldr      x8, [x8, #0x18]
L0021  cbz      x8, L0209
L0022  ldr      w9, [x8, #0x18]
L0023  cbz      w9, L0210
L0024  adrp     x21, ext_00001
L0025  ldr      x21, [x21, #0x698]
L0026  ldr      x20, [x8, #0x20]
L0027  ldr      x0, [x21]
L0028  ldr      w9, [x0, #0xe0]
L0029  cbnz     w9, L0031
L0030  bl       ext_00016
L0031  mov      x0, x20
L0032  mov      x1, xzr
L0033  bl       FP::op_Explicit
L0034  ldr      x8, [x19, #0x18]
L0035  str      w0, [x19, #0x20]
L0036  cbz      x8, L0209
L0037  ldr      x8, [x8, #0x18]
L0038  cbz      x8, L0209
L0039  ldr      w9, [x8, #0x18]
L0040  cmp      w9, #1
L0041  b.ls     L0210
L0042  add      x0, x8, #0x28
L0043  mov      x1, xzr
L0044  bl       FP::AsInt
L0045  ldr      x8, [x19, #0x28]
L0046  str      w0, [x19, #0x24]
L0047  cbz      x8, L0209
L0048  ldr      w9, [x8, #0x1c]
L0049  add      w9, w9, #1
L0050  stp      wzr, w9, [x8, #0x18]
L0051  ldr      x8, [x19, #0x18]
L0052  cbz      x8, L0209
L0053  ldr      x8, [x8, #0x18]
L0054  cbz      x8, L0209
L0055  ldr      w9, [x8, #0x18]
L0056  cmp      w9, #2
L0057  b.ls     L0210
L0058  ldr      x0, [x8, #0x30]
L0059  adrp     x22, ext_00023
L0060  ldr      x22, [x22, #0x558]
L0061  mov      x1, xzr
L0062  bl       FP::op_Explicit
L0063  mov      x1, x0
L0064  cmp      w1, #1
L0065  b.lt     L0087
L0066  ldr      x0, [x19, #0x28]
L0067  cbz      x0, L0209
L0068  ldr      w10, [x0, #0x1c]
L0069  ldr      x8, [x0, #0x10]
L0070  ldr      x9, [x22]
L0071  add      w10, w10, #1
L0072  str      w10, [x0, #0x1c]
L0073  cbz      x8, L0209
L0074  ldrsw    x10, [x0, #0x18]
L0075  ldr      w11, [x8, #0x18]
L0076  cmp      w10, w11
L0077  b.hs     L0083
L0078  add      w9, w10, #1
L0079  add      x8, x8, x10, lsl #2
L0080  str      w9, [x0, #0x18]
L0081  str      w1, [x8, #0x20]
L0082  b        L0087
L0083  ldr      x8, [x9, #0x20]
L0084  ldr      x8, [x8, #0xc0]
L0085  ldr      x2, [x8, #0x70]
L0086  bl       ext_00088
L0087  ldr      x8, [x19, #0x18]
L0088  cbz      x8, L0209
L0089  ldr      x8, [x8, #0x18]
L0090  cbz      x8, L0209
L0091  ldr      w9, [x8, #0x18]
L0092  cmp      w9, #3
L0093  b.ls     L0210
L0094  ldr      x0, [x21]
L0095  ldr      x20, [x8, #0x38]
L0096  ldr      w9, [x0, #0xe0]
L0097  cbnz     w9, L0099
L0098  bl       ext_00016
L0099  mov      x0, x20
L0100  mov      x1, xzr
L0101  bl       FP::op_Explicit
L0102  mov      x1, x0
L0103  cmp      w1, #1
L0104  b.lt     L0126
L0105  ldr      x0, [x19, #0x28]
L0106  cbz      x0, L0209
L0107  ldr      w10, [x0, #0x1c]
L0108  ldr      x8, [x0, #0x10]
L0109  ldr      x9, [x22]
L0110  add      w10, w10, #1
L0111  str      w10, [x0, #0x1c]
L0112  cbz      x8, L0209
L0113  ldrsw    x10, [x0, #0x18]
L0114  ldr      w11, [x8, #0x18]
L0115  cmp      w10, w11
L0116  b.hs     L0122
L0117  add      w9, w10, #1
L0118  add      x8, x8, x10, lsl #2
L0119  str      w9, [x0, #0x18]
L0120  str      w1, [x8, #0x20]
L0121  b        L0126
L0122  ldr      x8, [x9, #0x20]
L0123  ldr      x8, [x8, #0xc0]
L0124  ldr      x2, [x8, #0x70]
L0125  bl       ext_00088
L0126  ldr      x8, [x19, #0x18]
L0127  cbz      x8, L0209
L0128  ldr      x8, [x8, #0x18]
L0129  cbz      x8, L0209
L0130  ldr      w9, [x8, #0x18]
L0131  cmp      w9, #4
L0132  b.ls     L0210
L0133  ldr      x0, [x21]
L0134  ldr      x20, [x8, #0x40]
L0135  ldr      w9, [x0, #0xe0]
L0136  cbnz     w9, L0138
L0137  bl       ext_00016
L0138  mov      x0, x20
L0139  mov      x1, xzr
L0140  bl       FP::op_Explicit
L0141  mov      x1, x0
L0142  cmp      w1, #1
L0143  b.lt     L0165
L0144  ldr      x0, [x19, #0x28]
L0145  cbz      x0, L0209
L0146  ldr      w10, [x0, #0x1c]
L0147  ldr      x8, [x0, #0x10]
L0148  ldr      x9, [x22]
L0149  add      w10, w10, #1
L0150  str      w10, [x0, #0x1c]
L0151  cbz      x8, L0209
L0152  ldrsw    x10, [x0, #0x18]
L0153  ldr      w11, [x8, #0x18]
L0154  cmp      w10, w11
L0155  b.hs     L0161
L0156  add      w9, w10, #1
L0157  add      x8, x8, x10, lsl #2
L0158  str      w9, [x0, #0x18]
L0159  str      w1, [x8, #0x20]
L0160  b        L0165
L0161  ldr      x8, [x9, #0x20]
L0162  ldr      x8, [x8, #0xc0]
L0163  ldr      x2, [x8, #0x70]
L0164  bl       ext_00088
L0165  ldr      x8, [x19, #0x18]
L0166  cbz      x8, L0209
L0167  ldr      x8, [x8, #0x18]
L0168  cbz      x8, L0209
L0169  ldr      w9, [x8, #0x18]
L0170  cmp      w9, #5
L0171  b.ls     L0210
L0172  ldr      x0, [x21]
L0173  ldr      x20, [x8, #0x48]
L0174  ldr      w9, [x0, #0xe0]
L0175  cbnz     w9, L0177
L0176  bl       ext_00016
L0177  mov      x0, x20
L0178  mov      x1, xzr
L0179  bl       FP::op_Explicit
L0180  mov      x1, x0
L0181  cmp      w1, #1
L0182  b.lt     L0204
L0183  ldr      x0, [x19, #0x28]
L0184  cbz      x0, L0209
L0185  ldr      w10, [x0, #0x1c]
L0186  ldr      x8, [x0, #0x10]
L0187  ldr      x9, [x22]
L0188  add      w10, w10, #1
L0189  str      w10, [x0, #0x1c]
L0190  cbz      x8, L0209
L0191  ldrsw    x10, [x0, #0x18]
L0192  ldr      w11, [x8, #0x18]
L0193  cmp      w10, w11
L0194  b.hs     L0200
L0195  add      w9, w10, #1
L0196  add      x8, x8, x10, lsl #2
L0197  str      w9, [x0, #0x18]
L0198  str      w1, [x8, #0x20]
L0199  b        L0204
L0200  ldr      x8, [x9, #0x20]
L0201  ldr      x8, [x8, #0xc0]
L0202  ldr      x2, [x8, #0x70]
L0203  bl       ext_00088
L0204  mov      x0, x19
L0205  ldp      x19, x30, [sp, #0x20]
L0206  ldp      x21, x20, [sp, #0x10]
L0207  ldr      x22, [sp], #0x30
L0208  b        GPSkillHeroAddBuffOrPlaySkill::AddToCache
L0209  bl       ext_00011
L0210  bl       ext_00012

; 101692  GPSkillHeroAddBuffOrPlaySkill::OnStart()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9dd]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xd60]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xe68]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x9dd]
L0015  ldr      x8, [x19, #0x10]
L0016  cbz      x8, L0056
L0017  ldr      x8, [x8, #0x28]
L0018  cbz      x8, L0056
L0019  ldr      x20, [x8, #0x40]
L0020  cbz      x20, L0056
L0021  ldr      w8, [x20, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0052
L0024  adrp     x23, ext_00191
L0025  ldr      x23, [x23, #0xe68]
L0026  mov      w21, wzr
L0027  ldr      x2, [x23]
L0028  mov      x0, x20
L0029  mov      w1, w21
L0030  bl       ext_00039
L0031  cbz      x0, L0056
L0032  ldr      x8, [x0]
L0033  mov      x22, x0
L0034  ldp      x9, x1, [x8, #0x1a8]
L0035  blr      x9
L0036  ldrsw    x8, [x19, #0x20]
L0037  mov      w9, w0
L0038  cmp      x9, x8
L0039  b.ne     L0048
L0040  ldr      x8, [x19, #0x10]
L0041  cbz      x8, L0056
L0042  ldr      x8, [x8, #0x58]
L0043  cbz      x8, L0056
L0044  ldr      x3, [x19, #0x28]
L0045  ldr      w2, [x19, #0x24]
L0046  mov      x1, x22
L0047  bl       GamePlaySkillCtrl::TriggerAddBuffOrSkill
L0048  ldr      w8, [x20, #0x18]
L0049  add      w21, w21, #1
L0050  cmp      w21, w8
L0051  b.lt     L0027
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldp      x23, x22, [sp], #0x30
L0055  ret
L0056  bl       ext_00011

; 101693  GPSkillHeroAddBuffOrPlaySkill::AddToCache()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9de]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x570]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9de]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0045
L0013  ldr      x8, [x8, #0x58]
L0014  cbz      x8, L0045
L0015  ldr      x0, [x8, #0x68]
L0016  cbz      x0, L0045
L0017  adrp     x10, ext_00202
L0018  ldr      x10, [x10, #0x570]
L0019  ldr      w11, [x0, #0x1c]
L0020  ldr      x1, [x19, #0x28]
L0021  ldp      w9, w2, [x19, #0x20]
L0022  ldr      x8, [x0, #0x10]
L0023  ldr      x10, [x10]
L0024  add      w11, w11, #1
L0025  str      w11, [x0, #0x1c]
L0026  cbz      x8, L0045
L0027  ldrsw    x11, [x0, #0x18]
L0028  ldr      w12, [x8, #0x18]
L0029  bfi      x2, x9, #0x20, #0x20
L0030  cmp      w11, w12
L0031  b.hs     L0039
L0032  add      w9, w11, #1
L0033  add      x8, x8, x11, lsl #4
L0034  str      w9, [x0, #0x18]
L0035  stp      x1, x2, [x8, #0x20]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  ldr      x8, [x10, #0x20]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldr      x8, [x8, #0xc0]
L0042  ldr      x3, [x8, #0x70]
L0043  ldr      x20, [sp], #0x20
L0044  b        ext_00480
L0045  bl       ext_00011

; 101694  GPSkillHeroAddBuffOrPlaySkill::OnDestroy()
L0000  ret

; 101695  GPSkillHeroAddBuffOrPlaySkill::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0x9df]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x9df]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x28]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
