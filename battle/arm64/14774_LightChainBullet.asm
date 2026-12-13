; 99644  LightChainBullet::GetTypeId()
L0000  mov      w0, #7
L0001  ret

; 99645  LightChainBullet::get_name()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00241
L0004  ldrb     w8, [x19, #0xf23]
L0005  ldr      x20, [x20, #0xa28]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xa28]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xf23]
L0012  ldr      x0, [x20]
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  ret

; 99646  LightChainBullet::set_Status(value)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  str      w1, [x0, #0x158]
L0003  cbz      x8, L0008
L0004  ldr      x8, [x8, #0x20]
L0005  str      x8, [x0, #0x160]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 99647  LightChainBullet::SetMemPool(memPool)
L0000  str      x1, [x0, #0x170]
L0001  ret

; 99648  LightChainBullet::SelfDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xf24]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0xa30]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xf24]
L0011  ldr      x0, [x19, #0x170]
L0012  cbz      x0, L0020
L0013  adrp     x8, ext_00241
L0014  ldr      x8, [x8, #0xa30]
L0015  mov      x1, x19
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x2, [x8]
L0018  ldr      x20, [sp], #0x20
L0019  b        ext_00065
L0020  bl       ext_00011

; 99649  LightChainBullet::Create(baseParam, lightChainParam)
L0000  sub      sp, sp, #0xe0
L0001  str      x24, [sp, #0xa0]
L0002  stp      x23, x22, [sp, #0xb0]
L0003  stp      x21, x20, [sp, #0xc0]
L0004  stp      x19, x30, [sp, #0xd0]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xf25]
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xec8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xf25]
L0019  ldr      x0, [x21, #8]
L0020  ldr      x22, [x20]
L0021  mov      x1, xzr
L0022  bl       ActorEntityHelper::GetEnemySide
L0023  str      x0, [x21, #0x28]
L0024  str      w1, [x21, #0x30]
L0025  cbz      x22, L0275
L0026  ldr      x8, [x22, #0x60]
L0027  cbz      x8, L0275
L0028  ldr      w8, [x8, #0x34]
L0029  add      x1, sp, #0x60
L0030  mov      x0, x19
L0031  str      w8, [x21, #0x34]
L0032  ldrb     w8, [x20, #0x38]
L0033  and      w8, w8, #1
L0034  strb     w8, [x19, #0xd8]
L0035  ldr      x8, [x21, #0x30]
L0036  ldp      q1, q0, [x21, #0x10]
L0037  ldr      q2, [x21]
L0038  str      x8, [sp, #0x90]
L0039  stp      q1, q0, [sp, #0x70]
L0040  str      q2, [sp, #0x60]
L0041  bl       Bullet::BaseCreate
L0042  tbz      w0, #0, L0136
L0043  ldr      x8, [x19, #0x190]
L0044  cbz      x8, L0275
L0045  mov      w9, #2
L0046  str      w9, [x8, #0x8c]
L0047  ldr      x8, [x19, #0x178]
L0048  str      x22, [x19, #0xe0]
L0049  cbz      x8, L0275
L0050  ldp      w2, w9, [x8, #0x18]
L0051  add      w9, w9, #1
L0052  cmp      w2, #1
L0053  stp      wzr, w9, [x8, #0x18]
L0054  b.lt     L0059
L0055  ldr      x0, [x8, #0x10]
L0056  mov      w1, wzr
L0057  mov      x3, xzr
L0058  bl       ext_00059
L0059  ldr      x23, [x22, #0x58]
L0060  str      wzr, [x19, #0xf0]
L0061  str      x23, [x19, #0xe8]
L0062  ldr      x8, [x20, #0x28]
L0063  str      x8, [x19, #0x150]
L0064  ldr      x8, [x22, #0x60]
L0065  cbz      x8, L0275
L0066  ldr      x8, [x8, #0x20]
L0067  adrp     x24, ext_00001
L0068  ldr      x24, [x24, #0x698]
L0069  str      xzr, [x19, #0xf8]
L0070  str      x8, [x19, #0x108]
L0071  ldr      x0, [x24]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  mov      w0, wzr
L0076  mov      x1, xzr
L0077  bl       FP::op_Implicit
L0078  str      x0, [x19, #0x100]
L0079  ldr      x8, [x22, #0x60]
L0080  cbz      x8, L0275
L0081  ldr      x0, [x8, #0x78]
L0082  ldr      x1, [x20, #0x30]
L0083  mov      x2, xzr
L0084  bl       FP::op_Multiply
L0085  ldr      x1, [x21, #0x20]
L0086  mov      x2, xzr
L0087  bl       FP::op_Multiply
L0088  str      x0, [x19, #0x168]
L0089  ldr      x8, [x20, #0x20]
L0090  mov      x1, sp
L0091  mov      x0, x19
L0092  str      x8, [x19, #0x70]
L0093  ldp      q1, q0, [x20]
L0094  ldp      q2, q3, [x20, #0x20]
L0095  stp      q1, q0, [sp, #0x20]
L0096  ldur     q0, [sp, #0x28]
L0097  ldr      x8, [sp, #0x38]
L0098  stp      q2, q3, [sp, #0x40]
L0099  str      q0, [sp]
L0100  str      x8, [sp, #0x10]
L0101  bl       LightChainBullet::BindPosition
L0102  tbz      w0, #0, L0136
L0103  ldr      x8, [x19, #0x10]
L0104  cbz      x8, L0275
L0105  ldr      x20, [x8, #0x20]
L0106  str      x20, [x19, #0x110]
L0107  cbz      x23, L0275
L0108  ldr      x0, [x24]
L0109  ldr      x21, [x23, #0x38]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  mov      x0, x20
L0114  mov      x1, x21
L0115  mov      x2, xzr
L0116  bl       FP::op_Addition
L0117  ldr      x8, [x19, #0x10]
L0118  str      x0, [x19, #0x118]
L0119  str      wzr, [x19, #0x158]
L0120  cbz      x8, L0275
L0121  ldr      x8, [x8, #0x20]
L0122  mov      x0, x19
L0123  mov      x1, xzr
L0124  str      x8, [x19, #0x160]
L0125  bl       Entity::CreateVisual
L0126  ldr      x8, [x19, #0xd0]
L0127  cbz      x8, L0275
L0128  ldr      x8, [x8, #0x10]
L0129  cbz      x8, L0134
L0130  ldr      x0, [x8, #0x40]
L0131  ldr      x1, [x8, #0x28]
L0132  ldr      x9, [x8, #0x18]
L0133  blr      x9
L0134  mov      w0, #1
L0135  b        L0137
L0136  mov      w0, wzr
L0137  ldp      x19, x30, [sp, #0xd0]
L0138  ldp      x21, x20, [sp, #0xc0]
L0139  ldp      x23, x22, [sp, #0xb0]
L0140  ldr      x24, [sp, #0xa0]
L0141  add      sp, sp, #0xe0
L0142  ret
L0143  cmp      w1, #1
L0144  mov      x19, x0
L0145  b.ne     L0290
L0146  mov      x0, x19
L0147  bl       ext_00129
L0148  mov      x19, x0
L0149  adrp     x0, ext_00018
L0150  ldr      x0, [x0, #0xe00]
L0151  bl       ext_00025
L0152  ldr      x8, [x19]
L0153  ldr      x1, [x8]
L0154  bl       ext_00261
L0155  tbz      w0, #0, L0280
L0156  ldr      x19, [x19]
L0157  bl       ext_00130
L0158  adrp     x0, ext_00018
L0159  ldr      x0, [x0, #0xb50]
L0160  bl       ext_00025
L0161  ldr      x8, [x0, #0x38]
L0162  mov      x20, x0
L0163  cbnz     x8, L0167
L0164  mov      x0, x20
L0165  bl       ext_00068
L0166  ldr      x8, [x20, #0x38]
L0167  ldr      x0, [x8, #0x10]
L0168  ldrb     w8, [x0, #0x135]
L0169  tbnz     w8, #0, L0171
L0170  bl       ext_00069
L0171  ldr      w8, [x0, #0xe0]
L0172  cbnz     w8, L0174
L0173  bl       ext_00016
L0174  ldr      x8, [x20, #0x38]
L0175  ldr      x0, [x8, #0x10]
L0176  ldrb     w8, [x0, #0x135]
L0177  tbnz     w8, #0, L0179
L0178  bl       ext_00069
L0179  ldr      x8, [x0, #0xb8]
L0180  adrp     x0, ext_00241
L0181  ldr      x20, [x8]
L0182  ldr      x0, [x0, #0x970]
L0183  bl       ext_00025
L0184  mov      x1, x20
L0185  mov      x2, xzr
L0186  bl       ext_00310
L0187  cbz      x19, L0275
L0188  ldr      x8, [x19]
L0189  mov      x20, x0
L0190  mov      x0, x19
L0191  ldp      x9, x1, [x8, #0x168]
L0192  blr      x9
L0193  adrp     x21, ext_00000
L0194  ldrb     w8, [x21, #0x6ec]
L0195  mov      x19, x0
L0196  cbnz     w8, L0202
L0197  adrp     x0, ext_00001
L0198  ldr      x0, [x0, #0xa00]
L0199  bl       ext_00002
L0200  mov      w8, #1
L0201  strb     w8, [x21, #0x6ec]
L0202  adrp     x8, ext_00001
L0203  ldr      x8, [x8, #0xa00]
L0204  ldr      x8, [x8]
L0205  ldr      x8, [x8, #0xb8]
L0206  ldr      x21, [x8]
L0207  cbz      x21, L0275
L0208  adrp     x0, ext_00001
L0209  ldr      x0, [x0, #0x9d0]
L0210  bl       ext_00025
L0211  ldr      x8, [x21]
L0212  mov      x1, x0
L0213  ldrh     w9, [x8, #0x12e]
L0214  cbz      x9, L0223
L0215  ldr      x10, [x8, #0xb0]
L0216  add      x10, x10, #8
L0217  ldur     x11, [x10, #-8]
L0218  cmp      x11, x1
L0219  b.eq     L0227
L0220  subs     x9, x9, #1
L0221  add      x10, x10, #0x10
L0222  b.ne     L0217
L0223  mov      w2, #5
L0224  mov      x0, x21
L0225  bl       ext_00042
L0226  b        L0231
L0227  ldr      w9, [x10]
L0228  add      w9, w9, #5
L0229  add      x8, x8, w9, sxtw #4
L0230  add      x0, x8, #0x138
L0231  ldp      x8, x3, [x0]
L0232  mov      x0, x21
L0233  mov      x1, x20
L0234  mov      x2, x19
L0235  blr      x8
L0236  adrp     x0, ext_00018
L0237  ldr      x0, [x0, #0xb58]
L0238  bl       ext_00025
L0239  mov      w1, #2
L0240  bl       ext_00007
L0241  cbz      x0, L0275
L0242  mov      x21, x0
L0243  cbz      x20, L0249
L0244  ldr      x8, [x21]
L0245  mov      x0, x20
L0246  ldr      x1, [x8, #0x40]
L0247  bl       ext_00019
L0248  cbz      x0, L0277
L0249  ldr      w8, [x21, #0x18]
L0250  cbz      w8, L0276
L0251  str      x20, [x21, #0x20]
L0252  cbz      x19, L0259
L0253  ldr      x8, [x21]
L0254  mov      x0, x19
L0255  ldr      x1, [x8, #0x40]
L0256  bl       ext_00019
L0257  cbz      x0, L0277
L0258  ldr      w8, [x21, #0x18]
L0259  cmp      w8, #1
L0260  b.ls     L0276
L0261  str      x19, [x21, #0x28]
L0262  adrp     x0, ext_00023
L0263  ldr      x0, [x0, #0x498]
L0264  bl       ext_00025
L0265  ldr      w8, [x0, #0xe0]
L0266  cbnz     w8, L0268
L0267  bl       ext_00016
L0268  adrp     x0, ext_00191
L0269  ldr      x0, [x0, #0xa30]
L0270  bl       ext_00025
L0271  mov      x1, x21
L0272  mov      x2, xzr
L0273  bl       ext_00262
L0274  b        L0134
L0275  bl       ext_00011
L0276  bl       ext_00012
L0277  bl       ext_00020
L0278  mov      x1, xzr
L0279  bl       ext_00021
L0280  mov      w0, #8
L0281  bl       ext_00263
L0282  ldr      x8, [x19]
L0283  str      x8, [x0]
L0284  adrp     x1, ext_00174
L0285  add      x1, x1, #8
L0286  mov      x2, xzr
L0287  bl       ext_00264
L0288  mov      x19, x0
L0289  bl       ext_00130
L0290  mov      x0, x19
L0291  bl       ext_00132
L0292  bl       ext_00133

; 99650  LightChainBullet::SetCasterFirePosition(bindActor, posData)
L0000  sub      sp, sp, #0x80
L0001  stp      x19, x30, [sp, #0x70]
L0002  cbz      x1, L0029
L0003  cbz      x2, L0029
L0004  mov      x19, x0
L0005  ldr      x0, [x1, #0xb0]
L0006  ldr      x8, [x2, #0x30]
L0007  ldr      q0, [x2, #0x20]
L0008  ldr      w1, [x2, #0x18]
L0009  str      x8, [sp, #0x60]
L0010  str      q0, [sp, #0x50]
L0011  cbz      x0, L0029
L0012  ldr      x8, [sp, #0x60]
L0013  ldr      q0, [sp, #0x50]
L0014  mov      x2, sp
L0015  mov      x3, xzr
L0016  str      x8, [sp, #0x10]
L0017  add      x8, sp, #0x18
L0018  str      q0, [sp]
L0019  bl       EntityDummyPoint::GetDummyPosition
L0020  ldr      x8, [sp, #0x28]
L0021  ldur     q0, [sp, #0x18]
L0022  str      x8, [sp, #0x40]
L0023  str      q0, [sp, #0x30]
L0024  str      x8, [x19, #0x130]
L0025  str      q0, [x19, #0x120]
L0026  ldp      x19, x30, [sp, #0x70]
L0027  add      sp, sp, #0x80
L0028  ret
L0029  bl       ext_00011

; 99651  LightChainBullet::BindPosition(initPos)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf26]
L0005  mov      x21, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xf00]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xf26]
L0013  ldr      x8, [x19, #0xe0]
L0014  str      xzr, [x19, #0x148]
L0015  cbz      x8, L0082
L0016  ldr      x8, [x8, #0x58]
L0017  cbz      x8, L0082
L0018  ldr      x22, [x8, #0x20]
L0019  cbz      x22, L0082
L0020  ldr      w8, [x22, #0x10]
L0021  cmp      w8, #1
L0022  b.eq     L0026
L0023  cbnz     w8, L0047
L0024  ldr      x20, [x19, #0x68]
L0025  b        L0059
L0026  ldr      x0, [x19, #0x178]
L0027  cbz      x0, L0082
L0028  adrp     x9, ext_00001
L0029  ldr      x9, [x9, #0xf00]
L0030  ldr      w10, [x0, #0x1c]
L0031  ldr      x20, [x19, #0x70]
L0032  ldr      x8, [x0, #0x10]
L0033  ldr      x9, [x9]
L0034  add      w10, w10, #1
L0035  str      w10, [x0, #0x1c]
L0036  cbz      x8, L0082
L0037  ldrsw    x10, [x0, #0x18]
L0038  ldr      w11, [x8, #0x18]
L0039  cmp      w10, w11
L0040  b.hs     L0054
L0041  add      w9, w10, #1
L0042  add      x8, x8, x10, lsl #3
L0043  mov      w21, wzr
L0044  str      w9, [x0, #0x18]
L0045  str      x20, [x8, #0x20]
L0046  b        L0060
L0047  ldr      x8, [x21, #0x10]
L0048  ldr      q0, [x21]
L0049  mov      x20, xzr
L0050  mov      w21, #7
L0051  str      x8, [x19, #0x130]
L0052  str      q0, [x19, #0x120]
L0053  b        L0060
L0054  ldr      x8, [x9, #0x20]
L0055  mov      x1, x20
L0056  ldr      x8, [x8, #0xc0]
L0057  ldr      x2, [x8, #0x70]
L0058  bl       ext_00075
L0059  mov      w21, wzr
L0060  mov      x0, x20
L0061  mov      x1, xzr
L0062  mov      x2, xzr
L0063  bl       ActorEntity::op_Inequality
L0064  tbz      w0, #0, L0073
L0065  ldr      w8, [x22, #0x14]
L0066  cmp      w8, #1
L0067  b.ne     L0069
L0068  str      x20, [x19, #0x140]
L0069  mov      x0, x19
L0070  mov      x1, x20
L0071  bl       LightChainBullet::SetStartPos
L0072  b        L0075
L0073  cmp      w21, #7
L0074  b.ne     L0077
L0075  mov      w0, #1
L0076  b        L0078
L0077  mov      w0, wzr
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldr      x22, [sp], #0x30
L0081  ret
L0082  bl       ext_00011

; 99652  LightChainBullet::SetStartPos(bindActor)
L0000  sub      sp, sp, #0x50
L0001  stp      x19, x30, [sp, #0x40]
L0002  ldr      x8, [x0, #0xe0]
L0003  cbz      x8, L0033
L0004  ldr      x8, [x8, #0x58]
L0005  cbz      x8, L0033
L0006  ldr      x2, [x8, #0x20]
L0007  cbz      x2, L0033
L0008  ldr      w8, [x2, #0x10]
L0009  mov      x19, x0
L0010  cmp      w8, #1
L0011  b.eq     L0017
L0012  cbnz     w8, L0030
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x40]
L0015  add      sp, sp, #0x50
L0016  b        LightChainBullet::SetCasterFirePosition
L0017  cbz      x1, L0033
L0018  ldr      x0, [x1, #0xb0]
L0019  cbz      x0, L0033
L0020  add      x8, sp, #8
L0021  mov      w1, #1
L0022  mov      x2, xzr
L0023  bl       EntityDummyPoint::GetDummyPosition
L0024  ldr      x8, [sp, #0x18]
L0025  ldur     q0, [sp, #8]
L0026  str      x8, [sp, #0x30]
L0027  str      q0, [sp, #0x20]
L0028  str      x8, [x19, #0x130]
L0029  str      q0, [x19, #0x120]
L0030  ldp      x19, x30, [sp, #0x40]
L0031  add      sp, sp, #0x50
L0032  ret
L0033  bl       ext_00011

; 99653  LightChainBullet::Update(nowTime, deltaTime)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x68]
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Equality
L0006  tbz      w0, #0, L0009
L0007  mov      w0, wzr
L0008  b        L0028
L0009  ldr      w8, [x19, #0x158]
L0010  cmp      w8, #3
L0011  b.hi     L0027
L0012  adrp     x9, ext_00114
L0013  add      x9, x9, #0xd16
L0014  adr      x10, L0019
L0015  ldrb     w11, [x9, x8]
L0016  add      x10, x10, x11, lsl #2
L0017  mov      w0, wzr
L0018  br       x10
L0019  mov      x0, x19
L0020  bl       LightChainBullet::UpdateWaitFly
L0021  b        L0027
L0022  mov      x0, x19
L0023  bl       LightChainBullet::UpdateFlying
L0024  b        L0027
L0025  mov      x0, x19
L0026  bl       LightChainBullet::UpdateReached
L0027  mov      w0, #1
L0028  ldp      x19, x30, [sp], #0x10
L0029  ret

; 99654  LightChainBullet::UpdateWaitFly()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf27]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xf27]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0090
L0014  adrp     x9, ext_00001
L0015  ldr      x9, [x9, #0x698]
L0016  ldr      x20, [x8, #0x20]
L0017  ldr      x21, [x19, #0x118]
L0018  ldr      x0, [x9]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, x20
L0023  mov      x1, x21
L0024  mov      x2, xzr
L0025  bl       FP::op_LessThan
L0026  tbnz     w0, #0, L0086
L0027  ldr      x8, [x19, #0xe8]
L0028  cbz      x8, L0090
L0029  ldr      x0, [x19, #0x150]
L0030  ldr      x20, [x8, #0x20]
L0031  mov      x1, xzr
L0032  mov      x2, xzr
L0033  bl       ActorEntity::op_Inequality
L0034  tbz      w0, #0, L0038
L0035  ldr      x20, [x19, #0x150]
L0036  str      xzr, [x19, #0x150]
L0037  b        L0065
L0038  cbz      x20, L0090
L0039  ldr      w8, [x20, #0x38]
L0040  cmp      w8, #2
L0041  b.eq     L0045
L0042  cmp      w8, #1
L0043  b.eq     L0047
L0044  cbnz     w8, L0064
L0045  ldr      x20, [x19, #0x70]
L0046  b        L0065
L0047  ldr      x0, [x19, #0x68]
L0048  mov      x1, xzr
L0049  bl       ActorEntityHelper::GetEnemySide
L0050  ldr      q0, [x19, #0x120]
L0051  ldr      x8, [x19, #0x130]
L0052  mov      x5, x0
L0053  and      x2, x1, #0xffffffff
L0054  str      q0, [sp, #0x20]
L0055  str      x8, [sp, #0x30]
L0056  ldr      x4, [x20, #0x48]
L0057  add      x3, sp, #0x20
L0058  mov      x0, x19
L0059  mov      x1, x5
L0060  mov      x5, xzr
L0061  bl       LightChainBullet::FindNextNearEnemyActor
L0062  mov      x20, x0
L0063  b        L0065
L0064  mov      x20, xzr
L0065  mov      x0, x20
L0066  mov      x1, xzr
L0067  bl       ActorEntityHelper::IsDied
L0068  tbz      w0, #0, L0072
L0069  ldr      x8, [x19, #0x10]
L0070  mov      w9, #3
L0071  b        L0082
L0072  ldr      x8, [x19, #0x130]
L0073  ldr      q0, [x19, #0x120]
L0074  mov      x1, sp
L0075  mov      x0, x19
L0076  mov      x2, x20
L0077  str      x8, [sp, #0x10]
L0078  str      q0, [sp]
L0079  bl       LightChainBullet::StartNewNode
L0080  ldr      x8, [x19, #0x10]
L0081  mov      w9, #1
L0082  str      w9, [x19, #0x158]
L0083  cbz      x8, L0090
L0084  ldr      x8, [x8, #0x20]
L0085  str      x8, [x19, #0x160]
L0086  ldp      x19, x30, [sp, #0x50]
L0087  ldp      x21, x20, [sp, #0x40]
L0088  add      sp, sp, #0x60
L0089  ret
L0090  bl       ext_00011

; 99655  LightChainBullet::UpdateFlying()
L0000  sub      sp, sp, #0x1e0
L0001  str      x28, [sp, #0x180]
L0002  stp      x27, x26, [sp, #0x190]
L0003  stp      x25, x24, [sp, #0x1a0]
L0004  stp      x23, x22, [sp, #0x1b0]
L0005  stp      x21, x20, [sp, #0x1c0]
L0006  stp      x19, x30, [sp, #0x1d0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xf28]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xa38]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xa40]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x688]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xf28]
L0025  stp      xzr, xzr, [sp, #0x128]
L0026  str      xzr, [sp, #0x120]
L0027  ldr      x21, [x19, #0x138]
L0028  cbz      x21, L0394
L0029  ldr      w8, [x21, #0x18]
L0030  cmp      w8, #0
L0031  b.le     L0055
L0032  ldr      x0, [x19, #0x140]
L0033  adrp     x20, ext_00241
L0034  ldr      x20, [x20, #0xa40]
L0035  mov      x1, xzr
L0036  mov      x2, xzr
L0037  bl       ActorEntity::op_Inequality
L0038  tbz      w0, #0, L0042
L0039  ldr      x1, [x19, #0x140]
L0040  mov      x0, x19
L0041  bl       LightChainBullet::SetStartPos
L0042  ldr      w8, [x21, #0x18]
L0043  ldr      x2, [x20]
L0044  mov      x0, x21
L0045  sub      w1, w8, #1
L0046  bl       ext_00039
L0047  cbz      x0, L0394
L0048  ldr      x22, [x0, #0x50]
L0049  mov      x20, x0
L0050  mov      x1, xzr
L0051  mov      x2, xzr
L0052  mov      x0, x22
L0053  bl       ActorEntity::op_Equality
L0054  tbz      w0, #0, L0069
L0055  ldr      x8, [x19, #0x10]
L0056  mov      w9, #3
L0057  str      w9, [x19, #0x158]
L0058  cbz      x8, L0394
L0059  ldr      x8, [x8, #0x20]
L0060  str      x8, [x19, #0x160]
L0061  ldp      x19, x30, [sp, #0x1d0]
L0062  ldp      x21, x20, [sp, #0x1c0]
L0063  ldp      x23, x22, [sp, #0x1b0]
L0064  ldp      x25, x24, [sp, #0x1a0]
L0065  ldp      x27, x26, [sp, #0x190]
L0066  ldr      x28, [sp, #0x180]
L0067  add      sp, sp, #0x1e0
L0068  ret
L0069  ldr      x8, [x19, #0xe8]
L0070  cbz      x8, L0394
L0071  ldr      x9, [x19, #0x10]
L0072  cbz      x9, L0394
L0073  adrp     x27, ext_00001
L0074  ldr      x27, [x27, #0x698]
L0075  ldr      x24, [x8, #0x48]
L0076  ldr      x23, [x9, #0x20]
L0077  ldr      x25, [x20, #0x18]
L0078  ldr      x0, [x27]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  mov      x0, x23
L0083  mov      x1, x25
L0084  mov      x2, xzr
L0085  bl       FP::op_Subtraction
L0086  ldr      x8, [x27]
L0087  mov      x25, x0
L0088  mov      x0, x24
L0089  mov      x2, xzr
L0090  ldr      x8, [x8, #0xb8]
L0091  ldr      x1, [x8, #0x68]
L0092  bl       FP::op_GreaterThan
L0093  ldr      x8, [x27]
L0094  mov      w26, w0
L0095  ldr      w9, [x8, #0xe0]
L0096  cbz      w9, L0103
L0097  tbz      w26, #0, L0106
L0098  mov      x0, x25
L0099  mov      x1, x24
L0100  mov      x2, xzr
L0101  bl       FP::op_Division
L0102  b        L0109
L0103  mov      x0, x8
L0104  bl       ext_00016
L0105  tbnz     w26, #0, L0098
L0106  mov      w0, #1
L0107  mov      x1, xzr
L0108  bl       FP::op_Implicit
L0109  mov      x24, x0
L0110  ldr      x0, [x27]
L0111  ldr      w8, [x0, #0xe0]
L0112  cbnz     w8, L0115
L0113  bl       ext_00016
L0114  ldr      x0, [x27]
L0115  ldr      x8, [x0, #0xb8]
L0116  mov      x0, x24
L0117  mov      x2, xzr
L0118  ldr      x1, [x8, #0x18]
L0119  bl       FP::op_GreaterThanOrEqual
L0120  tbz      w0, #0, L0132
L0121  ldr      x0, [x27]
L0122  ldr      w8, [x0, #0xe0]
L0123  cbnz     w8, L0125
L0124  bl       ext_00016
L0125  mov      w0, #1
L0126  mov      x1, xzr
L0127  mov      w25, #1
L0128  bl       FP::op_Implicit
L0129  mov      x24, x0
L0130  cbnz     x22, L0134
L0131  b        L0394
L0132  mov      w25, wzr
L0133  cbz      x22, L0394
L0134  ldr      x0, [x22, #0xb0]
L0135  cbz      x0, L0394
L0136  adrp     x26, ext_00001
L0137  ldr      x26, [x26, #0x688]
L0138  add      x8, sp, #0x160
L0139  mov      w1, #1
L0140  mov      x2, xzr
L0141  bl       EntityDummyPoint::GetDummyPosition
L0142  ldr      x8, [sp, #0x170]
L0143  ldr      q0, [sp, #0x160]
L0144  ldr      x0, [x26]
L0145  str      x8, [sp, #0x130]
L0146  str      q0, [sp, #0x120]
L0147  ldr      x9, [x20, #0x30]
L0148  ldr      q1, [x20, #0x20]
L0149  str      q0, [sp, #0x140]
L0150  str      x8, [sp, #0x150]
L0151  str      x9, [sp, #0x170]
L0152  str      q1, [sp, #0x160]
L0153  ldr      w8, [x0, #0xe0]
L0154  cbnz     w8, L0156
L0155  bl       ext_00016
L0156  ldr      x8, [sp, #0x170]
L0157  ldr      q0, [sp, #0x160]
L0158  ldr      q1, [sp, #0x140]
L0159  ldr      x9, [sp, #0x150]
L0160  str      x8, [sp, #0xd0]
L0161  add      x8, sp, #0xe0
L0162  add      x0, sp, #0xc0
L0163  add      x1, sp, #0xa0
L0164  mov      x2, x24
L0165  mov      x3, xzr
L0166  str      q0, [sp, #0xc0]
L0167  str      q1, [sp, #0xa0]
L0168  str      x9, [sp, #0xb0]
L0169  bl       TSVector::Lerp
L0170  ldr      x8, [sp, #0xf0]
L0171  ldr      q0, [sp, #0xe0]
L0172  str      x8, [sp, #0x110]
L0173  str      q0, [sp, #0x100]
L0174  str      x8, [x20, #0x48]
L0175  stur     q0, [x20, #0x38]
L0176  ldr      x8, [x19, #0xd0]
L0177  cbz      x8, L0394
L0178  ldr      x8, [x8, #0x20]
L0179  add      x24, x20, #0x38
L0180  cbz      x8, L0193
L0181  ldr      x9, [x24, #0x10]
L0182  ldr      q0, [x24]
L0183  ldr      w1, [x20, #0x10]
L0184  str      x9, [sp, #0x150]
L0185  str      q0, [sp, #0x140]
L0186  ldr      x10, [x8, #0x18]
L0187  ldr      x0, [x8, #0x40]
L0188  str      q0, [sp, #0x160]
L0189  str      x9, [sp, #0x170]
L0190  ldr      x3, [x8, #0x28]
L0191  add      x2, sp, #0x160
L0192  blr      x10
L0193  cbz      w25, L0061
L0194  ldr      q0, [sp, #0x120]
L0195  ldr      x8, [sp, #0x130]
L0196  add      x9, x20, #0x20
L0197  ldr      x0, [x26]
L0198  str      q0, [sp, #0x100]
L0199  str      x8, [sp, #0x110]
L0200  ldr      x8, [x9, #0x10]
L0201  ldr      q0, [x9]
L0202  str      x8, [sp, #0xf0]
L0203  str      q0, [sp, #0xe0]
L0204  ldr      w8, [x0, #0xe0]
L0205  cbnz     w8, L0207
L0206  bl       ext_00016
L0207  ldr      x8, [sp, #0x110]
L0208  ldr      q0, [sp, #0x100]
L0209  ldr      q1, [sp, #0xe0]
L0210  ldr      x9, [sp, #0xf0]
L0211  str      x8, [sp, #0x80]
L0212  add      x8, sp, #0x88
L0213  add      x0, sp, #0x70
L0214  add      x1, sp, #0x50
L0215  mov      x2, xzr
L0216  str      q0, [sp, #0x70]
L0217  str      q1, [sp, #0x50]
L0218  str      x9, [sp, #0x60]
L0219  bl       TSVector::op_Subtraction
L0220  ldur     q0, [sp, #0x88]
L0221  ldr      x8, [sp, #0x98]
L0222  add      x3, sp, #0x30
L0223  mov      x0, x19
L0224  mov      x1, x23
L0225  mov      x2, x22
L0226  str      q0, [sp, #0x30]
L0227  str      x8, [sp, #0x40]
L0228  bl       LightChainBullet::ProcessHitActor
L0229  ldr      x0, [x27]
L0230  ldr      w21, [x21, #0x18]
L0231  ldr      w8, [x0, #0xe0]
L0232  cbnz     w8, L0234
L0233  bl       ext_00016
L0234  mov      w0, w21
L0235  mov      x1, xzr
L0236  bl       FP::op_Implicit
L0237  ldr      x8, [x19, #0xe8]
L0238  cbz      x8, L0394
L0239  ldr      x1, [x8, #0x40]
L0240  mov      x2, xzr
L0241  bl       FP::op_LessThan
L0242  tbz      w0, #0, L0267
L0243  ldr      x8, [x19, #0xe8]
L0244  cbz      x8, L0394
L0245  ldr      x8, [x8, #0x20]
L0246  cbz      x8, L0394
L0247  ldr      x1, [x20, #0x50]
L0248  ldur     x2, [x19, #0x5c]
L0249  ldr      w3, [x19, #0x64]
L0250  ldr      x4, [x8, #0x50]
L0251  mov      x0, x19
L0252  bl       LightChainBullet::FindNextNearEnemyActor
L0253  mov      x1, xzr
L0254  mov      x2, xzr
L0255  mov      x20, x0
L0256  bl       ActorEntity::op_Inequality
L0257  tbz      w0, #0, L0267
L0258  ldr      x8, [x24, #0x10]
L0259  ldr      q0, [x24]
L0260  add      x1, sp, #0x10
L0261  mov      x0, x19
L0262  mov      x2, x20
L0263  str      x8, [sp, #0x20]
L0264  str      q0, [sp, #0x10]
L0265  bl       LightChainBullet::StartNewNode
L0266  b        L0061
L0267  ldr      x8, [x19, #0x10]
L0268  mov      w9, #2
L0269  b        L0057
L0270  str      x24, [sp, #8]
L0271  cmp      w1, #1
L0272  mov      x24, x0
L0273  str      w25, [sp, #0x18c]
L0274  b.ne     L0409
L0275  mov      x0, x24
L0276  bl       ext_00129
L0277  mov      x24, x0
L0278  adrp     x0, ext_00018
L0279  ldr      x0, [x0, #0xe00]
L0280  bl       ext_00025
L0281  ldr      x8, [x24]
L0282  ldr      x1, [x8]
L0283  bl       ext_00261
L0284  tbz      w0, #0, L0399
L0285  ldr      x24, [x24]
L0286  bl       ext_00130
L0287  ldr      w8, [x20, #0x10]
L0288  adrp     x0, ext_00137
L0289  str      w8, [sp, #0x100]
L0290  ldr      x0, [x0, #0x148]
L0291  bl       ext_00025
L0292  add      x1, sp, #0x100
L0293  bl       ext_00040
L0294  mov      x25, x0
L0295  adrp     x0, ext_00241
L0296  ldr      x0, [x0, #0xa48]
L0297  bl       ext_00025
L0298  mov      x1, x25
L0299  mov      x2, xzr
L0300  bl       ext_00041
L0301  cbz      x24, L0394
L0302  ldr      x8, [x24]
L0303  mov      x25, x0
L0304  mov      x0, x24
L0305  ldp      x9, x1, [x8, #0x168]
L0306  blr      x9
L0307  adrp     x26, ext_00000
L0308  ldrb     w8, [x26, #0x6ec]
L0309  mov      x24, x0
L0310  cbnz     w8, L0316
L0311  adrp     x0, ext_00001
L0312  ldr      x0, [x0, #0xa00]
L0313  bl       ext_00002
L0314  mov      w8, #1
L0315  strb     w8, [x26, #0x6ec]
L0316  adrp     x8, ext_00001
L0317  ldr      x8, [x8, #0xa00]
L0318  ldr      x8, [x8]
L0319  ldr      x8, [x8, #0xb8]
L0320  ldr      x26, [x8]
L0321  cbz      x26, L0394
L0322  adrp     x0, ext_00001
L0323  ldr      x0, [x0, #0x9d0]
L0324  bl       ext_00025
L0325  ldr      x8, [x26]
L0326  mov      x1, x0
L0327  ldrh     w9, [x8, #0x12e]
L0328  cbz      x9, L0337
L0329  ldr      x10, [x8, #0xb0]
L0330  add      x10, x10, #8
L0331  ldur     x11, [x10, #-8]
L0332  cmp      x11, x1
L0333  b.eq     L0341
L0334  subs     x9, x9, #1
L0335  add      x10, x10, #0x10
L0336  b.ne     L0331
L0337  mov      w2, #5
L0338  mov      x0, x26
L0339  bl       ext_00042
L0340  b        L0345
L0341  ldr      w9, [x10]
L0342  add      w9, w9, #5
L0343  add      x8, x8, w9, sxtw #4
L0344  add      x0, x8, #0x138
L0345  ldp      x8, x3, [x0]
L0346  mov      x0, x26
L0347  mov      x1, x25
L0348  mov      x2, x24
L0349  blr      x8
L0350  adrp     x0, ext_00018
L0351  ldr      x0, [x0, #0xb58]
L0352  bl       ext_00025
L0353  mov      w1, #2
L0354  bl       ext_00007
L0355  cbz      x0, L0394
L0356  mov      x26, x0
L0357  cbz      x25, L0363
L0358  ldr      x8, [x26]
L0359  mov      x0, x25
L0360  ldr      x1, [x8, #0x40]
L0361  bl       ext_00019
L0362  cbz      x0, L0396
L0363  ldr      w8, [x26, #0x18]
L0364  cbz      w8, L0395
L0365  str      x25, [x26, #0x20]
L0366  cbz      x24, L0373
L0367  ldr      x8, [x26]
L0368  mov      x0, x24
L0369  ldr      x1, [x8, #0x40]
L0370  bl       ext_00019
L0371  cbz      x0, L0396
L0372  ldr      w8, [x26, #0x18]
L0373  cmp      w8, #1
L0374  b.ls     L0395
L0375  str      x24, [x26, #0x28]
L0376  adrp     x0, ext_00023
L0377  ldr      x0, [x0, #0x498]
L0378  bl       ext_00025
L0379  ldr      w8, [x0, #0xe0]
L0380  cbnz     w8, L0382
L0381  bl       ext_00016
L0382  adrp     x0, ext_00191
L0383  ldr      x0, [x0, #0xa30]
L0384  bl       ext_00025
L0385  mov      x1, x26
L0386  mov      x2, xzr
L0387  bl       ext_00262
L0388  adrp     x26, ext_00001
L0389  ldr      x24, [sp, #8]
L0390  ldr      w25, [sp, #0x18c]
L0391  ldr      x26, [x26, #0x688]
L0392  cbz      w25, L0061
L0393  b        L0194
L0394  bl       ext_00011
L0395  bl       ext_00012
L0396  bl       ext_00020
L0397  mov      x1, xzr
L0398  bl       ext_00021
L0399  mov      w0, #8
L0400  bl       ext_00263
L0401  ldr      x8, [x24]
L0402  str      x8, [x0]
L0403  adrp     x1, ext_00174
L0404  add      x1, x1, #8
L0405  mov      x2, xzr
L0406  bl       ext_00264
L0407  mov      x24, x0
L0408  bl       ext_00130
L0409  mov      x0, x24
L0410  bl       ext_00132
L0411  bl       ext_00133

; 99656  LightChainBullet::UpdateReached()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf29]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xf29]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0045
L0014  ldr      x9, [x19, #0xe0]
L0015  cbz      x9, L0045
L0016  ldr      x9, [x9, #0x58]
L0017  cbz      x9, L0045
L0018  adrp     x10, ext_00001
L0019  ldr      x10, [x10, #0x698]
L0020  ldr      x20, [x8, #0x20]
L0021  ldr      x21, [x19, #0x160]
L0022  ldr      x22, [x9, #0x50]
L0023  ldr      x0, [x10]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x21
L0028  mov      x1, x22
L0029  mov      x2, xzr
L0030  bl       FP::op_Addition
L0031  mov      x1, x20
L0032  mov      x2, xzr
L0033  bl       FP::op_LessThan
L0034  tbz      w0, #0, L0041
L0035  ldr      x8, [x19, #0x10]
L0036  mov      w9, #3
L0037  str      w9, [x19, #0x158]
L0038  cbz      x8, L0045
L0039  ldr      x8, [x8, #0x20]
L0040  str      x8, [x19, #0x160]
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldr      x22, [sp], #0x30
L0044  ret
L0045  bl       ext_00011

; 99657  LightChainBullet::StartNewNode(startPos, target)
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xf2a]
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf00]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xf30]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xf2a]
L0018  ldr      x0, [x20, #0x178]
L0019  cbz      x0, L0197
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xf30]
L0022  mov      x1, x21
L0023  ldr      x2, [x8]
L0024  bl       ext_00072
L0025  tbnz     w0, #0, L0050
L0026  ldr      x0, [x20, #0x178]
L0027  cbz      x0, L0197
L0028  adrp     x9, ext_00001
L0029  ldr      x9, [x9, #0xf00]
L0030  ldr      w10, [x0, #0x1c]
L0031  ldr      x8, [x0, #0x10]
L0032  ldr      x9, [x9]
L0033  add      w10, w10, #1
L0034  str      w10, [x0, #0x1c]
L0035  cbz      x8, L0197
L0036  ldrsw    x10, [x0, #0x18]
L0037  ldr      w11, [x8, #0x18]
L0038  cmp      w10, w11
L0039  b.hs     L0045
L0040  add      w9, w10, #1
L0041  add      x8, x8, x10, lsl #3
L0042  str      w9, [x0, #0x18]
L0043  str      x21, [x8, #0x20]
L0044  b        L0050
L0045  ldr      x8, [x9, #0x20]
L0046  mov      x1, x21
L0047  ldr      x8, [x8, #0xc0]
L0048  ldr      x2, [x8, #0x70]
L0049  bl       ext_00075
L0050  mov      x0, x20
L0051  mov      x1, x21
L0052  bl       LightChainBullet::CreateNewNode
L0053  cbz      x0, L0075
L0054  ldr      x8, [x19, #0x10]
L0055  ldr      q0, [x19]
L0056  mov      x21, x0
L0057  str      x8, [x0, #0x30]
L0058  str      q0, [x0, #0x20]
L0059  ldr      x8, [x20, #0xd0]
L0060  cbz      x8, L0197
L0061  ldr      x8, [x8, #0x18]
L0062  cbz      x8, L0075
L0063  ldr      x9, [x19, #0x10]
L0064  ldr      q0, [x19]
L0065  ldr      w1, [x21, #0x10]
L0066  str      x9, [sp, #0x10]
L0067  str      q0, [sp]
L0068  ldr      x10, [x8, #0x18]
L0069  ldr      x0, [x8, #0x40]
L0070  str      q0, [sp, #0x20]
L0071  str      x9, [sp, #0x30]
L0072  ldr      x3, [x8, #0x28]
L0073  add      x2, sp, #0x20
L0074  blr      x10
L0075  ldp      x19, x30, [sp, #0x60]
L0076  ldp      x21, x20, [sp, #0x50]
L0077  ldr      x22, [sp, #0x40]
L0078  add      sp, sp, #0x70
L0079  ret
L0080  cmp      w1, #1
L0081  mov      x19, x0
L0082  b.ne     L0212
L0083  mov      x0, x19
L0084  bl       ext_00129
L0085  mov      x19, x0
L0086  adrp     x0, ext_00018
L0087  ldr      x0, [x0, #0xe00]
L0088  bl       ext_00025
L0089  ldr      x8, [x19]
L0090  ldr      x1, [x8]
L0091  bl       ext_00261
L0092  tbz      w0, #0, L0202
L0093  ldr      x19, [x19]
L0094  bl       ext_00130
L0095  ldr      w8, [x21, #0x10]
L0096  adrp     x0, ext_00137
L0097  str      w8, [sp, #0x4c]
L0098  ldr      x0, [x0, #0x148]
L0099  bl       ext_00025
L0100  add      x1, sp, #0x4c
L0101  bl       ext_00040
L0102  mov      x20, x0
L0103  adrp     x0, ext_00241
L0104  ldr      x0, [x0, #0xa50]
L0105  bl       ext_00025
L0106  mov      x1, x20
L0107  mov      x2, xzr
L0108  bl       ext_00041
L0109  cbz      x19, L0197
L0110  ldr      x8, [x19]
L0111  mov      x20, x0
L0112  mov      x0, x19
L0113  ldp      x9, x1, [x8, #0x168]
L0114  blr      x9
L0115  adrp     x21, ext_00000
L0116  ldrb     w8, [x21, #0x6ec]
L0117  mov      x19, x0
L0118  cbnz     w8, L0124
L0119  adrp     x0, ext_00001
L0120  ldr      x0, [x0, #0xa00]
L0121  bl       ext_00002
L0122  mov      w8, #1
L0123  strb     w8, [x21, #0x6ec]
L0124  adrp     x8, ext_00001
L0125  ldr      x8, [x8, #0xa00]
L0126  ldr      x8, [x8]
L0127  ldr      x8, [x8, #0xb8]
L0128  ldr      x21, [x8]
L0129  cbz      x21, L0197
L0130  adrp     x0, ext_00001
L0131  ldr      x0, [x0, #0x9d0]
L0132  bl       ext_00025
L0133  ldr      x8, [x21]
L0134  mov      x1, x0
L0135  ldrh     w9, [x8, #0x12e]
L0136  cbz      x9, L0145
L0137  ldr      x10, [x8, #0xb0]
L0138  add      x10, x10, #8
L0139  ldur     x11, [x10, #-8]
L0140  cmp      x11, x1
L0141  b.eq     L0149
L0142  subs     x9, x9, #1
L0143  add      x10, x10, #0x10
L0144  b.ne     L0139
L0145  mov      w2, #5
L0146  mov      x0, x21
L0147  bl       ext_00042
L0148  b        L0153
L0149  ldr      w9, [x10]
L0150  add      w9, w9, #5
L0151  add      x8, x8, w9, sxtw #4
L0152  add      x0, x8, #0x138
L0153  ldp      x8, x3, [x0]
L0154  mov      x0, x21
L0155  mov      x1, x20
L0156  mov      x2, x19
L0157  blr      x8
L0158  adrp     x0, ext_00018
L0159  ldr      x0, [x0, #0xb58]
L0160  bl       ext_00025
L0161  mov      w1, #2
L0162  bl       ext_00007
L0163  cbz      x0, L0197
L0164  mov      x21, x0
L0165  cbz      x20, L0171
L0166  ldr      x8, [x21]
L0167  mov      x0, x20
L0168  ldr      x1, [x8, #0x40]
L0169  bl       ext_00019
L0170  cbz      x0, L0199
L0171  ldr      w8, [x21, #0x18]
L0172  cbz      w8, L0198
L0173  str      x20, [x21, #0x20]
L0174  cbz      x19, L0181
L0175  ldr      x8, [x21]
L0176  mov      x0, x19
L0177  ldr      x1, [x8, #0x40]
L0178  bl       ext_00019
L0179  cbz      x0, L0199
L0180  ldr      w8, [x21, #0x18]
L0181  cmp      w8, #1
L0182  b.ls     L0198
L0183  str      x19, [x21, #0x28]
L0184  adrp     x0, ext_00023
L0185  ldr      x0, [x0, #0x498]
L0186  bl       ext_00025
L0187  ldr      w8, [x0, #0xe0]
L0188  cbnz     w8, L0190
L0189  bl       ext_00016
L0190  adrp     x0, ext_00191
L0191  ldr      x0, [x0, #0xa30]
L0192  bl       ext_00025
L0193  mov      x1, x21
L0194  mov      x2, xzr
L0195  bl       ext_00262
L0196  b        L0075
L0197  bl       ext_00011
L0198  bl       ext_00012
L0199  bl       ext_00020
L0200  mov      x1, xzr
L0201  bl       ext_00021
L0202  mov      w0, #8
L0203  bl       ext_00263
L0204  ldr      x8, [x19]
L0205  str      x8, [x0]
L0206  adrp     x1, ext_00174
L0207  add      x1, x1, #8
L0208  mov      x2, xzr
L0209  bl       ext_00264
L0210  mov      x19, x0
L0211  bl       ext_00130
L0212  mov      x0, x19
L0213  bl       ext_00132
L0214  bl       ext_00133

; 99658  LightChainBullet::CreateNewNode(target)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xf2b]
L0006  ldr      x22, [x22, #0xa58]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xa60]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xa58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xa68]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0xa38]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xf2b]
L0024  ldr      x0, [x22]
L0025  bl       ext_00030
L0026  cbz      x0, L0072
L0027  adrp     x8, ext_00241
L0028  ldr      x8, [x8, #0xa60]
L0029  ldr      x1, [x8]
L0030  bl       ext_00058
L0031  ldr      x8, [x19, #0x138]
L0032  cbz      x8, L0072
L0033  ldr      x9, [x19, #0x10]
L0034  cbz      x9, L0072
L0035  mov      x21, x0
L0036  cbz      x0, L0072
L0037  ldr      w8, [x8, #0x18]
L0038  ldr      x9, [x9, #0x20]
L0039  str      x20, [x21, #0x50]
L0040  add      w8, w8, #1
L0041  str      w8, [x21, #0x10]
L0042  str      x9, [x21, #0x18]
L0043  ldr      x0, [x19, #0x138]
L0044  cbz      x0, L0072
L0045  adrp     x9, ext_00241
L0046  ldr      x9, [x9, #0xa68]
L0047  ldr      w10, [x0, #0x1c]
L0048  ldr      x8, [x0, #0x10]
L0049  ldr      x9, [x9]
L0050  add      w10, w10, #1
L0051  str      w10, [x0, #0x1c]
L0052  cbz      x8, L0072
L0053  ldrsw    x10, [x0, #0x18]
L0054  ldr      w11, [x8, #0x18]
L0055  cmp      w10, w11
L0056  b.hs     L0062
L0057  add      w9, w10, #1
L0058  add      x8, x8, x10, lsl #3
L0059  str      w9, [x0, #0x18]
L0060  str      x21, [x8, #0x20]
L0061  b        L0067
L0062  ldr      x8, [x9, #0x20]
L0063  mov      x1, x21
L0064  ldr      x8, [x8, #0xc0]
L0065  ldr      x2, [x8, #0x70]
L0066  bl       ext_00075
L0067  mov      x0, x21
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  ldr      x22, [sp], #0x30
L0071  ret
L0072  bl       ext_00011

; 99659  LightChainBullet::FindNextNearEnemyActor(centerActor, side, maxDist)
L0000  sub      sp, sp, #0x30
L0001  str      x30, [sp, #0x20]
L0002  cbz      x1, L0018
L0003  ldr      x9, [x1, #0x30]
L0004  mov      x5, x1
L0005  cbz      x9, L0018
L0006  ldr      x10, [x9, #0x48]
L0007  ldur     q0, [x9, #0x38]
L0008  mov      x8, x2
L0009  and      x2, x3, #0xffffffff
L0010  mov      x3, sp
L0011  mov      x1, x8
L0012  str      x10, [sp, #0x10]
L0013  str      q0, [sp]
L0014  bl       LightChainBullet::FindNextNearEnemyActor
L0015  ldr      x30, [sp, #0x20]
L0016  add      sp, sp, #0x30
L0017  ret
L0018  bl       ext_00011

; 99660  LightChainBullet::FindNextNearEnemyActor(side, centerPos, maxDist, ignorActor)
L0000  sub      sp, sp, #0x100
L0001  stp      x28, x27, [sp, #0xa0]
L0002  stp      x26, x25, [sp, #0xb0]
L0003  stp      x24, x23, [sp, #0xc0]
L0004  stp      x22, x21, [sp, #0xd0]
L0005  stp      x20, x19, [sp, #0xe0]
L0006  stp      x29, x30, [sp, #0xf0]
L0007  adrp     x23, ext_00000
L0008  adrp     x22, ext_00001
L0009  ldrb     w8, [x23, #0xf2c]
L0010  ldr      x22, [x22, #0x698]
L0011  mov      x19, x5
L0012  mov      x20, x4
L0013  mov      x21, x3
L0014  mov      x26, x2
L0015  mov      x25, x1
L0016  mov      x24, x0
L0017  tbnz     w8, #0, L0038
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf60]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xf68]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xf80]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x698]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xf30]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0x688]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x23, #0xf2c]
L0038  ldr      x0, [x22]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      x0, x20
L0043  mov      x1, x20
L0044  mov      x2, xzr
L0045  bl       FP::op_Multiply
L0046  ldr      x8, [x24, #0x10]
L0047  str      x0, [sp, #0x18]
L0048  cbz      x8, L0227
L0049  ldr      x0, [x8, #0x40]
L0050  cbz      x0, L0227
L0051  ldr      x23, [x24, #0x180]
L0052  and      x2, x26, #0xffffffff
L0053  mov      x1, x25
L0054  mov      x4, xzr
L0055  mov      x3, x23
L0056  bl       ActorEntityMgr::GetAllActorsBySide
L0057  cbz      x23, L0227
L0058  adrp     x8, ext_00001
L0059  ldr      x8, [x8, #0xf80]
L0060  mov      x0, x23
L0061  ldr      x1, [x8]
L0062  bl       ext_00125
L0063  tbz      w0, #0, L0066
L0064  mov      x0, xzr
L0065  b        L0219
L0066  ldr      x0, [x22]
L0067  adrp     x29, ext_00001
L0068  ldr      x24, [x24, #0x178]
L0069  ldr      w8, [x0, #0xe0]
L0070  ldr      x29, [x29, #0xf60]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  mov      w0, #-1
L0074  mov      x1, xzr
L0075  bl       FP::op_Implicit
L0076  str      x0, [sp, #0x10]
L0077  mov      w0, #-1
L0078  mov      x1, xzr
L0079  bl       FP::op_Implicit
L0080  ldr      x1, [x29]
L0081  mov      x25, x0
L0082  mov      x0, x23
L0083  bl       ext_00122
L0084  mov      x27, xzr
L0085  mov      x26, xzr
L0086  tbz      w0, #0, L0213
L0087  mov      x26, xzr
L0088  mov      x28, xzr
L0089  str      x25, [sp, #8]
L0090  ldr      x25, [sp, #0x10]
L0091  mov      x27, x28
L0092  mov      x28, x26
L0093  mov      x26, x28
L0094  str      x25, [sp, #0x10]
L0095  ldr      x28, [x23, #0x20]
L0096  mov      x1, x19
L0097  mov      x2, xzr
L0098  mov      x0, x28
L0099  bl       ActorEntity::op_Equality
L0100  tbnz     w0, #0, L0196
L0101  cbz      x28, L0227
L0102  mov      x0, x28
L0103  mov      x1, xzr
L0104  bl       ActorEntity::get_IsDied
L0105  tbnz     w0, #0, L0196
L0106  add      x8, sp, #0x60
L0107  mov      x0, x28
L0108  mov      x1, xzr
L0109  bl       ActorEntity::get_Position
L0110  ldr      q0, [sp, #0x60]
L0111  ldr      x8, [sp, #0x70]
L0112  adrp     x9, ext_00001
L0113  str      q0, [sp, #0x80]
L0114  str      x8, [sp, #0x90]
L0115  ldr      x8, [x21, #0x10]
L0116  ldr      q0, [x21]
L0117  ldr      x9, [x9, #0x688]
L0118  str      x8, [sp, #0x70]
L0119  str      q0, [sp, #0x60]
L0120  ldr      x0, [x9]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0124
L0123  bl       ext_00016
L0124  ldr      q0, [sp, #0x80]
L0125  ldr      x8, [sp, #0x90]
L0126  ldr      q1, [sp, #0x60]
L0127  ldr      x9, [sp, #0x70]
L0128  add      x0, sp, #0x40
L0129  add      x1, sp, #0x20
L0130  mov      x2, xzr
L0131  str      q0, [sp, #0x40]
L0132  str      x8, [sp, #0x50]
L0133  str      q1, [sp, #0x20]
L0134  str      x9, [sp, #0x30]
L0135  bl       TSVector::DistanceSquare
L0136  ldr      x8, [x22]
L0137  mov      x25, x0
L0138  ldr      w9, [x8, #0xe0]
L0139  cbnz     w9, L0142
L0140  mov      x0, x8
L0141  bl       ext_00016
L0142  mov      w0, wzr
L0143  mov      x1, xzr
L0144  bl       FP::op_Implicit
L0145  mov      x1, x0
L0146  mov      x0, x20
L0147  mov      x2, xzr
L0148  bl       FP::op_GreaterThan
L0149  tbz      w0, #0, L0159
L0150  ldr      x0, [x22]
L0151  ldr      w8, [x0, #0xe0]
L0152  cbnz     w8, L0154
L0153  bl       ext_00016
L0154  ldr      x1, [sp, #0x18]
L0155  mov      x0, x25
L0156  mov      x2, xzr
L0157  bl       FP::op_GreaterThan
L0158  tbnz     w0, #0, L0196
L0159  cbz      x24, L0227
L0160  adrp     x8, ext_00001
L0161  ldr      x8, [x8, #0xf30]
L0162  mov      x0, x24
L0163  mov      x1, x28
L0164  ldr      x2, [x8]
L0165  bl       ext_00072
L0166  tbz      w0, #0, L0182
L0167  mov      x0, x27
L0168  mov      x1, xzr
L0169  mov      x2, xzr
L0170  bl       ActorEntity::op_Equality
L0171  tbnz     w0, #0, L0206
L0172  ldr      x0, [x22]
L0173  ldr      w8, [x0, #0xe0]
L0174  cbnz     w8, L0176
L0175  bl       ext_00016
L0176  ldr      x1, [sp, #8]
L0177  mov      x0, x25
L0178  mov      x2, xzr
L0179  bl       FP::op_LessThan
L0180  tbz      w0, #0, L0196
L0181  b        L0206
L0182  mov      x0, x26
L0183  mov      x1, xzr
L0184  mov      x2, xzr
L0185  bl       ActorEntity::op_Equality
L0186  tbnz     w0, #0, L0201
L0187  ldr      x0, [x22]
L0188  ldr      w8, [x0, #0xe0]
L0189  cbnz     w8, L0191
L0190  bl       ext_00016
L0191  ldr      x1, [sp, #0x10]
L0192  mov      x0, x25
L0193  mov      x2, xzr
L0194  bl       FP::op_LessThan
L0195  tbnz     w0, #0, L0201
L0196  ldr      x1, [x29]
L0197  mov      x0, x23
L0198  bl       ext_00122
L0199  tbnz     w0, #0, L0095
L0200  b        L0213
L0201  ldr      x1, [x29]
L0202  mov      x0, x23
L0203  bl       ext_00122
L0204  tbnz     w0, #0, L0093
L0205  b        L0212
L0206  ldr      x1, [x29]
L0207  mov      x0, x23
L0208  bl       ext_00122
L0209  mov      x27, x28
L0210  tbnz     w0, #0, L0089
L0211  b        L0213
L0212  mov      x26, x28
L0213  mov      x0, x26
L0214  mov      x1, xzr
L0215  mov      x2, xzr
L0216  bl       ActorEntity::op_Inequality
L0217  tst      w0, #1
L0218  csel     x0, x26, x27, ne
L0219  ldp      x29, x30, [sp, #0xf0]
L0220  ldp      x20, x19, [sp, #0xe0]
L0221  ldp      x22, x21, [sp, #0xd0]
L0222  ldp      x24, x23, [sp, #0xc0]
L0223  ldp      x26, x25, [sp, #0xb0]
L0224  ldp      x28, x27, [sp, #0xa0]
L0225  add      sp, sp, #0x100
L0226  ret
L0227  bl       ext_00011

; 99661  LightChainBullet::ProcessHitActor(nowTime, actor, flyDir)
L0000  sub      sp, sp, #0x60
L0001  str      x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0xf2d]
L0007  mov      x21, x3
L0008  mov      x20, x2
L0009  mov      x22, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x23, #0xf2d]
L0017  ldr      x0, [x19, #0xf8]
L0018  mov      x1, x20
L0019  mov      x2, xzr
L0020  bl       ActorEntity::op_Equality
L0021  tbz      w0, #0, L0037
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0x698]
L0024  ldp      x23, x24, [x19, #0x100]
L0025  ldr      x0, [x8]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      x0, x24
L0030  mov      x1, x23
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  mov      x1, x22
L0034  mov      x2, xzr
L0035  bl       FP::op_GreaterThan
L0036  tbnz     w0, #0, L0049
L0037  stp      x20, x22, [x19, #0xf8]
L0038  ldr      x8, [x21, #0x10]
L0039  ldr      q0, [x21]
L0040  mov      x2, sp
L0041  mov      x0, x19
L0042  mov      x1, x20
L0043  str      x8, [sp, #0x10]
L0044  str      q0, [sp]
L0045  bl       LightChainBullet::OnHitTarget
L0046  ldr      w8, [x19, #0xf0]
L0047  add      w8, w8, #1
L0048  str      w8, [x19, #0xf0]
L0049  ldp      x19, x30, [sp, #0x50]
L0050  ldp      x21, x20, [sp, #0x40]
L0051  ldp      x23, x22, [sp, #0x30]
L0052  ldr      x24, [sp, #0x20]
L0053  mov      w0, #1
L0054  add      sp, sp, #0x60
L0055  ret

; 99662  LightChainBullet::OnHitTarget(actor, dir)
L0000  sub      sp, sp, #0xa0
L0001  str      x28, [sp, #0x40]
L0002  stp      x27, x26, [sp, #0x50]
L0003  stp      x25, x24, [sp, #0x60]
L0004  stp      x23, x22, [sp, #0x70]
L0005  stp      x21, x20, [sp, #0x80]
L0006  stp      x19, x30, [sp, #0x90]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xf2e]
L0009  mov      x20, x2
L0010  mov      x19, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x9f8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x40]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x48]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x698]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x50]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0xf2e]
L0030  cbz      x19, L0176
L0031  mov      x0, x19
L0032  mov      x1, xzr
L0033  bl       ActorEntity::get_IsDied
L0034  tbnz     w0, #0, L0168
L0035  ldr      x8, [x21, #0xe0]
L0036  cbz      x8, L0176
L0037  ldr      x22, [x8, #0x60]
L0038  cbz      x22, L0176
L0039  ldr      w8, [x22, #0x14]
L0040  cmp      w8, #3
L0041  b.ne     L0044
L0042  mov      x23, xzr
L0043  b        L0117
L0044  ldr      x24, [x21, #0x188]
L0045  cbz      x24, L0176
L0046  ldr      x8, [x21, #0x68]
L0047  ldr      x23, [x21, #0x190]
L0048  stp      x8, x19, [x24, #0x18]
L0049  ldr      w9, [x22, #0x10]
L0050  str      w9, [x24, #0x28]
L0051  ldr      w9, [x21, #0x4c]
L0052  str      w9, [x24, #0x10]
L0053  ldr      x9, [x21, #0x88]
L0054  cbz      x9, L0176
L0055  ldrsw    x10, [x22, #0x74]
L0056  ldr      w11, [x9, #0x18]
L0057  cmp      w10, w11
L0058  b.hs     L0177
L0059  adrp     x26, ext_00001
L0060  ldr      x26, [x26, #0x698]
L0061  add      x9, x9, x10, lsl #3
L0062  ldr      x25, [x9, #0x20]
L0063  ldr      x0, [x26]
L0064  ldr      w10, [x0, #0xe0]
L0065  cbnz     w10, L0069
L0066  bl       ext_00016
L0067  ldr      x0, [x26]
L0068  ldr      x8, [x21, #0x68]
L0069  cbz      x8, L0176
L0070  ldr      x8, [x8, #0x188]
L0071  cbz      x8, L0176
L0072  ldr      x8, [x8, #0x40]
L0073  cbz      x8, L0176
L0074  ldr      x9, [x0, #0xb8]
L0075  ldr      w1, [x22, #0x74]
L0076  adrp     x27, ext_00241
L0077  mov      x0, x8
L0078  ldr      x26, [x9, #0x18]
L0079  ldr      x27, [x27, #0x9f8]
L0080  mov      x2, xzr
L0081  bl       BattleGlobalAttrData::GetAddSkillAttrRatioVal
L0082  mov      x1, x0
L0083  mov      x0, x26
L0084  mov      x2, xzr
L0085  bl       FP::op_Addition
L0086  ldr      x8, [x27]
L0087  mov      x27, x0
L0088  mov      x0, x8
L0089  bl       ext_00004
L0090  mov      x1, xzr
L0091  mov      x26, x0
L0092  bl       DamageParam::.ctor
L0093  ldr      x8, [x21, #0xe0]
L0094  cbz      x8, L0176
L0095  ldr      x8, [x8, #0x48]
L0096  cbz      x8, L0176
L0097  cbz      x26, L0176
L0098  ldrb     w8, [x8, #0x26]
L0099  strb     w8, [x26, #0x10]
L0100  ldr      x8, [x21, #0x10]
L0101  cbz      x8, L0176
L0102  ldr      x0, [x21, #0x168]
L0103  ldr      x28, [x8, #0x60]
L0104  mov      x1, x27
L0105  mov      x2, xzr
L0106  bl       FP::op_Multiply
L0107  cbz      x28, L0176
L0108  ldrb     w5, [x21, #0xd8]
L0109  mov      x3, x0
L0110  mov      x0, x28
L0111  mov      x1, x24
L0112  mov      x2, x23
L0113  mov      x4, x25
L0114  mov      x6, x26
L0115  mov      x7, xzr
L0116  bl       SkillDamageHelper::CalWeaponDamage
L0117  adrp     x25, ext_00241
L0118  ldr      x25, [x25, #0x50]
L0119  ldr      x0, [x25]
L0120  bl       ext_00030
L0121  cbz      x0, L0176
L0122  adrp     x8, ext_00241
L0123  ldr      x8, [x8, #0x40]
L0124  ldr      x1, [x8]
L0125  bl       ext_00058
L0126  ldr      x8, [x20, #0x10]
L0127  ldr      q0, [x20]
L0128  ldr      w2, [x21, #0x54]
L0129  str      x8, [sp, #0x30]
L0130  str      q0, [sp, #0x20]
L0131  cbz      x0, L0176
L0132  ldr      q0, [sp, #0x20]
L0133  ldr      x8, [sp, #0x30]
L0134  mov      x3, sp
L0135  mov      x1, x19
L0136  mov      x4, x23
L0137  mov      x5, xzr
L0138  mov      x24, x0
L0139  str      q0, [sp]
L0140  str      x8, [sp, #0x10]
L0141  bl       SkillTriggleShootData::Set
L0142  ldr      x0, [x21, #0x80]
L0143  cbz      x0, L0176
L0144  ldp      w1, w3, [x21, #0x4c]
L0145  mov      x2, x24
L0146  mov      x4, xzr
L0147  bl       SkillRepeatMgr::TriggerShootEvent
L0148  ldr      x0, [x25]
L0149  bl       ext_00030
L0150  cbz      x0, L0176
L0151  adrp     x8, ext_00241
L0152  ldr      x8, [x8, #0x48]
L0153  mov      x1, x24
L0154  ldr      x2, [x8]
L0155  bl       ext_00065
L0156  cbz      x23, L0168
L0157  ldr      x8, [x20, #0x10]
L0158  ldr      q0, [x20]
L0159  mov      x0, x19
L0160  mov      x2, x23
L0161  str      x8, [x23, #0x40]
L0162  str      q0, [x23, #0x30]
L0163  ldr      x1, [x21, #0x68]
L0164  ldr      x4, [x21, #0x90]
L0165  mov      x3, x22
L0166  mov      x5, xzr
L0167  bl       ActorEntityEventHelper::SendSkillImpacted
L0168  ldp      x19, x30, [sp, #0x90]
L0169  ldp      x21, x20, [sp, #0x80]
L0170  ldp      x23, x22, [sp, #0x70]
L0171  ldp      x25, x24, [sp, #0x60]
L0172  ldp      x27, x26, [sp, #0x50]
L0173  ldr      x28, [sp, #0x40]
L0174  add      sp, sp, #0xa0
L0175  ret
L0176  bl       ext_00011
L0177  bl       ext_00012

; 99663  LightChainBullet::OnDestroy()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00241
L0006  ldrb     w8, [x20, #0xf2f]
L0007  ldr      x21, [x21, #0xa58]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xa70]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xa58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0xa78]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xec8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xa38]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0xa40]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xf2f]
L0030  ldr      x0, [x21]
L0031  ldr      x20, [x19, #0x138]
L0032  bl       ext_00030
L0033  cbz      x20, L0088
L0034  ldr      w2, [x20, #0x18]
L0035  cmp      w2, #1
L0036  b.lt     L0056
L0037  adrp     x23, ext_00241
L0038  adrp     x24, ext_00241
L0039  ldr      x23, [x23, #0xa40]
L0040  ldr      x24, [x24, #0xa70]
L0041  mov      x21, x0
L0042  mov      w22, wzr
L0043  ldr      x2, [x23]
L0044  mov      x0, x20
L0045  mov      w1, w22
L0046  bl       ext_00039
L0047  cbz      x21, L0088
L0048  ldr      x2, [x24]
L0049  mov      x1, x0
L0050  mov      x0, x21
L0051  bl       ext_00065
L0052  ldr      w2, [x20, #0x18]
L0053  add      w22, w22, #1
L0054  cmp      w22, w2
L0055  b.lt     L0043
L0056  ldr      w8, [x20, #0x1c]
L0057  cmp      w2, #1
L0058  add      w8, w8, #1
L0059  stp      wzr, w8, [x20, #0x18]
L0060  b.lt     L0065
L0061  ldr      x0, [x20, #0x10]
L0062  mov      w1, wzr
L0063  mov      x3, xzr
L0064  bl       ext_00059
L0065  ldr      x8, [x19, #0x178]
L0066  cbz      x8, L0088
L0067  ldp      w2, w9, [x8, #0x18]
L0068  add      w9, w9, #1
L0069  cmp      w2, #1
L0070  stp      wzr, w9, [x8, #0x18]
L0071  b.lt     L0076
L0072  ldr      x0, [x8, #0x10]
L0073  mov      w1, wzr
L0074  mov      x3, xzr
L0075  bl       ext_00059
L0076  ldr      x8, [x19, #0xd0]
L0077  cbz      x8, L0088
L0078  stp      xzr, xzr, [x8, #0x10]
L0079  str      xzr, [x8, #0x20]
L0080  ldr      x0, [x19, #0x188]
L0081  cbz      x0, L0088
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  mov      x1, xzr
L0086  ldr      x24, [sp], #0x40
L0087  b        HitInfo::Reset
L0088  bl       ext_00011

; 99664  LightChainBullet::.ctor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  adrp     x29, ext_00241
L0008  adrp     x28, ext_00241
L0009  adrp     x27, ext_00241
L0010  adrp     x26, ext_00001
L0011  adrp     x25, ext_00001
L0012  adrp     x24, ext_00001
L0013  adrp     x23, ext_00001
L0014  adrp     x22, ext_00241
L0015  adrp     x21, ext_00184
L0016  ldr      x29, [x29, #0xa80]
L0017  ldr      x28, [x28, #0xa88]
L0018  ldr      x27, [x27, #0xa90]
L0019  ldr      x26, [x26, #0xea8]
L0020  ldrb     w8, [x20, #0xf30]
L0021  ldr      x25, [x25, #0xea0]
L0022  ldr      x24, [x24, #0xfb0]
L0023  ldr      x23, [x23, #0xfb8]
L0024  ldr      x22, [x22, #0xa00]
L0025  ldr      x21, [x21, #0x950]
L0026  mov      x19, x0
L0027  tbnz     w8, #0, L0057
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x950]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xfb8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xfb0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0xa00]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00241
L0041  ldr      x0, [x0, #0xa80]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00001
L0044  ldr      x0, [x0, #0xea0]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00241
L0047  ldr      x0, [x0, #0xa90]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00001
L0050  ldr      x0, [x0, #0xea8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00241
L0053  ldr      x0, [x0, #0xa88]
L0054  bl       ext_00002
L0055  mov      w8, #1
L0056  strb     w8, [x20, #0xf30]
L0057  ldr      x0, [x29]
L0058  bl       ext_00004
L0059  mov      x1, xzr
L0060  mov      x20, x0
L0061  bl       ext_00015
L0062  str      x20, [x19, #0xd0]
L0063  ldr      x0, [x28]
L0064  bl       ext_00004
L0065  ldr      x1, [x27]
L0066  mov      x20, x0
L0067  bl       ext_00055
L0068  str      x20, [x19, #0x138]
L0069  ldr      x0, [x26]
L0070  bl       ext_00004
L0071  ldr      x1, [x25]
L0072  mov      x20, x0
L0073  bl       ext_00055
L0074  str      x20, [x19, #0x178]
L0075  ldr      x0, [x24]
L0076  bl       ext_00004
L0077  ldr      x1, [x23]
L0078  mov      x20, x0
L0079  bl       ext_00134
L0080  str      x20, [x19, #0x180]
L0081  ldr      x0, [x22]
L0082  bl       ext_00004
L0083  mov      x1, xzr
L0084  mov      x20, x0
L0085  bl       HitInfo::.ctor
L0086  str      x20, [x19, #0x188]
L0087  ldr      x0, [x21]
L0088  bl       ext_00004
L0089  mov      x1, xzr
L0090  mov      x20, x0
L0091  bl       DamageInfo::.ctor
L0092  str      x20, [x19, #0x190]
L0093  mov      x0, x19
L0094  ldp      x29, x30, [sp, #0x50]
L0095  ldp      x20, x19, [sp, #0x40]
L0096  ldp      x22, x21, [sp, #0x30]
L0097  ldp      x24, x23, [sp, #0x20]
L0098  ldp      x26, x25, [sp, #0x10]
L0099  ldp      x28, x27, [sp], #0x60
L0100  b        Bullet::.ctor
