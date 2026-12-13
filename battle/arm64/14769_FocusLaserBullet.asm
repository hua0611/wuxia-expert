; 99617  FocusLaserBullet::get_name()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x19, #0xf11]
L0005  ldr      x20, [x20, #0xa10]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xa10]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xf11]
L0012  ldr      x0, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret

; 99618  FocusLaserBullet::GetTypeId()
L0000  mov      w0, #0xc
L0001  ret

; 99619  FocusLaserBullet::SetMemPool(memPool)
L0000  str      x1, [x0, #0x168]
L0001  ret

; 99620  FocusLaserBullet::SelfDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf12]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xa18]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf12]
L0011  ldr      x0, [x19, #0x168]
L0012  cbz      x0, L0032
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0xa18]
L0015  mov      x1, x19
L0016  ldr      x2, [x8]
L0017  bl       ext_00065
L0018  ldr      x0, [x19, #0x120]
L0019  cbz      x0, L0032
L0020  mov      x1, xzr
L0021  bl       SkillShootPointNumLimit::Destroy
L0022  ldr      x0, [x19, #0x130]
L0023  cbz      x0, L0032
L0024  mov      x1, xzr
L0025  bl       ShootPointDamageFunc::Destroy
L0026  ldr      x0, [x19, #0xe8]
L0027  cbz      x0, L0032
L0028  ldp      x19, x30, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x20, [sp], #0x20
L0031  b        HitInfo::Reset
L0032  bl       ext_00011

; 99621  FocusLaserBullet::Create(baseParam, focusLaserBulletParam)
L0000  sub      sp, sp, #0x1b0
L0001  stp      x28, x27, [sp, #0x150]
L0002  stp      x26, x25, [sp, #0x160]
L0003  stp      x24, x23, [sp, #0x170]
L0004  stp      x22, x21, [sp, #0x180]
L0005  stp      x20, x19, [sp, #0x190]
L0006  stp      x29, x30, [sp, #0x1a0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xf13]
L0009  mov      x22, x2
L0010  mov      x21, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xf13]
L0018  stp      xzr, xzr, [sp, #0x140]
L0019  str      xzr, [sp, #0x138]
L0020  ldr      x0, [x21, #8]
L0021  ldr      w20, [x21, #0x10]
L0022  ldr      x28, [x22]
L0023  mov      x1, xzr
L0024  bl       ActorEntityHelper::GetEnemySide
L0025  str      x0, [x21, #0x28]
L0026  str      w1, [x21, #0x30]
L0027  cbz      x28, L0235
L0028  ldrb     w8, [x28, #0x60]
L0029  cbz      w8, L0033
L0030  ldr      x8, [x28, #0x70]
L0031  cbnz     x8, L0035
L0032  b        L0235
L0033  ldr      x8, [x28, #0x80]
L0034  cbz      x8, L0235
L0035  ldr      w8, [x8, #0x34]
L0036  ldp      q0, q1, [x21, #0x10]
L0037  ldr      q2, [x21]
L0038  add      x1, sp, #0x100
L0039  str      w8, [x21, #0x34]
L0040  ldr      x8, [x21, #0x30]
L0041  mov      x0, x19
L0042  stp      q0, q1, [sp, #0x110]
L0043  str      q2, [sp, #0x100]
L0044  str      x8, [sp, #0x130]
L0045  bl       Bullet::BaseCreate
L0046  tbz      w0, #0, L0141
L0047  ldr      x0, [x19, #0xf0]
L0048  cbz      x0, L0235
L0049  mov      x1, xzr
L0050  bl       DamageInfo::Reset
L0051  str      x28, [x19, #0xd0]
L0052  ldr      x0, [x22, #0x20]
L0053  ldr      x8, [x19, #0x10]
L0054  str      x0, [x19, #0x70]
L0055  cbz      x8, L0235
L0056  ldr      x8, [x8, #0x20]
L0057  mov      x1, xzr
L0058  mov      x2, xzr
L0059  str      x8, [x19, #0x160]
L0060  bl       ActorEntity::op_Equality
L0061  and      w1, w0, #1
L0062  mov      x0, x19
L0063  bl       FocusLaserBullet::CheckFindTargetInterval
L0064  tbz      w0, #0, L0067
L0065  mov      x0, x19
L0066  bl       FocusLaserBullet::FindNewTarget
L0067  ldp      q1, q0, [x22]
L0068  ldr      x8, [x22, #0x20]
L0069  add      x1, sp, #0xb0
L0070  mov      x0, x19
L0071  stp      q1, q0, [sp, #0xd0]
L0072  ldur     q0, [sp, #0xd8]
L0073  ldr      x9, [sp, #0xe8]
L0074  str      x8, [sp, #0xf0]
L0075  str      q0, [sp, #0xb0]
L0076  str      x9, [sp, #0xc0]
L0077  bl       FocusLaserBullet::SetSourcePosition
L0078  add      x8, sp, #0x138
L0079  mov      x0, x19
L0080  bl       FocusLaserBullet::GetLockTargetPos
L0081  add      x8, sp, #0x39
L0082  ldur     q0, [x8, #0xff]
L0083  ldr      x8, [sp, #0x148]
L0084  add      x1, sp, #0x90
L0085  mov      x0, x19
L0086  str      q0, [sp, #0x90]
L0087  str      x8, [sp, #0xa0]
L0088  bl       FocusLaserBullet::SetPosition
L0089  ldr      x8, [x28, #0x88]
L0090  cbz      x8, L0235
L0091  ldr      w9, [x8, #0x10]
L0092  cmp      w9, #3
L0093  b.ne     L0100
L0094  ldr      x9, [x8, #0x30]
L0095  cbz      x9, L0235
L0096  ldr      x8, [x8, #0x28]
L0097  cbz      x8, L0235
L0098  ldr      x9, [x9, #0x10]
L0099  str      x9, [x8, #0x18]
L0100  strb     wzr, [x19, #0xd8]
L0101  adrp     x25, ext_00001
L0102  ldrb     w8, [x28, #0x60]
L0103  ldr      x25, [x25, #0x698]
L0104  cbz      w8, L0143
L0105  mov      w8, #1
L0106  strb     w8, [x19, #0xd8]
L0107  ldr      x8, [x28, #0x70]
L0108  cbz      x8, L0235
L0109  ldr      x0, [x25]
L0110  ldr      x22, [x8, #0x78]
L0111  ldr      x21, [x21, #0x20]
L0112  ldr      w8, [x0, #0xe0]
L0113  cbnz     w8, L0115
L0114  bl       ext_00016
L0115  mov      x0, x22
L0116  mov      x1, x21
L0117  mov      x2, xzr
L0118  bl       FP::op_Multiply
L0119  str      x0, [x19, #0xe0]
L0120  ldr      x8, [x28, #0x70]
L0121  cbz      x8, L0235
L0122  ldr      x9, [x19, #0x120]
L0123  cbz      x9, L0235
L0124  ldr      x8, [x8, #0x20]
L0125  str      x8, [x9, #0x10]
L0126  ldr      x8, [x28, #0x78]
L0127  cbz      x8, L0235
L0128  ldr      w0, [x8, #0x10]
L0129  mov      x1, xzr
L0130  bl       FP::op_Implicit
L0131  str      x0, [x19, #0x100]
L0132  ldr      x8, [x28, #0x78]
L0133  cbz      x8, L0235
L0134  ldr      x8, [x8, #0x18]
L0135  str      x8, [x19, #0x108]
L0136  ldr      x8, [x28, #0x78]
L0137  cbz      x8, L0235
L0138  ldr      x8, [x8, #0x20]
L0139  str      x8, [x19, #0x110]
L0140  b        L0145
L0141  mov      w0, wzr
L0142  b        L0227
L0143  ldr      x8, [x21, #0x20]
L0144  str      x8, [x19, #0xe0]
L0145  ldr      x0, [x19, #0x138]
L0146  mov      w8, #1
L0147  str      w20, [sp, #0x5c]
L0148  strb     w8, [x19, #0x128]
L0149  cbz      x0, L0235
L0150  ldr      x8, [x0]
L0151  ldr      x1, [x28, #0x88]
L0152  ldp      x9, x2, [x8, #0x178]
L0153  blr      x9
L0154  ldp      x8, x24, [x19, #0x80]
L0155  ldr      x0, [x25]
L0156  ldr      x23, [x19, #0x10]
L0157  mov      x21, x25
L0158  str      x8, [sp, #0x50]
L0159  ldr      x8, [x28, #0x80]
L0160  ldr      x25, [x28, #0x90]
L0161  ldr      x20, [x19, #0x120]
L0162  ldr      x29, [x19, #0xe0]
L0163  str      x8, [sp, #0x48]
L0164  ldp      x27, x26, [x19, #0x130]
L0165  ldr      w8, [x0, #0xe0]
L0166  cbnz     w8, L0169
L0167  bl       ext_00016
L0168  ldr      x0, [x21]
L0169  mov      x22, x21
L0170  ldr      x9, [x19, #0x68]
L0171  cbz      x9, L0235
L0172  ldr      x8, [x0, #0xb8]
L0173  mov      x0, x9
L0174  mov      x1, xzr
L0175  ldr      x21, [x8, #0x18]
L0176  add      x8, sp, #0x78
L0177  bl       ActorEntity::get_Forward
L0178  ldur     q0, [sp, #0x78]
L0179  ldr      x8, [sp, #0x88]
L0180  str      q0, [sp, #0xd0]
L0181  str      x8, [sp, #0xe0]
L0182  cbz      x27, L0235
L0183  ldr      x8, [sp, #0xe0]
L0184  ldr      q0, [sp, #0xd0]
L0185  ldr      w9, [x19, #0x50]
L0186  ldr      w2, [sp, #0x5c]
L0187  ldp      x5, x4, [sp, #0x48]
L0188  str      x8, [sp, #0x70]
L0189  add      x8, sp, #0x60
L0190  mov      x0, x27
L0191  mov      x1, x23
L0192  mov      x3, x24
L0193  mov      x6, x26
L0194  mov      x7, x25
L0195  str      q0, [sp, #0x60]
L0196  str      xzr, [sp, #0x30]
L0197  str      w9, [sp, #0x28]
L0198  stp      x29, x21, [sp, #8]
L0199  stp      x8, x28, [sp, #0x18]
L0200  str      x20, [sp]
L0201  bl       ShootPointDamageFunc::Init
L0202  ldr      x8, [x19, #0xd0]
L0203  cbz      x8, L0235
L0204  ldrb     w9, [x8, #0x60]
L0205  cbz      w9, L0210
L0206  ldr      x9, [x19, #0x130]
L0207  cbz      x9, L0210
L0208  ldr      x10, [x19, #0x70]
L0209  str      x10, [x9, #0xf8]
L0210  str      wzr, [x19, #0xf8]
L0211  ldr      x9, [x22]
L0212  mov      w11, #1
L0213  ldr      x9, [x9, #0xb8]
L0214  ldr      x10, [x9, #0x30]
L0215  ldr      x9, [x19, #0x10]
L0216  strb     w11, [x19, #0x158]
L0217  str      x10, [x19, #0x118]
L0218  cbz      x9, L0235
L0219  ldr      x9, [x9, #0x20]
L0220  mov      x0, x19
L0221  mov      x1, xzr
L0222  str      x9, [x19, #0x148]
L0223  ldr      x8, [x8, #0x68]
L0224  str      x8, [x19, #0x140]
L0225  bl       Entity::CreateVisual
L0226  mov      w0, #1
L0227  ldp      x29, x30, [sp, #0x1a0]
L0228  ldp      x20, x19, [sp, #0x190]
L0229  ldp      x22, x21, [sp, #0x180]
L0230  ldp      x24, x23, [sp, #0x170]
L0231  ldp      x26, x25, [sp, #0x160]
L0232  ldp      x28, x27, [sp, #0x150]
L0233  add      sp, sp, #0x1b0
L0234  ret
L0235  bl       ext_00011

; 99622  FocusLaserBullet::Update(nowTime, deltaTime)
L0000  sub      sp, sp, #0x190
L0001  stp      x28, x26, [sp, #0x140]
L0002  stp      x25, x24, [sp, #0x150]
L0003  stp      x23, x22, [sp, #0x160]
L0004  stp      x21, x20, [sp, #0x170]
L0005  stp      x19, x30, [sp, #0x180]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xf14]
L0008  mov      x21, x2
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xf14]
L0020  stp      xzr, xzr, [sp, #0x128]
L0021  stp      xzr, xzr, [sp, #0x118]
L0022  stp      xzr, xzr, [sp, #0x108]
L0023  ldr      x0, [x19, #0x68]
L0024  mov      x1, xzr
L0025  mov      x2, xzr
L0026  bl       ActorEntity::op_Equality
L0027  tbnz     w0, #0, L0067
L0028  ldr      x0, [x19, #0x68]
L0029  cbz      x0, L0245
L0030  mov      x1, xzr
L0031  bl       ActorEntity::get_IsDied
L0032  tbnz     w0, #0, L0067
L0033  adrp     x24, ext_00001
L0034  ldr      x24, [x24, #0x698]
L0035  ldp      x22, x23, [x19, #0x140]
L0036  ldr      x0, [x24]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x23
L0041  mov      x1, x22
L0042  mov      x2, xzr
L0043  bl       FP::op_Addition
L0044  mov      x1, x0
L0045  mov      x0, x20
L0046  mov      x2, xzr
L0047  bl       FP::op_GreaterThanOrEqual
L0048  tbnz     w0, #0, L0067
L0049  ldr      x0, [x19, #0x68]
L0050  mov      x1, xzr
L0051  mov      x2, xzr
L0052  add      x23, sp, #0xb8
L0053  bl       ActorEntity::op_Inequality
L0054  tbz      w0, #0, L0059
L0055  ldr      x1, [x19, #0x68]
L0056  cbz      x1, L0245
L0057  ldrb     w8, [x1, #0x1a0]
L0058  cbz      w8, L0075
L0059  ldr      x8, [x19, #0xd0]
L0060  cbz      x8, L0245
L0061  ldr      x8, [x8, #0x58]
L0062  cbz      x8, L0245
L0063  ldr      x8, [x8, #0x38]
L0064  cbz      x8, L0245
L0065  ldr      w8, [x8, #0x10]
L0066  cbnz     w8, L0167
L0067  mov      w0, wzr
L0068  ldp      x19, x30, [sp, #0x180]
L0069  ldp      x21, x20, [sp, #0x170]
L0070  ldp      x23, x22, [sp, #0x160]
L0071  ldp      x25, x24, [sp, #0x150]
L0072  ldp      x28, x26, [sp, #0x140]
L0073  add      sp, sp, #0x190
L0074  ret
L0075  ldr      x8, [x19, #0xd0]
L0076  cbz      x8, L0245
L0077  ldr      x8, [x8, #0x58]
L0078  cbz      x8, L0245
L0079  ldr      x26, [x8, #0x38]
L0080  cbz      x26, L0245
L0081  adrp     x25, ext_00001
L0082  ldrb     w8, [x26, #0x30]
L0083  ldr      x25, [x25, #0x688]
L0084  cbz      w8, L0130
L0085  ldr      x0, [x19, #0x10]
L0086  cbz      x0, L0245
L0087  mov      x2, xzr
L0088  bl       BattleContext::NeedMirrorByActorForward
L0089  ldr      x1, [x19, #0x68]
L0090  tbz      w0, #0, L0129
L0091  cbz      x1, L0245
L0092  ldr      x8, [x1, #0x30]
L0093  cbz      x8, L0245
L0094  ldr      x9, [x8, #0x48]
L0095  ldur     q0, [x8, #0x38]
L0096  ldr      x0, [x24]
L0097  str      x9, [sp, #0x100]
L0098  str      q0, [sp, #0xf0]
L0099  ldr      w8, [x0, #0xe0]
L0100  ldr      x22, [x26, #0x18]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  mov      x0, x22
L0104  mov      x1, xzr
L0105  bl       FP::op_UnaryNegation
L0106  ldp      x2, x3, [x26, #0x20]
L0107  mov      x1, x0
L0108  add      x0, sp, #0xd0
L0109  mov      x4, xzr
L0110  stp      xzr, xzr, [sp, #0xd8]
L0111  str      xzr, [sp, #0xd0]
L0112  bl       TSVector::.ctor
L0113  ldr      x0, [x25]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  ldr      q0, [sp, #0xf0]
L0118  ldr      x8, [sp, #0x100]
L0119  ldr      q1, [sp, #0xd0]
L0120  ldr      x9, [sp, #0xe0]
L0121  str      q0, [sp, #0xa0]
L0122  str      x8, [sp, #0xb0]
L0123  str      q1, [sp, #0x80]
L0124  str      x9, [sp, #0x90]
L0125  add      x8, sp, #0xb8
L0126  add      x0, sp, #0xa0
L0127  add      x1, sp, #0x80
L0128  b        L0155
L0129  cbz      x1, L0245
L0130  ldr      x8, [x1, #0x30]
L0131  cbz      x8, L0245
L0132  ldr      x9, [x8, #0x48]
L0133  ldur     q0, [x8, #0x38]
L0134  ldr      x0, [x25]
L0135  str      x9, [sp, #0x100]
L0136  str      q0, [sp, #0xf0]
L0137  ldr      x8, [x26, #0x28]
L0138  ldur     q0, [x26, #0x18]
L0139  str      x8, [sp, #0xe0]
L0140  str      q0, [sp, #0xd0]
L0141  ldr      w8, [x0, #0xe0]
L0142  cbnz     w8, L0144
L0143  bl       ext_00016
L0144  ldr      x8, [sp, #0x100]
L0145  ldr      q0, [sp, #0xf0]
L0146  ldr      q1, [sp, #0xd0]
L0147  ldr      x9, [sp, #0xe0]
L0148  str      x8, [sp, #0x70]
L0149  add      x8, sp, #0xb8
L0150  add      x0, sp, #0x60
L0151  add      x1, sp, #0x40
L0152  str      q0, [sp, #0x60]
L0153  str      q1, [sp, #0x40]
L0154  str      x9, [sp, #0x50]
L0155  mov      x2, xzr
L0156  bl       TSVector::op_Addition
L0157  ldr      q0, [x23]
L0158  ldr      x8, [sp, #0xc8]
L0159  add      x1, sp, #0x20
L0160  mov      x0, x19
L0161  str      q0, [sp, #0x120]
L0162  ldr      q0, [sp, #0x120]
L0163  str      x8, [sp, #0x130]
L0164  str      x8, [sp, #0x30]
L0165  str      q0, [sp, #0x20]
L0166  bl       FocusLaserBullet::SetSourcePosition
L0167  ldr      x0, [x19, #0x70]
L0168  mov      x1, xzr
L0169  bl       ActorEntityHelper::IsDied
L0170  tbz      w0, #0, L0179
L0171  mov      x0, x19
L0172  mov      w1, wzr
L0173  bl       FocusLaserBullet::CheckFindTargetInterval
L0174  tbz      w0, #0, L0179
L0175  mov      x0, x19
L0176  bl       FocusLaserBullet::FindNewTarget
L0177  tbz      w0, #0, L0243
L0178  strb     wzr, [x19, #0x158]
L0179  ldrb     w8, [x19, #0x158]
L0180  cbz      w8, L0197
L0181  ldr      x0, [x19, #0x70]
L0182  mov      x1, xzr
L0183  mov      x2, xzr
L0184  bl       ActorEntity::op_Inequality
L0185  tbz      w0, #0, L0200
L0186  add      x8, sp, #0x108
L0187  mov      x0, x19
L0188  bl       FocusLaserBullet::GetLockTargetPos
L0189  ldr      q0, [x23, #0x50]
L0190  ldr      x8, [sp, #0x118]
L0191  mov      x1, sp
L0192  mov      x0, x19
L0193  str      q0, [sp]
L0194  str      x8, [sp, #0x10]
L0195  bl       FocusLaserBullet::SetPosition
L0196  b        L0200
L0197  mov      x0, x19
L0198  mov      x1, x21
L0199  bl       FocusLaserBullet::MoveToTarget
L0200  ldrb     w8, [x19, #0xd8]
L0201  cbz      w8, L0214
L0202  mov      x0, x19
L0203  bl       FocusLaserBullet::CheckFireDamege
L0204  tbz      w0, #0, L0214
L0205  mov      x0, x19
L0206  bl       FocusLaserBullet::CheckMainTargetCanDamage
L0207  tbz      w0, #0, L0214
L0208  ldr      x8, [x19, #0x10]
L0209  cbz      x8, L0245
L0210  ldr      x1, [x8, #0x20]
L0211  ldr      x2, [x19, #0x70]
L0212  mov      x0, x19
L0213  bl       FocusLaserBullet::ProcessHitActor
L0214  ldrb     w8, [x19, #0x128]
L0215  cbz      w8, L0243
L0216  mov      x0, x19
L0217  bl       FocusLaserBullet::CheckFireDamege
L0218  tbz      w0, #0, L0243
L0219  ldr      x8, [x19, #0xd0]
L0220  cbz      x8, L0245
L0221  ldr      x8, [x8, #0x80]
L0222  cbz      x8, L0245
L0223  ldr      x0, [x19, #0x130]
L0224  cbz      x0, L0245
L0225  ldr      w4, [x19, #0x64]
L0226  ldur     x3, [x19, #0x5c]
L0227  ldr      w2, [x8, #0x34]
L0228  mov      x1, x20
L0229  mov      x5, xzr
L0230  bl       ShootPointDamageFunc::TryFire
L0231  tbz      w0, #0, L0238
L0232  ldr      x8, [x19, #0xd0]
L0233  cbz      x8, L0245
L0234  ldrb     w8, [x8, #0x60]
L0235  cbz      w8, L0243
L0236  ldrb     w8, [x19, #0xd8]
L0237  cbnz     w8, L0243
L0238  ldr      x0, [x19, #0x130]
L0239  cbz      x0, L0245
L0240  mov      x1, xzr
L0241  bl       ShootPointDamageFunc::Destroy
L0242  strb     wzr, [x19, #0x128]
L0243  mov      w0, #1
L0244  b        L0068
L0245  bl       ext_00011

; 99623  FocusLaserBullet::CheckMainTargetCanDamage()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0xf15]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xf15]
L0014  ldr      x0, [x22]
L0015  ldr      x20, [x19, #0x100]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  mov      x1, x0
L0023  mov      x0, x20
L0024  mov      x2, xzr
L0025  bl       FP::op_GreaterThan
L0026  tbz      w0, #0, L0039
L0027  ldr      x0, [x22]
L0028  ldr      w20, [x19, #0xf8]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      w0, w20
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  ldr      x1, [x19, #0x100]
L0036  mov      x2, xzr
L0037  bl       FP::op_GreaterThanOrEqual
L0038  tbnz     w0, #0, L0055
L0039  ldr      x8, [x19, #0x10]
L0040  cbz      x8, L0078
L0041  ldr      x0, [x22]
L0042  ldr      x20, [x8, #0x20]
L0043  ldr      x21, [x19, #0x148]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  mov      x0, x20
L0048  mov      x1, x21
L0049  mov      x2, xzr
L0050  bl       FP::op_Subtraction
L0051  ldr      x1, [x19, #0x108]
L0052  mov      x2, xzr
L0053  bl       FP::op_LessThan
L0054  tbz      w0, #0, L0057
L0055  mov      w0, wzr
L0056  b        L0074
L0057  ldr      x8, [x19, #0x10]
L0058  cbz      x8, L0078
L0059  ldr      x0, [x22]
L0060  ldr      x20, [x8, #0x20]
L0061  ldr      x21, [x19, #0x118]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0065
L0064  bl       ext_00016
L0065  mov      x0, x20
L0066  mov      x1, x21
L0067  mov      x2, xzr
L0068  bl       FP::op_Subtraction
L0069  ldr      x1, [x19, #0x110]
L0070  mov      x2, xzr
L0071  bl       FP::op_LessThan
L0072  mvn      w8, w0
L0073  and      w0, w8, #1
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldr      x22, [sp], #0x30
L0077  ret
L0078  bl       ext_00011

; 99624  FocusLaserBullet::CheckFireDamege()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x70]
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Inequality
L0006  tbz      w0, #0, L0012
L0007  ldr      x0, [x19, #0x70]
L0008  cbz      x0, L0019
L0009  mov      x1, xzr
L0010  bl       ActorEntity::get_IsDied
L0011  tbz      w0, #0, L0014
L0012  mov      w0, wzr
L0013  b        L0017
L0014  ldrb     w8, [x19, #0x158]
L0015  cmp      w8, #0
L0016  cset     w0, ne
L0017  ldp      x19, x30, [sp], #0x10
L0018  ret
L0019  bl       ext_00011

; 99625  FocusLaserBullet::CheckLaserShootPointDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xd0]
L0002  cbz      x8, L0012
L0003  ldrb     w8, [x8, #0x60]
L0004  cbz      w8, L0007
L0005  ldrb     w8, [x0, #0xd8]
L0006  cbz      w8, L0009
L0007  mov      w0, wzr
L0008  b        L0010
L0009  mov      w0, #1
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 99626  FocusLaserBullet::GetLockTargetPos()
L0000  sub      sp, sp, #0x40
L0001  stp      x21, x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  adrp     x21, ext_00000
L0004  ldrb     w9, [x21, #0xf16]
L0005  mov      x20, x0
L0006  mov      x19, x8
L0007  tbnz     w9, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xf16]
L0013  ldr      x0, [x20, #0x70]
L0014  mov      x1, xzr
L0015  mov      x2, xzr
L0016  bl       ActorEntity::op_Equality
L0017  tbz      w0, #0, L0030
L0018  adrp     x20, ext_00001
L0019  ldr      x20, [x20, #0x688]
L0020  ldr      x0, [x20]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x20]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldr      x9, [x8, #0x48]
L0027  ldur     q0, [x8, #0x38]
L0028  str      x9, [x19, #0x10]
L0029  b        L0038
L0030  ldr      x0, [x20, #0x70]
L0031  cbz      x0, L0043
L0032  add      x8, sp, #8
L0033  mov      x1, xzr
L0034  bl       ActorEntity::get_Position
L0035  ldr      x8, [sp, #0x18]
L0036  ldur     q0, [sp, #8]
L0037  str      x8, [x19, #0x10]
L0038  str      q0, [x19]
L0039  ldp      x19, x30, [sp, #0x30]
L0040  ldp      x21, x20, [sp, #0x20]
L0041  add      sp, sp, #0x40
L0042  ret
L0043  bl       ext_00011

; 99627  FocusLaserBullet::MoveToTarget(deltaTime)
L0000  sub      sp, sp, #0x1e0
L0001  stp      x28, x24, [sp, #0x1a0]
L0002  stp      x23, x22, [sp, #0x1b0]
L0003  stp      x21, x20, [sp, #0x1c0]
L0004  stp      x19, x30, [sp, #0x1d0]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xf17]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x688]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xf17]
L0018  stp      xzr, xzr, [sp, #0x190]
L0019  stp      xzr, xzr, [sp, #0x180]
L0020  stp      xzr, xzr, [sp, #0x170]
L0021  stp      xzr, xzr, [sp, #0x158]
L0022  str      xzr, [sp, #0x150]
L0023  stp      xzr, xzr, [sp, #0x138]
L0024  str      xzr, [sp, #0x130]
L0025  ldr      x0, [x19, #0x70]
L0026  mov      x1, xzr
L0027  mov      x2, xzr
L0028  bl       ActorEntity::op_Equality
L0029  tbnz     w0, #0, L0166
L0030  ldr      x0, [x19, #0x70]
L0031  cbz      x0, L0172
L0032  mov      x1, xzr
L0033  bl       ActorEntity::get_IsDied
L0034  tbnz     w0, #0, L0166
L0035  add      x8, sp, #0x188
L0036  mov      x0, x19
L0037  add      x23, sp, #0xd8
L0038  bl       FocusLaserBullet::GetLockTargetPos
L0039  ldr      x8, [sp, #0x198]
L0040  ldr      q0, [x23, #0xb0]
L0041  str      x8, [sp, #0x120]
L0042  str      q0, [sp, #0x110]
L0043  ldr      x8, [x19, #0x30]
L0044  cbz      x8, L0172
L0045  adrp     x24, ext_00001
L0046  ldr      x24, [x24, #0x688]
L0047  ldr      x9, [x8, #0x48]
L0048  ldur     q0, [x8, #0x38]
L0049  ldr      x0, [x24]
L0050  str      x9, [sp, #0x100]
L0051  str      q0, [sp, #0xf0]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      x8, [sp, #0x120]
L0056  ldr      q0, [sp, #0x110]
L0057  ldr      q1, [sp, #0xf0]
L0058  ldr      x9, [sp, #0x100]
L0059  str      x8, [sp, #0xd0]
L0060  add      x8, sp, #0xd8
L0061  add      x0, sp, #0xc0
L0062  add      x1, sp, #0xa0
L0063  mov      x2, xzr
L0064  str      q0, [sp, #0xc0]
L0065  str      q1, [sp, #0xa0]
L0066  str      x9, [sp, #0xb0]
L0067  bl       TSVector::op_Subtraction
L0068  ldr      x8, [sp, #0xe8]
L0069  ldr      q0, [x23]
L0070  add      x0, sp, #0x170
L0071  mov      x1, xzr
L0072  str      x8, [sp, #0x180]
L0073  add      x8, sp, #0xd8
L0074  str      q0, [sp, #0x170]
L0075  bl       TSVector::get_normalized
L0076  ldr      q0, [x23]
L0077  ldr      x8, [sp, #0xe8]
L0078  str      q0, [sp, #0x150]
L0079  str      x8, [sp, #0x160]
L0080  ldr      x8, [x19, #0xd0]
L0081  cbz      x8, L0172
L0082  ldr      x8, [x8, #0x58]
L0083  cbz      x8, L0172
L0084  adrp     x9, ext_00001
L0085  ldr      x9, [x9, #0x698]
L0086  ldp      x22, x21, [x8, #0x40]
L0087  ldr      x0, [x9]
L0088  ldr      w9, [x0, #0xe0]
L0089  cbnz     w9, L0091
L0090  bl       ext_00016
L0091  mov      x0, x22
L0092  mov      x1, x21
L0093  mov      x2, xzr
L0094  bl       FP::op_Addition
L0095  mov      x1, x20
L0096  mov      x2, xzr
L0097  bl       FP::op_Multiply
L0098  ldr      x8, [sp, #0x160]
L0099  ldr      q0, [sp, #0x150]
L0100  add      x1, sp, #0x80
L0101  mov      x2, xzr
L0102  str      x8, [sp, #0x90]
L0103  add      x8, sp, #0xd8
L0104  str      q0, [sp, #0x80]
L0105  bl       TSVector::op_Multiply
L0106  ldr      q0, [x23]
L0107  ldr      x8, [sp, #0xe8]
L0108  add      x0, sp, #0x170
L0109  mov      x1, xzr
L0110  str      q0, [sp, #0x130]
L0111  str      x8, [sp, #0x140]
L0112  bl       TSVector::get_sqrMagnitude
L0113  mov      x20, x0
L0114  add      x0, sp, #0x130
L0115  mov      x1, xzr
L0116  bl       TSVector::get_sqrMagnitude
L0117  mov      x1, x0
L0118  mov      x0, x20
L0119  mov      x2, xzr
L0120  bl       FP::op_LessThan
L0121  tbz      w0, #0, L0132
L0122  ldr      q0, [x23, #0xb0]
L0123  ldr      x8, [sp, #0x198]
L0124  add      x1, sp, #0x60
L0125  mov      x0, x19
L0126  str      q0, [sp, #0x60]
L0127  str      x8, [sp, #0x70]
L0128  bl       FocusLaserBullet::SetPosition
L0129  mov      w8, #1
L0130  strb     w8, [x19, #0x158]
L0131  b        L0166
L0132  ldr      x8, [x19, #0x30]
L0133  cbz      x8, L0172
L0134  ldur     q0, [x8, #0x38]
L0135  ldr      x8, [x8, #0x48]
L0136  ldr      q1, [sp, #0x130]
L0137  ldr      x9, [sp, #0x140]
L0138  ldr      x0, [x24]
L0139  str      x8, [sp, #0x120]
L0140  str      q0, [sp, #0x110]
L0141  str      q1, [sp, #0xf0]
L0142  str      x9, [sp, #0x100]
L0143  ldr      w8, [x0, #0xe0]
L0144  cbnz     w8, L0146
L0145  bl       ext_00016
L0146  ldr      x8, [sp, #0x120]
L0147  ldr      q0, [sp, #0x110]
L0148  ldr      q1, [sp, #0xf0]
L0149  ldr      x9, [sp, #0x100]
L0150  str      x8, [sp, #0x50]
L0151  add      x8, sp, #0xd8
L0152  add      x0, sp, #0x40
L0153  add      x1, sp, #0x20
L0154  mov      x2, xzr
L0155  str      q0, [sp, #0x40]
L0156  str      q1, [sp, #0x20]
L0157  str      x9, [sp, #0x30]
L0158  bl       TSVector::op_Addition
L0159  ldr      q0, [x23]
L0160  ldr      x8, [sp, #0xe8]
L0161  mov      x1, sp
L0162  mov      x0, x19
L0163  str      q0, [sp]
L0164  str      x8, [sp, #0x10]
L0165  bl       FocusLaserBullet::SetPosition
L0166  ldp      x19, x30, [sp, #0x1d0]
L0167  ldp      x21, x20, [sp, #0x1c0]
L0168  ldp      x23, x22, [sp, #0x1b0]
L0169  ldp      x28, x24, [sp, #0x1a0]
L0170  add      sp, sp, #0x1e0
L0171  ret
L0172  bl       ext_00011

; 99628  FocusLaserBullet::CheckFindTargetInterval(forceFind)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xf18]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xf18]
L0012  tbnz     w20, #0, L0037
L0013  ldr      x8, [x19, #0x10]
L0014  cbz      x8, L0045
L0015  adrp     x9, ext_00001
L0016  ldr      x9, [x9, #0x698]
L0017  ldr      x20, [x8, #0x20]
L0018  ldr      x21, [x19, #0x160]
L0019  ldr      x0, [x9]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x20
L0024  mov      x1, x21
L0025  mov      x2, xzr
L0026  bl       FP::op_Subtraction
L0027  ldr      x8, [x19, #0xd0]
L0028  cbz      x8, L0045
L0029  ldr      x8, [x8, #0x58]
L0030  cbz      x8, L0045
L0031  ldr      x1, [x8, #0x50]
L0032  mov      x2, xzr
L0033  bl       FP::op_LessThanOrEqual
L0034  tbz      w0, #0, L0037
L0035  mov      w0, wzr
L0036  b        L0042
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0045
L0039  ldr      x8, [x8, #0x20]
L0040  mov      w0, #1
L0041  str      x8, [x19, #0x160]
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldp      x21, x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 99629  FocusLaserBullet::FindNewTarget()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf19]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0x860]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf19]
L0011  ldr      x8, [x19, #0xd0]
L0012  cbz      x8, L0040
L0013  ldr      x8, [x8, #0x58]
L0014  cbz      x8, L0040
L0015  adrp     x9, ext_00184
L0016  ldr      x9, [x9, #0x860]
L0017  ldr      x20, [x19, #0x68]
L0018  ldr      w21, [x8, #0x58]
L0019  ldr      x0, [x9]
L0020  ldr      w9, [x0, #0xe0]
L0021  cbnz     w9, L0023
L0022  bl       ext_00016
L0023  mov      x0, x20
L0024  mov      w1, w21
L0025  mov      x2, xzr
L0026  bl       EntitySelectTargetHelper::FindTarget
L0027  ldr      x8, [x19, #0xd0]
L0028  str      x0, [x19, #0x70]
L0029  cbz      x8, L0040
L0030  ldrb     w8, [x8, #0x60]
L0031  cbz      w8, L0035
L0032  ldr      x8, [x19, #0x130]
L0033  cbz      x8, L0035
L0034  str      x0, [x8, #0xf8]
L0035  ldp      x19, x30, [sp, #0x10]
L0036  mov      x1, xzr
L0037  mov      x2, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        ActorEntity::op_Inequality
L0040  bl       ext_00011

; 99630  FocusLaserBullet::SetMainTargetIgnoreLaserDamage()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0xd0]
L0002  cbz      x8, L0011
L0003  ldrb     w8, [x8, #0x60]
L0004  cbz      w8, L0009
L0005  ldr      x8, [x0, #0x130]
L0006  cbz      x8, L0009
L0007  ldr      x9, [x0, #0x70]
L0008  str      x9, [x8, #0xf8]
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011

; 99631  FocusLaserBullet::ProcessHitActor(nowTime, actor)
L0000  sub      sp, sp, #0x1a0
L0001  stp      x28, x22, [sp, #0x170]
L0002  stp      x21, x20, [sp, #0x180]
L0003  stp      x19, x30, [sp, #0x190]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xf1a]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x688]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf1a]
L0015  stp      xzr, xzr, [sp, #0x158]
L0016  str      xzr, [sp, #0x150]
L0017  stp      xzr, xzr, [sp, #0x138]
L0018  str      xzr, [sp, #0x130]
L0019  stp      xzr, xzr, [sp, #0x118]
L0020  str      xzr, [sp, #0x110]
L0021  ldr      x8, [x19, #0xd0]
L0022  cbz      x8, L0151
L0023  ldr      x8, [x8, #0x70]
L0024  cbz      x8, L0151
L0025  ldr      x9, [x19, #0x88]
L0026  cbz      x9, L0151
L0027  ldr      w8, [x8, #0x74]
L0028  ldr      w9, [x9, #0x18]
L0029  cmp      w8, w9
L0030  b.hs     L0152
L0031  ldr      x0, [x19, #0x120]
L0032  cbz      x0, L0151
L0033  mov      x1, x21
L0034  mov      x2, x20
L0035  mov      x3, xzr
L0036  bl       SkillShootPointNumLimit::CheckHitRecord
L0037  tbz      w0, #0, L0145
L0038  mov      x0, x19
L0039  mov      x1, x20
L0040  str      x21, [x19, #0x118]
L0041  bl       FocusLaserBullet::OnHitTarget
L0042  ldr      w8, [x19, #0xf8]
L0043  ldr      x9, [x19, #0xd0]
L0044  add      w8, w8, #1
L0045  str      w8, [x19, #0xf8]
L0046  cbz      x9, L0151
L0047  ldr      w9, [x9, #0xa0]
L0048  cmp      w9, #1
L0049  b.lt     L0145
L0050  sdiv     w10, w8, w9
L0051  msub     w8, w10, w9, w8
L0052  cbnz     w8, L0145
L0053  ldr      x8, [x19, #0x30]
L0054  cbz      x8, L0151
L0055  ldr      x9, [x8, #0x48]
L0056  ldur     q0, [x8, #0x38]
L0057  adrp     x10, ext_00001
L0058  ldr      x10, [x10, #0x688]
L0059  str      x9, [sp, #0x100]
L0060  str      q0, [sp, #0xf0]
L0061  ldr      x9, [x8, #0x20]
L0062  ldr      q0, [x8, #0x10]
L0063  ldr      x0, [x10]
L0064  str      x9, [sp, #0xe0]
L0065  str      q0, [sp, #0xd0]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  ldr      x8, [sp, #0x100]
L0070  ldr      q0, [sp, #0xf0]
L0071  ldr      q1, [sp, #0xd0]
L0072  ldr      x9, [sp, #0xe0]
L0073  str      x8, [sp, #0xa0]
L0074  add      x8, sp, #0xb0
L0075  add      x0, sp, #0x90
L0076  add      x1, sp, #0x70
L0077  mov      x2, xzr
L0078  str      q0, [sp, #0x90]
L0079  str      q1, [sp, #0x70]
L0080  str      x9, [sp, #0x80]
L0081  bl       TSVector::op_Subtraction
L0082  ldr      x8, [sp, #0xc0]
L0083  ldr      q0, [sp, #0xb0]
L0084  add      x0, sp, #0x130
L0085  mov      x1, xzr
L0086  str      x8, [sp, #0x160]
L0087  str      q0, [sp, #0x150]
L0088  str      q0, [sp, #0x130]
L0089  str      x8, [sp, #0x140]
L0090  bl       TSVector::Negate
L0091  ldr      x9, [x19, #0x30]
L0092  cbz      x9, L0151
L0093  ldr      x8, [x9, #0x48]
L0094  ldur     q0, [x9, #0x38]
L0095  str      x8, [sp, #0x120]
L0096  str      q0, [sp, #0x110]
L0097  ldr      x8, [x19, #0xd0]
L0098  cbz      x8, L0151
L0099  ldr      w10, [x8, #0xa8]
L0100  cmp      w10, #1
L0101  b.eq     L0105
L0102  cbnz     w10, L0110
L0103  add      x9, x9, #0x10
L0104  b        L0106
L0105  add      x9, x9, #0x38
L0106  ldr      x10, [x9, #0x10]
L0107  ldr      q0, [x9]
L0108  str      x10, [sp, #0x120]
L0109  str      q0, [sp, #0x110]
L0110  ldr      x0, [x19, #0x80]
L0111  ldr      w1, [x19, #0x4c]
L0112  ldr      w2, [x8, #0xa4]
L0113  ldr      q0, [sp, #0x150]
L0114  ldr      x8, [sp, #0x160]
L0115  ldr      q1, [sp, #0x110]
L0116  ldr      x9, [sp, #0x120]
L0117  ldr      q2, [sp, #0x130]
L0118  ldr      x10, [sp, #0x140]
L0119  str      q0, [sp, #0xf0]
L0120  str      x8, [sp, #0x100]
L0121  str      q1, [sp, #0xd0]
L0122  str      x9, [sp, #0xe0]
L0123  str      q2, [sp, #0xb0]
L0124  str      x10, [sp, #0xc0]
L0125  cbz      x0, L0151
L0126  ldr      w7, [x19, #0x50]
L0127  ldr      q0, [sp, #0xf0]
L0128  ldr      x8, [sp, #0x100]
L0129  ldr      q1, [sp, #0xd0]
L0130  ldr      x9, [sp, #0xe0]
L0131  ldr      q2, [sp, #0xb0]
L0132  ldr      x10, [sp, #0xc0]
L0133  add      x3, sp, #0x50
L0134  add      x4, sp, #0x30
L0135  add      x5, sp, #0x10
L0136  mov      w6, wzr
L0137  str      q0, [sp, #0x50]
L0138  str      x8, [sp, #0x60]
L0139  str      q1, [sp, #0x30]
L0140  str      x9, [sp, #0x40]
L0141  str      q2, [sp, #0x10]
L0142  str      x10, [sp, #0x20]
L0143  str      xzr, [sp]
L0144  bl       SkillRepeatMgr::TriggerHitSceneEvent
L0145  ldp      x19, x30, [sp, #0x190]
L0146  ldp      x21, x20, [sp, #0x180]
L0147  ldp      x28, x22, [sp, #0x170]
L0148  mov      w0, #1
L0149  add      sp, sp, #0x1a0
L0150  ret
L0151  bl       ext_00011
L0152  bl       ext_00012

; 99632  FocusLaserBullet::OnHitTarget(actor)
L0000  sub      sp, sp, #0x110
L0001  stp      x28, x24, [sp, #0xd0]
L0002  stp      x23, x22, [sp, #0xe0]
L0003  stp      x21, x20, [sp, #0xf0]
L0004  stp      x19, x30, [sp, #0x100]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xf1b]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x40]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x48]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x50]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xf1b]
L0024  stp      xzr, xzr, [sp, #0xb8]
L0025  str      xzr, [sp, #0xb0]
L0026  cbz      x19, L0183
L0027  mov      x0, x19
L0028  mov      x1, xzr
L0029  bl       ActorEntity::get_IsDied
L0030  tbnz     w0, #0, L0177
L0031  add      x8, sp, #0x70
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  bl       ActorEntity::get_Position
L0035  ldr      q0, [sp, #0x70]
L0036  ldr      x8, [sp, #0x80]
L0037  str      q0, [sp, #0x90]
L0038  str      x8, [sp, #0xa0]
L0039  ldr      x0, [x20, #0x68]
L0040  cbz      x0, L0183
L0041  adrp     x21, ext_00001
L0042  ldr      x21, [x21, #0x688]
L0043  add      x8, sp, #0x58
L0044  mov      x1, xzr
L0045  bl       ActorEntity::get_Position
L0046  ldur     q0, [sp, #0x58]
L0047  ldr      x8, [sp, #0x68]
L0048  ldr      x0, [x21]
L0049  str      q0, [sp, #0x70]
L0050  str      x8, [sp, #0x80]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  ldr      x8, [sp, #0xa0]
L0055  ldr      q0, [sp, #0x90]
L0056  ldr      q1, [sp, #0x70]
L0057  ldr      x9, [sp, #0x80]
L0058  str      x8, [sp, #0x50]
L0059  add      x8, sp, #0x58
L0060  add      x0, sp, #0x40
L0061  add      x1, sp, #0x20
L0062  mov      x2, xzr
L0063  str      q0, [sp, #0x40]
L0064  str      q1, [sp, #0x20]
L0065  str      x9, [sp, #0x30]
L0066  bl       TSVector::op_Subtraction
L0067  ldur     q0, [sp, #0x58]
L0068  ldr      x8, [sp, #0x68]
L0069  str      q0, [sp, #0xb0]
L0070  str      x8, [sp, #0xc0]
L0071  ldr      x8, [x20, #0xd0]
L0072  cbz      x8, L0183
L0073  ldr      x21, [x8, #0x70]
L0074  cbz      x21, L0183
L0075  ldr      w8, [x21, #0x14]
L0076  cmp      w8, #3
L0077  b.ne     L0080
L0078  mov      x22, xzr
L0079  b        L0107
L0080  ldr      x1, [x20, #0xe8]
L0081  cbz      x1, L0183
L0082  ldr      x8, [x20, #0x68]
L0083  ldr      x22, [x20, #0xf0]
L0084  stp      x8, x19, [x1, #0x18]
L0085  ldr      w8, [x21, #0x10]
L0086  str      w8, [x1, #0x28]
L0087  ldr      w8, [x20, #0x4c]
L0088  str      w8, [x1, #0x10]
L0089  ldr      x8, [x20, #0x88]
L0090  cbz      x8, L0183
L0091  ldrsw    x9, [x21, #0x74]
L0092  ldr      w10, [x8, #0x18]
L0093  cmp      w9, w10
L0094  b.hs     L0184
L0095  ldr      x10, [x20, #0x10]
L0096  cbz      x10, L0183
L0097  ldr      x0, [x10, #0x60]
L0098  cbz      x0, L0183
L0099  add      x8, x8, x9, lsl #3
L0100  ldr      x4, [x8, #0x20]
L0101  ldr      x3, [x20, #0xe0]
L0102  mov      x2, x22
L0103  mov      w5, wzr
L0104  mov      x6, xzr
L0105  mov      x7, xzr
L0106  bl       SkillDamageHelper::CalWeaponDamage
L0107  adrp     x24, ext_00241
L0108  ldr      x24, [x24, #0x50]
L0109  ldr      x0, [x24]
L0110  bl       ext_00030
L0111  cbz      x0, L0183
L0112  adrp     x8, ext_00241
L0113  ldr      x8, [x8, #0x40]
L0114  ldr      x1, [x8]
L0115  bl       ext_00058
L0116  ldr      x8, [x20, #0x30]
L0117  cbz      x8, L0183
L0118  ldr      x9, [x8, #0x88]
L0119  ldur     q0, [x8, #0x78]
L0120  ldr      w2, [x20, #0x54]
L0121  mov      x23, x0
L0122  str      x9, [sp, #0xa0]
L0123  str      q0, [sp, #0x90]
L0124  cbz      x0, L0183
L0125  ldr      q0, [sp, #0x90]
L0126  ldr      x8, [sp, #0xa0]
L0127  mov      x3, sp
L0128  mov      x0, x23
L0129  mov      x1, x19
L0130  mov      x4, x22
L0131  mov      x5, xzr
L0132  str      q0, [sp]
L0133  str      x8, [sp, #0x10]
L0134  bl       SkillTriggleShootData::Set
L0135  add      x8, sp, #0x58
L0136  mov      x0, x19
L0137  mov      x1, xzr
L0138  bl       ActorEntity::get_Position
L0139  ldr      x8, [sp, #0x68]
L0140  ldur     q0, [sp, #0x58]
L0141  str      x8, [sp, #0x80]
L0142  str      q0, [sp, #0x70]
L0143  str      x8, [x23, #0x30]
L0144  str      q0, [x23, #0x20]
L0145  ldr      x8, [x20, #0x30]
L0146  cbz      x8, L0183
L0147  ldr      x9, [x8, #0x88]
L0148  ldur     q0, [x8, #0x78]
L0149  str      x9, [x23, #0x48]
L0150  stur     q0, [x23, #0x38]
L0151  ldr      x0, [x20, #0x80]
L0152  cbz      x0, L0183
L0153  ldp      w1, w3, [x20, #0x4c]
L0154  mov      x2, x23
L0155  mov      x4, xzr
L0156  bl       SkillRepeatMgr::TriggerShootEvent
L0157  ldr      x0, [x24]
L0158  bl       ext_00030
L0159  cbz      x0, L0183
L0160  adrp     x8, ext_00241
L0161  ldr      x8, [x8, #0x48]
L0162  mov      x1, x23
L0163  ldr      x2, [x8]
L0164  bl       ext_00065
L0165  cbz      x22, L0177
L0166  ldr      x8, [sp, #0xc0]
L0167  ldr      q0, [sp, #0xb0]
L0168  mov      x0, x19
L0169  mov      x2, x22
L0170  str      x8, [x22, #0x40]
L0171  str      q0, [x22, #0x30]
L0172  ldr      x1, [x20, #0x68]
L0173  ldr      x4, [x20, #0x90]
L0174  mov      x3, x21
L0175  mov      x5, xzr
L0176  bl       ActorEntityEventHelper::SendSkillImpacted
L0177  ldp      x19, x30, [sp, #0x100]
L0178  ldp      x21, x20, [sp, #0xf0]
L0179  ldp      x23, x22, [sp, #0xe0]
L0180  ldp      x28, x24, [sp, #0xd0]
L0181  add      sp, sp, #0x110
L0182  ret
L0183  bl       ext_00011
L0184  bl       ext_00012

; 99633  FocusLaserBullet::SetSourcePosition(pos)
L0000  sub      sp, sp, #0x50
L0001  stp      x19, x30, [sp, #0x40]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x30]
L0004  ldr      x8, [x1, #0x10]
L0005  ldr      q0, [x1]
L0006  str      x8, [sp, #0x30]
L0007  str      q0, [sp, #0x20]
L0008  cbz      x0, L0021
L0009  ldr      q0, [sp, #0x20]
L0010  ldr      x8, [sp, #0x30]
L0011  mov      x1, sp
L0012  mov      x2, xzr
L0013  str      q0, [sp]
L0014  str      x8, [sp, #0x10]
L0015  bl       EntityTransform::set_SourcePosition
L0016  mov      x0, x19
L0017  bl       FocusLaserBullet::RefreshShootPointParam
L0018  ldp      x19, x30, [sp, #0x40]
L0019  add      sp, sp, #0x50
L0020  ret
L0021  bl       ext_00011

; 99634  FocusLaserBullet::SetPosition(pos)
L0000  sub      sp, sp, #0x50
L0001  stp      x19, x30, [sp, #0x40]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x30]
L0004  ldr      x8, [x1, #0x10]
L0005  ldr      q0, [x1]
L0006  str      x8, [sp, #0x30]
L0007  str      q0, [sp, #0x20]
L0008  cbz      x0, L0028
L0009  ldr      q0, [sp, #0x20]
L0010  ldr      x8, [sp, #0x30]
L0011  mov      x1, sp
L0012  mov      x2, xzr
L0013  str      q0, [sp]
L0014  str      x8, [sp, #0x10]
L0015  bl       EntityTransform::set_position
L0016  mov      x0, x19
L0017  bl       FocusLaserBullet::RefreshShootPointParam
L0018  mov      w1, #0x421
L0019  mov      w3, #1
L0020  mov      x0, x19
L0021  mov      x2, xzr
L0022  mov      w4, wzr
L0023  mov      x5, xzr
L0024  bl       Entity::SendVisualEvent
L0025  ldp      x19, x30, [sp, #0x40]
L0026  add      sp, sp, #0x50
L0027  ret
L0028  bl       ext_00011

; 99635  FocusLaserBullet::RefreshShootPointParam()
L0000  sub      sp, sp, #0x1d0
L0001  str      x28, [sp, #0x1a0]
L0002  stp      x21, x20, [sp, #0x1b0]
L0003  stp      x19, x30, [sp, #0x1c0]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xf1c]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xf1c]
L0016  stp      xzr, xzr, [sp, #0x188]
L0017  str      xzr, [sp, #0x180]
L0018  stp      xzr, xzr, [sp, #0x168]
L0019  str      xzr, [sp, #0x160]
L0020  stp      xzr, xzr, [sp, #0x148]
L0021  str      xzr, [sp, #0x140]
L0022  ldrb     w8, [x19, #0x128]
L0023  cbz      w8, L0124
L0024  ldr      x8, [x19, #0x30]
L0025  cbz      x8, L0129
L0026  ldr      x9, [x8, #0x48]
L0027  ldur     q0, [x8, #0x38]
L0028  adrp     x21, ext_00001
L0029  str      x9, [sp, #0x190]
L0030  str      q0, [sp, #0x180]
L0031  ldr      x10, [x8, #0x20]
L0032  ldr      q1, [x8, #0x10]
L0033  adrp     x8, ext_00001
L0034  ldr      x8, [x8, #0x688]
L0035  str      x10, [sp, #0x170]
L0036  str      q1, [sp, #0x160]
L0037  ldr      x20, [x19, #0x130]
L0038  ldr      x0, [x8]
L0039  str      q0, [sp, #0x120]
L0040  str      x9, [sp, #0x130]
L0041  str      q1, [sp, #0x100]
L0042  str      x10, [sp, #0x110]
L0043  ldr      w8, [x0, #0xe0]
L0044  ldr      x21, [x21, #0x698]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  ldr      x8, [sp, #0x130]
L0048  ldr      q0, [sp, #0x120]
L0049  ldr      q1, [sp, #0x100]
L0050  ldr      x9, [sp, #0x110]
L0051  str      x8, [sp, #0xb0]
L0052  add      x8, sp, #0xc0
L0053  add      x0, sp, #0xa0
L0054  add      x1, sp, #0x80
L0055  mov      x2, xzr
L0056  str      q0, [sp, #0xa0]
L0057  str      q1, [sp, #0x80]
L0058  str      x9, [sp, #0x90]
L0059  bl       TSVector::op_Addition
L0060  ldr      q0, [sp, #0xc0]
L0061  ldr      x8, [sp, #0xd0]
L0062  ldr      x0, [x21]
L0063  str      q0, [sp, #0xe0]
L0064  str      x8, [sp, #0xf0]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  mov      w0, #2
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  ldr      x8, [sp, #0xf0]
L0072  ldr      q0, [sp, #0xe0]
L0073  mov      x1, x0
L0074  add      x0, sp, #0x40
L0075  str      x8, [sp, #0x50]
L0076  add      x8, sp, #0x60
L0077  mov      x2, xzr
L0078  str      q0, [sp, #0x40]
L0079  bl       TSVector::op_Division
L0080  ldr      q0, [sp, #0x60]
L0081  ldr      x8, [sp, #0x70]
L0082  str      q0, [sp, #0xc0]
L0083  str      x8, [sp, #0xd0]
L0084  cbz      x20, L0129
L0085  ldr      x8, [sp, #0xd0]
L0086  ldr      q0, [sp, #0xc0]
L0087  add      x0, sp, #0x20
L0088  mov      x1, sp
L0089  str      x8, [x20, #0x88]
L0090  stur     q0, [x20, #0x78]
L0091  ldr      x8, [sp, #0x190]
L0092  ldr      q0, [sp, #0x180]
L0093  ldr      q1, [sp, #0x160]
L0094  ldr      x9, [sp, #0x170]
L0095  str      x8, [sp, #0x30]
L0096  add      x8, sp, #0x60
L0097  mov      x2, xzr
L0098  str      q0, [sp, #0x20]
L0099  str      q1, [sp]
L0100  str      x9, [sp, #0x10]
L0101  bl       TSVector::op_Subtraction
L0102  ldr      x9, [sp, #0x70]
L0103  ldr      q0, [sp, #0x60]
L0104  str      x9, [sp, #0x150]
L0105  str      q0, [sp, #0x140]
L0106  ldr      x8, [x19, #0x130]
L0107  str      q0, [sp, #0x60]
L0108  str      x9, [sp, #0x70]
L0109  cbz      x8, L0129
L0110  ldr      x9, [sp, #0x70]
L0111  ldr      q0, [sp, #0x60]
L0112  str      x9, [x8, #0xa0]
L0113  str      q0, [x8, #0x90]
L0114  ldr      x8, [x19, #0x130]
L0115  cbz      x8, L0129
L0116  ldr      x8, [x8, #0x28]
L0117  cbz      x8, L0129
L0118  ldr      x19, [x8, #0x28]
L0119  add      x0, sp, #0x140
L0120  mov      x1, xzr
L0121  bl       TSVector::get_magnitude
L0122  cbz      x19, L0129
L0123  str      x0, [x19, #0x10]
L0124  ldp      x19, x30, [sp, #0x1c0]
L0125  ldp      x21, x20, [sp, #0x1b0]
L0126  ldr      x28, [sp, #0x1a0]
L0127  add      sp, sp, #0x1d0
L0128  ret
L0129  bl       ext_00011

; 99636  FocusLaserBullet::.ctor()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00000
L0006  adrp     x20, ext_00241
L0007  adrp     x27, ext_00184
L0008  adrp     x26, ext_00241
L0009  adrp     x23, ext_00241
L0010  adrp     x22, ext_00001
L0011  adrp     x21, ext_00001
L0012  ldr      x20, [x20, #0xa00]
L0013  ldrb     w8, [x24, #0xf1d]
L0014  ldr      x27, [x27, #0x950]
L0015  ldr      x26, [x26, #0xa20]
L0016  ldr      x23, [x23, #0xa08]
L0017  ldr      x22, [x22, #0x728]
L0018  ldr      x21, [x21, #0x698]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0047
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x950]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00241
L0028  ldr      x0, [x0, #0xa00]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xea0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xea8]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00241
L0037  ldr      x0, [x0, #0xa08]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00241
L0040  ldr      x0, [x0, #0xa20]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0x728]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x24, #0xf1d]
L0047  ldr      x0, [x20]
L0048  adrp     x25, ext_00001
L0049  adrp     x24, ext_00001
L0050  ldr      x25, [x25, #0xea8]
L0051  ldr      x24, [x24, #0xea0]
L0052  bl       ext_00004
L0053  mov      x1, xzr
L0054  mov      x20, x0
L0055  bl       HitInfo::.ctor
L0056  str      x20, [x19, #0xe8]
L0057  ldr      x0, [x27]
L0058  bl       ext_00004
L0059  mov      x1, xzr
L0060  mov      x20, x0
L0061  bl       DamageInfo::.ctor
L0062  str      x20, [x19, #0xf0]
L0063  ldr      x0, [x26]
L0064  bl       ext_00004
L0065  mov      x1, xzr
L0066  mov      x20, x0
L0067  bl       SkillShootPointNumLimit::.ctor
L0068  str      x20, [x19, #0x120]
L0069  ldr      x0, [x23]
L0070  bl       ext_00004
L0071  mov      x1, xzr
L0072  mov      x20, x0
L0073  bl       ShootPointDamageFunc::.ctor
L0074  str      x20, [x19, #0x130]
L0075  ldr      x0, [x22]
L0076  bl       ext_00004
L0077  mov      x1, xzr
L0078  mov      x20, x0
L0079  bl       SkillShootTestParam::.ctor
L0080  str      x20, [x19, #0x138]
L0081  ldr      x0, [x21]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0086
L0084  bl       ext_00016
L0085  ldr      x0, [x21]
L0086  ldr      x8, [x0, #0xb8]
L0087  ldr      x8, [x8, #0x30]
L0088  str      x8, [x19, #0x148]
L0089  ldr      x0, [x25]
L0090  bl       ext_00004
L0091  ldr      x1, [x24]
L0092  mov      x20, x0
L0093  bl       ext_00055
L0094  str      x20, [x19, #0x150]
L0095  mov      x0, x19
L0096  ldp      x19, x30, [sp, #0x40]
L0097  ldp      x21, x20, [sp, #0x30]
L0098  ldp      x23, x22, [sp, #0x20]
L0099  ldp      x25, x24, [sp, #0x10]
L0100  ldp      x27, x26, [sp], #0x50
L0101  b        Bullet::.ctor
