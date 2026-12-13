; 99666  RayBullet::GetTypeId()
L0000  mov      w0, #8
L0001  ret

; 99667  RayBullet::get_name()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x19, #0xf33]
L0005  ldr      x20, [x20, #0xae8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xae8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xf33]
L0012  ldr      x0, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret

; 99668  RayBullet::SetSourcePosition(pos)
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
L0017  bl       RayBullet::RefreshShootPointParam
L0018  ldp      x19, x30, [sp, #0x40]
L0019  add      sp, sp, #0x50
L0020  ret
L0021  bl       ext_00011

; 99669  RayBullet::SetPosition(pos)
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
L0015  bl       EntityTransform::set_position
L0016  mov      x0, x19
L0017  bl       RayBullet::RefreshShootPointParam
L0018  ldp      x19, x30, [sp, #0x40]
L0019  add      sp, sp, #0x50
L0020  ret
L0021  bl       ext_00011

; 99670  RayBullet::RefreshShootPointParam()
L0000  sub      sp, sp, #0x1b0
L0001  stp      x28, x20, [sp, #0x190]
L0002  stp      x19, x30, [sp, #0x1a0]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf34]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x688]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xf34]
L0015  stp      xzr, xzr, [sp, #0x178]
L0016  str      xzr, [sp, #0x170]
L0017  stp      xzr, xzr, [sp, #0x158]
L0018  str      xzr, [sp, #0x150]
L0019  stp      xzr, xzr, [sp, #0x138]
L0020  str      xzr, [sp, #0x130]
L0021  ldrb     w8, [x19, #0x150]
L0022  cbz      w8, L0119
L0023  ldr      x8, [x19, #0x30]
L0024  cbz      x8, L0123
L0025  ldr      x9, [x8, #0x48]
L0026  ldur     q0, [x8, #0x38]
L0027  ldr      x19, [x19, #0x158]
L0028  adrp     x10, ext_00001
L0029  str      x9, [sp, #0x180]
L0030  str      q0, [sp, #0x170]
L0031  ldr      x9, [x8, #0x20]
L0032  ldr      q0, [x8, #0x10]
L0033  adrp     x20, ext_00001
L0034  str      x9, [sp, #0x160]
L0035  str      q0, [sp, #0x150]
L0036  ldr      x9, [x8, #0x48]
L0037  ldur     q0, [x8, #0x38]
L0038  ldr      x10, [x10, #0x688]
L0039  str      x9, [sp, #0x120]
L0040  str      q0, [sp, #0x110]
L0041  ldr      x9, [x8, #0x20]
L0042  ldr      q0, [x8, #0x10]
L0043  ldr      x0, [x10]
L0044  str      x9, [sp, #0x100]
L0045  str      q0, [sp, #0xf0]
L0046  ldr      w8, [x0, #0xe0]
L0047  ldr      x20, [x20, #0x698]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  ldr      x8, [sp, #0x120]
L0051  ldr      q0, [sp, #0x110]
L0052  ldr      q1, [sp, #0xf0]
L0053  ldr      x9, [sp, #0x100]
L0054  str      x8, [sp, #0xa0]
L0055  add      x8, sp, #0xb0
L0056  add      x0, sp, #0x90
L0057  add      x1, sp, #0x70
L0058  mov      x2, xzr
L0059  str      q0, [sp, #0x90]
L0060  str      q1, [sp, #0x70]
L0061  str      x9, [sp, #0x80]
L0062  bl       TSVector::op_Addition
L0063  ldr      q0, [sp, #0xb0]
L0064  ldr      x8, [sp, #0xc0]
L0065  ldr      x0, [x20]
L0066  str      q0, [sp, #0xd0]
L0067  str      x8, [sp, #0xe0]
L0068  ldr      w8, [x0, #0xe0]
L0069  cbnz     w8, L0071
L0070  bl       ext_00016
L0071  mov      w0, #2
L0072  mov      x1, xzr
L0073  bl       FP::op_Implicit
L0074  ldr      x8, [sp, #0xe0]
L0075  ldr      q0, [sp, #0xd0]
L0076  mov      x1, x0
L0077  add      x0, sp, #0x40
L0078  str      x8, [sp, #0x50]
L0079  add      x8, sp, #0x58
L0080  mov      x2, xzr
L0081  str      q0, [sp, #0x40]
L0082  bl       TSVector::op_Division
L0083  ldur     q0, [sp, #0x58]
L0084  ldr      x8, [sp, #0x68]
L0085  str      q0, [sp, #0xb0]
L0086  str      x8, [sp, #0xc0]
L0087  cbz      x19, L0123
L0088  ldr      x8, [sp, #0xc0]
L0089  ldr      q0, [sp, #0xb0]
L0090  add      x0, sp, #0x20
L0091  mov      x1, sp
L0092  str      x8, [x19, #0x88]
L0093  stur     q0, [x19, #0x78]
L0094  ldr      x8, [sp, #0x180]
L0095  ldr      q0, [sp, #0x170]
L0096  ldr      q1, [sp, #0x150]
L0097  ldr      x9, [sp, #0x160]
L0098  str      x8, [sp, #0x30]
L0099  add      x8, sp, #0x58
L0100  mov      x2, xzr
L0101  str      q0, [sp, #0x20]
L0102  str      q1, [sp]
L0103  str      x9, [sp, #0x10]
L0104  bl       TSVector::op_Subtraction
L0105  ldr      x9, [sp, #0x68]
L0106  ldur     q0, [sp, #0x58]
L0107  str      x9, [sp, #0x140]
L0108  str      q0, [sp, #0x130]
L0109  ldr      x8, [x19, #0x28]
L0110  str      x9, [x19, #0xa0]
L0111  str      q0, [x19, #0x90]
L0112  cbz      x8, L0123
L0113  ldr      x19, [x8, #0x28]
L0114  add      x0, sp, #0x130
L0115  mov      x1, xzr
L0116  bl       TSVector::get_magnitude
L0117  cbz      x19, L0123
L0118  str      x0, [x19, #0x10]
L0119  ldp      x19, x30, [sp, #0x1a0]
L0120  ldp      x28, x20, [sp, #0x190]
L0121  add      sp, sp, #0x1b0
L0122  ret
L0123  bl       ext_00011

; 99671  RayBullet::SetForward(forward)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x100]
L0003  str      q0, [x0, #0xf0]
L0004  ret

; 99672  RayBullet::SetMemPool(memPool)
L0000  str      x1, [x0, #0x168]
L0001  ret

; 99673  RayBullet::SelfDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf35]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xaf0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf35]
L0011  ldr      x0, [x19, #0x168]
L0012  cbz      x0, L0020
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0xaf0]
L0015  mov      x1, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x2, [x8]
L0018  ldr      x20, [sp], #0x20
L0019  b        ext_00065
L0020  bl       ext_00011

; 99674  RayBullet::Create(baseParam, rayParam)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x260
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xf36]
L0009  mov      x23, x2
L0010  mov      x21, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xf36]
L0021  str      xzr, [sp, #0x250]
L0022  str      xzr, [sp, #0x248]
L0023  str      xzr, [sp, #0x240]
L0024  ldrb     w8, [x23, #0x60]
L0025  ldr      w26, [x21, #0x10]
L0026  ldr      x25, [x21, #8]
L0027  ldr      x20, [x23]
L0028  and      w8, w8, #1
L0029  strb     w8, [x19, #0xd0]
L0030  ldr      x0, [x21, #8]
L0031  mov      x1, xzr
L0032  bl       ActorEntityHelper::GetEnemySide
L0033  str      x0, [x21, #0x28]
L0034  str      w1, [x21, #0x30]
L0035  cbz      x20, L0344
L0036  ldr      x8, [x20, #0x68]
L0037  cbz      x8, L0344
L0038  ldr      w8, [x8, #0x34]
L0039  ldp      q0, q1, [x21, #0x10]
L0040  ldr      q2, [x21]
L0041  add      x1, sp, #0x200
L0042  str      w8, [x21, #0x34]
L0043  ldr      x8, [x21, #0x30]
L0044  mov      x0, x19
L0045  mov      x2, xzr
L0046  stp      q0, q1, [sp, #0x210]
L0047  str      x8, [sp, #0x230]
L0048  str      q2, [sp, #0x200]
L0049  bl       Bullet::BaseCreate
L0050  tbz      w0, #0, L0082
L0051  str      x20, [x19, #0xd8]
L0052  ldr      x27, [x20, #0x60]
L0053  adrp     x24, ext_00001
L0054  ldr      x24, [x24, #0x698]
L0055  add      x28, sp, #0xe8
L0056  str      x27, [x19, #0xe0]
L0057  ldr      x0, [x24]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbnz     w8, L0061
L0060  bl       ext_00016
L0061  mov      w0, wzr
L0062  mov      x1, xzr
L0063  bl       FP::op_Implicit
L0064  str      x0, [x19, #0x120]
L0065  add      x0, sp, #0x198
L0066  mov      w2, #0x68
L0067  mov      x1, x23
L0068  bl       ext_00159
L0069  ldur     q0, [x28, #0xb8]
L0070  ldr      x8, [sp, #0x1b0]
L0071  add      x9, x19, #0x108
L0072  str      q0, [x9]
L0073  str      x8, [x9, #0x10]
L0074  cbz      x27, L0344
L0075  adrp     x22, ext_00001
L0076  ldrb     w8, [x27, #0x158]
L0077  ldr      x22, [x22, #0x688]
L0078  cbz      w8, L0084
L0079  ldr      x8, [x23, #0x58]
L0080  str      x8, [x19, #0x70]
L0081  b        L0085
L0082  mov      w0, wzr
L0083  b        L0336
L0084  str      xzr, [x19, #0x70]
L0085  add      x0, sp, #0x198
L0086  mov      w2, #0x68
L0087  mov      x1, x23
L0088  bl       ext_00159
L0089  ldur     q0, [x28, #0xb8]
L0090  ldr      x8, [sp, #0x1b0]
L0091  add      x1, sp, #0x180
L0092  mov      x0, x19
L0093  str      q0, [sp, #0x180]
L0094  str      x8, [sp, #0x190]
L0095  bl       RayBullet::SetPosition
L0096  add      x0, sp, #0x118
L0097  mov      w2, #0x68
L0098  mov      x1, x23
L0099  bl       ext_00159
L0100  ldur     q0, [x28, #0x38]
L0101  ldr      x8, [sp, #0x130]
L0102  add      x1, sp, #0x100
L0103  mov      x0, x19
L0104  str      q0, [sp, #0x100]
L0105  str      x8, [sp, #0x110]
L0106  bl       RayBullet::SetSourcePosition
L0107  ldr      x0, [x22]
L0108  add      x23, x23, #0x20
L0109  ldr      w8, [x0, #0xe0]
L0110  cbnz     w8, L0112
L0111  bl       ext_00016
L0112  add      x8, sp, #0xe8
L0113  mov      x0, x23
L0114  mov      x1, xzr
L0115  bl       TSVector::get_normalized
L0116  ldr      x8, [sp, #0xf8]
L0117  ldr      q0, [x28]
L0118  str      x8, [sp, #0x250]
L0119  str      q0, [sp, #0x240]
L0120  str      x8, [x19, #0x100]
L0121  str      q0, [x19, #0xf0]
L0122  ldr      x0, [x24]
L0123  ldr      w8, [x0, #0xe0]
L0124  cbnz     w8, L0127
L0125  bl       ext_00016
L0126  ldr      x0, [x24]
L0127  cbz      x25, L0344
L0128  ldr      x8, [x25, #0x188]
L0129  cbz      x8, L0344
L0130  ldr      x8, [x8, #0x40]
L0131  cbz      x8, L0344
L0132  ldr      x9, [x0, #0xb8]
L0133  mov      w1, #0x66
L0134  mov      x0, x8
L0135  mov      x2, xzr
L0136  ldr      x23, [x9, #0x18]
L0137  bl       BattleGlobalAttrData::GetAttrValue
L0138  mov      x1, x0
L0139  mov      x0, x23
L0140  mov      x2, xzr
L0141  bl       FP::op_Addition
L0142  ldr      x8, [x27, #0x28]
L0143  cbz      x8, L0344
L0144  mov      x1, x0
L0145  ldr      x0, [x8, #0x20]
L0146  mov      x2, xzr
L0147  bl       FP::op_Multiply
L0148  ldr      x23, [x19, #0x30]
L0149  mov      x1, x0
L0150  add      x0, sp, #0xe8
L0151  mov      x2, x1
L0152  mov      x3, x1
L0153  mov      x4, xzr
L0154  stp      xzr, xzr, [sp, #0xf0]
L0155  str      xzr, [sp, #0xe8]
L0156  bl       TSVector::.ctor
L0157  cbz      x23, L0344
L0158  ldr      q0, [x28]
L0159  ldr      x8, [sp, #0xf8]
L0160  add      x1, sp, #0xd0
L0161  mov      x0, x23
L0162  mov      x2, xzr
L0163  str      q0, [sp, #0xd0]
L0164  str      x8, [sp, #0xe0]
L0165  bl       EntityTransform::set_Scale
L0166  ldr      x8, [sp, #0x250]
L0167  ldr      q0, [sp, #0x240]
L0168  ldr      x1, [x27, #0x128]
L0169  add      x0, sp, #0x80
L0170  str      x8, [sp, #0x90]
L0171  add      x8, sp, #0x98
L0172  mov      x2, xzr
L0173  str      q0, [sp, #0x80]
L0174  bl       TSVector::op_Multiply
L0175  ldr      x8, [sp, #0xa8]
L0176  ldur     q0, [sp, #0x98]
L0177  add      x28, x19, #0x128
L0178  str      x8, [sp, #0xc0]
L0179  str      q0, [sp, #0xb0]
L0180  str      x8, [x28, #0x10]
L0181  str      q0, [x28]
L0182  ldr      x0, [x19, #0xe8]
L0183  cbz      x0, L0344
L0184  ldr      x8, [x0]
L0185  ldr      x1, [x20, #0x70]
L0186  ldp      x9, x2, [x8, #0x178]
L0187  blr      x9
L0188  ldr      x23, [x19, #0xe8]
L0189  cbz      x23, L0344
L0190  ldr      x8, [x23, #0x28]
L0191  cbz      x8, L0344
L0192  ldr      w9, [x8, #0x10]
L0193  cmp      w9, #3
L0194  b.ne     L0201
L0195  ldr      x9, [x8, #0x30]
L0196  cbz      x9, L0344
L0197  ldr      x8, [x8, #0x28]
L0198  cbz      x8, L0344
L0199  ldr      x9, [x9, #0x10]
L0200  str      x9, [x8, #0x18]
L0201  ldrb     w8, [x23, #0x24]
L0202  cbz      w8, L0274
L0203  mov      w8, #1
L0204  strb     w8, [x19, #0x150]
L0205  ldr      x8, [x23, #0x30]
L0206  cbz      x8, L0344
L0207  ldr      x0, [x24]
L0208  ldrb     w22, [x8, #0x14]
L0209  ldr      w9, [x0, #0xe0]
L0210  cbnz     w9, L0213
L0211  bl       ext_00016
L0212  ldr      x0, [x24]
L0213  ldr      x8, [x0, #0xb8]
L0214  str      x25, [sp, #0x58]
L0215  ldr      x24, [x8, #0x18]
L0216  cbz      w22, L0228
L0217  ldr      x8, [x25, #0x188]
L0218  cbz      x8, L0344
L0219  ldr      x0, [x8, #0x28]
L0220  cbz      x0, L0344
L0221  mov      x1, xzr
L0222  bl       ActorAttrData::get_AtkSpeed
L0223  mov      x1, x0
L0224  mov      x0, x24
L0225  mov      x2, xzr
L0226  bl       FP::op_Addition
L0227  mov      x24, x0
L0228  stp      x28, x27, [sp, #0x40]
L0229  ldr      x25, [x19, #0x158]
L0230  str      w26, [sp, #0x54]
L0231  cbz      x25, L0344
L0232  ldrb     w8, [x19, #0xd0]
L0233  ldr      x0, [sp, #0x58]
L0234  mov      x1, xzr
L0235  strb     w8, [x25, #0xf0]
L0236  ldr      x26, [x19, #0x10]
L0237  ldp      x27, x28, [x19, #0x80]
L0238  ldr      x29, [x20, #0x68]
L0239  ldp      x22, x23, [x23, #0x28]
L0240  ldr      x21, [x21, #0x20]
L0241  add      x8, sp, #0x198
L0242  bl       ActorEntity::get_Forward
L0243  add      x8, sp, #0xe8
L0244  ldr      q0, [x8, #0xb0]
L0245  ldr      x8, [sp, #0x1a8]
L0246  ldr      w2, [sp, #0x54]
L0247  mov      x0, x25
L0248  str      q0, [sp, #0x60]
L0249  str      x8, [sp, #0x70]
L0250  ldr      w8, [x19, #0x50]
L0251  mov      x1, x26
L0252  mov      x3, x28
L0253  mov      x4, x27
L0254  str      w8, [sp, #0x28]
L0255  add      x8, sp, #0x60
L0256  mov      x5, x29
L0257  mov      x6, x22
L0258  mov      x7, x23
L0259  stp      x21, x24, [sp, #8]
L0260  stp      x8, x20, [sp, #0x18]
L0261  str      xzr, [sp]
L0262  bl       ShootPointDamageFunc::Init
L0263  ldr      x8, [x19, #0x158]
L0264  cbz      x8, L0344
L0265  ldr      x8, [x8, #0x38]
L0266  adrp     x22, ext_00001
L0267  adrp     x24, ext_00001
L0268  str      x8, [x19, #0x160]
L0269  ldr      x22, [x22, #0x688]
L0270  ldr      x24, [x24, #0x698]
L0271  ldr      x25, [sp, #0x58]
L0272  ldp      x28, x27, [sp, #0x40]
L0273  b        L0275
L0274  strb     wzr, [x19, #0x150]
L0275  ldrb     w8, [x27, #0x108]
L0276  ldr      x21, [x27, #0x110]
L0277  cbz      w8, L0301
L0278  ldr      x0, [x24]
L0279  ldr      w8, [x0, #0xe0]
L0280  cbnz     w8, L0283
L0281  bl       ext_00016
L0282  ldr      x0, [x24]
L0283  ldr      x8, [x25, #0x188]
L0284  cbz      x8, L0344
L0285  ldr      x8, [x8, #0x28]
L0286  cbz      x8, L0344
L0287  ldr      x9, [x0, #0xb8]
L0288  mov      x0, x8
L0289  mov      x1, xzr
L0290  ldr      x20, [x9, #0x18]
L0291  bl       ActorAttrData::get_AtkSpeed
L0292  mov      x1, x0
L0293  mov      x0, x20
L0294  mov      x2, xzr
L0295  bl       FP::op_Addition
L0296  mov      x1, x0
L0297  mov      x0, x21
L0298  mov      x2, xzr
L0299  bl       FP::op_Division
L0300  mov      x21, x0
L0301  ldr      x0, [x24]
L0302  ldr      w8, [x0, #0xe0]
L0303  cbnz     w8, L0306
L0304  bl       ext_00016
L0305  ldr      x0, [x24]
L0306  ldr      x8, [x0, #0xb8]
L0307  mov      x0, x21
L0308  mov      x2, xzr
L0309  ldr      x1, [x8, #0x58]
L0310  bl       FP::op_LessThanOrEqual
L0311  ldr      x8, [x19, #0x10]
L0312  and      w9, w0, #1
L0313  strb     w9, [x19, #0x140]
L0314  cbz      x8, L0344
L0315  ldr      x0, [x8, #0x20]
L0316  mov      x1, x21
L0317  mov      x2, xzr
L0318  bl       FP::op_Addition
L0319  str      x0, [x19, #0x148]
L0320  ldr      x0, [x22]
L0321  ldp      x22, x20, [x19, #0x128]
L0322  ldr      x21, [x19, #0x138]
L0323  ldr      w8, [x0, #0xe0]
L0324  cbnz     w8, L0326
L0325  bl       ext_00016
L0326  mov      x0, x28
L0327  mov      x1, x22
L0328  mov      x2, x20
L0329  mov      x3, x21
L0330  mov      x4, xzr
L0331  bl       TSVector::Set
L0332  mov      x0, x19
L0333  mov      x1, xzr
L0334  bl       Entity::CreateVisual
L0335  mov      w0, #1
L0336  add      sp, sp, #0x260
L0337  ldp      x29, x30, [sp, #0x50]
L0338  ldp      x20, x19, [sp, #0x40]
L0339  ldp      x22, x21, [sp, #0x30]
L0340  ldp      x24, x23, [sp, #0x20]
L0341  ldp      x26, x25, [sp, #0x10]
L0342  ldp      x28, x27, [sp], #0x60
L0343  ret
L0344  bl       ext_00011

; 99675  RayBullet::Update(nowTime, deltaTime)
L0000  sub      sp, sp, #0x190
L0001  stp      x28, x24, [sp, #0x150]
L0002  stp      x23, x22, [sp, #0x160]
L0003  stp      x21, x20, [sp, #0x170]
L0004  stp      x19, x30, [sp, #0x180]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xf37]
L0007  mov      x21, x2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x9e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00018
L0021  ldr      x0, [x0, #0xb58]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x688]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00137
L0027  ldr      x0, [x0, #0x148]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x9f0]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x22, #0xf37]
L0034  stp      xzr, xzr, [sp, #0x138]
L0035  str      xzr, [sp, #0x130]
L0036  stp      xzr, xzr, [sp, #0x118]
L0037  str      xzr, [sp, #0x110]
L0038  stp      xzr, xzr, [sp, #0xf8]
L0039  str      xzr, [sp, #0xf0]
L0040  ldrb     w8, [x19, #0xb0]
L0041  cbz      w8, L0044
L0042  mov      w0, wzr
L0043  b        L0241
L0044  adrp     x23, ext_00001
L0045  ldrb     w8, [x19, #0x140]
L0046  ldr      x22, [x19, #0x148]
L0047  ldr      x23, [x23, #0x698]
L0048  cbz      w8, L0108
L0049  adrp     x24, ext_00241
L0050  ldr      x24, [x24, #0x9e8]
L0051  ldr      x0, [x24]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0056
L0054  bl       ext_00016
L0055  ldr      x0, [x24]
L0056  ldr      x8, [x23]
L0057  ldr      x9, [x0, #0xb8]
L0058  ldr      w10, [x8, #0xe0]
L0059  ldr      x23, [x9]
L0060  cbnz     w10, L0063
L0061  mov      x0, x8
L0062  bl       ext_00016
L0063  mov      x0, x22
L0064  mov      x1, x23
L0065  mov      x2, xzr
L0066  bl       FP::op_Addition
L0067  mov      x1, x20
L0068  mov      x2, xzr
L0069  bl       FP::op_LessThan
L0070  tbz      w0, #0, L0120
L0071  adrp     x8, ext_00018
L0072  ldr      x8, [x8, #0xb58]
L0073  adrp     x21, ext_00137
L0074  mov      w1, #1
L0075  ldr      x0, [x8]
L0076  ldr      x21, [x21, #0x148]
L0077  bl       ext_00007
L0078  mov      x20, x0
L0079  ldr      w8, [x19, #0x4c]
L0080  ldr      x0, [x21]
L0081  add      x1, sp, #0xd8
L0082  str      w8, [sp, #0xd8]
L0083  bl       ext_00040
L0084  cbz      x20, L0247
L0085  mov      x19, x0
L0086  cbz      x0, L0092
L0087  ldr      x8, [x20]
L0088  mov      x0, x19
L0089  ldr      x1, [x8, #0x40]
L0090  bl       ext_00019
L0091  cbz      x0, L0249
L0092  ldr      w8, [x20, #0x18]
L0093  cbz      w8, L0248
L0094  adrp     x8, ext_00023
L0095  ldr      x8, [x8, #0x498]
L0096  str      x19, [x20, #0x20]
L0097  adrp     x19, ext_00241
L0098  ldr      x0, [x8]
L0099  ldr      w8, [x0, #0xe0]
L0100  ldr      x19, [x19, #0x9f0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  ldr      x0, [x19]
L0104  mov      x1, x20
L0105  mov      x2, xzr
L0106  bl       ext_00093
L0107  b        L0042
L0108  ldr      x0, [x23]
L0109  ldr      w8, [x0, #0xe0]
L0110  cbnz     w8, L0112
L0111  bl       ext_00016
L0112  mov      x0, x20
L0113  mov      x1, x22
L0114  mov      x2, xzr
L0115  bl       FP::op_LessThan
L0116  mov      w8, w0
L0117  mov      w0, #1
L0118  tbnz     w8, #0, L0241
L0119  strb     w0, [x19, #0x140]
L0120  ldr      x8, [x19, #0x30]
L0121  cbz      x8, L0247
L0122  ldr      x9, [x8, #0x48]
L0123  ldur     q0, [x8, #0x38]
L0124  str      x9, [sp, #0x140]
L0125  str      q0, [sp, #0x130]
L0126  ldr      x8, [x19, #0xe0]
L0127  cbz      x8, L0247
L0128  ldr      w8, [x8, #0x14]
L0129  add      x23, sp, #0xd8
L0130  cmp      w8, #1
L0131  b.ne     L0156
L0132  ldr      x22, [x19, #0x68]
L0133  mov      x1, xzr
L0134  mov      x2, xzr
L0135  mov      x0, x22
L0136  bl       ActorEntity::op_Inequality
L0137  tbz      w0, #0, L0156
L0138  cbz      x22, L0247
L0139  add      x8, sp, #0xd8
L0140  mov      x0, x22
L0141  mov      x1, xzr
L0142  bl       ActorEntity::get_Position
L0143  ldr      q0, [x23]
L0144  ldr      x8, [sp, #0xe8]
L0145  add      x1, sp, #0xc0
L0146  mov      x0, x19
L0147  str      q0, [sp, #0xc0]
L0148  str      x8, [sp, #0xd0]
L0149  bl       RayBullet::SetSourcePosition
L0150  ldr      x8, [x22, #0x30]
L0151  cbz      x8, L0247
L0152  ldr      x9, [x8, #0x88]
L0153  ldur     q0, [x8, #0x78]
L0154  str      x9, [x19, #0x100]
L0155  str      q0, [x19, #0xf0]
L0156  adrp     x8, ext_00001
L0157  ldr      x8, [x8, #0x688]
L0158  add      x9, x19, #0x128
L0159  ldr      x10, [x9, #0x10]
L0160  ldr      q0, [x9]
L0161  ldr      x0, [x8]
L0162  str      x10, [sp, #0x120]
L0163  str      q0, [sp, #0x110]
L0164  ldr      w8, [x0, #0xe0]
L0165  cbnz     w8, L0167
L0166  bl       ext_00016
L0167  add      x8, sp, #0xd8
L0168  add      x0, sp, #0x110
L0169  mov      x1, xzr
L0170  bl       TSVector::get_normalized
L0171  add      x0, sp, #0x110
L0172  mov      x1, xzr
L0173  bl       TSVector::get_magnitude
L0174  ldr      x8, [sp, #0x120]
L0175  ldr      q0, [sp, #0x110]
L0176  add      x0, sp, #0xa0
L0177  mov      x1, x21
L0178  str      x8, [sp, #0xb0]
L0179  add      x8, sp, #0xd8
L0180  mov      x2, xzr
L0181  str      q0, [sp, #0xa0]
L0182  bl       TSVector::op_Multiply
L0183  ldr      x8, [sp, #0xe8]
L0184  ldr      q0, [x23]
L0185  ldr      q1, [sp, #0x130]
L0186  ldr      x9, [sp, #0x140]
L0187  str      x8, [sp, #0x70]
L0188  add      x8, sp, #0xd8
L0189  add      x0, sp, #0x80
L0190  add      x1, sp, #0x60
L0191  mov      x2, xzr
L0192  str      q0, [sp, #0x60]
L0193  str      q1, [sp, #0x80]
L0194  str      x9, [sp, #0x90]
L0195  bl       TSVector::op_Addition
L0196  ldr      x8, [sp, #0xe8]
L0197  ldr      q0, [x23]
L0198  add      x9, x19, #0x108
L0199  add      x0, sp, #0x40
L0200  str      x8, [sp, #0x140]
L0201  str      q0, [sp, #0x130]
L0202  str      q0, [sp, #0x40]
L0203  str      x8, [sp, #0x50]
L0204  ldr      x8, [x9, #0x10]
L0205  ldr      q0, [x9]
L0206  add      x1, sp, #0x20
L0207  mov      x2, xzr
L0208  str      x8, [sp, #0x30]
L0209  add      x8, sp, #0xd8
L0210  str      q0, [sp, #0x20]
L0211  bl       TSVector::op_Subtraction
L0212  ldr      q0, [x23]
L0213  ldr      x8, [sp, #0xe8]
L0214  add      x0, sp, #0xf0
L0215  mov      x1, xzr
L0216  str      q0, [sp, #0xf0]
L0217  str      x8, [sp, #0x100]
L0218  bl       TSVector::get_magnitude
L0219  ldr      q0, [sp, #0x130]
L0220  ldr      x8, [sp, #0x140]
L0221  mov      x1, sp
L0222  mov      x0, x19
L0223  str      q0, [sp]
L0224  str      x8, [sp, #0x10]
L0225  bl       RayBullet::SetPosition
L0226  ldrb     w8, [x19, #0x150]
L0227  cbz      w8, L0240
L0228  ldr      x21, [x19, #0x158]
L0229  cbz      x21, L0247
L0230  ldr      w4, [x19, #0x64]
L0231  ldur     x3, [x19, #0x5c]
L0232  ldr      w2, [x19, #0x54]
L0233  mov      x0, x21
L0234  mov      x1, x20
L0235  bl       ShootPointDamageFunc::TryFire
L0236  tbnz     w0, #0, L0240
L0237  mov      x0, x21
L0238  bl       ShootPointDamageFunc::Destroy
L0239  strb     wzr, [x19, #0x150]
L0240  mov      w0, #1
L0241  ldp      x19, x30, [sp, #0x180]
L0242  ldp      x21, x20, [sp, #0x170]
L0243  ldp      x23, x22, [sp, #0x160]
L0244  ldp      x28, x24, [sp, #0x150]
L0245  add      sp, sp, #0x190
L0246  ret
L0247  bl       ext_00011
L0248  bl       ext_00012
L0249  bl       ext_00020
L0250  mov      x1, xzr
L0251  bl       ext_00021

; 99676  RayBullet::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x150]
L0002  cbz      w8, L0008
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x158]
L0005  cbz      x0, L0010
L0006  bl       ShootPointDamageFunc::Destroy
L0007  strb     wzr, [x19, #0x150]
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 99677  RayBullet::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x21, ext_00241
L0006  ldrb     w8, [x20, #0xf38]
L0007  ldr      x22, [x22, #0x788]
L0008  ldr      x21, [x21, #0xa08]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xa08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x788]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xf38]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x20, x0
L0023  bl       SkillBulletTestParam::.ctor
L0024  str      x20, [x19, #0xe8]
L0025  ldr      x0, [x21]
L0026  bl       ext_00004
L0027  mov      x20, x0
L0028  bl       ShootPointDamageFunc::.ctor
L0029  str      x20, [x19, #0x158]
L0030  mov      x0, x19
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  mov      x1, xzr
L0034  ldr      x22, [sp], #0x30
L0035  b        Bullet::.ctor
