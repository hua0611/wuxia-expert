; 99936  SkillFocusLaserHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xfbd]
L0006  ldr      x22, [x22, #0xf88]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xf88]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xfbd]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00329

; 99937  SkillFocusLaserHandle::OnStart(playData, eventType)
L0000  ldp      x2, x3, [x0, #0x28]
L0001  b        SkillFocusLaserHandle::CreateBulletInst

; 99938  SkillFocusLaserHandle::CreateBulletInst(playData, damageAttr, damageRate)
L0000  sub      sp, sp, #0x90
L0001  stp      x27, x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xfbe]
L0008  mov      x19, x3
L0009  mov      x20, x2
L0010  mov      x21, x1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xf90]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xfbe]
L0021  ldr      x22, [x23, #0x18]
L0022  cbz      x22, L0058
L0023  cbz      x21, L0058
L0024  adrp     x27, ext_00001
L0025  ldr      x27, [x27, #0x688]
L0026  ldr      x24, [x22, #0x10]
L0027  ldr      w25, [x23, #0x20]
L0028  ldr      x26, [x23, #0x40]
L0029  ldr      x0, [x27]
L0030  ldr      x23, [x21, #0x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x27]
L0035  ldr      x8, [x0, #0xb8]
L0036  add      x7, sp, #0x20
L0037  mov      x0, x24
L0038  mov      w1, w25
L0039  ldr      x9, [x8, #0x48]
L0040  ldur     q0, [x8, #0x38]
L0041  mov      x2, x26
L0042  mov      x3, x20
L0043  str      x9, [sp, #0x30]
L0044  str      q0, [sp, #0x20]
L0045  ldr      w8, [x21, #0x10]
L0046  mov      x4, x19
L0047  mov      x5, x22
L0048  mov      x6, x23
L0049  str      w8, [sp, #0x10]
L0050  bl       SkillFocusLaserHandle::CreateBullet
L0051  ldp      x19, x30, [sp, #0x80]
L0052  ldp      x21, x20, [sp, #0x70]
L0053  ldp      x23, x22, [sp, #0x60]
L0054  ldp      x25, x24, [sp, #0x50]
L0055  ldp      x27, x26, [sp, #0x40]
L0056  add      sp, sp, #0x90
L0057  ret
L0058  bl       ext_00011

; 99939  SkillFocusLaserHandle::CreateBullet(context, skillId, elemData, damageAttr, damageRate, casterActor, target, hitPos, skillGid)
L0000  sub      sp, sp, #0xc0
L0001  str      x28, [sp, #0x60]
L0002  stp      x27, x26, [sp, #0x70]
L0003  stp      x25, x24, [sp, #0x80]
L0004  stp      x23, x22, [sp, #0x90]
L0005  stp      x21, x20, [sp, #0xa0]
L0006  stp      x19, x30, [sp, #0xb0]
L0007  adrp     x28, ext_00000
L0008  adrp     x27, ext_00001
L0009  ldrb     w8, [x28, #0xfbf]
L0010  ldr      x27, [x27, #0x688]
L0011  mov      x26, x7
L0012  mov      x19, x6
L0013  mov      x20, x5
L0014  mov      x21, x4
L0015  mov      x22, x3
L0016  mov      x23, x2
L0017  mov      w24, w1
L0018  mov      x25, x0
L0019  tbnz     w8, #0, L0025
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x688]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x28, #0xfbf]
L0025  ldr      x8, [x26, #0x10]
L0026  ldr      q0, [x26]
L0027  ldr      x0, [x27]
L0028  ldr      w26, [sp, #0xc0]
L0029  str      x8, [sp, #0x50]
L0030  str      q0, [sp, #0x40]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      q0, [sp, #0x40]
L0035  ldr      x8, [sp, #0x50]
L0036  add      x7, sp, #0x20
L0037  mov      x0, x25
L0038  mov      w1, w24
L0039  mov      x2, x23
L0040  mov      x3, x22
L0041  mov      x4, x21
L0042  mov      x5, x20
L0043  mov      x6, x19
L0044  str      q0, [sp, #0x20]
L0045  str      x8, [sp, #0x30]
L0046  str      w26, [sp, #0x10]
L0047  bl       SkillFocusLaserHandle::CreateBullet
L0048  ldp      x19, x30, [sp, #0xb0]
L0049  ldp      x21, x20, [sp, #0xa0]
L0050  ldp      x23, x22, [sp, #0x90]
L0051  ldp      x25, x24, [sp, #0x80]
L0052  ldp      x27, x26, [sp, #0x70]
L0053  ldr      x28, [sp, #0x60]
L0054  add      sp, sp, #0xc0
L0055  ret

; 99940  SkillFocusLaserHandle::CreateBullet(context, skillId, elemData, damageAttr, damageRate, casterActor, target, hitPos, rulePos, ignorEntity, skillGid)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x230
L0007  adrp     x27, ext_00000
L0008  ldrb     w8, [x27, #0xfc0]
L0009  mov      x22, x7
L0010  mov      x19, x6
L0011  mov      x21, x5
L0012  mov      x24, x4
L0013  mov      x25, x3
L0014  mov      x23, x2
L0015  mov      w26, w1
L0016  mov      x20, x0
L0017  tbnz     w8, #0, L0026
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x27, #0xfc0]
L0026  movi     v0.2d, #0000000000000000
L0027  str      xzr, [sp, #0x220]
L0028  stp      xzr, xzr, [sp, #0x1b8]
L0029  stp      q0, q0, [sp, #0x200]
L0030  stp      q0, q0, [sp, #0x1e0]
L0031  str      q0, [sp, #0x1d0]
L0032  str      xzr, [sp, #0x1b0]
L0033  cbz      x20, L0240
L0034  ldr      x0, [x20, #0x70]
L0035  cbz      x0, L0240
L0036  ldr      w5, [sp, #0x2a0]
L0037  add      x8, sp, #0x170
L0038  mov      x1, x21
L0039  mov      w2, w26
L0040  mov      x3, x25
L0041  mov      x4, x24
L0042  mov      x6, xzr
L0043  bl       BulletMgr::CreateBaseParam
L0044  ldr      x8, [sp, #0x1a0]
L0045  ldp      q1, q0, [sp, #0x170]
L0046  ldr      q2, [sp, #0x190]
L0047  mov      x0, x23
L0048  str      x8, [sp, #0x220]
L0049  add      x8, sp, #0x170
L0050  mov      x1, xzr
L0051  stp      q1, q0, [sp, #0x1f0]
L0052  str      q2, [sp, #0x210]
L0053  bl       CreateFocusLaserBulletParam::CreateParam
L0054  ldp      q0, q1, [sp, #0x170]
L0055  stp      q0, q1, [sp, #0x1d0]
L0056  cbz      x23, L0240
L0057  ldr      x8, [x23, #0x58]
L0058  cbz      x8, L0240
L0059  adrp     x24, ext_00001
L0060  ldr      x24, [x24, #0x688]
L0061  ldr      x25, [x8, #0x38]
L0062  ldr      x0, [x24]
L0063  ldr      w9, [x0, #0xe0]
L0064  cbnz     w9, L0067
L0065  bl       ext_00016
L0066  ldr      x0, [x24]
L0067  ldr      x8, [x0, #0xb8]
L0068  ldr      x9, [x8, #0x48]
L0069  ldur     q0, [x8, #0x38]
L0070  str      x9, [sp, #0x1c0]
L0071  str      q0, [sp, #0x1b0]
L0072  cbz      x25, L0240
L0073  ldr      w8, [x25, #0x10]
L0074  add      x23, sp, #0x158
L0075  cmp      w8, #2
L0076  b.eq     L0083
L0077  cmp      w8, #1
L0078  mov      x22, x19
L0079  b.eq     L0117
L0080  cbnz     w8, L0116
L0081  mov      x22, x21
L0082  b        L0117
L0083  ldr      x8, [x22, #0x10]
L0084  ldr      q0, [x22]
L0085  str      x8, [sp, #0x180]
L0086  str      q0, [sp, #0x170]
L0087  ldr      x8, [x25, #0x28]
L0088  ldur     q0, [x25, #0x18]
L0089  str      x8, [sp, #0x90]
L0090  str      q0, [sp, #0x80]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  ldr      x8, [sp, #0x180]
L0095  ldr      q0, [sp, #0x170]
L0096  ldr      q1, [sp, #0x80]
L0097  ldr      x9, [sp, #0x90]
L0098  str      x8, [sp, #0x150]
L0099  add      x8, sp, #0x158
L0100  add      x0, sp, #0x140
L0101  add      x1, sp, #0x120
L0102  mov      x2, xzr
L0103  str      q0, [sp, #0x140]
L0104  str      q1, [sp, #0x120]
L0105  str      x9, [sp, #0x130]
L0106  bl       TSVector::op_Addition
L0107  ldr      q0, [x23]
L0108  ldr      x8, [sp, #0x168]
L0109  mov      x22, xzr
L0110  str      q0, [sp, #0x1b0]
L0111  str      x8, [sp, #0x1c0]
L0112  ldr      w8, [x25, #0x10]
L0113  cmp      w8, #2
L0114  b.ne     L0117
L0115  b        L0205
L0116  mov      x22, xzr
L0117  mov      x0, x22
L0118  mov      x1, xzr
L0119  mov      x2, xzr
L0120  bl       ActorEntity::op_Inequality
L0121  tbz      w0, #0, L0205
L0122  ldrb     w8, [x25, #0x30]
L0123  cbz      w8, L0171
L0124  mov      x0, x20
L0125  mov      x1, x22
L0126  mov      x2, xzr
L0127  bl       BattleContext::NeedMirrorByActorForward
L0128  tbz      w0, #0, L0171
L0129  cbz      x22, L0240
L0130  adrp     x21, ext_00001
L0131  ldr      x21, [x21, #0x698]
L0132  add      x8, sp, #0x80
L0133  mov      x0, x22
L0134  mov      x1, xzr
L0135  bl       ActorEntity::get_Position
L0136  ldr      q0, [sp, #0x80]
L0137  ldr      x8, [sp, #0x90]
L0138  ldr      x0, [x21]
L0139  str      q0, [sp, #0x170]
L0140  str      x8, [sp, #0x180]
L0141  ldr      w8, [x0, #0xe0]
L0142  ldr      x21, [x25, #0x18]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  mov      x0, x21
L0146  mov      x1, xzr
L0147  bl       FP::op_UnaryNegation
L0148  ldp      x2, x3, [x25, #0x20]
L0149  mov      x1, x0
L0150  add      x0, sp, #0x80
L0151  mov      x4, xzr
L0152  stp      xzr, xzr, [sp, #0x88]
L0153  str      xzr, [sp, #0x80]
L0154  bl       TSVector::.ctor
L0155  ldr      x0, [x24]
L0156  ldr      w8, [x0, #0xe0]
L0157  cbnz     w8, L0159
L0158  bl       ext_00016
L0159  ldr      q0, [sp, #0x170]
L0160  ldr      x8, [sp, #0x180]
L0161  ldr      q1, [sp, #0x80]
L0162  ldr      x9, [sp, #0x90]
L0163  str      q0, [sp, #0x100]
L0164  str      x8, [sp, #0x110]
L0165  str      q1, [sp, #0xe0]
L0166  str      x9, [sp, #0xf0]
L0167  add      x8, sp, #0x158
L0168  add      x0, sp, #0x100
L0169  add      x1, sp, #0xe0
L0170  b        L0199
L0171  cbz      x22, L0240
L0172  add      x8, sp, #0x80
L0173  mov      x0, x22
L0174  mov      x1, xzr
L0175  bl       ActorEntity::get_Position
L0176  ldr      q0, [sp, #0x80]
L0177  ldr      x8, [sp, #0x90]
L0178  ldr      x0, [x24]
L0179  str      q0, [sp, #0x170]
L0180  str      x8, [sp, #0x180]
L0181  ldr      x8, [x25, #0x28]
L0182  ldur     q0, [x25, #0x18]
L0183  str      x8, [sp, #0x90]
L0184  str      q0, [sp, #0x80]
L0185  ldr      w8, [x0, #0xe0]
L0186  cbnz     w8, L0188
L0187  bl       ext_00016
L0188  ldr      x8, [sp, #0x180]
L0189  ldr      q0, [sp, #0x170]
L0190  ldr      q1, [sp, #0x80]
L0191  ldr      x9, [sp, #0x90]
L0192  str      x8, [sp, #0xd0]
L0193  add      x8, sp, #0x158
L0194  add      x0, sp, #0xc0
L0195  add      x1, sp, #0xa0
L0196  str      q0, [sp, #0xc0]
L0197  str      q1, [sp, #0xa0]
L0198  str      x9, [sp, #0xb0]
L0199  mov      x2, xzr
L0200  bl       TSVector::op_Addition
L0201  ldr      q0, [x23]
L0202  ldr      x8, [sp, #0x168]
L0203  str      q0, [sp, #0x1b0]
L0204  str      x8, [sp, #0x1c0]
L0205  ldr      q0, [sp, #0x1b0]
L0206  ldr      x8, [sp, #0x1c0]
L0207  ldr      q1, [sp, #0x210]
L0208  stur     q0, [x23, #0x80]
L0209  ldp      q0, q2, [sp, #0x1f0]
L0210  str      x8, [sp, #0x1e8]
L0211  ldr      x8, [sp, #0x220]
L0212  ldr      x0, [x20, #0x70]
L0213  stp      q0, q2, [sp, #0x170]
L0214  ldp      q0, q3, [sp, #0x1d0]
L0215  str      q1, [sp, #0x190]
L0216  str      x8, [sp, #0x1a0]
L0217  stp      q0, q3, [sp, #0x80]
L0218  cbz      x0, L0240
L0219  ldp      q0, q2, [sp, #0x170]
L0220  ldr      q1, [sp, #0x190]
L0221  ldr      x8, [sp, #0x1a0]
L0222  ldp      q4, q3, [sp, #0x80]
L0223  add      x1, sp, #0x40
L0224  add      x2, sp, #0x10
L0225  mov      x3, xzr
L0226  stp      q0, q2, [sp, #0x40]
L0227  str      q1, [sp, #0x60]
L0228  str      x8, [sp, #0x70]
L0229  stp      q4, q3, [sp, #0x10]
L0230  str      x19, [sp, #0x30]
L0231  bl       BulletMgr::CreateFoucusLaserBullet
L0232  add      sp, sp, #0x230
L0233  ldp      x19, x30, [sp, #0x50]
L0234  ldp      x21, x20, [sp, #0x40]
L0235  ldp      x23, x22, [sp, #0x30]
L0236  ldp      x25, x24, [sp, #0x20]
L0237  ldp      x27, x26, [sp, #0x10]
L0238  ldr      x28, [sp], #0x60
L0239  ret
L0240  bl       ext_00011
