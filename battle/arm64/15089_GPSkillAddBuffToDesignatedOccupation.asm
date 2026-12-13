; 101644  GPSkillAddBuffToDesignatedOccupation::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9b9]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x518]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x558]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00017
L0020  ldr      x0, [x0, #0x508]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x520]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x9b9]
L0027  ldr      x8, [x19, #0x18]
L0028  cbz      x8, L0267
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0267
L0031  ldr      w9, [x8, #0x18]
L0032  cbz      w9, L0268
L0033  adrp     x21, ext_00001
L0034  ldr      x21, [x21, #0x698]
L0035  ldr      x20, [x8, #0x20]
L0036  ldr      x0, [x21]
L0037  ldr      w9, [x0, #0xe0]
L0038  cbnz     w9, L0040
L0039  bl       ext_00016
L0040  mov      x0, x20
L0041  mov      x1, xzr
L0042  bl       FP::op_Explicit
L0043  ldr      x8, [x19, #0x18]
L0044  str      w0, [x19, #0x20]
L0045  cbz      x8, L0267
L0046  ldr      x8, [x8, #0x18]
L0047  cbz      x8, L0267
L0048  ldr      w9, [x8, #0x18]
L0049  cmp      w9, #1
L0050  b.ls     L0268
L0051  ldr      x0, [x8, #0x28]
L0052  mov      x1, xzr
L0053  bl       FP::op_Explicit
L0054  ldr      x8, [x19, #0x28]
L0055  str      w0, [x19, #0x24]
L0056  cbz      x8, L0267
L0057  ldr      w9, [x8, #0x1c]
L0058  add      w9, w9, #1
L0059  stp      wzr, w9, [x8, #0x18]
L0060  ldr      x8, [x19, #0x18]
L0061  cbz      x8, L0267
L0062  ldr      x8, [x8, #0x18]
L0063  cbz      x8, L0267
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      w9, #2
L0066  b.ls     L0268
L0067  ldr      x0, [x8, #0x30]
L0068  adrp     x22, ext_00023
L0069  ldr      x22, [x22, #0x558]
L0070  mov      x1, xzr
L0071  bl       FP::op_Explicit
L0072  mov      x1, x0
L0073  cmp      w1, #1
L0074  b.lt     L0096
L0075  ldr      x0, [x19, #0x28]
L0076  cbz      x0, L0267
L0077  ldr      w10, [x0, #0x1c]
L0078  ldr      x8, [x0, #0x10]
L0079  ldr      x9, [x22]
L0080  add      w10, w10, #1
L0081  str      w10, [x0, #0x1c]
L0082  cbz      x8, L0267
L0083  ldrsw    x10, [x0, #0x18]
L0084  ldr      w11, [x8, #0x18]
L0085  cmp      w10, w11
L0086  b.hs     L0092
L0087  add      w9, w10, #1
L0088  add      x8, x8, x10, lsl #2
L0089  str      w9, [x0, #0x18]
L0090  str      w1, [x8, #0x20]
L0091  b        L0096
L0092  ldr      x8, [x9, #0x20]
L0093  ldr      x8, [x8, #0xc0]
L0094  ldr      x2, [x8, #0x70]
L0095  bl       ext_00088
L0096  ldr      x8, [x19, #0x18]
L0097  cbz      x8, L0267
L0098  ldr      x8, [x8, #0x18]
L0099  cbz      x8, L0267
L0100  ldr      w9, [x8, #0x18]
L0101  cmp      w9, #3
L0102  b.ls     L0268
L0103  ldr      x0, [x21]
L0104  ldr      x20, [x8, #0x38]
L0105  ldr      w9, [x0, #0xe0]
L0106  cbnz     w9, L0108
L0107  bl       ext_00016
L0108  mov      x0, x20
L0109  mov      x1, xzr
L0110  bl       FP::op_Explicit
L0111  mov      x1, x0
L0112  cmp      w1, #1
L0113  b.lt     L0135
L0114  ldr      x0, [x19, #0x28]
L0115  cbz      x0, L0267
L0116  ldr      w10, [x0, #0x1c]
L0117  ldr      x8, [x0, #0x10]
L0118  ldr      x9, [x22]
L0119  add      w10, w10, #1
L0120  str      w10, [x0, #0x1c]
L0121  cbz      x8, L0267
L0122  ldrsw    x10, [x0, #0x18]
L0123  ldr      w11, [x8, #0x18]
L0124  cmp      w10, w11
L0125  b.hs     L0131
L0126  add      w9, w10, #1
L0127  add      x8, x8, x10, lsl #2
L0128  str      w9, [x0, #0x18]
L0129  str      w1, [x8, #0x20]
L0130  b        L0135
L0131  ldr      x8, [x9, #0x20]
L0132  ldr      x8, [x8, #0xc0]
L0133  ldr      x2, [x8, #0x70]
L0134  bl       ext_00088
L0135  ldr      x8, [x19, #0x18]
L0136  cbz      x8, L0267
L0137  ldr      x8, [x8, #0x18]
L0138  cbz      x8, L0267
L0139  ldr      w9, [x8, #0x18]
L0140  cmp      w9, #4
L0141  b.ls     L0268
L0142  ldr      x0, [x21]
L0143  ldr      x20, [x8, #0x40]
L0144  ldr      w9, [x0, #0xe0]
L0145  cbnz     w9, L0147
L0146  bl       ext_00016
L0147  mov      x0, x20
L0148  mov      x1, xzr
L0149  bl       FP::op_Explicit
L0150  mov      x1, x0
L0151  cmp      w1, #1
L0152  b.lt     L0174
L0153  ldr      x0, [x19, #0x28]
L0154  cbz      x0, L0267
L0155  ldr      w10, [x0, #0x1c]
L0156  ldr      x8, [x0, #0x10]
L0157  ldr      x9, [x22]
L0158  add      w10, w10, #1
L0159  str      w10, [x0, #0x1c]
L0160  cbz      x8, L0267
L0161  ldrsw    x10, [x0, #0x18]
L0162  ldr      w11, [x8, #0x18]
L0163  cmp      w10, w11
L0164  b.hs     L0170
L0165  add      w9, w10, #1
L0166  add      x8, x8, x10, lsl #2
L0167  str      w9, [x0, #0x18]
L0168  str      w1, [x8, #0x20]
L0169  b        L0174
L0170  ldr      x8, [x9, #0x20]
L0171  ldr      x8, [x8, #0xc0]
L0172  ldr      x2, [x8, #0x70]
L0173  bl       ext_00088
L0174  ldr      x8, [x19, #0x18]
L0175  cbz      x8, L0267
L0176  ldr      x8, [x8, #0x18]
L0177  cbz      x8, L0267
L0178  ldr      w9, [x8, #0x18]
L0179  cmp      w9, #5
L0180  b.ls     L0268
L0181  ldr      x0, [x21]
L0182  ldr      x20, [x8, #0x48]
L0183  ldr      w9, [x0, #0xe0]
L0184  cbnz     w9, L0186
L0185  bl       ext_00016
L0186  mov      x0, x20
L0187  mov      x1, xzr
L0188  bl       FP::op_Explicit
L0189  mov      x1, x0
L0190  cmp      w1, #1
L0191  b.lt     L0213
L0192  ldr      x0, [x19, #0x28]
L0193  cbz      x0, L0267
L0194  ldr      w10, [x0, #0x1c]
L0195  ldr      x8, [x0, #0x10]
L0196  ldr      x9, [x22]
L0197  add      w10, w10, #1
L0198  str      w10, [x0, #0x1c]
L0199  cbz      x8, L0267
L0200  ldrsw    x10, [x0, #0x18]
L0201  ldr      w11, [x8, #0x18]
L0202  cmp      w10, w11
L0203  b.hs     L0209
L0204  add      w9, w10, #1
L0205  add      x8, x8, x10, lsl #2
L0206  str      w9, [x0, #0x18]
L0207  str      w1, [x8, #0x20]
L0208  b        L0213
L0209  ldr      x8, [x9, #0x20]
L0210  ldr      x8, [x8, #0xc0]
L0211  ldr      x2, [x8, #0x70]
L0212  bl       ext_00088
L0213  mov      x0, x19
L0214  mov      w1, wzr
L0215  bl       GPSkillAddBuffToDesignatedOccupation::AddOrRemoveCache
L0216  ldr      x8, [x19, #0x18]
L0217  cbz      x8, L0267
L0218  ldr      x8, [x8, #0x18]
L0219  cbz      x8, L0267
L0220  ldr      w9, [x8, #0x18]
L0221  cmp      w9, #6
L0222  b.ls     L0268
L0223  ldr      x0, [x21]
L0224  ldr      x20, [x8, #0x50]
L0225  ldr      w9, [x0, #0xe0]
L0226  cbnz     w9, L0229
L0227  bl       ext_00016
L0228  ldr      x0, [x21]
L0229  ldr      x8, [x0, #0xb8]
L0230  mov      x0, x20
L0231  mov      x2, xzr
L0232  ldr      x1, [x8, #0x58]
L0233  bl       FP::op_GreaterThan
L0234  tbz      w0, #0, L0263
L0235  ldr      x8, [x19, #0x10]
L0236  cbz      x8, L0267
L0237  ldr      x8, [x8, #0x10]
L0238  cbz      x8, L0267
L0239  ldr      x8, [x8, #0x10]
L0240  cbz      x8, L0267
L0241  adrp     x9, ext_00023
L0242  ldr      x9, [x9, #0xb28]
L0243  adrp     x22, ext_00202
L0244  ldr      x21, [x8, #0x58]
L0245  ldr      x0, [x9]
L0246  ldr      x22, [x22, #0x518]
L0247  bl       ext_00004
L0248  ldr      x2, [x22]
L0249  mov      x1, x19
L0250  mov      x3, xzr
L0251  mov      x22, x0
L0252  bl       ext_00024
L0253  cbz      x21, L0267
L0254  adrp     x8, ext_00202
L0255  ldr      x8, [x8, #0x520]
L0256  mov      x0, x21
L0257  mov      x2, x20
L0258  mov      x3, x22
L0259  ldr      x1, [x8]
L0260  mov      x4, xzr
L0261  bl       FTimerMgr::CreateOnceTimer
L0262  str      x0, [x19, #0x30]
L0263  ldp      x19, x30, [sp, #0x20]
L0264  ldp      x21, x20, [sp, #0x10]
L0265  ldr      x22, [sp], #0x30
L0266  ret
L0267  bl       ext_00011
L0268  bl       ext_00012

; 101645  GPSkillAddBuffToDesignatedOccupation::RemoveAllAddBuff()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      w1, #1
L0002  mov      x19, x0
L0003  bl       GPSkillAddBuffToDesignatedOccupation::TriggerAddOrRemove
L0004  mov      w1, #1
L0005  mov      x0, x19
L0006  ldp      x19, x30, [sp], #0x10
L0007  b        GPSkillAddBuffToDesignatedOccupation::AddOrRemoveCache

; 101646  GPSkillAddBuffToDesignatedOccupation::OnStart()
L0000  mov      w1, wzr
L0001  b        GPSkillAddBuffToDesignatedOccupation::TriggerAddOrRemove

; 101647  GPSkillAddBuffToDesignatedOccupation::TriggerAddOrRemove(isRemove)
L0000  sub      sp, sp, #0x80
L0001  stp      x25, x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x9ba]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x420]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x428]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x430]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x438]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xd60]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xa08]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xe68]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xa10]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0x9ba]
L0036  stp      xzr, xzr, [sp, #0x28]
L0037  str      xzr, [sp, #0x20]
L0038  ldr      x8, [x19, #0x10]
L0039  cbz      x8, L0195
L0040  ldr      x9, [x8, #0x28]
L0041  cbz      x9, L0195
L0042  ldr      w1, [x19, #0x20]
L0043  cmp      w1, #9
L0044  b.hi     L0057
L0045  ldr      x21, [x9, #0x80]
L0046  adrp     x9, ext_00114
L0047  add      x9, x9, #0x7d9
L0048  adrp     x24, ext_00191
L0049  adr      x10, L0054
L0050  ldrb     w11, [x9, x1]
L0051  add      x10, x10, x11, lsl #2
L0052  ldr      x24, [x24, #0xe68]
L0053  br       x10
L0054  and      w2, w20, #1
L0055  mov      x0, x19
L0056  bl       GPSkillAddBuffToDesignatedOccupation::AddByProfession
L0057  ldp      x19, x30, [sp, #0x70]
L0058  ldp      x21, x20, [sp, #0x60]
L0059  ldp      x23, x22, [sp, #0x50]
L0060  ldp      x25, x24, [sp, #0x40]
L0061  add      sp, sp, #0x80
L0062  ret
L0063  cbz      x21, L0195
L0064  ldr      w8, [x21, #0x18]
L0065  cmp      w8, #1
L0066  b.lt     L0080
L0067  mov      w22, wzr
L0068  ldr      x2, [x24]
L0069  mov      x0, x21
L0070  mov      w1, w22
L0071  bl       ext_00039
L0072  mov      x1, x0
L0073  and      w2, w20, #1
L0074  mov      x0, x19
L0075  bl       GPSkillAddBuffToDesignatedOccupation::Trigger
L0076  ldr      w8, [x21, #0x18]
L0077  add      w22, w22, #1
L0078  cmp      w22, w8
L0079  b.lt     L0068
L0080  ldr      x8, [x19, #0x10]
L0081  cbz      x8, L0195
L0082  ldr      x8, [x8, #0x30]
L0083  cbz      x8, L0195
L0084  ldr      x21, [x8, #0x30]
L0085  cbz      x21, L0195
L0086  ldr      w8, [x21, #0x18]
L0087  cmp      w8, #1
L0088  b.lt     L0057
L0089  adrp     x23, ext_00001
L0090  ldr      x23, [x23, #0xa10]
L0091  mov      w22, wzr
L0092  ldr      x2, [x23]
L0093  mov      x0, x21
L0094  mov      w1, w22
L0095  bl       ext_00039
L0096  mov      x1, x0
L0097  and      w2, w20, #1
L0098  mov      x0, x19
L0099  bl       GPSkillAddBuffToDesignatedOccupation::Trigger
L0100  ldr      w8, [x21, #0x18]
L0101  add      w22, w22, #1
L0102  cmp      w22, w8
L0103  b.lt     L0092
L0104  b        L0057
L0105  ldr      x8, [x8, #0x40]
L0106  cbz      x8, L0195
L0107  ldr      x21, [x8, #0x20]
L0108  mov      x1, xzr
L0109  mov      x2, xzr
L0110  mov      x0, x21
L0111  bl       ActorEntity::op_Inequality
L0112  tbz      w0, #0, L0057
L0113  and      w2, w20, #1
L0114  mov      x0, x19
L0115  mov      x1, x21
L0116  bl       GPSkillAddBuffToDesignatedOccupation::Trigger
L0117  b        L0057
L0118  and      w1, w20, #1
L0119  mov      x0, x19
L0120  bl       GPSkillAddBuffToDesignatedOccupation::RandomAdd
L0121  b        L0057
L0122  cbz      x21, L0195
L0123  adrp     x8, ext_00137
L0124  ldr      x8, [x8, #0x438]
L0125  adrp     x25, ext_00137
L0126  adrp     x23, ext_00137
L0127  mov      x0, x21
L0128  ldr      x1, [x8]
L0129  ldr      x25, [x25, #0x428]
L0130  ldr      x23, [x23, #0x420]
L0131  add      x8, sp, #8
L0132  bl       ext_00126
L0133  ldur     q0, [sp, #8]
L0134  ldr      x8, [sp, #0x18]
L0135  str      q0, [sp, #0x20]
L0136  str      x8, [sp, #0x30]
L0137  ldr      x1, [x25]
L0138  add      x0, sp, #0x20
L0139  bl       ext_00127
L0140  tbz      w0, #0, L0156
L0141  ldr      x22, [sp, #0x30]
L0142  cbz      x22, L0160
L0143  ldr      x8, [x22]
L0144  ldr      x1, [x8, #0x2b0]
L0145  ldr      x9, [x8, #0x2a8]
L0146  mov      x0, x22
L0147  blr      x9
L0148  tbz      w0, #0, L0137
L0149  ldrb     w8, [x22, #0x89]
L0150  cbz      w8, L0137
L0151  and      w2, w20, #1
L0152  mov      x0, x19
L0153  mov      x1, x22
L0154  bl       GPSkillAddBuffToDesignatedOccupation::Trigger
L0155  b        L0137
L0156  ldr      x1, [x23]
L0157  add      x0, sp, #0x20
L0158  bl       ext_00128
L0159  b        L0057
L0160  bl       ext_00011
L0161  b        L0164
L0162  b        L0164
L0163  b        L0164
L0164  mov      x22, x0
L0165  cmp      w1, #1
L0166  b.ne     L0196
L0167  mov      x0, x22
L0168  bl       ext_00129
L0169  ldr      x23, [x0]
L0170  bl       ext_00130
L0171  adrp     x8, ext_00137
L0172  ldr      x8, [x8, #0x420]
L0173  add      x0, sp, #0x20
L0174  ldr      x1, [x8]
L0175  bl       ext_00128
L0176  cbnz     x23, L0198
L0177  cbz      x21, L0195
L0178  ldr      w8, [x21, #0x18]
L0179  cmp      w8, #1
L0180  b.lt     L0057
L0181  mov      w22, wzr
L0182  ldr      x2, [x24]
L0183  mov      x0, x21
L0184  mov      w1, w22
L0185  bl       ext_00039
L0186  mov      x1, x0
L0187  and      w2, w20, #1
L0188  mov      x0, x19
L0189  bl       GPSkillAddBuffToDesignatedOccupation::Trigger
L0190  ldr      w8, [x21, #0x18]
L0191  add      w22, w22, #1
L0192  cmp      w22, w8
L0193  b.lt     L0182
L0194  b        L0057
L0195  bl       ext_00011
L0196  mov      x23, xzr
L0197  b        L0201
L0198  mov      x0, x23
L0199  bl       ext_00131
L0200  mov      x22, x0
L0201  adrp     x8, ext_00137
L0202  ldr      x8, [x8, #0x420]
L0203  ldr      x1, [x8]
L0204  add      x0, sp, #0x20
L0205  bl       ext_00128
L0206  cbnz     x23, L0209
L0207  mov      x0, x22
L0208  bl       ext_00132
L0209  mov      x0, x23
L0210  bl       ext_00131
L0211  bl       ext_00133

; 101648  GPSkillAddBuffToDesignatedOccupation::Trigger(actorEntity, isRemove)
L0000  sub      sp, sp, #0xa0
L0001  str      x24, [sp, #0x60]
L0002  stp      x23, x22, [sp, #0x70]
L0003  stp      x21, x20, [sp, #0x80]
L0004  stp      x19, x30, [sp, #0x90]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x9bb]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x4d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x4d8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x4e0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x9bb]
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  mov      x2, xzr
L0028  stp      xzr, xzr, [sp, #0x48]
L0029  str      xzr, [sp, #0x40]
L0030  stp      xzr, xzr, [sp, #0x28]
L0031  str      xzr, [sp, #0x20]
L0032  bl       ActorEntity::op_Equality
L0033  tbnz     w0, #0, L0140
L0034  ldr      w9, [x21, #0x24]
L0035  adrp     x8, ext_00202
L0036  adrp     x23, ext_00202
L0037  adrp     x22, ext_00202
L0038  ldr      x8, [x8, #0x4e0]
L0039  ldr      x23, [x23, #0x4d0]
L0040  ldr      x22, [x22, #0x4c8]
L0041  cmp      w9, #1
L0042  b.ne     L0104
L0043  ldr      x0, [x21, #0x28]
L0044  cbz      x0, L0150
L0045  ldr      x1, [x8]
L0046  add      x8, sp, #8
L0047  bl       ext_00203
L0048  ldur     q0, [sp, #8]
L0049  ldr      x8, [sp, #0x18]
L0050  str      q0, [sp, #0x40]
L0051  str      x8, [sp, #0x50]
L0052  ldr      x1, [x23]
L0053  add      x0, sp, #0x40
L0054  bl       ext_00204
L0055  tbz      w0, #0, L0075
L0056  ldr      w1, [sp, #0x50]
L0057  tbz      w19, #0, L0064
L0058  cbz      x20, L0079
L0059  ldr      x0, [x20, #0xa0]
L0060  cbz      x0, L0080
L0061  mov      x2, xzr
L0062  bl       BuffManger::RmvBuff
L0063  b        L0052
L0064  cbz      x20, L0078
L0065  ldr      x0, [x20, #0xa0]
L0066  cbz      x0, L0081
L0067  mov      w6, #1
L0068  mov      x2, x20
L0069  mov      w3, wzr
L0070  mov      w4, wzr
L0071  mov      w5, wzr
L0072  mov      x7, xzr
L0073  bl       BuffManger::AddBuff
L0074  b        L0052
L0075  ldr      x1, [x22]
L0076  add      x0, sp, #0x40
L0077  b        L0139
L0078  bl       ext_00011
L0079  bl       ext_00011
L0080  bl       ext_00011
L0081  bl       ext_00011
L0082  b        L0088
L0083  b        L0088
L0084  b        L0088
L0085  b        L0088
L0086  b        L0088
L0087  b        L0088
L0088  mov      x24, x0
L0089  cmp      w1, #1
L0090  b.ne     L0151
L0091  mov      x0, x24
L0092  bl       ext_00129
L0093  ldr      x23, [x0]
L0094  bl       ext_00130
L0095  ldr      x1, [x22]
L0096  add      x0, sp, #0x40
L0097  bl       ext_00205
L0098  cbnz     x23, L0153
L0099  adrp     x23, ext_00202
L0100  adrp     x8, ext_00202
L0101  ldr      w9, [x21, #0x24]
L0102  ldr      x23, [x23, #0x4d0]
L0103  ldr      x8, [x8, #0x4e0]
L0104  cmp      w9, #2
L0105  b.ne     L0140
L0106  ldr      x0, [x21, #0x28]
L0107  cbz      x0, L0150
L0108  ldr      x1, [x8]
L0109  add      x8, sp, #8
L0110  bl       ext_00203
L0111  ldur     q0, [sp, #8]
L0112  ldr      x8, [sp, #0x18]
L0113  str      q0, [sp, #0x20]
L0114  str      x8, [sp, #0x30]
L0115  ldr      x1, [x23]
L0116  add      x0, sp, #0x20
L0117  bl       ext_00204
L0118  tbz      w0, #0, L0137
L0119  ldr      w1, [sp, #0x30]
L0120  tbz      w19, #0, L0127
L0121  cbz      x20, L0147
L0122  ldr      x0, [x20, #0x228]
L0123  cbz      x0, L0148
L0124  mov      x2, xzr
L0125  bl       SkillCaster::StopAttachSkill
L0126  b        L0115
L0127  cbz      x20, L0146
L0128  ldr      x0, [x20, #0x228]
L0129  cbz      x0, L0149
L0130  mov      w3, #1
L0131  mov      x2, xzr
L0132  mov      w4, wzr
L0133  mov      x5, xzr
L0134  mov      x6, xzr
L0135  bl       SkillCaster::PlaySkill
L0136  b        L0115
L0137  ldr      x1, [x22]
L0138  add      x0, sp, #0x20
L0139  bl       ext_00205
L0140  ldp      x19, x30, [sp, #0x90]
L0141  ldp      x21, x20, [sp, #0x80]
L0142  ldp      x23, x22, [sp, #0x70]
L0143  ldr      x24, [sp, #0x60]
L0144  add      sp, sp, #0xa0
L0145  ret
L0146  bl       ext_00011
L0147  bl       ext_00011
L0148  bl       ext_00011
L0149  bl       ext_00011
L0150  bl       ext_00011
L0151  mov      x23, xzr
L0152  b        L0160
L0153  mov      x0, x23
L0154  bl       ext_00131
L0155  b        L0168
L0156  b        L0168
L0157  b        L0168
L0158  b        L0168
L0159  mov      x24, x0
L0160  ldr      x1, [x22]
L0161  add      x0, sp, #0x40
L0162  bl       ext_00205
L0163  cbz      x23, L0188
L0164  mov      x0, x23
L0165  bl       ext_00131
L0166  b        L0168
L0167  b        L0168
L0168  mov      x24, x0
L0169  cmp      w1, #1
L0170  b.ne     L0181
L0171  mov      x0, x24
L0172  bl       ext_00129
L0173  ldr      x19, [x0]
L0174  bl       ext_00130
L0175  ldr      x1, [x22]
L0176  add      x0, sp, #0x20
L0177  bl       ext_00205
L0178  cbz      x19, L0140
L0179  mov      x0, x19
L0180  bl       ext_00131
L0181  mov      x19, xzr
L0182  b        L0184
L0183  mov      x24, x0
L0184  ldr      x1, [x22]
L0185  add      x0, sp, #0x20
L0186  bl       ext_00205
L0187  cbnz     x19, L0190
L0188  mov      x0, x24
L0189  bl       ext_00132
L0190  mov      x0, x19
L0191  bl       ext_00131
L0192  bl       ext_00133

; 101649  GPSkillAddBuffToDesignatedOccupation::RandomAdd(isRemove)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9bc]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xea0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xea8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x9bc]
L0025  tbz      w19, #0, L0028
L0026  ldr      x1, [x20, #0x38]
L0027  b        L0076
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0xea8]
L0030  adrp     x21, ext_00001
L0031  ldr      x0, [x8]
L0032  ldr      x21, [x21, #0xea0]
L0033  bl       ext_00004
L0034  ldr      x1, [x21]
L0035  mov      x21, x0
L0036  bl       ext_00055
L0037  ldr      x9, [x20, #0x10]
L0038  cbz      x9, L0082
L0039  ldr      x8, [x9, #0x28]
L0040  cbz      x8, L0082
L0041  ldr      x9, [x9, #0x30]
L0042  cbz      x9, L0082
L0043  cbz      x21, L0082
L0044  adrp     x23, ext_00137
L0045  ldr      x23, [x23, #0x70]
L0046  ldr      x1, [x8, #0x40]
L0047  ldr      x22, [x9, #0x30]
L0048  mov      x0, x21
L0049  ldr      x2, [x23]
L0050  bl       ext_00155
L0051  ldr      x2, [x23]
L0052  mov      x0, x21
L0053  mov      x1, x22
L0054  bl       ext_00155
L0055  ldr      x8, [x20, #0x10]
L0056  cbz      x8, L0082
L0057  ldr      x8, [x8, #0x10]
L0058  cbz      x8, L0082
L0059  ldr      x8, [x8, #0x10]
L0060  cbz      x8, L0082
L0061  ldr      x0, [x8, #0x30]
L0062  cbz      x0, L0082
L0063  ldr      w8, [x21, #0x18]
L0064  adrp     x22, ext_00001
L0065  ldr      x22, [x22, #0xcb8]
L0066  mov      w1, wzr
L0067  sub      w2, w8, #1
L0068  mov      x3, xzr
L0069  bl       TSRandom::Next
L0070  ldr      x2, [x22]
L0071  mov      w1, w0
L0072  mov      x0, x21
L0073  bl       ext_00039
L0074  mov      x1, x0
L0075  str      x0, [x20, #0x38]
L0076  and      w2, w19, #1
L0077  mov      x0, x20
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldp      x23, x22, [sp], #0x30
L0081  b        GPSkillAddBuffToDesignatedOccupation::Trigger
L0082  bl       ext_00011

; 101650  GPSkillAddBuffToDesignatedOccupation::AddByProfession(professionID, isRemove)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x9bd]
L0007  mov      w23, w2
L0008  mov      w19, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe68]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x9bd]
L0022  ldr      x8, [x20, #0x10]
L0023  cbz      x8, L0075
L0024  ldr      x8, [x8, #0x28]
L0025  cbz      x8, L0075
L0026  ldr      x21, [x8, #0x80]
L0027  cbz      x21, L0075
L0028  ldr      w8, [x21, #0x18]
L0029  cmp      w8, #1
L0030  b.lt     L0069
L0031  adrp     x25, ext_00191
L0032  adrp     x26, ext_00191
L0033  ldr      x25, [x25, #0xe70]
L0034  ldr      x26, [x26, #0xe68]
L0035  mov      w22, wzr
L0036  and      w23, w23, #1
L0037  ldr      x0, [x25]
L0038  bl       ext_00030
L0039  ldr      x2, [x26]
L0040  mov      x24, x0
L0041  mov      x0, x21
L0042  mov      w1, w22
L0043  bl       ext_00039
L0044  cbz      x0, L0075
L0045  ldr      x8, [x0]
L0046  ldp      x9, x1, [x8, #0x1a8]
L0047  blr      x9
L0048  cbz      x24, L0075
L0049  mov      w1, w0
L0050  mov      x0, x24
L0051  mov      x2, xzr
L0052  bl       HeroConfigMgr::GetHeroConfig
L0053  cbz      x0, L0065
L0054  ldr      w8, [x0, #0x20]
L0055  cmp      w8, w19
L0056  b.ne     L0065
L0057  ldr      x2, [x26]
L0058  mov      x0, x21
L0059  mov      w1, w22
L0060  bl       ext_00039
L0061  mov      x1, x0
L0062  mov      x0, x20
L0063  mov      w2, w23
L0064  bl       GPSkillAddBuffToDesignatedOccupation::Trigger
L0065  ldr      w8, [x21, #0x18]
L0066  add      w22, w22, #1
L0067  cmp      w22, w8
L0068  b.lt     L0037
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldr      x26, [sp], #0x50
L0074  ret
L0075  bl       ext_00011

; 101651  GPSkillAddBuffToDesignatedOccupation::AddOrRemoveCache(isRemove)
L0000  sub      sp, sp, #0x80
L0001  stp      x21, x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9be]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x500]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x528]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9be]
L0016  ldr      w8, [x19, #0x20]
L0017  cmp      w8, #9
L0018  b.hi     L0093
L0019  cmp      w8, #6
L0020  b.eq     L0093
L0021  tbz      w20, #0, L0042
L0022  ldr      x8, [x19, #0x10]
L0023  cbz      x8, L0097
L0024  ldr      x8, [x8, #0x58]
L0025  cbz      x8, L0097
L0026  ldr      x0, [x8, #0x58]
L0027  ldr      x8, [x19, #0x50]
L0028  ldr      q0, [x19, #0x40]
L0029  str      x8, [sp, #0x30]
L0030  str      q0, [sp, #0x20]
L0031  cbz      x0, L0097
L0032  adrp     x8, ext_00202
L0033  ldr      x8, [x8, #0x528]
L0034  ldr      q0, [sp, #0x20]
L0035  ldr      x9, [sp, #0x30]
L0036  add      x1, sp, #0x40
L0037  ldr      x2, [x8]
L0038  str      q0, [sp, #0x40]
L0039  str      x9, [sp, #0x50]
L0040  bl       ext_00475
L0041  b        L0093
L0042  ldr      x9, [x19, #0x28]
L0043  mov      w11, #1
L0044  str      x9, [x19, #0x40]!
L0045  ldur     w10, [x19, #-0x1c]
L0046  ldur     x9, [x19, #-0x30]
L0047  str      w11, [x19, #8]
L0048  strb     w8, [x19, #0x14]
L0049  strb     w10, [x19, #0xc]
L0050  cbz      x9, L0097
L0051  ldr      x8, [x9, #0x58]
L0052  cbz      x8, L0097
L0053  ldr      x0, [x8, #0x58]
L0054  ldr      x8, [x19, #0x10]
L0055  ldr      q0, [x19]
L0056  str      x8, [sp, #0x10]
L0057  str      q0, [sp]
L0058  cbz      x0, L0097
L0059  ldr      q0, [sp]
L0060  ldr      x8, [sp, #0x10]
L0061  adrp     x9, ext_00202
L0062  ldr      x9, [x9, #0x500]
L0063  str      q0, [sp, #0x20]
L0064  str      x8, [sp, #0x30]
L0065  ldr      w11, [x0, #0x1c]
L0066  ldr      x8, [x0, #0x10]
L0067  ldr      x10, [x9]
L0068  add      w9, w11, #1
L0069  str      w9, [x0, #0x1c]
L0070  cbz      x8, L0097
L0071  ldrsw    x9, [x0, #0x18]
L0072  ldr      w11, [x8, #0x18]
L0073  cmp      w9, w11
L0074  b.hs     L0084
L0075  add      w10, w9, #1
L0076  str      w10, [x0, #0x18]
L0077  ldr      x10, [sp, #0x30]
L0078  ldr      q0, [sp, #0x20]
L0079  mov      w11, #0x18
L0080  madd     x8, x9, x11, x8
L0081  str      x10, [x8, #0x30]
L0082  str      q0, [x8, #0x20]
L0083  b        L0093
L0084  ldr      x8, [x10, #0x20]
L0085  ldr      q0, [sp, #0x20]
L0086  ldr      x9, [sp, #0x30]
L0087  add      x1, sp, #0x40
L0088  ldr      x8, [x8, #0xc0]
L0089  ldr      x2, [x8, #0x70]
L0090  str      q0, [sp, #0x40]
L0091  str      x9, [sp, #0x50]
L0092  bl       ext_00474
L0093  ldp      x19, x30, [sp, #0x70]
L0094  ldp      x21, x20, [sp, #0x60]
L0095  add      sp, sp, #0x80
L0096  ret
L0097  bl       ext_00011

; 101652  GPSkillAddBuffToDesignatedOccupation::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0014
L0003  ldr      x8, [x8, #0x10]
L0004  cbz      x8, L0014
L0005  ldr      x8, [x8, #0x10]
L0006  cbz      x8, L0014
L0007  ldr      x8, [x8, #0x58]
L0008  cbz      x8, L0014
L0009  add      x1, x0, #0x30
L0010  mov      x0, x8
L0011  mov      x2, xzr
L0012  ldr      x30, [sp], #0x10
L0013  b        FTimerMgr::DestroyTimer
L0014  bl       ext_00011

; 101653  GPSkillAddBuffToDesignatedOccupation::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0x9bf]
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
L0018  strb     w8, [x21, #0x9bf]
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
