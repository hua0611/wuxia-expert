; 99400  HeroSoulFormationCmpt::get_SoulFormationItemList()
L0000  ldr      x0, [x0, #0x30]
L0001  ret

; 99401  HeroSoulFormationCmpt::Awake()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ActorEntityCmpt::Awake
L0004  mov      x0, x19
L0005  ldp      x19, x30, [sp], #0x10
L0006  b        HeroSoulFormationCmpt::InitData

; 99402  HeroSoulFormationCmpt::InitData()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xe77]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x6b8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x6c0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x9c8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa58]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x6c8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x630]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xdb8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xdd8]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xe77]
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0046
L0038  adrp     x9, ext_00001
L0039  ldr      x9, [x9, #0x9c8]
L0040  ldr      x10, [x8]
L0041  ldr      x9, [x9]
L0042  ldrb     w12, [x10, #0x130]
L0043  ldrb     w11, [x9, #0x130]
L0044  cmp      w12, w11
L0045  b.hs     L0048
L0046  mov      x0, xzr
L0047  b        L0053
L0048  ldr      x10, [x10, #0xc8]
L0049  add      x10, x10, x11, lsl #3
L0050  ldur     x10, [x10, #-8]
L0051  cmp      x10, x9
L0052  csel     x0, x8, xzr, eq
L0053  mov      x1, xzr
L0054  mov      x2, xzr
L0055  str      x0, [x19, #0x20]
L0056  bl       ActorEntity::op_Equality
L0057  tbnz     w0, #0, L0337
L0058  ldr      x8, [x19, #0x20]
L0059  cbz      x8, L0336
L0060  ldr      x8, [x8, #0x50]
L0061  cbz      x8, L0336
L0062  ldr      x8, [x8, #0x70]
L0063  cbz      x8, L0336
L0064  ldr      x0, [x8, #0x68]
L0065  str      x0, [x19, #0x28]
L0066  cbz      x0, L0336
L0067  adrp     x24, ext_00191
L0068  adrp     x25, ext_00241
L0069  adrp     x26, ext_00241
L0070  adrp     x27, ext_00001
L0071  adrp     x28, ext_00241
L0072  ldr      x24, [x24, #0xdd8]
L0073  ldr      x25, [x25, #0x6c0]
L0074  ldr      x26, [x26, #0x6b8]
L0075  ldr      x27, [x27, #0xa58]
L0076  ldr      x28, [x28, #0x6c8]
L0077  mov      w20, wzr
L0078  ldr      w8, [x0, #0x18]
L0079  cmp      w20, w8
L0080  b.ge     L0337
L0081  ldr      x2, [x24]
L0082  mov      w1, w20
L0083  bl       ext_00039
L0084  cbz      x0, L0333
L0085  mov      x23, x0
L0086  ldr      x0, [x25]
L0087  bl       ext_00030
L0088  cbz      x0, L0336
L0089  ldrb     w2, [x23, #0x14]
L0090  ldr      w1, [x23, #0x10]
L0091  mov      x3, xzr
L0092  bl       SoulFormationConfigMgr::GetSoulFormationStarConfig
L0093  cbz      x0, L0333
L0094  mov      x22, x0
L0095  ldr      x0, [x26]
L0096  bl       ext_00004
L0097  mov      x21, x0
L0098  bl       BattleSoulFormationItem::.ctor
L0099  cbz      x21, L0336
L0100  ldr      w8, [x23, #0x10]
L0101  str      w8, [x21, #0x10]
L0102  ldrb     w8, [x23, #0x14]
L0103  str      w8, [x21, #0x14]
L0104  ldr      w9, [x23, #0x18]
L0105  ldr      x8, [x21, #0x40]
L0106  str      w9, [x21, #0x18]
L0107  cbz      x8, L0336
L0108  ldr      w9, [x8, #0x1c]
L0109  mov      x0, x19
L0110  mov      x1, xzr
L0111  add      w9, w9, #1
L0112  stp      wzr, w9, [x8, #0x18]
L0113  ldr      x8, [x19, #0x20]
L0114  str      x8, [x21, #0x48]
L0115  bl       ActorEntityCmpt::get_Context
L0116  cbz      x0, L0336
L0117  mov      x1, xzr
L0118  bl       BattleContext::GetLogicType
L0119  cmp      w0, #4
L0120  b.ne     L0161
L0121  ldrb     w8, [x22, #0x30]
L0122  strb     w8, [x21, #0x1c]
L0123  ldrb     w9, [x22, #0x50]
L0124  cmp      w9, w8
L0125  csel     w8, wzr, w9, eq
L0126  strb     w8, [x21, #0x1d]
L0127  ldr      x8, [x22, #0x38]
L0128  ldr      x9, [x21, #0x20]
L0129  str      x8, [x21, #0x30]
L0130  cbz      x9, L0336
L0131  mov      w8, #4
L0132  ldr      w11, [x9, #0x18]
L0133  sub      x10, x8, #4
L0134  cmp      x10, w11, sxtw
L0135  b.ge     L0247
L0136  ldr      x12, [x22, #0x40]
L0137  cbz      x12, L0336
L0138  ldr      w13, [x12, #0x18]
L0139  cmp      x10, x13
L0140  b.hs     L0344
L0141  cmp      x10, x11
L0142  b.hs     L0344
L0143  ldr      x11, [x12, x8, lsl #3]
L0144  str      x11, [x9, x8, lsl #3]
L0145  ldr      x9, [x22, #0x58]
L0146  cbz      x9, L0336
L0147  ldr      w11, [x9, #0x18]
L0148  cmp      x10, x11
L0149  b.hs     L0344
L0150  ldr      x11, [x21, #0x28]
L0151  cbz      x11, L0336
L0152  ldr      w12, [x11, #0x18]
L0153  cmp      x10, x12
L0154  b.hs     L0344
L0155  ldr      x9, [x9, x8, lsl #3]
L0156  str      x9, [x11, x8, lsl #3]
L0157  ldr      x9, [x21, #0x20]
L0158  add      x8, x8, #1
L0159  cbnz     x9, L0132
L0160  b        L0336
L0161  ldrb     w8, [x22, #0x15]
L0162  strb     w8, [x21, #0x1c]
L0163  ldr      x9, [x22, #0x18]
L0164  ldr      x8, [x21, #0x20]
L0165  str      x9, [x21, #0x30]
L0166  cbz      x8, L0336
L0167  mov      w9, #4
L0168  ldr      w10, [x8, #0x18]
L0169  sub      x11, x9, #4
L0170  cmp      x11, w10, sxtw
L0171  b.ge     L0185
L0172  ldr      x12, [x22, #0x20]
L0173  cbz      x12, L0336
L0174  ldr      w13, [x12, #0x18]
L0175  cmp      x11, x13
L0176  b.hs     L0344
L0177  cmp      x11, x10
L0178  b.hs     L0344
L0179  ldr      x10, [x12, x9, lsl #3]
L0180  str      x10, [x8, x9, lsl #3]
L0181  ldr      x8, [x21, #0x20]
L0182  add      x9, x9, #1
L0183  cbnz     x8, L0168
L0184  b        L0336
L0185  ldr      x8, [x22, #0x28]
L0186  cbz      x8, L0336
L0187  mov      x23, xzr
L0188  ldr      w9, [x8, #0x18]
L0189  cmp      x23, w9, sxtw
L0190  b.ge     L0221
L0191  cmp      x23, x9
L0192  b.hs     L0344
L0193  add      x9, x8, x23, lsl #2
L0194  ldr      w1, [x9, #0x20]
L0195  cbz      w1, L0218
L0196  ldr      x0, [x21, #0x40]
L0197  cbz      x0, L0336
L0198  ldr      w11, [x0, #0x1c]
L0199  ldr      x9, [x0, #0x10]
L0200  ldr      x10, [x27]
L0201  add      w11, w11, #1
L0202  str      w11, [x0, #0x1c]
L0203  cbz      x9, L0336
L0204  ldrsw    x11, [x0, #0x18]
L0205  ldr      w12, [x9, #0x18]
L0206  cmp      w11, w12
L0207  b.hs     L0213
L0208  add      w10, w11, #1
L0209  add      x9, x9, x11, lsl #2
L0210  str      w10, [x0, #0x18]
L0211  str      w1, [x9, #0x20]
L0212  b        L0218
L0213  ldr      x8, [x10, #0x20]
L0214  ldr      x8, [x8, #0xc0]
L0215  ldr      x2, [x8, #0x70]
L0216  bl       ext_00037
L0217  ldr      x8, [x22, #0x28]
L0218  add      x23, x23, #1
L0219  cbnz     x8, L0188
L0220  b        L0336
L0221  ldr      x8, [x22, #0x48]
L0222  cbz      x8, L0336
L0223  mov      x23, xzr
L0224  ldr      w9, [x8, #0x18]
L0225  cmp      x23, w9, sxtw
L0226  b.ge     L0309
L0227  cmp      x23, x9
L0228  b.hs     L0344
L0229  add      x9, x8, x23, lsl #2
L0230  ldr      w1, [x9, #0x20]
L0231  cbz      w1, L0244
L0232  ldr      x8, [x19, #0x20]
L0233  cbz      x8, L0336
L0234  ldr      x0, [x8, #0xa0]
L0235  cbz      x0, L0336
L0236  ldr      x2, [x19, #0x10]
L0237  mov      w3, wzr
L0238  mov      w4, wzr
L0239  mov      w5, wzr
L0240  mov      w6, wzr
L0241  mov      x7, xzr
L0242  bl       BuffManger::AddBuff
L0243  ldr      x8, [x22, #0x48]
L0244  add      x23, x23, #1
L0245  cbnz     x8, L0224
L0246  b        L0336
L0247  ldr      x8, [x22, #0x68]
L0248  cbz      x8, L0336
L0249  mov      x23, xzr
L0250  ldr      w9, [x8, #0x18]
L0251  cmp      x23, w9, sxtw
L0252  b.ge     L0283
L0253  cmp      x23, x9
L0254  b.hs     L0344
L0255  add      x9, x8, x23, lsl #2
L0256  ldr      w1, [x9, #0x20]
L0257  cbz      w1, L0280
L0258  ldr      x0, [x21, #0x40]
L0259  cbz      x0, L0336
L0260  ldr      w11, [x0, #0x1c]
L0261  ldr      x9, [x0, #0x10]
L0262  ldr      x10, [x27]
L0263  add      w11, w11, #1
L0264  str      w11, [x0, #0x1c]
L0265  cbz      x9, L0336
L0266  ldrsw    x11, [x0, #0x18]
L0267  ldr      w12, [x9, #0x18]
L0268  cmp      w11, w12
L0269  b.hs     L0275
L0270  add      w10, w11, #1
L0271  add      x9, x9, x11, lsl #2
L0272  str      w10, [x0, #0x18]
L0273  str      w1, [x9, #0x20]
L0274  b        L0280
L0275  ldr      x8, [x10, #0x20]
L0276  ldr      x8, [x8, #0xc0]
L0277  ldr      x2, [x8, #0x70]
L0278  bl       ext_00037
L0279  ldr      x8, [x22, #0x68]
L0280  add      x23, x23, #1
L0281  cbnz     x8, L0250
L0282  b        L0336
L0283  ldr      x8, [x22, #0x60]
L0284  cbz      x8, L0336
L0285  mov      x23, xzr
L0286  ldr      w9, [x8, #0x18]
L0287  cmp      x23, w9, sxtw
L0288  b.ge     L0309
L0289  cmp      x23, x9
L0290  b.hs     L0344
L0291  add      x9, x8, x23, lsl #2
L0292  ldr      w1, [x9, #0x20]
L0293  cbz      w1, L0306
L0294  ldr      x8, [x19, #0x20]
L0295  cbz      x8, L0336
L0296  ldr      x0, [x8, #0xa0]
L0297  cbz      x0, L0336
L0298  ldr      x2, [x19, #0x10]
L0299  mov      w3, wzr
L0300  mov      w4, wzr
L0301  mov      w5, wzr
L0302  mov      w6, wzr
L0303  mov      x7, xzr
L0304  bl       BuffManger::AddBuff
L0305  ldr      x8, [x22, #0x60]
L0306  add      x23, x23, #1
L0307  cbnz     x8, L0286
L0308  b        L0336
L0309  mov      x0, x21
L0310  bl       BattleSoulFormationItem::Init
L0311  ldr      x0, [x19, #0x30]
L0312  cbz      x0, L0336
L0313  ldr      w10, [x0, #0x1c]
L0314  ldr      x8, [x0, #0x10]
L0315  ldr      x9, [x28]
L0316  add      w10, w10, #1
L0317  str      w10, [x0, #0x1c]
L0318  cbz      x8, L0336
L0319  ldrsw    x10, [x0, #0x18]
L0320  ldr      w11, [x8, #0x18]
L0321  cmp      w10, w11
L0322  b.hs     L0328
L0323  add      w9, w10, #1
L0324  add      x8, x8, x10, lsl #3
L0325  str      w9, [x0, #0x18]
L0326  str      x21, [x8, #0x20]
L0327  b        L0333
L0328  ldr      x8, [x9, #0x20]
L0329  mov      x1, x21
L0330  ldr      x8, [x8, #0xc0]
L0331  ldr      x2, [x8, #0x70]
L0332  bl       ext_00075
L0333  ldr      x0, [x19, #0x28]
L0334  add      w20, w20, #1
L0335  cbnz     x0, L0078
L0336  bl       ext_00011
L0337  ldp      x19, x30, [sp, #0x50]
L0338  ldp      x21, x20, [sp, #0x40]
L0339  ldp      x23, x22, [sp, #0x30]
L0340  ldp      x25, x24, [sp, #0x20]
L0341  ldp      x27, x26, [sp, #0x10]
L0342  ldr      x28, [sp], #0x60
L0343  ret
L0344  bl       ext_00012

; 99403  HeroSoulFormationCmpt::FixedUpdate(deltaTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe78]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x6d0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x6d8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe78]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  mov      x2, xzr
L0019  bl       ActorEntityCmpt::FixedUpdate
L0020  ldr      x0, [x20, #0x20]
L0021  mov      x1, xzr
L0022  mov      x2, xzr
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0047
L0025  ldr      x8, [x20, #0x20]
L0026  cbz      x8, L0046
L0027  ldrb     w8, [x8, #0x89]
L0028  cbz      w8, L0047
L0029  ldr      x0, [x20, #0x30]
L0030  cbz      x0, L0046
L0031  adrp     x22, ext_00241
L0032  ldr      x22, [x22, #0x6d8]
L0033  mov      w21, wzr
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w21, w8
L0036  b.ge     L0047
L0037  ldr      x2, [x22]
L0038  mov      w1, w21
L0039  bl       ext_00039
L0040  cbz      x0, L0043
L0041  mov      x1, x19
L0042  bl       BattleSoulFormationItem::CDCheck
L0043  ldr      x0, [x20, #0x30]
L0044  add      w21, w21, #1
L0045  cbnz     x0, L0034
L0046  bl       ext_00011
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret

; 99404  HeroSoulFormationCmpt::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe79]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x6d0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x6d8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe79]
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  bl       ActorEntityCmpt::OnDestroy
L0017  ldr      x0, [x19, #0x30]
L0018  cbz      x0, L0033
L0019  adrp     x21, ext_00241
L0020  ldr      x21, [x21, #0x6d8]
L0021  mov      w20, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w20, w8
L0024  b.ge     L0034
L0025  ldr      x2, [x21]
L0026  mov      w1, w20
L0027  bl       ext_00039
L0028  cbz      x0, L0033
L0029  bl       BattleSoulFormationItem::Destory
L0030  ldr      x0, [x19, #0x30]
L0031  add      w20, w20, #1
L0032  cbnz     x0, L0022
L0033  bl       ext_00011
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret

; 99405  HeroSoulFormationCmpt::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  adrp     x20, ext_00241
L0006  ldrb     w8, [x21, #0xe7a]
L0007  ldr      x22, [x22, #0x6e0]
L0008  ldr      x20, [x20, #0x6e8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x6e8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x6e0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xe7a]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #2
L0023  mov      x20, x0
L0024  bl       ext_00073
L0025  str      x20, [x19, #0x30]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        ActorEntityCmpt::.ctor
