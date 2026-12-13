; 100192  SkillRepeatTranslateHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00336
L0005  adrp     x23, ext_00332
L0006  adrp     x21, ext_00332
L0007  adrp     x22, ext_00001
L0008  ldrb     w8, [x24, #0x4e]
L0009  ldr      x23, [x23, #0x3a8]
L0010  ldr      x21, [x21, #0x3b0]
L0011  ldr      x22, [x22, #0x698]
L0012  mov      x20, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0029
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x3b0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x3a8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x3b8]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x24, #0x4e]
L0029  ldr      x0, [x23]
L0030  adrp     x23, ext_00332
L0031  ldr      x23, [x23, #0x3b8]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x21, x0
L0035  bl       ext_00055
L0036  str      x21, [x19, #0x90]
L0037  ldr      x0, [x22]
L0038  ldr      w8, [x0, #0xe0]
L0039  cbnz     w8, L0041
L0040  bl       ext_00016
L0041  mov      w0, wzr
L0042  mov      x1, xzr
L0043  bl       FP::op_Implicit
L0044  str      x0, [x19, #0xc0]
L0045  mov      w0, wzr
L0046  mov      x1, xzr
L0047  bl       FP::op_Implicit
L0048  str      x0, [x19, #0xc8]
L0049  ldr      x2, [x23]
L0050  mov      x0, x19
L0051  mov      x1, x20
L0052  bl       ext_00335
L0053  cbz      x20, L0099
L0054  ldr      x8, [x20, #0x58]
L0055  cbz      x8, L0099
L0056  ldr      w9, [x8, #0x10]
L0057  str      w9, [x19, #0x88]
L0058  ldrb     w9, [x8, #0x18]
L0059  strb     w9, [x19, #0x98]
L0060  ldr      x8, [x8, #0x20]
L0061  str      x8, [x19, #0xa0]
L0062  ldr      x8, [x20, #0x58]
L0063  cbz      x8, L0099
L0064  ldr      x8, [x8, #0x40]
L0065  str      x8, [x19, #0x70]
L0066  ldr      x8, [x20, #0x58]
L0067  cbz      x8, L0099
L0068  ldr      x8, [x8, #0x48]
L0069  str      x8, [x19, #0x78]
L0070  ldr      x8, [x20, #0x58]
L0071  cbz      x8, L0099
L0072  ldr      x21, [x8, #0x50]
L0073  mov      w0, wzr
L0074  mov      x1, xzr
L0075  str      x21, [x19, #0x80]
L0076  bl       FP::op_Implicit
L0077  mov      x1, x0
L0078  mov      x0, x21
L0079  mov      x2, xzr
L0080  bl       FP::op_LessThanOrEqual
L0081  tbz      w0, #0, L0090
L0082  ldr      x0, [x22]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0086
L0085  bl       ext_00016
L0086  mov      w0, #1
L0087  mov      x1, xzr
L0088  bl       FP::op_Implicit
L0089  str      x0, [x19, #0x80]
L0090  ldr      x8, [x20, #0x58]
L0091  cbz      x8, L0099
L0092  ldr      w8, [x8, #0x14]
L0093  str      w8, [x19, #0x8c]
L0094  ldp      x19, x30, [sp, #0x30]
L0095  ldp      x21, x20, [sp, #0x20]
L0096  ldp      x23, x22, [sp, #0x10]
L0097  ldr      x24, [sp], #0x40
L0098  ret
L0099  bl       ext_00011

; 100193  SkillRepeatTranslateHandle::OnDestroy()
L0000  b        SkillRepeatTranslateHandle::StopAll

; 100194  SkillRepeatTranslateHandle::OnShootTarget(caster, shootData, skillGid)
L0000  sub      sp, sp, #0x120
L0001  stp      x28, x27, [sp, #0xc0]
L0002  stp      x26, x25, [sp, #0xd0]
L0003  stp      x24, x23, [sp, #0xe0]
L0004  stp      x22, x21, [sp, #0xf0]
L0005  stp      x20, x19, [sp, #0x100]
L0006  stp      x29, x30, [sp, #0x110]
L0007  adrp     x22, ext_00336
L0008  ldrb     w8, [x22, #0x4f]
L0009  mov      x21, x2
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0051
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x3e8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x3c8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x3f0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x3d8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x178]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x180]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x3e0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00332
L0041  ldr      x0, [x0, #0x3f8]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00001
L0044  ldr      x0, [x0, #0x688]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x400]
L0048  bl       ext_00002
L0049  mov      w8, #1
L0050  strb     w8, [x22, #0x4f]
L0051  stp      xzr, xzr, [sp, #0xa8]
L0052  str      xzr, [sp, #0xa0]
L0053  ldr      w8, [x19, #0x88]
L0054  cmp      w8, #2
L0055  b.ne     L0289
L0056  cbz      x21, L0329
L0057  ldr      x21, [x21, #0x10]
L0058  cbz      x21, L0329
L0059  ldr      w26, [x21, #0x18]
L0060  cmp      w26, #1
L0061  b.lt     L0289
L0062  adrp     x27, ext_00332
L0063  adrp     x28, ext_00001
L0064  adrp     x29, ext_00332
L0065  ldr      x27, [x27, #0x180]
L0066  ldr      x28, [x28, #0x698]
L0067  ldr      x29, [x29, #0x3e0]
L0068  mov      w22, wzr
L0069  ldr      x2, [x27]
L0070  mov      x0, x21
L0071  mov      w1, w22
L0072  bl       ext_00039
L0073  cbz      x0, L0329
L0074  ldr      x23, [x0, #0x28]
L0075  mov      x1, xzr
L0076  mov      x0, x23
L0077  bl       ActorEntityHelper::IsDied
L0078  tbnz     w0, #0, L0286
L0079  cbz      x23, L0329
L0080  ldr      x8, [x23]
L0081  mov      x0, x23
L0082  ldp      x9, x1, [x8, #0x1f8]
L0083  blr      x9
L0084  tbz      w0, #0, L0286
L0085  ldr      x0, [x23, #0xa0]
L0086  cbz      x0, L0329
L0087  mov      x1, xzr
L0088  bl       BuffManger::CheckIsInControlCD
L0089  tbnz     w0, #0, L0286
L0090  ldr      x8, [x23, #0x188]
L0091  cbz      x8, L0329
L0092  ldr      x8, [x8, #0x28]
L0093  cbz      x8, L0329
L0094  ldr      x0, [x28]
L0095  ldr      x24, [x8, #0x1b8]
L0096  ldr      w9, [x0, #0xe0]
L0097  cbnz     w9, L0100
L0098  bl       ext_00016
L0099  ldr      x0, [x28]
L0100  ldr      x8, [x0, #0xb8]
L0101  mov      x0, x24
L0102  mov      x2, xzr
L0103  ldr      x1, [x8, #0x18]
L0104  bl       FP::op_GreaterThanOrEqual
L0105  tbnz     w0, #0, L0286
L0106  ldr      x0, [x19, #0x90]
L0107  cbz      x0, L0329
L0108  mov      w24, wzr
L0109  ldr      w8, [x0, #0x18]
L0110  cmp      w24, w8
L0111  b.ge     L0136
L0112  ldr      x2, [x29]
L0113  mov      w1, w24
L0114  bl       ext_00039
L0115  cbz      x0, L0329
L0116  ldr      x0, [x0, #0x10]
L0117  cbz      x0, L0329
L0118  mov      x1, xzr
L0119  bl       ActorEntity::get_ActorID
L0120  mov      w25, w0
L0121  mov      x0, x23
L0122  mov      x1, xzr
L0123  bl       ActorEntity::get_ActorID
L0124  cmp      w25, w0
L0125  b.eq     L0130
L0126  ldr      x0, [x19, #0x90]
L0127  add      w24, w24, #1
L0128  cbnz     x0, L0109
L0129  b        L0329
L0130  ldr      x0, [x19, #0x90]
L0131  cbz      x0, L0329
L0132  ldr      x2, [x29]
L0133  mov      w1, w24
L0134  bl       ext_00039
L0135  cbnz     x0, L0286
L0136  adrp     x8, ext_00332
L0137  ldr      x8, [x8, #0x3c8]
L0138  ldr      x0, [x8]
L0139  bl       ext_00030
L0140  cbz      x0, L0329
L0141  adrp     x8, ext_00332
L0142  ldr      x8, [x8, #0x3e8]
L0143  ldr      x1, [x8]
L0144  bl       ext_00058
L0145  ldr      x8, [x19, #0x90]
L0146  cbz      x8, L0329
L0147  adrp     x10, ext_00332
L0148  ldr      w11, [x8, #0x1c]
L0149  ldr      x9, [x8, #0x10]
L0150  ldr      x10, [x10, #0x3f0]
L0151  add      w11, w11, #1
L0152  ldr      x10, [x10]
L0153  str      w11, [x8, #0x1c]
L0154  cbz      x9, L0329
L0155  ldrsw    x11, [x8, #0x18]
L0156  ldr      w12, [x9, #0x18]
L0157  mov      x24, x0
L0158  cmp      w11, w12
L0159  b.hs     L0166
L0160  add      w10, w11, #1
L0161  add      x9, x9, x11, lsl #3
L0162  str      w10, [x8, #0x18]
L0163  str      x24, [x9, #0x20]
L0164  cbnz     x24, L0173
L0165  b        L0329
L0166  ldr      x9, [x10, #0x20]
L0167  mov      x0, x8
L0168  mov      x1, x24
L0169  ldr      x9, [x9, #0xc0]
L0170  ldr      x2, [x9, #0x70]
L0171  bl       ext_00075
L0172  cbz      x24, L0329
L0173  str      x23, [x24, #0x10]
L0174  ldr      x8, [x19, #0x70]
L0175  mov      x0, x23
L0176  mov      x1, xzr
L0177  str      x8, [x24, #0x20]
L0178  ldr      x8, [x19, #0xa0]
L0179  str      x8, [x24, #0x50]
L0180  add      x8, sp, #0x60
L0181  bl       ActorEntity::get_Position
L0182  ldr      q0, [sp, #0x60]
L0183  ldr      x8, [sp, #0x70]
L0184  str      q0, [sp, #0x80]
L0185  str      x8, [sp, #0x90]
L0186  cbz      x20, L0329
L0187  add      x8, sp, #0x48
L0188  mov      x0, x20
L0189  mov      x1, xzr
L0190  bl       ActorEntity::get_Position
L0191  adrp     x9, ext_00001
L0192  ldur     q0, [sp, #0x48]
L0193  ldr      x8, [sp, #0x58]
L0194  ldr      x9, [x9, #0x688]
L0195  str      q0, [sp, #0x60]
L0196  str      x8, [sp, #0x70]
L0197  ldr      x0, [x9]
L0198  ldr      w8, [x0, #0xe0]
L0199  cbnz     w8, L0201
L0200  bl       ext_00016
L0201  ldr      x8, [sp, #0x90]
L0202  ldr      q0, [sp, #0x80]
L0203  ldr      q1, [sp, #0x60]
L0204  ldr      x9, [sp, #0x70]
L0205  str      x8, [sp, #0x40]
L0206  add      x8, sp, #0x48
L0207  add      x0, sp, #0x30
L0208  add      x1, sp, #0x10
L0209  mov      x2, xzr
L0210  str      q0, [sp, #0x30]
L0211  str      q1, [sp, #0x10]
L0212  str      x9, [sp, #0x20]
L0213  bl       TSVector::op_Subtraction
L0214  ldur     q0, [sp, #0x48]
L0215  ldr      x8, [sp, #0x58]
L0216  ldr      x0, [x28]
L0217  str      q0, [sp, #0xa0]
L0218  str      x8, [sp, #0xb0]
L0219  ldr      w8, [x0, #0xe0]
L0220  cbnz     w8, L0222
L0221  bl       ext_00016
L0222  mov      w0, wzr
L0223  mov      x1, xzr
L0224  bl       FP::op_Implicit
L0225  str      x0, [sp, #0xa8]
L0226  ldr      w8, [x19, #0x8c]
L0227  cbz      w8, L0242
L0228  adrp     x9, ext_00001
L0229  ldr      x9, [x9, #0x688]
L0230  cmp      w8, #5
L0231  b.ne     L0258
L0232  ldr      x0, [x9]
L0233  ldr      w8, [x0, #0xe0]
L0234  cbnz     w8, L0238
L0235  mov      x25, x9
L0236  bl       ext_00016
L0237  ldr      x0, [x25]
L0238  ldr      x8, [x0, #0xb8]
L0239  ldr      x9, [x8, #0x78]
L0240  ldur     q0, [x8, #0x68]
L0241  b        L0253
L0242  adrp     x9, ext_00001
L0243  ldr      x9, [x9, #0x688]
L0244  ldr      x0, [x9]
L0245  ldr      w8, [x0, #0xe0]
L0246  cbnz     w8, L0250
L0247  mov      x25, x9
L0248  bl       ext_00016
L0249  ldr      x0, [x25]
L0250  ldr      x8, [x0, #0xb8]
L0251  ldr      x9, [x8, #0x60]
L0252  ldr      q0, [x8, #0x50]
L0253  str      x9, [sp, #0xb0]
L0254  str      q0, [sp, #0xa0]
L0255  ldrb     w8, [x19, #0x98]
L0256  strb     w8, [x24, #0x48]
L0257  b        L0259
L0258  ldr      x0, [x9]
L0259  ldr      w8, [x0, #0xe0]
L0260  cbnz     w8, L0262
L0261  bl       ext_00016
L0262  add      x8, sp, #0x60
L0263  add      x0, sp, #0xa0
L0264  mov      x1, xzr
L0265  bl       TSVector::get_normalized
L0266  ldr      x8, [sp, #0x70]
L0267  ldr      q0, [sp, #0x60]
L0268  str      x8, [sp, #0x90]
L0269  str      q0, [sp, #0x80]
L0270  str      x8, [x24, #0x38]
L0271  stur     q0, [x24, #0x28]
L0272  ldr      x8, [x23, #0xa8]
L0273  str      x8, [x24, #0x18]
L0274  ldr      x0, [x28]
L0275  ldr      w8, [x0, #0xe0]
L0276  cbnz     w8, L0279
L0277  bl       ext_00016
L0278  ldr      x0, [x28]
L0279  ldr      x8, [x0, #0xb8]
L0280  ldr      x8, [x8, #0x30]
L0281  str      x8, [x24, #0x40]
L0282  ldr      x0, [x23, #0xa0]
L0283  cbz      x0, L0329
L0284  mov      x1, xzr
L0285  bl       BuffManger::RecordControlTime
L0286  add      w22, w22, #1
L0287  cmp      w22, w26
L0288  b.ne     L0069
L0289  mov      x20, x19
L0290  ldr      x8, [x20, #0x68]!
L0291  cbz      x8, L0294
L0292  ldrb     w8, [x8, #0x30]
L0293  cbz      w8, L0321
L0294  ldr      x8, [x19, #0x90]
L0295  cbz      x8, L0329
L0296  ldr      w8, [x8, #0x18]
L0297  cmp      w8, #1
L0298  b.lt     L0321
L0299  ldr      x8, [x19, #0x10]
L0300  cbz      x8, L0329
L0301  adrp     x9, ext_00023
L0302  ldr      x9, [x9, #0xb28]
L0303  adrp     x22, ext_00332
L0304  ldr      x21, [x8, #0x58]
L0305  ldr      x0, [x9]
L0306  ldr      x22, [x22, #0x3f8]
L0307  bl       ext_00004
L0308  ldr      x2, [x22]
L0309  mov      x1, x19
L0310  mov      x3, xzr
L0311  mov      x22, x0
L0312  bl       ext_00024
L0313  cbz      x21, L0329
L0314  adrp     x8, ext_00332
L0315  ldr      x8, [x8, #0x400]
L0316  mov      x0, x21
L0317  mov      x1, x20
L0318  mov      x3, x22
L0319  ldr      x2, [x8]
L0320  bl       FTimerMgr::CreateLoopFrameTimer
L0321  ldp      x29, x30, [sp, #0x110]
L0322  ldp      x20, x19, [sp, #0x100]
L0323  ldp      x22, x21, [sp, #0xf0]
L0324  ldp      x24, x23, [sp, #0xe0]
L0325  ldp      x26, x25, [sp, #0xd0]
L0326  ldp      x28, x27, [sp, #0xc0]
L0327  add      sp, sp, #0x120
L0328  ret
L0329  bl       ext_00011

; 100195  SkillRepeatTranslateHandle::OnSelfTrigger(caster, skillGid)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x50]
L0005  mov      w19, w2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x410]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x50]
L0014  ldr      x8, [x21, #0x60]
L0015  cbz      x8, L0035
L0016  ldr      w9, [x8, #0x28]
L0017  cmp      w9, #1
L0018  b.ne     L0031
L0019  ldr      x1, [x8, #0x58]
L0020  cbz      x1, L0035
L0021  ldr      w8, [x1, #0x14]
L0022  cmp      w8, #6
L0023  b.ne     L0031
L0024  mov      x0, x20
L0025  mov      w2, w19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x3, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        SkillTranslateHandle::OnStartFlashForward
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldr      x22, [sp], #0x30
L0034  ret
L0035  bl       ext_00011

; 100196  SkillRepeatTranslateHandle::OnHitScene(caster, triggerData, skillGid)
L0000  sub      sp, sp, #0x180
L0001  stp      x28, x27, [sp, #0x120]
L0002  stp      x26, x25, [sp, #0x130]
L0003  stp      x24, x23, [sp, #0x140]
L0004  stp      x22, x21, [sp, #0x150]
L0005  stp      x20, x19, [sp, #0x160]
L0006  stp      x29, x30, [sp, #0x170]
L0007  adrp     x24, ext_00336
L0008  adrp     x21, ext_00332
L0009  ldrb     w8, [x24, #0x51]
L0010  ldr      x21, [x21, #0x418]
L0011  mov      w23, w3
L0012  mov      x22, x2
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0054
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0xb28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x3e8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x698]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x3c8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x3f0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x3d8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00332
L0035  ldr      x0, [x0, #0x3e0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00332
L0038  ldr      x0, [x0, #0x410]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00001
L0041  ldr      x0, [x0, #0x688]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00332
L0044  ldr      x0, [x0, #0x420]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x418]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00332
L0050  ldr      x0, [x0, #0x428]
L0051  bl       ext_00002
L0052  mov      w8, #1
L0053  strb     w8, [x24, #0x51]
L0054  ldr      x0, [x21]
L0055  stp      xzr, xzr, [sp, #0x108]
L0056  str      xzr, [sp, #0x100]
L0057  bl       ext_00004
L0058  mov      x1, xzr
L0059  mov      x21, x0
L0060  bl       ext_00015
L0061  cbz      x21, L0300
L0062  str      x19, [x21, #0x10]
L0063  str      w23, [x21, #0x18]
L0064  ldr      w8, [x19, #0x88]
L0065  cmp      w8, #1
L0066  b.ne     L0260
L0067  ldr      x8, [x19, #0x60]
L0068  cbz      x8, L0300
L0069  ldr      x8, [x8, #0x58]
L0070  cbz      x8, L0300
L0071  ldr      w8, [x8, #0x14]
L0072  cmp      w8, #7
L0073  b.ne     L0292
L0074  cbz      x22, L0300
L0075  ldr      x8, [x22, #0x28]
L0076  ldur     q0, [x22, #0x18]
L0077  str      x8, [x19, #0xb8]
L0078  stur     q0, [x19, #0xa8]
L0079  cbz      x20, L0300
L0080  adrp     x27, ext_00001
L0081  adrp     x24, ext_00001
L0082  ldr      x27, [x27, #0x688]
L0083  ldr      x24, [x24, #0x698]
L0084  add      x8, sp, #0xc0
L0085  mov      x0, x20
L0086  mov      x1, xzr
L0087  add      x26, sp, #0xa0
L0088  add      x23, x19, #0xa8
L0089  bl       ActorEntity::get_Position
L0090  ldr      q0, [x26, #0x20]
L0091  ldr      x8, [sp, #0xd0]
L0092  ldr      x0, [x27]
L0093  str      q0, [x26, #0x40]
L0094  str      x8, [sp, #0xf0]
L0095  ldr      x8, [x23, #0x10]
L0096  ldr      q0, [x23]
L0097  str      x8, [sp, #0xd0]
L0098  str      q0, [x26, #0x20]
L0099  ldr      w8, [x0, #0xe0]
L0100  cbnz     w8, L0102
L0101  bl       ext_00016
L0102  ldr      q0, [x26, #0x40]
L0103  ldr      x8, [sp, #0xf0]
L0104  ldr      q1, [x26, #0x20]
L0105  ldr      x9, [sp, #0xd0]
L0106  add      x0, sp, #0xa0
L0107  add      x1, sp, #0x80
L0108  mov      x2, xzr
L0109  str      q0, [x26]
L0110  str      x8, [sp, #0xb0]
L0111  str      q1, [sp, #0x80]
L0112  str      x9, [sp, #0x90]
L0113  bl       TSVector::Distance
L0114  str      x0, [x19, #0xc0]
L0115  ldr      x0, [x24]
L0116  ldr      w8, [x0, #0xe0]
L0117  cbnz     w8, L0119
L0118  bl       ext_00016
L0119  mov      w0, wzr
L0120  mov      x1, xzr
L0121  bl       FP::op_Implicit
L0122  str      x0, [x19, #0xc8]
L0123  mov      x0, x20
L0124  mov      x1, xzr
L0125  bl       ActorEntityHelper::IsDied
L0126  tbnz     w0, #0, L0260
L0127  adrp     x8, ext_00332
L0128  ldr      x8, [x8, #0x3c8]
L0129  ldr      x0, [x8]
L0130  bl       ext_00030
L0131  cbz      x0, L0300
L0132  adrp     x8, ext_00332
L0133  ldr      x8, [x8, #0x3e8]
L0134  ldr      x1, [x8]
L0135  bl       ext_00058
L0136  ldr      x8, [x19, #0x90]
L0137  cbz      x8, L0300
L0138  adrp     x29, ext_00332
L0139  adrp     x25, ext_00332
L0140  ldr      x29, [x29, #0x3e0]
L0141  ldr      x25, [x25, #0x3f0]
L0142  mov      x23, x0
L0143  mov      w24, wzr
L0144  add      x28, x22, #0x18
L0145  ldr      w9, [x8, #0x18]
L0146  cmp      w24, w9
L0147  b.ge     L0175
L0148  ldr      x2, [x29]
L0149  mov      x0, x8
L0150  mov      w1, w24
L0151  bl       ext_00039
L0152  cbz      x0, L0300
L0153  ldr      x0, [x0, #0x10]
L0154  cbz      x0, L0300
L0155  mov      x1, xzr
L0156  bl       ActorEntity::get_ActorID
L0157  mov      w22, w0
L0158  mov      x0, x20
L0159  mov      x1, xzr
L0160  bl       ActorEntity::get_ActorID
L0161  cmp      w22, w0
L0162  b.eq     L0167
L0163  ldr      x8, [x19, #0x90]
L0164  add      w24, w24, #1
L0165  cbnz     x8, L0145
L0166  b        L0300
L0167  ldr      x0, [x19, #0x90]
L0168  cbz      x0, L0300
L0169  ldr      x2, [x29]
L0170  mov      w1, w24
L0171  bl       ext_00039
L0172  ldr      x8, [x19, #0x90]
L0173  cbz      x8, L0300
L0174  mov      x23, x0
L0175  ldr      w11, [x8, #0x1c]
L0176  ldr      x9, [x8, #0x10]
L0177  ldr      x10, [x25]
L0178  add      w11, w11, #1
L0179  str      w11, [x8, #0x1c]
L0180  cbz      x9, L0300
L0181  ldrsw    x11, [x8, #0x18]
L0182  ldr      w12, [x9, #0x18]
L0183  cmp      w11, w12
L0184  b.hs     L0191
L0185  add      w10, w11, #1
L0186  add      x9, x9, x11, lsl #3
L0187  str      w10, [x8, #0x18]
L0188  str      x23, [x9, #0x20]
L0189  cbnz     x23, L0198
L0190  b        L0300
L0191  ldr      x9, [x10, #0x20]
L0192  mov      x0, x8
L0193  mov      x1, x23
L0194  ldr      x9, [x9, #0xc0]
L0195  ldr      x2, [x9, #0x70]
L0196  bl       ext_00075
L0197  cbz      x23, L0300
L0198  str      x20, [x23, #0x10]
L0199  ldr      x8, [x19, #0x70]
L0200  mov      x0, x20
L0201  mov      x1, xzr
L0202  str      x8, [x23, #0x20]
L0203  ldr      x8, [x28, #0x10]
L0204  ldr      q0, [x28]
L0205  str      x8, [sp, #0xf0]
L0206  add      x8, sp, #0x60
L0207  str      q0, [x26, #0x40]
L0208  bl       ActorEntity::get_Position
L0209  ldr      q0, [sp, #0x60]
L0210  ldr      x8, [sp, #0x70]
L0211  ldr      x0, [x27]
L0212  str      q0, [x26, #0x20]
L0213  str      x8, [sp, #0xd0]
L0214  ldr      w8, [x0, #0xe0]
L0215  cbnz     w8, L0217
L0216  bl       ext_00016
L0217  ldr      x8, [sp, #0xf0]
L0218  ldr      q0, [x26, #0x40]
L0219  ldr      q1, [x26, #0x20]
L0220  ldr      x9, [sp, #0xd0]
L0221  str      x8, [sp, #0x50]
L0222  add      x8, sp, #0x60
L0223  add      x0, sp, #0x40
L0224  add      x1, sp, #0x20
L0225  mov      x2, xzr
L0226  str      q0, [sp, #0x40]
L0227  str      q1, [sp, #0x20]
L0228  str      x9, [sp, #0x30]
L0229  bl       TSVector::op_Subtraction
L0230  adrp     x22, ext_00001
L0231  ldr      q0, [sp, #0x60]
L0232  ldr      x8, [sp, #0x70]
L0233  ldr      x22, [x22, #0x698]
L0234  str      q0, [x26, #0x60]
L0235  str      x8, [sp, #0x110]
L0236  ldr      x0, [x22]
L0237  ldr      w8, [x0, #0xe0]
L0238  cbnz     w8, L0240
L0239  bl       ext_00016
L0240  mov      w0, wzr
L0241  mov      x1, xzr
L0242  bl       FP::op_Implicit
L0243  str      x0, [sp, #0x108]
L0244  add      x8, sp, #8
L0245  add      x0, sp, #0x100
L0246  mov      x1, xzr
L0247  bl       TSVector::get_normalized
L0248  ldr      x8, [sp, #0x18]
L0249  ldur     q0, [sp, #8]
L0250  str      x8, [sp, #0x70]
L0251  str      q0, [sp, #0x60]
L0252  str      x8, [x23, #0x38]
L0253  stur     q0, [x23, #0x28]
L0254  ldr      x8, [x20, #0xa8]
L0255  str      x8, [x23, #0x18]
L0256  ldr      x8, [x22]
L0257  ldr      x8, [x8, #0xb8]
L0258  ldr      x8, [x8, #0x30]
L0259  str      x8, [x23, #0x40]
L0260  mov      x20, x19
L0261  ldr      x8, [x20, #0x68]!
L0262  cbz      x8, L0265
L0263  ldrb     w8, [x8, #0x30]
L0264  cbz      w8, L0292
L0265  ldr      x8, [x19, #0x90]
L0266  cbz      x8, L0300
L0267  ldr      w8, [x8, #0x18]
L0268  cmp      w8, #1
L0269  b.lt     L0292
L0270  ldr      x8, [x19, #0x10]
L0271  cbz      x8, L0300
L0272  adrp     x9, ext_00023
L0273  ldr      x9, [x9, #0xb28]
L0274  adrp     x22, ext_00332
L0275  ldr      x19, [x8, #0x58]
L0276  ldr      x0, [x9]
L0277  ldr      x22, [x22, #0x420]
L0278  bl       ext_00004
L0279  ldr      x2, [x22]
L0280  mov      x1, x21
L0281  mov      x3, xzr
L0282  mov      x22, x0
L0283  bl       ext_00024
L0284  cbz      x19, L0300
L0285  adrp     x8, ext_00332
L0286  ldr      x8, [x8, #0x428]
L0287  mov      x0, x19
L0288  mov      x1, x20
L0289  mov      x3, x22
L0290  ldr      x2, [x8]
L0291  bl       FTimerMgr::CreateLoopFrameTimer
L0292  ldp      x29, x30, [sp, #0x170]
L0293  ldp      x20, x19, [sp, #0x160]
L0294  ldp      x22, x21, [sp, #0x150]
L0295  ldp      x24, x23, [sp, #0x140]
L0296  ldp      x26, x25, [sp, #0x130]
L0297  ldp      x28, x27, [sp, #0x120]
L0298  add      sp, sp, #0x180
L0299  ret
L0300  bl       ext_00011

; 100197  SkillRepeatTranslateHandle::UpdateJumpTranslate(skillGid)
L0000  sub      sp, sp, #0xb0
L0001  stp      x28, x27, [sp, #0x50]
L0002  stp      x26, x25, [sp, #0x60]
L0003  stp      x24, x23, [sp, #0x70]
L0004  stp      x22, x21, [sp, #0x80]
L0005  stp      x20, x19, [sp, #0x90]
L0006  stp      x29, x30, [sp, #0xa0]
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0x52]
L0009  mov      x19, x0
L0010  str      w1, [sp, #4]
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x3c0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x3c8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x430]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x3d8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00332
L0028  ldr      x0, [x0, #0x3e0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00332
L0031  ldr      x0, [x0, #0x410]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0x52]
L0035  ldr      x8, [x19, #0x10]
L0036  cbz      x8, L0182
L0037  ldr      x0, [x19, #0x90]
L0038  cbz      x0, L0182
L0039  adrp     x21, ext_00332
L0040  adrp     x29, ext_00332
L0041  adrp     x20, ext_00332
L0042  ldr      x21, [x21, #0x3e0]
L0043  ldr      x29, [x29, #0x3c8]
L0044  ldr      x20, [x20, #0x3c0]
L0045  ldr      x8, [x8, #0x10]
L0046  ldr      w9, [x0, #0x18]
L0047  adrp     x28, ext_00332
L0048  adrp     x26, ext_00001
L0049  str      x8, [sp, #8]
L0050  ldr      x28, [x28, #0x430]
L0051  ldr      x26, [x26, #0x698]
L0052  sub      w22, w9, #1
L0053  tbnz     w22, #0x1f, L0169
L0054  ldr      x2, [x21]
L0055  mov      w1, w22
L0056  bl       ext_00039
L0057  cbz      x0, L0182
L0058  mov      x23, x0
L0059  ldr      x0, [x0, #0x10]
L0060  mov      x1, xzr
L0061  bl       ActorEntityHelper::IsDied
L0062  tbnz     w0, #0, L0114
L0063  ldr      x8, [x23, #0x18]
L0064  cbz      x8, L0114
L0065  ldr      x0, [x26]
L0066  ldr      x24, [x23, #0x20]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  ldr      x1, [sp, #8]
L0071  mov      x0, x24
L0072  mov      x2, xzr
L0073  bl       FP::op_Multiply
L0074  ldr      x8, [x19, #0xc8]
L0075  mov      x24, x0
L0076  mov      x1, x24
L0077  mov      x2, xzr
L0078  mov      x0, x8
L0079  bl       FP::op_Addition
L0080  ldr      x1, [x19, #0xc0]
L0081  mov      x2, xzr
L0082  bl       FP::op_GreaterThan
L0083  tbz      w0, #0, L0094
L0084  ldr      x0, [x26]
L0085  ldp      x25, x24, [x19, #0xc0]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_00016
L0089  mov      x0, x25
L0090  mov      x1, x24
L0091  mov      x2, xzr
L0092  bl       FP::op_Subtraction
L0093  mov      x24, x0
L0094  ldr      x0, [x26]
L0095  mov      x27, x26
L0096  ldp      x25, x26, [x19, #0xc0]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  mov      x0, x26
L0101  mov      x1, x25
L0102  mov      x2, xzr
L0103  bl       FP::op_GreaterThanOrEqual
L0104  tbz      w0, #0, L0129
L0105  ldr      w2, [sp, #4]
L0106  mov      x0, x19
L0107  mov      x1, x23
L0108  bl       SkillRepeatTranslateHandle::StopTranslate
L0109  ldr      x0, [x23, #0x18]
L0110  cbz      x0, L0182
L0111  mov      x1, xzr
L0112  mov      x26, x27
L0113  bl       ActorMoveCmpt::MoveToGround
L0114  ldr      x0, [x29]
L0115  bl       ext_00030
L0116  cbz      x0, L0182
L0117  ldr      x2, [x20]
L0118  mov      x1, x23
L0119  bl       ext_00065
L0120  ldr      x0, [x19, #0x90]
L0121  cbz      x0, L0182
L0122  ldr      x2, [x28]
L0123  mov      w1, w22
L0124  bl       ext_00086
L0125  ldr      x0, [x19, #0x90]
L0126  sub      w22, w22, #1
L0127  cbnz     x0, L0053
L0128  b        L0182
L0129  ldr      x0, [x23, #0x18]
L0130  ldr      x8, [x23, #0x38]
L0131  ldur     q0, [x23, #0x28]
L0132  str      x8, [sp, #0x40]
L0133  str      q0, [sp, #0x30]
L0134  cbz      x0, L0182
L0135  ldr      q0, [sp, #0x30]
L0136  ldr      x8, [sp, #0x40]
L0137  add      x1, sp, #0x10
L0138  mov      x2, x24
L0139  mov      x3, xzr
L0140  mov      x26, x27
L0141  str      q0, [sp, #0x10]
L0142  str      x8, [sp, #0x20]
L0143  bl       ActorMoveCmpt::StartTranslateDir
L0144  ldr      x0, [x27]
L0145  ldr      x25, [x19, #0xc8]
L0146  ldr      w8, [x0, #0xe0]
L0147  cbnz     w8, L0149
L0148  bl       ext_00016
L0149  mov      x0, x25
L0150  mov      x1, x24
L0151  mov      x2, xzr
L0152  bl       FP::op_Addition
L0153  ldr      x8, [x19, #0x60]
L0154  str      x0, [x19, #0xc8]
L0155  cbz      x8, L0182
L0156  ldr      x8, [x8, #0x58]
L0157  cbz      x8, L0182
L0158  ldr      x0, [x8, #0x30]
L0159  ldr      x1, [sp, #8]
L0160  ldr      x24, [x23, #0x20]
L0161  mov      x2, xzr
L0162  bl       FP::op_Multiply
L0163  mov      x1, x0
L0164  mov      x0, x24
L0165  mov      x2, xzr
L0166  bl       FP::op_Addition
L0167  str      x0, [x23, #0x20]
L0168  b        L0125
L0169  ldr      w8, [x0, #0x18]
L0170  cmp      w8, #0
L0171  b.gt     L0174
L0172  mov      x0, x19
L0173  bl       SkillRepeatTranslateHandle::StopAll
L0174  ldp      x29, x30, [sp, #0xa0]
L0175  ldp      x20, x19, [sp, #0x90]
L0176  ldp      x22, x21, [sp, #0x80]
L0177  ldp      x24, x23, [sp, #0x70]
L0178  ldp      x26, x25, [sp, #0x60]
L0179  ldp      x28, x27, [sp, #0x50]
L0180  add      sp, sp, #0xb0
L0181  ret
L0182  bl       ext_00011

; 100198  SkillRepeatTranslateHandle::StopTranslate(moveData, skillGid)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0x53]
L0005  mov      w19, w2
L0006  mov      x21, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x3d8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x3e0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x410]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x53]
L0020  ldr      x8, [x20, #0x68]
L0021  cbz      x8, L0024
L0022  ldrb     w8, [x8, #0x30]
L0023  cbz      w8, L0028
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldr      x22, [sp], #0x30
L0027  ret
L0028  cbz      x21, L0046
L0029  ldr      x8, [x21, #0x10]
L0030  cbz      x8, L0075
L0031  ldr      x8, [x8, #0x228]
L0032  cbz      x8, L0075
L0033  ldr      x0, [x8, #0x38]
L0034  cbz      x0, L0024
L0035  ldr      x8, [x20, #0x60]
L0036  cbz      x8, L0075
L0037  ldr      x8, [x8, #0x58]
L0038  cbz      x8, L0075
L0039  ldr      w1, [x20, #0x28]
L0040  ldr      w2, [x8, #0x58]
L0041  mov      w3, w19
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldr      x22, [sp], #0x30
L0045  b        SkillRepeatMgr::TriggerTranslateFinEvent
L0046  ldr      x0, [x20, #0x90]
L0047  cbz      x0, L0075
L0048  adrp     x22, ext_00332
L0049  ldr      x22, [x22, #0x3e0]
L0050  mov      w21, wzr
L0051  ldr      w8, [x0, #0x18]
L0052  cmp      w21, w8
L0053  b.ge     L0024
L0054  ldr      x2, [x22]
L0055  mov      w1, w21
L0056  bl       ext_00039
L0057  cbz      x0, L0075
L0058  ldr      x8, [x0, #0x10]
L0059  cbz      x8, L0075
L0060  ldr      x8, [x8, #0x228]
L0061  cbz      x8, L0075
L0062  ldr      x0, [x8, #0x38]
L0063  cbz      x0, L0072
L0064  ldr      x8, [x20, #0x60]
L0065  cbz      x8, L0075
L0066  ldr      x8, [x8, #0x58]
L0067  cbz      x8, L0075
L0068  ldr      w1, [x20, #0x28]
L0069  ldr      w2, [x8, #0x58]
L0070  mov      w3, w19
L0071  bl       SkillRepeatMgr::TriggerTranslateFinEvent
L0072  ldr      x0, [x20, #0x90]
L0073  add      w21, w21, #1
L0074  cbnz     x0, L0051
L0075  bl       ext_00011

; 100199  SkillRepeatTranslateHandle::UpdateForwardTranslate()
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0x54]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x3c0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x3c8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x430]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00332
L0024  ldr      x0, [x0, #0x3d8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x3e0]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0x54]
L0031  ldr      x8, [x19, #0x10]
L0032  cbz      x8, L0267
L0033  ldr      x0, [x19, #0x90]
L0034  cbz      x0, L0267
L0035  adrp     x28, ext_00332
L0036  adrp     x27, ext_00332
L0037  adrp     x23, ext_00332
L0038  ldr      x28, [x28, #0x3e0]
L0039  ldr      x27, [x27, #0x3c8]
L0040  ldr      x23, [x23, #0x3c0]
L0041  ldr      w9, [x0, #0x18]
L0042  adrp     x24, ext_00332
L0043  adrp     x29, ext_00001
L0044  ldr      x20, [x8, #0x10]
L0045  ldr      x24, [x24, #0x430]
L0046  ldr      x29, [x29, #0x698]
L0047  sub      w21, w9, #1
L0048  tbnz     w21, #0x1f, L0254
L0049  ldr      x2, [x28]
L0050  mov      w1, w21
L0051  bl       ext_00039
L0052  cbz      x0, L0267
L0053  mov      x22, x0
L0054  ldr      x0, [x0, #0x10]
L0055  mov      x1, xzr
L0056  bl       ActorEntityHelper::IsDied
L0057  tbnz     w0, #0, L0131
L0058  ldr      x8, [x22, #0x18]
L0059  cbz      x8, L0131
L0060  ldr      x8, [x22, #0x10]
L0061  cbz      x8, L0267
L0062  ldr      x8, [x8, #0x188]
L0063  cbz      x8, L0267
L0064  ldr      x8, [x8, #0x28]
L0065  cbz      x8, L0267
L0066  ldr      x0, [x29]
L0067  ldr      x24, [x8, #0x1b8]
L0068  ldr      x23, [x19, #0x80]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0073
L0071  bl       ext_00016
L0072  ldr      x0, [x29]
L0073  ldr      x8, [x0, #0xb8]
L0074  mov      x1, x24
L0075  mov      x2, xzr
L0076  ldr      x0, [x8, #0x18]
L0077  bl       FP::op_Subtraction
L0078  mov      x1, x0
L0079  mov      x0, x23
L0080  mov      x2, xzr
L0081  bl       FP::op_Multiply
L0082  ldr      x25, [x22, #0x20]
L0083  mov      x23, x0
L0084  mov      x1, x20
L0085  mov      x2, xzr
L0086  mov      x0, x25
L0087  bl       FP::op_Multiply
L0088  ldr      x1, [x22, #0x40]
L0089  mov      x24, x0
L0090  mov      x0, x23
L0091  mov      x2, xzr
L0092  bl       FP::op_Subtraction
L0093  mov      x26, x0
L0094  mov      x0, x24
L0095  mov      x1, x26
L0096  mov      x2, xzr
L0097  bl       FP::op_GreaterThan
L0098  ldrb     w8, [x22, #0x48]
L0099  tst      w0, #1
L0100  csel     x24, x26, x24, ne
L0101  cbz      w8, L0166
L0102  ldr      x0, [x29]
L0103  ldr      x26, [x22, #0x28]
L0104  ldr      w8, [x0, #0xe0]
L0105  cbnz     w8, L0107
L0106  bl       ext_00016
L0107  mov      w0, wzr
L0108  mov      x1, xzr
L0109  bl       FP::op_Implicit
L0110  mov      x1, x0
L0111  mov      x0, x26
L0112  mov      x2, xzr
L0113  bl       FP::op_LessThan
L0114  tbz      w0, #0, L0135
L0115  ldr      x0, [x22, #0x10]
L0116  cbz      x0, L0267
L0117  add      x8, sp, #0x20
L0118  mov      x1, xzr
L0119  bl       ActorEntity::get_Position
L0120  ldr      x0, [x29]
L0121  ldr      x26, [sp, #0x20]
L0122  ldr      x27, [x22, #0x50]
L0123  ldr      w8, [x0, #0xe0]
L0124  cbnz     w8, L0126
L0125  bl       ext_00016
L0126  mov      x0, x26
L0127  mov      x1, x27
L0128  mov      x2, xzr
L0129  bl       FP::op_LessThanOrEqual
L0130  b        L0163
L0131  ldr      x0, [x27]
L0132  bl       ext_00030
L0133  cbnz     x0, L0236
L0134  b        L0267
L0135  ldr      x0, [x29]
L0136  ldr      x26, [x22, #0x28]
L0137  ldr      w8, [x0, #0xe0]
L0138  cbnz     w8, L0140
L0139  bl       ext_00016
L0140  mov      w0, wzr
L0141  mov      x1, xzr
L0142  bl       FP::op_Implicit
L0143  mov      x1, x0
L0144  mov      x0, x26
L0145  mov      x2, xzr
L0146  bl       FP::op_GreaterThan
L0147  tbz      w0, #0, L0166
L0148  ldr      x0, [x22, #0x10]
L0149  cbz      x0, L0267
L0150  add      x8, sp, #0x20
L0151  mov      x1, xzr
L0152  bl       ActorEntity::get_Position
L0153  ldr      x0, [x29]
L0154  ldr      x26, [sp, #0x20]
L0155  ldr      x27, [x22, #0x50]
L0156  ldr      w8, [x0, #0xe0]
L0157  cbnz     w8, L0159
L0158  bl       ext_00016
L0159  mov      x0, x26
L0160  mov      x1, x27
L0161  mov      x2, xzr
L0162  bl       FP::op_GreaterThanOrEqual
L0163  adrp     x27, ext_00332
L0164  ldr      x27, [x27, #0x3c8]
L0165  tbnz     w0, #0, L0180
L0166  ldr      x0, [x22, #0x18]
L0167  ldr      x8, [x22, #0x38]
L0168  ldur     q0, [x22, #0x28]
L0169  str      x8, [sp, #0x30]
L0170  str      q0, [sp, #0x20]
L0171  cbz      x0, L0267
L0172  ldr      q0, [sp, #0x20]
L0173  ldr      x8, [sp, #0x30]
L0174  mov      x1, sp
L0175  mov      x2, x24
L0176  mov      x3, xzr
L0177  str      q0, [sp]
L0178  str      x8, [sp, #0x10]
L0179  bl       ActorMoveCmpt::StartTranslateDir
L0180  ldr      x0, [x29]
L0181  ldr      x26, [x19, #0x78]
L0182  ldr      w8, [x0, #0xe0]
L0183  cbnz     w8, L0185
L0184  bl       ext_00016
L0185  mov      x0, x26
L0186  mov      x1, x20
L0187  mov      x2, xzr
L0188  bl       FP::op_Multiply
L0189  mov      x1, x0
L0190  mov      x0, x25
L0191  mov      x2, xzr
L0192  bl       FP::op_Addition
L0193  mov      x25, x0
L0194  mov      w0, wzr
L0195  mov      x1, xzr
L0196  bl       FP::op_Implicit
L0197  mov      x1, x0
L0198  mov      x0, x25
L0199  mov      x2, xzr
L0200  bl       FP::op_LessThanOrEqual
L0201  tbz      w0, #0, L0211
L0202  ldr      x0, [x22, #0x18]
L0203  cbz      x0, L0267
L0204  mov      x1, xzr
L0205  bl       ActorMoveCmpt::MoveToGround
L0206  ldr      x0, [x27]
L0207  bl       ext_00030
L0208  adrp     x23, ext_00332
L0209  ldr      x23, [x23, #0x3c0]
L0210  b        L0233
L0211  ldr      x0, [x29]
L0212  ldr      x26, [x22, #0x40]
L0213  ldr      w8, [x0, #0xe0]
L0214  cbnz     w8, L0216
L0215  bl       ext_00016
L0216  mov      x0, x26
L0217  mov      x1, x24
L0218  mov      x2, xzr
L0219  bl       FP::op_Addition
L0220  mov      x1, x23
L0221  mov      x2, xzr
L0222  str      x0, [x22, #0x40]
L0223  bl       FP::op_GreaterThanOrEqual
L0224  tbz      w0, #0, L0248
L0225  adrp     x23, ext_00332
L0226  ldr      x0, [x22, #0x18]
L0227  ldr      x23, [x23, #0x3c0]
L0228  cbz      x0, L0267
L0229  mov      x1, xzr
L0230  bl       ActorMoveCmpt::MoveToGround
L0231  ldr      x0, [x27]
L0232  bl       ext_00030
L0233  adrp     x24, ext_00332
L0234  ldr      x24, [x24, #0x430]
L0235  cbz      x0, L0267
L0236  ldr      x2, [x23]
L0237  mov      x1, x22
L0238  bl       ext_00065
L0239  ldr      x0, [x19, #0x90]
L0240  cbz      x0, L0267
L0241  ldr      x2, [x24]
L0242  mov      w1, w21
L0243  bl       ext_00086
L0244  ldr      x0, [x19, #0x90]
L0245  sub      w21, w21, #1
L0246  cbnz     x0, L0048
L0247  b        L0267
L0248  str      x25, [x22, #0x20]
L0249  adrp     x23, ext_00332
L0250  adrp     x24, ext_00332
L0251  ldr      x23, [x23, #0x3c0]
L0252  ldr      x24, [x24, #0x430]
L0253  b        L0244
L0254  ldr      w8, [x0, #0x18]
L0255  cmp      w8, #0
L0256  b.gt     L0259
L0257  mov      x0, x19
L0258  bl       SkillRepeatTranslateHandle::StopAll
L0259  ldp      x29, x30, [sp, #0x90]
L0260  ldp      x20, x19, [sp, #0x80]
L0261  ldp      x22, x21, [sp, #0x70]
L0262  ldp      x24, x23, [sp, #0x60]
L0263  ldp      x26, x25, [sp, #0x50]
L0264  ldp      x28, x27, [sp, #0x40]
L0265  add      sp, sp, #0xa0
L0266  ret
L0267  bl       ext_00011

; 100200  SkillRepeatTranslateHandle::StopAll()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00336
L0005  ldrb     w8, [x20, #0x55]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x3c0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x3c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x3d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x3d8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00332
L0021  ldr      x0, [x0, #0x3e0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x55]
L0025  ldr      x8, [x19, #0x10]
L0026  cbz      x8, L0068
L0027  ldr      x0, [x8, #0x58]
L0028  cbz      x0, L0068
L0029  adrp     x20, ext_00332
L0030  ldr      x20, [x20, #0x3c8]
L0031  add      x1, x19, #0x68
L0032  bl       FTimerMgr::DestroyTimer
L0033  ldr      x0, [x20]
L0034  bl       ext_00030
L0035  ldr      x8, [x19, #0x90]
L0036  cbz      x8, L0068
L0037  adrp     x23, ext_00332
L0038  adrp     x24, ext_00332
L0039  ldr      x23, [x23, #0x3e0]
L0040  ldr      x24, [x24, #0x3c0]
L0041  mov      x20, x0
L0042  mov      w21, wzr
L0043  ldr      w2, [x8, #0x18]
L0044  cmp      w21, w2
L0045  b.ge     L0069
L0046  ldr      x2, [x23]
L0047  mov      x0, x8
L0048  mov      w1, w21
L0049  bl       ext_00039
L0050  cbz      x0, L0068
L0051  mov      x22, x0
L0052  ldr      x0, [x0, #0x10]
L0053  mov      x1, xzr
L0054  bl       ActorEntityHelper::IsDied
L0055  tbnz     w0, #0, L0060
L0056  ldr      x0, [x22, #0x18]
L0057  cbz      x0, L0060
L0058  mov      x1, xzr
L0059  bl       ActorMoveCmpt::MoveToGround
L0060  cbz      x20, L0068
L0061  ldr      x2, [x24]
L0062  mov      x0, x20
L0063  mov      x1, x22
L0064  bl       ext_00065
L0065  ldr      x8, [x19, #0x90]
L0066  add      w21, w21, #1
L0067  cbnz     x8, L0043
L0068  bl       ext_00011
L0069  ldr      w9, [x8, #0x1c]
L0070  cmp      w2, #1
L0071  add      w9, w9, #1
L0072  stp      wzr, w9, [x8, #0x18]
L0073  b.lt     L0082
L0074  ldr      x0, [x8, #0x10]
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  mov      w1, wzr
L0079  mov      x3, xzr
L0080  ldr      x24, [sp], #0x40
L0081  b        ext_00059
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldr      x24, [sp], #0x40
L0086  ret
