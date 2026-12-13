; 99741  ShootPointShieldFunc::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 99742  ShootPointShieldFunc::Init(context, skillId, elemData, caster, ownerBullet)
L0000  str      x30, [sp, #-0x10]!
L0001  str      x1, [x0, #0x10]
L0002  str      w2, [x0, #0x18]
L0003  cbz      x3, L0011
L0004  ldr      x8, [x3, #0x70]
L0005  str      x4, [x0, #0x68]
L0006  str      wzr, [x0, #0x78]
L0007  stp      x3, x5, [x0, #0x80]
L0008  str      x8, [x0, #0x20]
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011

; 99743  ShootPointShieldFunc::Destroy()
L0000  str      wzr, [x0, #0x18]
L0001  ret

; 99744  ShootPointShieldFunc::SetPosition(pos)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x38]
L0003  stur     q0, [x0, #0x28]
L0004  ret

; 99745  ShootPointShieldFunc::SetForward(forward)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xf54]
L0006  ldr      x21, [x21, #0x688]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x688]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf54]
L0015  ldr      x8, [x20, #0x10]
L0016  ldr      q0, [x20]
L0017  str      x8, [x19, #0x50]
L0018  str      q0, [x19, #0x40]!
L0019  ldr      x0, [x21]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  mov      x1, xzr
L0027  ldr      x22, [sp], #0x30
L0028  b        TSVector::Normalize

; 99746  ShootPointShieldFunc::SetTargetType(type)
L0000  str      w1, [x0, #0x60]
L0001  ret

; 99747  ShootPointShieldFunc::SetMateLevel(level)
L0000  ret

; 99748  ShootPointShieldFunc::CheckFirstFireOnFree(nowTime, shootId, side)
L0000  ret

; 99749  ShootPointShieldFunc::TryFire(nowTime, shootId, side)
L0000  sub      sp, sp, #0x180
L0001  str      x28, [sp, #0x130]
L0002  stp      x25, x24, [sp, #0x140]
L0003  stp      x23, x22, [sp, #0x150]
L0004  stp      x21, x20, [sp, #0x160]
L0005  stp      x19, x30, [sp, #0x170]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xf55]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xc10]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xc18]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x88]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x90]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0xc20]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xaa0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0x688]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xf55]
L0036  stp      xzr, xzr, [sp, #0x118]
L0037  str      xzr, [sp, #0x110]
L0038  ldr      x8, [x19, #0x80]
L0039  cbz      x8, L0312
L0040  ldr      w9, [x8, #0x8c]
L0041  cmp      w9, #1
L0042  b.lt     L0046
L0043  ldr      w10, [x19, #0x78]
L0044  cmp      w10, w9
L0045  b.ge     L0288
L0046  ldr      x9, [x19, #0x38]
L0047  ldur     q0, [x19, #0x28]
L0048  str      x9, [sp, #0x120]
L0049  str      q0, [sp, #0x110]
L0050  ldr      x8, [x8, #0x70]
L0051  cbz      x8, L0312
L0052  ldr      x21, [x8, #0x18]
L0053  cbz      x21, L0312
L0054  adrp     x8, ext_00001
L0055  ldr      x8, [x8, #0xaa0]
L0056  adrp     x22, ext_00001
L0057  ldr      x20, [x21, #0x10]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  ldr      x22, [x22, #0x698]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  mov      x0, x20
L0064  mov      x1, xzr
L0065  bl       TSMath::Abs
L0066  ldr      x8, [x22]
L0067  mov      x20, x0
L0068  ldr      w9, [x8, #0xe0]
L0069  cbnz     w9, L0073
L0070  mov      x0, x8
L0071  bl       ext_00016
L0072  ldr      x8, [x22]
L0073  ldr      x8, [x8, #0xb8]
L0074  mov      x0, x20
L0075  mov      x2, xzr
L0076  ldr      x1, [x8, #0x58]
L0077  bl       FP::op_GreaterThan
L0078  tbz      w0, #0, L0123
L0079  adrp     x8, ext_00001
L0080  ldr      x8, [x8, #0x688]
L0081  ldr      q0, [sp, #0x110]
L0082  ldr      x9, [sp, #0x120]
L0083  add      x22, sp, #0xb8
L0084  ldr      x0, [x8]
L0085  str      q0, [sp, #0xf0]
L0086  str      x9, [sp, #0x100]
L0087  add      x20, x19, #0x40
L0088  ldr      w8, [x0, #0xe0]
L0089  cbnz     w8, L0091
L0090  bl       ext_00016
L0091  add      x8, sp, #0xb8
L0092  mov      x0, x20
L0093  mov      x1, xzr
L0094  bl       TSVector::get_normalized
L0095  ldr      q0, [x22]
L0096  ldr      x8, [sp, #0xc8]
L0097  add      x0, sp, #0xa0
L0098  mov      x2, xzr
L0099  str      q0, [sp, #0xd0]
L0100  str      x8, [sp, #0xe0]
L0101  ldr      x1, [x21, #0x10]
L0102  str      x8, [sp, #0xb0]
L0103  add      x8, sp, #0xb8
L0104  str      q0, [sp, #0xa0]
L0105  bl       TSVector::op_Multiply
L0106  ldr      x8, [sp, #0xc8]
L0107  ldr      q0, [x22]
L0108  ldr      q1, [sp, #0xf0]
L0109  ldr      x9, [sp, #0x100]
L0110  str      x8, [sp, #0x70]
L0111  add      x8, sp, #0xb8
L0112  add      x0, sp, #0x80
L0113  add      x1, sp, #0x60
L0114  mov      x2, xzr
L0115  str      q0, [sp, #0x60]
L0116  str      q1, [sp, #0x80]
L0117  str      x9, [sp, #0x90]
L0118  bl       TSVector::op_Addition
L0119  ldr      q0, [x22]
L0120  ldr      x8, [sp, #0xc8]
L0121  str      q0, [sp, #0x110]
L0122  str      x8, [sp, #0x120]
L0123  ldr      x8, [x19, #0x10]
L0124  cbz      x8, L0312
L0125  ldr      x9, [x8, #0x40]
L0126  cbz      x9, L0312
L0127  ldr      x10, [x19, #0x20]
L0128  cbz      x10, L0312
L0129  ldr      w10, [x10, #0x10]
L0130  ldr      x20, [x9, #0x40]
L0131  cmp      w10, #1
L0132  b.hi     L0161
L0133  ldr      x9, [x19, #0x68]
L0134  cbz      x9, L0312
L0135  ldr      x0, [x8, #0x68]
L0136  cbz      x0, L0312
L0137  ldr      w1, [x9, #0x58]
L0138  mov      w2, wzr
L0139  bl       SkillShootUtil::GetAllEnemyFlyBulletList
L0140  ldr      x8, [sp, #0x120]
L0141  ldr      q0, [sp, #0x110]
L0142  str      x8, [sp, #0x100]
L0143  str      q0, [sp, #0xf0]
L0144  ldr      x8, [x19, #0x20]
L0145  cbz      x8, L0312
L0146  ldr      x8, [x8, #0x20]
L0147  cbz      x8, L0312
L0148  cbz      x20, L0312
L0149  ldr      x4, [x19, #0x70]
L0150  ldr      q0, [sp, #0xf0]
L0151  ldr      x9, [sp, #0x100]
L0152  ldr      x2, [x8, #0x10]
L0153  mov      x3, x0
L0154  add      x1, sp, #0x40
L0155  mov      x0, x20
L0156  mov      x5, xzr
L0157  str      q0, [sp, #0x40]
L0158  str      x9, [sp, #0x50]
L0159  bl       ActorPhysics::SphereOverlapFlyBullet
L0160  b        L0199
L0161  cmp      w10, #2
L0162  b.ne     L0288
L0163  ldr      x9, [x19, #0x68]
L0164  cbz      x9, L0312
L0165  ldr      x0, [x8, #0x68]
L0166  cbz      x0, L0312
L0167  ldr      w1, [x9, #0x58]
L0168  mov      w2, wzr
L0169  bl       SkillShootUtil::GetAllEnemyFlyBulletList
L0170  ldr      x8, [sp, #0x120]
L0171  ldr      q0, [sp, #0x110]
L0172  str      x8, [sp, #0x100]
L0173  str      q0, [sp, #0xf0]
L0174  ldr      x8, [x19, #0x20]
L0175  cbz      x8, L0312
L0176  ldr      x8, [x8, #0x28]
L0177  cbz      x8, L0312
L0178  ldr      q0, [x19, #0x40]
L0179  ldr      x9, [x19, #0x50]
L0180  ldp      x3, x2, [x8, #0x10]
L0181  str      q0, [sp, #0xd0]
L0182  str      x9, [sp, #0xe0]
L0183  cbz      x20, L0312
L0184  ldr      x6, [x19, #0x70]
L0185  ldr      q0, [sp, #0xf0]
L0186  ldr      x8, [sp, #0x100]
L0187  ldr      q1, [sp, #0xd0]
L0188  ldr      x9, [sp, #0xe0]
L0189  mov      x5, x0
L0190  add      x1, sp, #0x20
L0191  mov      x4, sp
L0192  mov      x0, x20
L0193  mov      x7, xzr
L0194  str      q0, [sp, #0x20]
L0195  str      x8, [sp, #0x30]
L0196  str      q1, [sp]
L0197  str      x9, [sp, #0x10]
L0198  bl       ActorPhysics::BoxOverlapFlyBullet
L0199  ldr      x0, [x19, #0x70]
L0200  cbz      x0, L0312
L0201  ldr      w8, [x0, #0x18]
L0202  cmp      w8, #1
L0203  b.lt     L0304
L0204  ldr      x8, [x19, #0x90]
L0205  cbz      x8, L0312
L0206  ldp      w2, w9, [x8, #0x18]
L0207  add      w9, w9, #1
L0208  cmp      w2, #1
L0209  stp      wzr, w9, [x8, #0x18]
L0210  b.lt     L0217
L0211  ldr      x0, [x8, #0x10]
L0212  mov      w1, wzr
L0213  mov      x3, xzr
L0214  bl       ext_00059
L0215  ldr      x0, [x19, #0x70]
L0216  cbz      x0, L0312
L0217  adrp     x23, ext_00137
L0218  adrp     x24, ext_00241
L0219  adrp     x25, ext_00241
L0220  ldr      x23, [x23, #0x90]
L0221  ldr      x24, [x24, #0xc20]
L0222  ldr      x25, [x25, #0xc10]
L0223  mov      w20, wzr
L0224  ldr      w8, [x0, #0x18]
L0225  cmp      w20, w8
L0226  b.ge     L0290
L0227  ldr      x2, [x23]
L0228  mov      w1, w20
L0229  bl       ext_00039
L0230  ldr      x8, [x24]
L0231  mov      x21, x0
L0232  mov      x0, x8
L0233  bl       ext_00004
L0234  mov      x1, xzr
L0235  mov      x22, x0
L0236  bl       ext_00015
L0237  cbz      x21, L0312
L0238  ldr      x8, [x21, #0x30]
L0239  cbz      x8, L0312
L0240  ldr      x9, [x8, #0x48]
L0241  ldur     q0, [x8, #0x38]
L0242  str      x9, [sp, #0x100]
L0243  str      q0, [sp, #0xf0]
L0244  cbz      x22, L0312
L0245  ldr      x8, [sp, #0x100]
L0246  ldr      q0, [sp, #0xf0]
L0247  str      x8, [x22, #0x20]
L0248  str      q0, [x22, #0x10]
L0249  ldr      x8, [x21, #0x30]
L0250  cbz      x8, L0312
L0251  ldr      x9, [x8, #0x88]
L0252  ldur     q0, [x8, #0x78]
L0253  str      x9, [x22, #0x38]
L0254  stur     q0, [x22, #0x28]
L0255  ldr      x0, [x19, #0x90]
L0256  cbz      x0, L0312
L0257  ldr      w10, [x0, #0x1c]
L0258  ldr      x8, [x0, #0x10]
L0259  ldr      x9, [x25]
L0260  add      w10, w10, #1
L0261  str      w10, [x0, #0x1c]
L0262  cbz      x8, L0312
L0263  ldrsw    x10, [x0, #0x18]
L0264  ldr      w11, [x8, #0x18]
L0265  cmp      w10, w11
L0266  b.hs     L0272
L0267  add      w9, w10, #1
L0268  add      x8, x8, x10, lsl #3
L0269  str      w9, [x0, #0x18]
L0270  str      x22, [x8, #0x20]
L0271  b        L0277
L0272  ldr      x8, [x9, #0x20]
L0273  mov      x1, x22
L0274  ldr      x8, [x8, #0xc0]
L0275  ldr      x2, [x8, #0x70]
L0276  bl       ext_00075
L0277  ldr      x8, [x19, #0x10]
L0278  cbz      x8, L0312
L0279  ldr      x0, [x8, #0x70]
L0280  cbz      x0, L0312
L0281  mov      x1, x21
L0282  mov      x2, xzr
L0283  bl       BulletMgr::DestroyBullet
L0284  ldr      x0, [x19, #0x70]
L0285  add      w20, w20, #1
L0286  cbnz     x0, L0224
L0287  b        L0312
L0288  mov      w0, wzr
L0289  b        L0305
L0290  ldr      x0, [x19, #0x88]
L0291  cbz      x0, L0312
L0292  ldr      x2, [x19, #0x90]
L0293  mov      w1, #0x41f
L0294  mov      w3, #1
L0295  mov      w4, wzr
L0296  mov      x5, xzr
L0297  bl       Entity::SendVisualEvent
L0298  ldr      x8, [x19, #0x70]
L0299  cbz      x8, L0312
L0300  ldr      w9, [x19, #0x78]
L0301  ldr      w8, [x8, #0x18]
L0302  add      w8, w8, w9
L0303  str      w8, [x19, #0x78]
L0304  mov      w0, #1
L0305  ldp      x19, x30, [sp, #0x170]
L0306  ldp      x21, x20, [sp, #0x160]
L0307  ldp      x23, x22, [sp, #0x150]
L0308  ldp      x25, x24, [sp, #0x140]
L0309  ldr      x28, [sp, #0x130]
L0310  add      sp, sp, #0x180
L0311  ret
L0312  bl       ext_00011

; 99750  ShootPointShieldFunc::SetScale(scaleNum)
L0000  str      x1, [x0, #0x58]
L0001  ret

; 99751  ShootPointShieldFunc::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00241
L0006  adrp     x20, ext_00241
L0007  adrp     x22, ext_00241
L0008  adrp     x21, ext_00241
L0009  ldrb     w8, [x23, #0xf56]
L0010  ldr      x24, [x24, #0x498]
L0011  ldr      x20, [x20, #0x490]
L0012  ldr      x22, [x22, #0xb98]
L0013  ldr      x21, [x21, #0xba0]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xba0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x490]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x498]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0xb98]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xf56]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x70]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x90]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        ext_00015
