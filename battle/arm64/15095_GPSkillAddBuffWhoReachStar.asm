; 101666  GPSkillAddBuffWhoReachStar::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9ca]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x558]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x9ca]
L0015  ldr      x8, [x19, #0x18]
L0016  cbz      x8, L0146
L0017  ldr      x21, [x8, #0x18]
L0018  cbz      x21, L0146
L0019  adrp     x20, ext_00001
L0020  ldr      x20, [x20, #0x698]
L0021  ldr      x0, [x20]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldr      w8, [x21, #0x18]
L0026  cbz      w8, L0147
L0027  add      x0, x21, #0x20
L0028  mov      x1, xzr
L0029  bl       FP::AsInt
L0030  ldr      x8, [x19, #0x18]
L0031  str      w0, [x19, #0x20]
L0032  cbz      x8, L0146
L0033  ldr      x8, [x8, #0x18]
L0034  cbz      x8, L0146
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w9, #1
L0037  b.ls     L0147
L0038  add      x0, x8, #0x28
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  ldr      x8, [x19, #0x18]
L0042  str      w0, [x19, #0x24]
L0043  cbz      x8, L0146
L0044  ldr      x8, [x8, #0x18]
L0045  cbz      x8, L0146
L0046  ldr      w9, [x8, #0x18]
L0047  cmp      w9, #2
L0048  b.ls     L0147
L0049  add      x0, x8, #0x30
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  ldr      x8, [x19, #0x18]
L0053  str      w0, [x19, #0x28]
L0054  cbz      x8, L0146
L0055  ldr      x8, [x8, #0x18]
L0056  cbz      x8, L0146
L0057  ldr      w9, [x8, #0x18]
L0058  cmp      w9, #3
L0059  b.ls     L0147
L0060  add      x0, x8, #0x38
L0061  mov      x1, xzr
L0062  bl       FP::AsInt
L0063  ldr      x8, [x19, #0x18]
L0064  cmp      w0, #0
L0065  cset     w9, gt
L0066  strb     w9, [x19, #0x2c]
L0067  cbz      x8, L0146
L0068  ldr      x8, [x8, #0x18]
L0069  cbz      x8, L0146
L0070  ldr      w9, [x8, #0x18]
L0071  cmp      w9, #4
L0072  b.ls     L0147
L0073  adrp     x21, ext_00023
L0074  ldr      x21, [x21, #0x558]
L0075  add      x0, x8, #0x40
L0076  mov      x1, xzr
L0077  bl       FP::AsInt
L0078  cmp      w0, #1
L0079  b.lt     L0102
L0080  mov      w1, w0
L0081  ldr      x0, [x19, #0x30]
L0082  cbz      x0, L0146
L0083  ldr      w10, [x0, #0x1c]
L0084  ldr      x8, [x0, #0x10]
L0085  ldr      x9, [x21]
L0086  add      w10, w10, #1
L0087  str      w10, [x0, #0x1c]
L0088  cbz      x8, L0146
L0089  ldrsw    x10, [x0, #0x18]
L0090  ldr      w11, [x8, #0x18]
L0091  cmp      w10, w11
L0092  b.hs     L0098
L0093  add      w9, w10, #1
L0094  add      x8, x8, x10, lsl #2
L0095  str      w9, [x0, #0x18]
L0096  str      w1, [x8, #0x20]
L0097  b        L0102
L0098  ldr      x8, [x9, #0x20]
L0099  ldr      x8, [x8, #0xc0]
L0100  ldr      x2, [x8, #0x70]
L0101  bl       ext_00088
L0102  ldr      x8, [x19, #0x18]
L0103  cbz      x8, L0146
L0104  ldr      x22, [x8, #0x18]
L0105  cbz      x22, L0146
L0106  ldr      x0, [x20]
L0107  ldr      w8, [x0, #0xe0]
L0108  cbnz     w8, L0110
L0109  bl       ext_00016
L0110  ldr      w8, [x22, #0x18]
L0111  cmp      w8, #5
L0112  b.ls     L0147
L0113  add      x0, x22, #0x48
L0114  mov      x1, xzr
L0115  bl       FP::AsInt
L0116  cmp      w0, #1
L0117  b.lt     L0135
L0118  mov      w1, w0
L0119  ldr      x0, [x19, #0x30]
L0120  cbz      x0, L0146
L0121  ldr      w10, [x0, #0x1c]
L0122  ldr      x8, [x0, #0x10]
L0123  ldr      x9, [x21]
L0124  add      w10, w10, #1
L0125  str      w10, [x0, #0x1c]
L0126  cbz      x8, L0146
L0127  ldrsw    x10, [x0, #0x18]
L0128  ldr      w11, [x8, #0x18]
L0129  cmp      w10, w11
L0130  b.hs     L0139
L0131  add      w9, w10, #1
L0132  add      x8, x8, x10, lsl #2
L0133  str      w9, [x0, #0x18]
L0134  str      w1, [x8, #0x20]
L0135  ldp      x19, x30, [sp, #0x20]
L0136  ldp      x21, x20, [sp, #0x10]
L0137  ldr      x22, [sp], #0x30
L0138  ret
L0139  ldr      x8, [x9, #0x20]
L0140  ldp      x19, x30, [sp, #0x20]
L0141  ldp      x21, x20, [sp, #0x10]
L0142  ldr      x8, [x8, #0xc0]
L0143  ldr      x2, [x8, #0x70]
L0144  ldr      x22, [sp], #0x30
L0145  b        ext_00088
L0146  bl       ext_00011
L0147  bl       ext_00012

; 101667  GPSkillAddBuffWhoReachStar::IsReachStar(heroStar)
L0000  ldr      w8, [x0, #0x28]
L0001  cmp      w8, #3
L0002  b.eq     L0012
L0003  cmp      w8, #2
L0004  b.eq     L0017
L0005  cmp      w8, #1
L0006  b.ne     L0022
L0007  ldrsw    x8, [x0, #0x20]
L0008  mov      w9, w1
L0009  cmp      x9, x8
L0010  cset     w0, gt
L0011  ret
L0012  ldrsw    x8, [x0, #0x20]
L0013  mov      w9, w1
L0014  cmp      x9, x8
L0015  cset     w0, lt
L0016  ret
L0017  ldrsw    x8, [x0, #0x20]
L0018  mov      w9, w1
L0019  cmp      x9, x8
L0020  cset     w0, eq
L0021  ret
L0022  mov      w0, wzr
L0023  ret

; 101668  GPSkillAddBuffWhoReachStar::OnActorEntityBorn(actorEntity)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x9cb]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x538]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x9e0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x548]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0x9cb]
L0028  cbz      x19, L0206
L0029  ldr      x8, [x19]
L0030  adrp     x25, ext_00001
L0031  mov      x0, x19
L0032  ldp      x9, x1, [x8, #0x1e8]
L0033  ldr      x25, [x25, #0x9c8]
L0034  blr      x9
L0035  cmp      w0, #1
L0036  b.ne     L0045
L0037  ldr      x9, [x19]
L0038  ldr      x8, [x25]
L0039  ldrb     w11, [x9, #0x130]
L0040  ldrb     w10, [x8, #0x130]
L0041  cmp      w11, w10
L0042  b.hs     L0061
L0043  mov      x21, xzr
L0044  b        L0066
L0045  ldr      x8, [x19]
L0046  mov      x0, x19
L0047  ldp      x9, x1, [x8, #0x1e8]
L0048  blr      x9
L0049  cmp      w0, #5
L0050  b.ne     L0054
L0051  ldr      w8, [x20, #0x24]
L0052  cmp      w8, #2
L0053  b.ne     L0199
L0054  ldr      x8, [x19]
L0055  mov      x0, x19
L0056  ldp      x9, x1, [x8, #0x1e8]
L0057  blr      x9
L0058  cmp      w0, #6
L0059  b.ne     L0093
L0060  b        L0199
L0061  ldr      x9, [x9, #0xc8]
L0062  add      x9, x9, x10, lsl #3
L0063  ldur     x9, [x9, #-8]
L0064  cmp      x9, x8
L0065  csel     x21, x19, xzr, eq
L0066  ldrb     w8, [x20, #0x2c]
L0067  cbz      w8, L0093
L0068  mov      x0, x21
L0069  mov      x1, xzr
L0070  mov      x2, xzr
L0071  bl       ActorEntity::op_Inequality
L0072  tbz      w0, #0, L0199
L0073  cbz      x21, L0206
L0074  ldr      w9, [x20, #0x28]
L0075  ldr      w8, [x21, #0x28c]
L0076  cmp      w9, #1
L0077  b.eq     L0086
L0078  cmp      w9, #3
L0079  b.eq     L0090
L0080  cmp      w9, #2
L0081  b.ne     L0199
L0082  ldrsw    x9, [x20, #0x20]
L0083  cmp      x8, x9
L0084  b.eq     L0093
L0085  b        L0199
L0086  ldrsw    x9, [x20, #0x20]
L0087  cmp      x8, x9
L0088  b.gt     L0093
L0089  b        L0199
L0090  ldrsw    x9, [x20, #0x20]
L0091  cmp      x8, x9
L0092  b.ge     L0199
L0093  ldr      x8, [x20, #0x10]
L0094  cbz      x8, L0206
L0095  ldr      x0, [x8, #0x28]
L0096  cbz      x0, L0206
L0097  mov      x1, xzr
L0098  bl       BattleHeroMgr::get_AllHeroBaseDatas
L0099  cbz      x0, L0206
L0100  ldr      w8, [x0, #0x18]
L0101  mov      x21, x0
L0102  cmp      w8, #1
L0103  b.lt     L0199
L0104  adrp     x26, ext_00001
L0105  adrp     x27, ext_00023
L0106  ldr      x26, [x26, #0x9e0]
L0107  ldr      x27, [x27, #0x548]
L0108  mov      w22, wzr
L0109  ldr      x2, [x26]
L0110  mov      x0, x21
L0111  mov      w1, w22
L0112  bl       ext_00039
L0113  ldr      x8, [x19]
L0114  mov      x23, x0
L0115  mov      x0, x19
L0116  ldp      x9, x1, [x8, #0x1e8]
L0117  blr      x9
L0118  cmp      w0, #1
L0119  b.ne     L0151
L0120  ldr      w8, [x20, #0x24]
L0121  cmp      w8, #1
L0122  b.ne     L0151
L0123  ldr      x9, [x19]
L0124  ldr      x8, [x25]
L0125  ldrb     w11, [x9, #0x130]
L0126  ldrb     w10, [x8, #0x130]
L0127  cmp      w11, w10
L0128  b.hs     L0131
L0129  mov      x24, xzr
L0130  b        L0136
L0131  ldr      x9, [x9, #0xc8]
L0132  add      x9, x9, x10, lsl #3
L0133  ldur     x9, [x9, #-8]
L0134  cmp      x9, x8
L0135  csel     x24, x19, xzr, eq
L0136  mov      x0, x24
L0137  mov      x1, xzr
L0138  mov      x2, xzr
L0139  bl       ActorEntity::op_Inequality
L0140  tbz      w0, #0, L0151
L0141  cbz      x23, L0206
L0142  cbz      x24, L0206
L0143  ldr      x8, [x24]
L0144  ldr      w28, [x23, #0x14]
L0145  mov      x0, x24
L0146  ldp      x9, x1, [x8, #0x1a8]
L0147  blr      x9
L0148  cmp      w28, w0
L0149  b.ne     L0152
L0150  b        L0195
L0151  cbz      x23, L0206
L0152  ldr      w9, [x20, #0x28]
L0153  ldr      w8, [x23, #0x24]
L0154  cmp      w9, #1
L0155  b.eq     L0164
L0156  cmp      w9, #3
L0157  b.eq     L0168
L0158  cmp      w9, #2
L0159  b.ne     L0195
L0160  ldrsw    x9, [x20, #0x20]
L0161  cmp      x8, x9
L0162  b.eq     L0171
L0163  b        L0195
L0164  ldrsw    x9, [x20, #0x20]
L0165  cmp      x8, x9
L0166  b.gt     L0171
L0167  b        L0195
L0168  ldrsw    x9, [x20, #0x20]
L0169  cmp      x8, x9
L0170  b.ge     L0195
L0171  ldr      x0, [x20, #0x30]
L0172  cbz      x0, L0206
L0173  mov      w23, wzr
L0174  ldr      w8, [x0, #0x18]
L0175  cmp      w23, w8
L0176  b.ge     L0195
L0177  ldr      x2, [x27]
L0178  ldr      x24, [x19, #0xa0]
L0179  mov      w1, w23
L0180  bl       ext_00193
L0181  cbz      x24, L0206
L0182  mov      w1, w0
L0183  mov      w6, #1
L0184  mov      x0, x24
L0185  mov      x2, x19
L0186  mov      w3, wzr
L0187  mov      w4, wzr
L0188  mov      w5, wzr
L0189  mov      x7, xzr
L0190  bl       BuffManger::AddBuff
L0191  ldr      x0, [x20, #0x30]
L0192  add      w23, w23, #1
L0193  cbnz     x0, L0174
L0194  b        L0206
L0195  ldr      w8, [x21, #0x18]
L0196  add      w22, w22, #1
L0197  cmp      w22, w8
L0198  b.lt     L0109
L0199  ldp      x19, x30, [sp, #0x50]
L0200  ldp      x21, x20, [sp, #0x40]
L0201  ldp      x23, x22, [sp, #0x30]
L0202  ldp      x25, x24, [sp, #0x20]
L0203  ldp      x27, x26, [sp, #0x10]
L0204  ldr      x28, [sp], #0x60
L0205  ret
L0206  bl       ext_00011

; 101669  GPSkillAddBuffWhoReachStar::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0x9cc]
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
L0018  strb     w8, [x21, #0x9cc]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #2
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x30]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        ext_00015
