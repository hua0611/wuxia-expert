; 98316  AIFollowPlaySkillTask::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x78a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x350]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x358]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x78a]
L0014  ldr      x8, [x19, #0x48]
L0015  str      xzr, [x19, #0x40]
L0016  cbz      x8, L0042
L0017  ldp      w2, w9, [x8, #0x18]
L0018  add      w9, w9, #1
L0019  cmp      w2, #1
L0020  stp      wzr, w9, [x8, #0x18]
L0021  b.lt     L0026
L0022  ldr      x0, [x8, #0x10]
L0023  mov      w1, wzr
L0024  mov      x3, xzr
L0025  bl       ext_00059
L0026  ldr      x8, [x19, #0x50]
L0027  cbz      x8, L0042
L0028  ldp      w2, w9, [x8, #0x18]
L0029  add      w9, w9, #1
L0030  cmp      w2, #1
L0031  stp      wzr, w9, [x8, #0x18]
L0032  b.lt     L0039
L0033  ldr      x0, [x8, #0x10]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, wzr
L0036  mov      x3, xzr
L0037  ldr      x20, [sp], #0x20
L0038  b        ext_00059
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldr      x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 98317  AIFollowPlaySkillTask::OnEnter()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x78b]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x360]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x368]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x370]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x378]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xe20]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0x78b]
L0029  ldr      x8, [x19, #0x20]
L0030  cbz      x8, L0039
L0031  adrp     x9, ext_00001
L0032  ldr      x9, [x9, #0xe20]
L0033  ldr      x10, [x8]
L0034  ldr      x9, [x9]
L0035  ldrb     w12, [x10, #0x130]
L0036  ldrb     w11, [x9, #0x130]
L0037  cmp      w12, w11
L0038  b.hs     L0041
L0039  mov      x0, xzr
L0040  b        L0046
L0041  ldr      x10, [x10, #0xc8]
L0042  add      x10, x10, x11, lsl #3
L0043  ldur     x10, [x10, #-8]
L0044  cmp      x10, x9
L0045  csel     x0, x8, xzr, eq
L0046  mov      x1, xzr
L0047  mov      x2, xzr
L0048  str      x0, [x19, #0x40]
L0049  bl       ActorEntity::op_Equality
L0050  tbz      w0, #0, L0057
L0051  ldp      x19, x30, [sp, #0x40]
L0052  ldp      x21, x20, [sp, #0x30]
L0053  ldp      x23, x22, [sp, #0x20]
L0054  ldp      x25, x24, [sp, #0x10]
L0055  ldr      x26, [sp], #0x50
L0056  ret
L0057  ldr      x8, [x19, #0x18]
L0058  cbz      x8, L0283
L0059  ldr      x20, [x8, #0x20]
L0060  cbz      x20, L0283
L0061  adrp     x25, ext_00001
L0062  ldr      x25, [x25, #0x698]
L0063  ldr      x0, [x25]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0067
L0066  bl       ext_00016
L0067  ldr      w8, [x20, #0x18]
L0068  cbz      w8, L0284
L0069  add      x0, x20, #0x20
L0070  mov      x1, xzr
L0071  bl       FP::AsInt
L0072  ldr      x8, [x19, #0x18]
L0073  cbz      x8, L0283
L0074  ldr      x8, [x8, #0x20]
L0075  cbz      x8, L0283
L0076  ldr      w9, [x8, #0x18]
L0077  cmp      w9, #1
L0078  b.ls     L0284
L0079  mov      w20, w0
L0080  add      x0, x8, #0x28
L0081  mov      x1, xzr
L0082  bl       FP::AsInt
L0083  ldr      x8, [x19, #0x18]
L0084  cbz      x8, L0283
L0085  ldr      x8, [x8, #0x20]
L0086  cbz      x8, L0283
L0087  ldr      w9, [x8, #0x18]
L0088  cmp      w9, #2
L0089  b.ls     L0284
L0090  adrp     x24, ext_00137
L0091  adrp     x23, ext_00137
L0092  ldr      x24, [x24, #0x370]
L0093  ldr      x23, [x23, #0x378]
L0094  cbz      w20, L0127
L0095  mov      w22, w0
L0096  ldr      x0, [x24]
L0097  ldr      x26, [x8, #0x30]
L0098  bl       ext_00004
L0099  mov      x1, xzr
L0100  mov      x21, x0
L0101  bl       ext_00015
L0102  cbz      x21, L0283
L0103  stp      w20, w22, [x21, #0x10]
L0104  str      x26, [x21, #0x18]
L0105  ldr      x0, [x19, #0x48]
L0106  cbz      x0, L0283
L0107  ldr      w10, [x0, #0x1c]
L0108  ldr      x8, [x0, #0x10]
L0109  ldr      x9, [x23]
L0110  add      w10, w10, #1
L0111  str      w10, [x0, #0x1c]
L0112  cbz      x8, L0283
L0113  ldrsw    x10, [x0, #0x18]
L0114  ldr      w11, [x8, #0x18]
L0115  cmp      w10, w11
L0116  b.hs     L0122
L0117  add      w9, w10, #1
L0118  add      x8, x8, x10, lsl #3
L0119  str      w9, [x0, #0x18]
L0120  str      x21, [x8, #0x20]
L0121  b        L0127
L0122  ldr      x8, [x9, #0x20]
L0123  mov      x1, x21
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  bl       ext_00075
L0127  ldr      x8, [x19, #0x18]
L0128  cbz      x8, L0283
L0129  ldr      x20, [x8, #0x20]
L0130  cbz      x20, L0283
L0131  ldr      x0, [x25]
L0132  ldr      w8, [x0, #0xe0]
L0133  cbnz     w8, L0135
L0134  bl       ext_00016
L0135  ldr      w8, [x20, #0x18]
L0136  cmp      w8, #3
L0137  b.ls     L0284
L0138  add      x0, x20, #0x38
L0139  mov      x1, xzr
L0140  bl       FP::AsInt
L0141  ldr      x8, [x19, #0x18]
L0142  cbz      x8, L0283
L0143  ldr      x8, [x8, #0x20]
L0144  cbz      x8, L0283
L0145  ldr      w9, [x8, #0x18]
L0146  cmp      w9, #4
L0147  b.ls     L0284
L0148  mov      w20, w0
L0149  add      x0, x8, #0x40
L0150  mov      x1, xzr
L0151  bl       FP::AsInt
L0152  ldr      x8, [x19, #0x18]
L0153  cbz      x8, L0283
L0154  ldr      x8, [x8, #0x20]
L0155  cbz      x8, L0283
L0156  ldr      w9, [x8, #0x18]
L0157  cmp      w9, #5
L0158  b.ls     L0284
L0159  cbz      w20, L0192
L0160  mov      w22, w0
L0161  ldr      x0, [x24]
L0162  ldr      x26, [x8, #0x48]
L0163  bl       ext_00004
L0164  mov      x1, xzr
L0165  mov      x21, x0
L0166  bl       ext_00015
L0167  cbz      x21, L0283
L0168  stp      w20, w22, [x21, #0x10]
L0169  str      x26, [x21, #0x18]
L0170  ldr      x0, [x19, #0x48]
L0171  cbz      x0, L0283
L0172  ldr      w10, [x0, #0x1c]
L0173  ldr      x8, [x0, #0x10]
L0174  ldr      x9, [x23]
L0175  add      w10, w10, #1
L0176  str      w10, [x0, #0x1c]
L0177  cbz      x8, L0283
L0178  ldrsw    x10, [x0, #0x18]
L0179  ldr      w11, [x8, #0x18]
L0180  cmp      w10, w11
L0181  b.hs     L0187
L0182  add      w9, w10, #1
L0183  add      x8, x8, x10, lsl #3
L0184  str      w9, [x0, #0x18]
L0185  str      x21, [x8, #0x20]
L0186  b        L0192
L0187  ldr      x8, [x9, #0x20]
L0188  mov      x1, x21
L0189  ldr      x8, [x8, #0xc0]
L0190  ldr      x2, [x8, #0x70]
L0191  bl       ext_00075
L0192  ldr      x8, [x19, #0x18]
L0193  cbz      x8, L0283
L0194  ldr      x20, [x8, #0x20]
L0195  cbz      x20, L0283
L0196  ldr      x0, [x25]
L0197  ldr      w8, [x0, #0xe0]
L0198  cbnz     w8, L0200
L0199  bl       ext_00016
L0200  ldr      w8, [x20, #0x18]
L0201  cmp      w8, #6
L0202  b.ls     L0284
L0203  add      x0, x20, #0x50
L0204  mov      x1, xzr
L0205  bl       FP::AsInt
L0206  ldr      x8, [x19, #0x18]
L0207  cbz      x8, L0283
L0208  ldr      x8, [x8, #0x20]
L0209  cbz      x8, L0283
L0210  ldr      w9, [x8, #0x18]
L0211  cmp      w9, #7
L0212  b.ls     L0284
L0213  mov      w20, w0
L0214  add      x0, x8, #0x58
L0215  mov      x1, xzr
L0216  bl       FP::AsInt
L0217  ldr      x8, [x19, #0x18]
L0218  cbz      x8, L0283
L0219  ldr      x8, [x8, #0x20]
L0220  cbz      x8, L0283
L0221  ldr      w9, [x8, #0x18]
L0222  cmp      w9, #8
L0223  b.ls     L0284
L0224  cbz      w20, L0257
L0225  mov      w22, w0
L0226  ldr      x0, [x24]
L0227  ldr      x25, [x8, #0x60]
L0228  bl       ext_00004
L0229  mov      x1, xzr
L0230  mov      x21, x0
L0231  bl       ext_00015
L0232  cbz      x21, L0283
L0233  stp      w20, w22, [x21, #0x10]
L0234  str      x25, [x21, #0x18]
L0235  ldr      x0, [x19, #0x48]
L0236  cbz      x0, L0283
L0237  ldr      w10, [x0, #0x1c]
L0238  ldr      x8, [x0, #0x10]
L0239  ldr      x9, [x23]
L0240  add      w10, w10, #1
L0241  str      w10, [x0, #0x1c]
L0242  cbz      x8, L0283
L0243  ldrsw    x10, [x0, #0x18]
L0244  ldr      w11, [x8, #0x18]
L0245  cmp      w10, w11
L0246  b.hs     L0252
L0247  add      w9, w10, #1
L0248  add      x8, x8, x10, lsl #3
L0249  str      w9, [x0, #0x18]
L0250  str      x21, [x8, #0x20]
L0251  b        L0257
L0252  ldr      x8, [x9, #0x20]
L0253  mov      x1, x21
L0254  ldr      x8, [x8, #0xc0]
L0255  ldr      x2, [x8, #0x70]
L0256  bl       ext_00075
L0257  ldr      x8, [x19, #0x20]
L0258  cbz      x8, L0283
L0259  ldr      x8, [x8, #0x10]
L0260  cbz      x8, L0283
L0261  adrp     x9, ext_00137
L0262  ldr      x9, [x9, #0x368]
L0263  adrp     x21, ext_00137
L0264  ldr      x20, [x8, #0x78]
L0265  ldr      x0, [x9]
L0266  ldr      x21, [x21, #0x360]
L0267  bl       ext_00004
L0268  ldr      x2, [x21]
L0269  mov      x1, x19
L0270  mov      x3, xzr
L0271  mov      x21, x0
L0272  bl       ext_00180
L0273  cbz      x20, L0283
L0274  mov      x0, x20
L0275  mov      x1, x21
L0276  ldp      x19, x30, [sp, #0x40]
L0277  ldp      x21, x20, [sp, #0x30]
L0278  ldp      x23, x22, [sp, #0x20]
L0279  ldp      x25, x24, [sp, #0x10]
L0280  mov      x2, xzr
L0281  ldr      x26, [sp], #0x50
L0282  b        BattleLevelLogic::AddPlaySkillAction
L0283  bl       ext_00011
L0284  bl       ext_00012

; 98318  AIFollowPlaySkillTask::ActorPlaySkill(actor, skillId)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x78c]
L0007  mov      w19, w2
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x380]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x388]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x390]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x398]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0x78c]
L0025  ldr      x0, [x20, #0x40]
L0026  mov      x1, xzr
L0027  bl       ActorEntityHelper::IsDied
L0028  tbnz     w0, #0, L0113
L0029  cbz      x21, L0112
L0030  mov      x0, x21
L0031  mov      x1, xzr
L0032  bl       ActorEntity::get_ActorID
L0033  ldr      x8, [x20, #0x40]
L0034  cbz      x8, L0112
L0035  mov      w21, w0
L0036  mov      x0, x8
L0037  mov      x1, xzr
L0038  bl       ActorEntity::get_ActorID
L0039  cmp      w21, w0
L0040  b.eq     L0113
L0041  ldr      x0, [x20, #0x48]
L0042  cbz      x0, L0112
L0043  adrp     x25, ext_00137
L0044  adrp     x26, ext_00137
L0045  adrp     x27, ext_00137
L0046  ldr      x25, [x25, #0x398]
L0047  ldr      x26, [x26, #0x380]
L0048  ldr      x27, [x27, #0x388]
L0049  mov      w21, wzr
L0050  ldr      w8, [x0, #0x18]
L0051  cmp      w21, w8
L0052  b.ge     L0113
L0053  ldr      x2, [x25]
L0054  mov      w1, w21
L0055  bl       ext_00039
L0056  cbz      x0, L0112
L0057  ldr      w8, [x0, #0x10]
L0058  mov      x22, x0
L0059  cmp      w8, w19
L0060  b.ne     L0109
L0061  ldr      w8, [x22, #0x14]
L0062  subs     w8, w8, #1
L0063  b.lt     L0109
L0064  ldr      x9, [x20, #0x40]
L0065  cbz      x9, L0112
L0066  ldr      x9, [x9, #0x248]
L0067  cbz      x9, L0112
L0068  ldr      x9, [x9, #0x30]
L0069  cbz      x9, L0112
L0070  ldr      w10, [x9, #0x18]
L0071  cmp      w8, w10
L0072  b.hs     L0119
L0073  add      x8, x9, w8, sxtw #2
L0074  ldr      w24, [x8, #0x20]
L0075  cbz      w24, L0109
L0076  ldr      x0, [x26]
L0077  bl       ext_00004
L0078  mov      x1, xzr
L0079  mov      x23, x0
L0080  bl       ext_00015
L0081  cbz      x23, L0112
L0082  ldr      x2, [x22, #0x18]
L0083  ldr      x1, [x20, #0x40]
L0084  mov      x0, x23
L0085  mov      w3, w24
L0086  bl       ActorTriggerFollowPlaySkillHandle::Init
L0087  ldr      x0, [x20, #0x50]
L0088  cbz      x0, L0112
L0089  ldr      w10, [x0, #0x1c]
L0090  ldr      x8, [x0, #0x10]
L0091  ldr      x9, [x27]
L0092  add      w10, w10, #1
L0093  str      w10, [x0, #0x1c]
L0094  cbz      x8, L0112
L0095  ldrsw    x10, [x0, #0x18]
L0096  ldr      w11, [x8, #0x18]
L0097  cmp      w10, w11
L0098  b.hs     L0104
L0099  add      w9, w10, #1
L0100  add      x8, x8, x10, lsl #3
L0101  str      w9, [x0, #0x18]
L0102  str      x23, [x8, #0x20]
L0103  b        L0109
L0104  ldr      x8, [x9, #0x20]
L0105  mov      x1, x23
L0106  ldr      x8, [x8, #0xc0]
L0107  ldr      x2, [x8, #0x70]
L0108  bl       ext_00075
L0109  ldr      x0, [x20, #0x48]
L0110  add      w21, w21, #1
L0111  cbnz     x0, L0050
L0112  bl       ext_00011
L0113  ldp      x19, x30, [sp, #0x40]
L0114  ldp      x21, x20, [sp, #0x30]
L0115  ldp      x23, x22, [sp, #0x20]
L0116  ldp      x25, x24, [sp, #0x10]
L0117  ldp      x27, x26, [sp], #0x50
L0118  ret
L0119  bl       ext_00012

; 98319  AIFollowPlaySkillTask::OnExit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x78d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0026
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x360]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x368]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x350]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x358]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x3a0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x3a8]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0x78d]
L0026  ldr      x0, [x19, #0x40]
L0027  mov      x1, xzr
L0028  mov      x2, xzr
L0029  bl       ActorEntity::op_Equality
L0030  tbnz     w0, #0, L0093
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0096
L0033  ldr      x8, [x8, #0x10]
L0034  cbz      x8, L0096
L0035  ldr      x20, [x8, #0x78]
L0036  cbz      x20, L0052
L0037  adrp     x8, ext_00137
L0038  ldr      x8, [x8, #0x368]
L0039  adrp     x21, ext_00137
L0040  ldr      x0, [x8]
L0041  ldr      x21, [x21, #0x360]
L0042  bl       ext_00004
L0043  ldr      x2, [x21]
L0044  mov      x1, x19
L0045  mov      x3, xzr
L0046  mov      x21, x0
L0047  bl       ext_00180
L0048  mov      x0, x20
L0049  mov      x1, x21
L0050  mov      x2, xzr
L0051  bl       BattleLevelLogic::RemovePlaySkillAction
L0052  ldr      x0, [x19, #0x50]
L0053  cbz      x0, L0096
L0054  adrp     x21, ext_00137
L0055  ldr      x21, [x21, #0x3a8]
L0056  mov      w20, wzr
L0057  ldr      w8, [x0, #0x18]
L0058  cmp      w20, w8
L0059  b.ge     L0069
L0060  ldr      x2, [x21]
L0061  mov      w1, w20
L0062  bl       ext_00039
L0063  cbz      x0, L0096
L0064  bl       ActorTriggerFollowPlaySkillHandle::Ondestroy
L0065  ldr      x0, [x19, #0x50]
L0066  add      w20, w20, #1
L0067  cbnz     x0, L0057
L0068  b        L0096
L0069  ldr      x8, [x19, #0x48]
L0070  cbz      x8, L0096
L0071  ldp      w2, w9, [x8, #0x18]
L0072  add      w9, w9, #1
L0073  cmp      w2, #1
L0074  stp      wzr, w9, [x8, #0x18]
L0075  b.lt     L0082
L0076  ldr      x0, [x8, #0x10]
L0077  mov      w1, wzr
L0078  mov      x3, xzr
L0079  bl       ext_00059
L0080  ldr      x0, [x19, #0x50]
L0081  cbz      x0, L0096
L0082  ldp      w2, w8, [x0, #0x18]
L0083  add      w8, w8, #1
L0084  cmp      w2, #1
L0085  stp      wzr, w8, [x0, #0x18]
L0086  b.lt     L0093
L0087  ldr      x0, [x0, #0x10]
L0088  ldp      x19, x30, [sp, #0x10]
L0089  mov      w1, wzr
L0090  mov      x3, xzr
L0091  ldp      x21, x20, [sp], #0x20
L0092  b        ext_00059
L0093  ldp      x19, x30, [sp, #0x10]
L0094  ldp      x21, x20, [sp], #0x20
L0095  ret
L0096  bl       ext_00011

; 98320  AIFollowPlaySkillTask::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00137
L0006  adrp     x20, ext_00137
L0007  adrp     x22, ext_00137
L0008  adrp     x21, ext_00137
L0009  ldrb     w8, [x23, #0x78e]
L0010  ldr      x24, [x24, #0x3b0]
L0011  ldr      x20, [x20, #0x3b8]
L0012  ldr      x22, [x22, #0x3c0]
L0013  ldr      x21, [x21, #0x3c8]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x3c8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x3b8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x3b0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0x3c0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0x78e]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x2, [x20]
L0033  mov      w1, #3
L0034  mov      x20, x0
L0035  bl       ext_00073
L0036  str      x20, [x19, #0x48]
L0037  ldr      x0, [x22]
L0038  bl       ext_00004
L0039  ldr      x2, [x21]
L0040  mov      w1, #3
L0041  mov      x20, x0
L0042  bl       ext_00073
L0043  str      x20, [x19, #0x50]
L0044  mov      x0, x19
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldp      x23, x22, [sp, #0x10]
L0048  ldr      x24, [sp], #0x40
L0049  b        AIBaseTask::.ctor
