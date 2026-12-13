; 100384  WarPartnerEntity::get_AttackCmtp()
L0000  ldr      x0, [x0, #0x250]
L0001  ret

; 100385  WarPartnerEntity::get_ActorConfigId()
L0000  ldr      w0, [x0, #0x258]
L0001  ret

; 100386  WarPartnerEntity::GetActorName()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x20, ext_00332
L0005  ldrb     w8, [x21, #0xc4]
L0006  ldr      x20, [x20, #0x6e0]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x6e0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xc4]
L0014  ldr      x8, [x19]
L0015  mov      x0, x19
L0016  ldp      x9, x1, [x8, #0x1a8]
L0017  blr      x9
L0018  str      w0, [sp, #0xc]
L0019  add      x0, sp, #0xc
L0020  mov      x1, xzr
L0021  bl       ext_00066
L0022  ldr      x8, [x20]
L0023  mov      x1, x0
L0024  mov      x2, xzr
L0025  mov      x0, x8
L0026  bl       ext_00067
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  add      sp, sp, #0x30
L0030  ret

; 100387  WarPartnerEntity::get_BaseConfig()
L0000  ldr      x0, [x0, #0x260]
L0001  ret

; 100388  WarPartnerEntity::set_BaseConfig(value)
L0000  str      x1, [x0, #0x260]
L0001  ret

; 100389  WarPartnerEntity::get_UpLevelConfig()
L0000  ldr      x0, [x0, #0x268]
L0001  ret

; 100390  WarPartnerEntity::set_UpLevelConfig(value)
L0000  str      x1, [x0, #0x268]
L0001  ret

; 100391  WarPartnerEntity::get_UpQualityConfig()
L0000  ldr      x0, [x0, #0x270]
L0001  ret

; 100392  WarPartnerEntity::set_UpQualityConfig(value)
L0000  str      x1, [x0, #0x270]
L0001  ret

; 100393  WarPartnerEntity::get_Quality()
L0000  ldr      w0, [x0, #0x278]
L0001  ret

; 100394  WarPartnerEntity::set_Quality(value)
L0000  str      w1, [x0, #0x278]
L0001  ret

; 100395  WarPartnerEntity::get_Star()
L0000  ldr      w0, [x0, #0x27c]
L0001  ret

; 100396  WarPartnerEntity::set_Star(value)
L0000  str      w1, [x0, #0x27c]
L0001  ret

; 100397  WarPartnerEntity::get_Level()
L0000  ldr      w0, [x0, #0x280]
L0001  ret

; 100398  WarPartnerEntity::set_Level(value)
L0000  str      w1, [x0, #0x280]
L0001  ret

; 100399  WarPartnerEntity::get_LastClickPos()
L0000  ldr      x9, [x0, #0x2a0]
L0001  ldr      q0, [x0, #0x290]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 100400  WarPartnerEntity::set_LastClickPos(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x2a0]
L0003  str      q0, [x0, #0x290]
L0004  ret

; 100401  WarPartnerEntity::get_AtkDir()
L0000  add      x9, x0, #0x2a8
L0001  ldr      x10, [x9, #0x10]
L0002  ldr      q0, [x9]
L0003  str      x10, [x8, #0x10]
L0004  str      q0, [x8]
L0005  ret

; 100402  WarPartnerEntity::set_AtkDir(value)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  add      x9, x0, #0x2a8
L0003  str      x8, [x9, #0x10]
L0004  str      q0, [x9]
L0005  ret

; 100403  WarPartnerEntity::get_IsDieDestroy()
L0000  mov      w0, wzr
L0001  ret

; 100404  WarPartnerEntity::get_RecordData()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x90]
L0002  cbz      x8, L0013
L0003  ldr      x9, [x0]
L0004  ldr      x19, [x8, #0x30]
L0005  ldp      x8, x1, [x9, #0x1a8]
L0006  blr      x8
L0007  cbz      x19, L0013
L0008  mov      w1, w0
L0009  mov      x0, x19
L0010  mov      x2, xzr
L0011  ldp      x19, x30, [sp], #0x10
L0012  b        BattleWarPartnerMgr::GetWarPartnerRunData
L0013  bl       ext_00011

; 100405  WarPartnerEntity::.ctor(context)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00336
L0005  adrp     x22, ext_00001
L0006  adrp     x21, ext_00332
L0007  adrp     x23, ext_00001
L0008  ldrb     w8, [x24, #0xc5]
L0009  ldr      x22, [x22, #0xcc8]
L0010  ldr      x21, [x21, #0x6e8]
L0011  ldr      x23, [x23, #0xa50]
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0029
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcc8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x6e8]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x24, #0xc5]
L0029  ldr      x0, [x22]
L0030  adrp     x22, ext_00001
L0031  ldr      x22, [x22, #0x698]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x2, xzr
L0035  mov      x21, x0
L0036  bl       ActorAttrImpactMgr::.ctor
L0037  str      x21, [x20, #0x2c0]
L0038  ldr      x0, [x23]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  add      x8, x20, #0x2c8
L0043  movi     v0.2d, #0000000000000000
L0044  stp      q0, q0, [x8, #0x10]
L0045  str      q0, [x8]
L0046  ldr      x0, [x22]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x22]
L0051  ldr      x8, [x0, #0xb8]
L0052  mov      x1, xzr
L0053  ldr      x8, [x8, #0x30]
L0054  str      x8, [x20, #0x2f8]
L0055  ldr      x8, [x0, #0xb8]
L0056  ldr      x8, [x8, #0x30]
L0057  str      x8, [x20, #0x300]
L0058  ldr      x8, [x0, #0xb8]
L0059  ldr      x8, [x8, #0x30]
L0060  str      x8, [x20, #0x308]
L0061  ldr      x8, [x0, #0xb8]
L0062  ldr      x8, [x8, #0x30]
L0063  str      x8, [x20, #0x310]
L0064  ldr      x8, [x0, #0xb8]
L0065  mov      w0, wzr
L0066  ldr      x8, [x8, #0x30]
L0067  str      x8, [x20, #0x318]
L0068  bl       FP::op_Implicit
L0069  str      x0, [x20, #0x320]
L0070  ldr      x8, [x22]
L0071  mov      x0, x20
L0072  mov      x1, x19
L0073  mov      x2, xzr
L0074  ldr      x9, [x8, #0xb8]
L0075  ldr      x9, [x9, #0x30]
L0076  str      x9, [x20, #0x328]
L0077  ldr      x9, [x8, #0xb8]
L0078  ldr      x9, [x9, #0x30]
L0079  str      x9, [x20, #0x330]
L0080  ldr      x9, [x8, #0xb8]
L0081  ldr      x9, [x9, #0x30]
L0082  str      x9, [x20, #0x338]
L0083  ldr      x9, [x8, #0xb8]
L0084  ldr      x9, [x9, #0x30]
L0085  str      x9, [x20, #0x340]
L0086  ldr      x8, [x8, #0xb8]
L0087  ldr      x8, [x8, #0x30]
L0088  str      x8, [x20, #0x348]
L0089  ldp      x19, x30, [sp, #0x30]
L0090  ldp      x21, x20, [sp, #0x20]
L0091  ldp      x23, x22, [sp, #0x10]
L0092  ldr      x24, [sp], #0x40
L0093  b        ActorEntity::.ctor

; 100406  WarPartnerEntity::OnCreate(createData)
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x21, ext_00336
L0006  ldrb     w8, [x21, #0xc6]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0054
L0010  adrp     x0, ext_00018
L0011  ldr      x0, [x0, #0xb50]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x6f0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xf40]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xf28]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00018
L0026  ldr      x0, [x0, #0xbf0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x9d8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00018
L0032  ldr      x0, [x0, #0xb58]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0x688]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00137
L0038  ldr      x0, [x0, #0x148]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00332
L0041  ldr      x0, [x0, #0x6f8]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00332
L0044  ldr      x0, [x0, #0x700]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00332
L0047  ldr      x0, [x0, #0x708]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00332
L0050  ldr      x0, [x0, #0x710]
L0051  bl       ext_00002
L0052  mov      w8, #1
L0053  strb     w8, [x21, #0xc6]
L0054  ldr      x8, [x19, #0x90]
L0055  cbz      x8, L0374
L0056  adrp     x21, ext_00001
L0057  ldr      x21, [x21, #0x688]
L0058  ldr      w22, [x8, #0x24]
L0059  ldr      x0, [x21]
L0060  ldr      w9, [x0, #0xe0]
L0061  cbnz     w9, L0063
L0062  bl       ext_00016
L0063  ldr      x8, [x21]
L0064  cmp      w22, #2
L0065  mov      w9, #0x68
L0066  mov      w10, #0x50
L0067  ldr      x8, [x8, #0xb8]
L0068  csel     x9, x10, x9, eq
L0069  add      x11, sp, #0x10
L0070  mov      x0, x19
L0071  add      x8, x8, x9
L0072  ldr      x9, [x8, #0x10]
L0073  ldr      q0, [x8]
L0074  add      x8, sp, #0x28
L0075  csel     x1, x8, x11, eq
L0076  mov      x2, xzr
L0077  str      x9, [x1, #0x10]
L0078  str      q0, [x1]
L0079  bl       ActorEntity::set_Forward
L0080  cbz      x20, L0374
L0081  ldr      x8, [x20, #0x98]
L0082  str      x8, [x19, #0x288]
L0083  cbz      x8, L0374
L0084  ldr      w9, [x8, #0x10]
L0085  ldr      x0, [x19, #0x10]
L0086  str      w9, [x19, #0x258]
L0087  ldur     x8, [x8, #0x14]
L0088  mov      w9, #1
L0089  str      w9, [x19, #0x280]
L0090  str      x8, [x19, #0x278]
L0091  cbz      x0, L0374
L0092  mov      x1, xzr
L0093  bl       BattleContext::GetChapterType
L0094  cmp      w0, #0x10
L0095  b.ne     L0105
L0096  adrp     x8, ext_00191
L0097  ldr      x8, [x8, #0xf28]
L0098  ldr      x0, [x8]
L0099  bl       ext_00030
L0100  cbz      x0, L0374
L0101  mov      w1, #3
L0102  mov      x2, xzr
L0103  bl       SeasonPveConfigMgr::GetIntParamValue
L0104  b        L0126
L0105  ldr      x0, [x19, #0x10]
L0106  cbz      x0, L0374
L0107  mov      x1, xzr
L0108  bl       BattleContext::GetChapterType
L0109  cmp      w0, #0x15
L0110  b.eq     L0117
L0111  ldr      x0, [x19, #0x10]
L0112  cbz      x0, L0374
L0113  mov      x1, xzr
L0114  bl       BattleContext::GetChapterType
L0115  cmp      w0, #0x16
L0116  b.ne     L0127
L0117  adrp     x8, ext_00332
L0118  ldr      x8, [x8, #0x6f0]
L0119  ldr      x0, [x8]
L0120  bl       ext_00030
L0121  cbz      x0, L0374
L0122  mov      w1, #0x2c
L0123  mov      w2, wzr
L0124  mov      x3, xzr
L0125  bl       AssociationDungeonConfigMgr::GetParamValue
L0126  str      w0, [x19, #0x280]
L0127  ldr      x8, [x19, #0x90]
L0128  cbz      x8, L0374
L0129  ldr      x9, [x19]
L0130  ldr      x20, [x8, #0x30]
L0131  mov      x0, x19
L0132  ldp      x8, x1, [x9, #0x1a8]
L0133  blr      x8
L0134  cbz      x20, L0374
L0135  ldr      w2, [x19, #0x280]
L0136  adrp     x24, ext_00191
L0137  ldr      x24, [x24, #0xf40]
L0138  mov      w1, w0
L0139  mov      x0, x20
L0140  mov      x3, xzr
L0141  bl       BattleWarPartnerMgr::RecordLevel
L0142  ldr      x0, [x24]
L0143  bl       ext_00030
L0144  cbz      x0, L0374
L0145  ldr      w1, [x19, #0x258]
L0146  adrp     x22, ext_00023
L0147  adrp     x20, ext_00018
L0148  adrp     x21, ext_00137
L0149  ldr      x22, [x22, #0x498]
L0150  ldr      x20, [x20, #0xb58]
L0151  ldr      x21, [x21, #0x148]
L0152  mov      x2, xzr
L0153  bl       WarPartnerConfigMgr::GetWarPartnerBaseConfig
L0154  str      x0, [x19, #0x260]
L0155  cbz      x0, L0189
L0156  ldr      x0, [x24]
L0157  bl       ext_00030
L0158  cbz      x0, L0374
L0159  ldr      w3, [x19, #0x280]
L0160  ldr      w2, [x19, #0x278]
L0161  ldr      w1, [x19, #0x258]
L0162  adrp     x23, ext_00018
L0163  ldr      x23, [x23, #0xbf0]
L0164  mov      x4, xzr
L0165  bl       WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig
L0166  str      x0, [x19, #0x268]
L0167  cbz      x0, L0226
L0168  ldr      x0, [x24]
L0169  bl       ext_00030
L0170  cbz      x0, L0374
L0171  ldr      w3, [x19, #0x27c]
L0172  ldr      w2, [x19, #0x278]
L0173  ldr      w1, [x19, #0x258]
L0174  mov      x4, xzr
L0175  bl       WarPartnerConfigMgr::GetWarPartnerUpQualityConfig
L0176  str      x0, [x19, #0x270]
L0177  cbz      x0, L0316
L0178  ldr      x8, [x19, #0x90]
L0179  cbz      x8, L0374
L0180  ldr      x8, [x8, #0x28]
L0181  cbz      x8, L0374
L0182  ldr      x8, [x8, #0x28]
L0183  cbz      x8, L0284
L0184  ldr      w8, [x8, #0x18]
L0185  cmp      w8, #0
L0186  b.le     L0284
L0187  mov      w0, #1
L0188  b        L0220
L0189  ldr      x0, [x20]
L0190  mov      w1, #1
L0191  bl       ext_00007
L0192  mov      x20, x0
L0193  ldr      w8, [x19, #0x258]
L0194  ldr      x0, [x21]
L0195  add      x1, sp, #0x4c
L0196  str      w8, [sp, #0x4c]
L0197  bl       ext_00040
L0198  cbz      x20, L0374
L0199  mov      x19, x0
L0200  cbz      x0, L0206
L0201  ldr      x8, [x20]
L0202  mov      x0, x19
L0203  ldr      x1, [x8, #0x40]
L0204  bl       ext_00019
L0205  cbz      x0, L0376
L0206  ldr      w8, [x20, #0x18]
L0207  cbz      w8, L0375
L0208  str      x19, [x20, #0x20]
L0209  ldr      x0, [x22]
L0210  adrp     x19, ext_00332
L0211  ldr      w8, [x0, #0xe0]
L0212  ldr      x19, [x19, #0x708]
L0213  cbnz     w8, L0215
L0214  bl       ext_00016
L0215  ldr      x0, [x19]
L0216  mov      x1, x20
L0217  mov      x2, xzr
L0218  bl       ext_00262
L0219  mov      w0, wzr
L0220  ldp      x19, x30, [sp, #0x70]
L0221  ldp      x21, x20, [sp, #0x60]
L0222  ldp      x23, x22, [sp, #0x50]
L0223  ldr      x24, [sp, #0x40]
L0224  add      sp, sp, #0x80
L0225  ret
L0226  ldr      x0, [x20]
L0227  mov      w1, #3
L0228  bl       ext_00007
L0229  mov      x20, x0
L0230  ldr      w8, [x19, #0x258]
L0231  ldr      x0, [x21]
L0232  add      x1, sp, #0x4c
L0233  str      w8, [sp, #0x4c]
L0234  bl       ext_00040
L0235  cbz      x20, L0374
L0236  mov      x21, x0
L0237  cbz      x0, L0243
L0238  ldr      x8, [x20]
L0239  mov      x0, x21
L0240  ldr      x1, [x8, #0x40]
L0241  bl       ext_00019
L0242  cbz      x0, L0376
L0243  ldr      w8, [x20, #0x18]
L0244  cbz      w8, L0375
L0245  str      x21, [x20, #0x20]
L0246  ldr      w8, [x19, #0x278]
L0247  ldr      x0, [x23]
L0248  add      x1, sp, #0x48
L0249  str      w8, [sp, #0x48]
L0250  bl       ext_00040
L0251  mov      x21, x0
L0252  cbz      x0, L0258
L0253  ldr      x8, [x20]
L0254  mov      x0, x21
L0255  ldr      x1, [x8, #0x40]
L0256  bl       ext_00019
L0257  cbz      x0, L0376
L0258  ldr      w8, [x20, #0x18]
L0259  cmp      w8, #1
L0260  b.ls     L0375
L0261  str      x21, [x20, #0x28]
L0262  ldr      w8, [x19, #0x280]
L0263  ldr      x0, [x23]
L0264  add      x1, sp, #0xc
L0265  str      w8, [sp, #0xc]
L0266  bl       ext_00040
L0267  mov      x19, x0
L0268  cbz      x0, L0274
L0269  ldr      x8, [x20]
L0270  mov      x0, x19
L0271  ldr      x1, [x8, #0x40]
L0272  bl       ext_00019
L0273  cbz      x0, L0376
L0274  ldr      w8, [x20, #0x18]
L0275  cmp      w8, #2
L0276  b.ls     L0375
L0277  str      x19, [x20, #0x30]
L0278  ldr      x0, [x22]
L0279  adrp     x19, ext_00332
L0280  ldr      w8, [x0, #0xe0]
L0281  ldr      x19, [x19, #0x700]
L0282  cbnz     w8, L0215
L0283  b        L0214
L0284  adrp     x8, ext_00018
L0285  ldr      x8, [x8, #0xb50]
L0286  ldr      x19, [x8]
L0287  ldr      x8, [x19, #0x38]
L0288  cbnz     x8, L0292
L0289  mov      x0, x19
L0290  bl       ext_00068
L0291  ldr      x8, [x19, #0x38]
L0292  ldr      x0, [x8, #0x10]
L0293  ldrb     w8, [x0, #0x135]
L0294  tbnz     w8, #0, L0296
L0295  bl       ext_00069
L0296  ldr      w8, [x0, #0xe0]
L0297  cbnz     w8, L0299
L0298  bl       ext_00016
L0299  ldr      x8, [x19, #0x38]
L0300  ldr      x0, [x8, #0x10]
L0301  ldrb     w8, [x0, #0x135]
L0302  tbnz     w8, #0, L0304
L0303  bl       ext_00069
L0304  ldr      x8, [x22]
L0305  ldr      x9, [x0, #0xb8]
L0306  adrp     x20, ext_00332
L0307  ldr      w10, [x8, #0xe0]
L0308  ldr      x19, [x9]
L0309  ldr      x20, [x20, #0x6f8]
L0310  cbnz     w10, L0313
L0311  mov      x0, x8
L0312  bl       ext_00016
L0313  ldr      x0, [x20]
L0314  mov      x1, x19
L0315  b        L0217
L0316  ldr      x0, [x20]
L0317  mov      w1, #3
L0318  bl       ext_00007
L0319  mov      x20, x0
L0320  ldr      w8, [x19, #0x258]
L0321  ldr      x0, [x21]
L0322  add      x1, sp, #0x4c
L0323  str      w8, [sp, #0x4c]
L0324  bl       ext_00040
L0325  cbz      x20, L0374
L0326  mov      x21, x0
L0327  cbz      x0, L0333
L0328  ldr      x8, [x20]
L0329  mov      x0, x21
L0330  ldr      x1, [x8, #0x40]
L0331  bl       ext_00019
L0332  cbz      x0, L0376
L0333  ldr      w8, [x20, #0x18]
L0334  cbz      w8, L0375
L0335  str      x21, [x20, #0x20]
L0336  ldr      w8, [x19, #0x278]
L0337  ldr      x0, [x23]
L0338  add      x1, sp, #0x48
L0339  str      w8, [sp, #0x48]
L0340  bl       ext_00040
L0341  mov      x21, x0
L0342  cbz      x0, L0348
L0343  ldr      x8, [x20]
L0344  mov      x0, x21
L0345  ldr      x1, [x8, #0x40]
L0346  bl       ext_00019
L0347  cbz      x0, L0376
L0348  ldr      w8, [x20, #0x18]
L0349  cmp      w8, #1
L0350  b.ls     L0375
L0351  str      x21, [x20, #0x28]
L0352  ldr      w8, [x19, #0x27c]
L0353  ldr      x0, [x23]
L0354  add      x1, sp, #0xc
L0355  str      w8, [sp, #0xc]
L0356  bl       ext_00040
L0357  mov      x19, x0
L0358  cbz      x0, L0364
L0359  ldr      x8, [x20]
L0360  mov      x0, x19
L0361  ldr      x1, [x8, #0x40]
L0362  bl       ext_00019
L0363  cbz      x0, L0376
L0364  ldr      w8, [x20, #0x18]
L0365  cmp      w8, #2
L0366  b.ls     L0375
L0367  str      x19, [x20, #0x30]
L0368  ldr      x0, [x22]
L0369  adrp     x19, ext_00332
L0370  ldr      w8, [x0, #0xe0]
L0371  ldr      x19, [x19, #0x710]
L0372  cbnz     w8, L0215
L0373  b        L0214
L0374  bl       ext_00011
L0375  bl       ext_00012
L0376  bl       ext_00020
L0377  mov      x1, xzr
L0378  bl       ext_00021

; 100407  WarPartnerEntity::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x1, x0
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::RemoveAllListenerByOwner
L0007  bl       ext_00011

; 100408  WarPartnerEntity::OnEnterMap()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  adrp     x21, ext_00241
L0006  adrp     x20, ext_00241
L0007  ldrb     w8, [x22, #0xc7]
L0008  ldr      x21, [x21, #0x520]
L0009  ldr      x20, [x20, #0x70]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x70]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x520]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xf40]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xf58]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xf70]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x22, #0xc7]
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  bl       ActorEntity::AddSkillCaster
L0032  ldr      x1, [x21]
L0033  mov      x0, x19
L0034  bl       ext_00064
L0035  str      x0, [x19, #0x250]
L0036  ldr      x1, [x20]
L0037  mov      x0, x19
L0038  bl       ext_00064
L0039  str      x0, [x19, #0x248]
L0040  mov      w1, #1
L0041  mov      x0, x19
L0042  bl       WarPartnerEntity::ProcessWarPartnerLevelBuff
L0043  ldr      x8, [x19, #0x268]
L0044  cbz      x8, L0141
L0045  ldr      w1, [x8, #0x1c]
L0046  mov      x0, x19
L0047  mov      x2, xzr
L0048  bl       ActorEntity::ProcessLibrarySkill
L0049  ldr      x8, [x19, #0x268]
L0050  cbz      x8, L0141
L0051  ldr      w1, [x8, #0x20]
L0052  cbz      w1, L0061
L0053  ldr      x0, [x19, #0x228]
L0054  cbz      x0, L0141
L0055  mov      w3, #1
L0056  mov      x2, xzr
L0057  mov      w4, wzr
L0058  mov      x5, xzr
L0059  mov      x6, xzr
L0060  bl       SkillCaster::PlaySkill
L0061  ldr      x8, [x19, #0x270]
L0062  cbz      x8, L0141
L0063  adrp     x22, ext_00191
L0064  adrp     x23, ext_00191
L0065  ldr      x22, [x22, #0xf70]
L0066  ldr      x23, [x23, #0xf40]
L0067  mov      x20, xzr
L0068  ldr      x8, [x8, #0x28]
L0069  cbz      x8, L0141
L0070  ldr      w9, [x8, #0x18]
L0071  cmp      x20, w9, sxtw
L0072  b.ge     L0090
L0073  cmp      x20, x9
L0074  b.hs     L0148
L0075  ldr      x0, [x19, #0xa0]
L0076  cbz      x0, L0141
L0077  add      x8, x8, x20, lsl #2
L0078  ldr      w1, [x8, #0x20]
L0079  mov      x2, x19
L0080  mov      w3, wzr
L0081  mov      w4, wzr
L0082  mov      w5, wzr
L0083  mov      w6, wzr
L0084  mov      x7, xzr
L0085  bl       BuffManger::AddBuff
L0086  ldr      x8, [x19, #0x270]
L0087  add      x20, x20, #1
L0088  cbnz     x8, L0068
L0089  b        L0141
L0090  ldr      x8, [x19, #0x288]
L0091  cbz      x8, L0141
L0092  mov      w20, wzr
L0093  ldr      x0, [x8, #0x20]
L0094  cbz      x0, L0141
L0095  ldr      w8, [x0, #0x18]
L0096  cmp      w20, w8
L0097  b.ge     L0142
L0098  ldr      x2, [x22]
L0099  mov      w1, w20
L0100  bl       ext_00039
L0101  ldr      x8, [x23]
L0102  mov      x21, x0
L0103  mov      x0, x8
L0104  bl       ext_00030
L0105  cbz      x21, L0141
L0106  cbz      x0, L0141
L0107  ldp      w2, w3, [x21, #0x18]
L0108  ldr      w1, [x21, #0x14]
L0109  mov      x4, xzr
L0110  bl       WarPartnerConfigMgr::GetLinkSkillConfig
L0111  cbz      x0, L0138
L0112  ldr      x8, [x0, #0x20]
L0113  mov      x21, x0
L0114  cbz      x8, L0141
L0115  mov      x24, xzr
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      x24, w9, sxtw
L0118  b.ge     L0138
L0119  cmp      x24, x9
L0120  b.hs     L0148
L0121  add      x9, x8, x24, lsl #2
L0122  ldr      w1, [x9, #0x20]
L0123  cmp      w1, #1
L0124  b.lt     L0135
L0125  ldr      x0, [x19, #0xa0]
L0126  cbz      x0, L0141
L0127  mov      x2, x19
L0128  mov      w3, wzr
L0129  mov      w4, wzr
L0130  mov      w5, wzr
L0131  mov      w6, wzr
L0132  mov      x7, xzr
L0133  bl       BuffManger::AddBuff
L0134  ldr      x8, [x21, #0x20]
L0135  add      x24, x24, #1
L0136  cbnz     x8, L0116
L0137  b        L0141
L0138  ldr      x8, [x19, #0x288]
L0139  add      w20, w20, #1
L0140  cbnz     x8, L0093
L0141  bl       ext_00011
L0142  ldp      x19, x30, [sp, #0x30]
L0143  ldp      x21, x20, [sp, #0x20]
L0144  ldp      x23, x22, [sp, #0x10]
L0145  mov      w0, #1
L0146  ldr      x24, [sp], #0x40
L0147  ret
L0148  bl       ext_00012

; 100409  WarPartnerEntity::OnSetInitHP()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00336
L0004  ldrb     w8, [x20, #0xc8]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xc8]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0080
L0014  ldr      x0, [x8, #0x78]
L0015  cbz      x0, L0080
L0016  mov      x1, xzr
L0017  bl       BattleLevelLogic::CurBattleType
L0018  cmp      w0, #0xc
L0019  b.eq     L0036
L0020  ldr      x8, [x19, #0x10]
L0021  cbz      x8, L0080
L0022  ldr      x0, [x8, #0x78]
L0023  cbz      x0, L0080
L0024  mov      x1, xzr
L0025  bl       BattleLevelLogic::CurBattleType
L0026  cmp      w0, #0xe
L0027  b.eq     L0036
L0028  ldr      x8, [x19, #0x10]
L0029  cbz      x8, L0080
L0030  ldr      x0, [x8, #0x78]
L0031  cbz      x0, L0080
L0032  mov      x1, xzr
L0033  bl       BattleLevelLogic::CurBattleType
L0034  cmp      w0, #0x13
L0035  b.ne     L0074
L0036  ldr      x8, [x19, #0x90]
L0037  cbz      x8, L0080
L0038  ldr      x9, [x19]
L0039  ldr      x20, [x8, #0x30]
L0040  mov      x0, x19
L0041  ldp      x8, x1, [x9, #0x1a8]
L0042  blr      x8
L0043  cbz      x20, L0080
L0044  mov      w1, w0
L0045  mov      x0, x20
L0046  mov      x2, xzr
L0047  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0048  cbz      x0, L0074
L0049  ldrb     w8, [x0, #0x10]
L0050  mov      x20, x0
L0051  cbz      w8, L0074
L0052  adrp     x8, ext_00001
L0053  ldr      x8, [x8, #0xa50]
L0054  ldp      x22, x21, [x20, #0x18]
L0055  ldr      x0, [x8]
L0056  ldr      w8, [x0, #0xe0]
L0057  cbnz     w8, L0059
L0058  bl       ext_00016
L0059  cmp      x22, #0
L0060  cset     w8, ne
L0061  cmp      x21, #0
L0062  cset     w9, gt
L0063  csel     w8, w8, w9, eq
L0064  cmp      w8, #1
L0065  b.ne     L0074
L0066  ldr      x0, [x19, #0x188]
L0067  cbz      x0, L0080
L0068  ldp      x1, x2, [x20, #0x18]
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  mov      x3, xzr
L0072  ldr      x22, [sp], #0x30
L0073  b        ActorData::set_HP
L0074  mov      x0, x19
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  mov      x1, xzr
L0078  ldr      x22, [sp], #0x30
L0079  b        ActorEntity::OnSetInitHP
L0080  bl       ext_00011

; 100410  WarPartnerEntity::InitModelAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xc9]
L0005  ldr      x21, [x21, #0x3a0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x3a0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xc9]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  ldr      x8, [x19, #0x260]
L0016  cbz      x8, L0046
L0017  cbz      x0, L0046
L0018  ldr      w1, [x8, #0x14]
L0019  mov      x2, xzr
L0020  bl       ModelConfigMgr::GetModelConfig
L0021  cbz      x0, L0043
L0022  ldr      x8, [x19, #0x190]
L0023  cbz      x8, L0046
L0024  ldr      x9, [x0, #0x28]
L0025  mov      x20, x0
L0026  str      x9, [x8, #0x58]
L0027  ldr      x8, [x19, #0x190]
L0028  cbz      x8, L0046
L0029  ldr      x9, [x20, #0x30]
L0030  str      x9, [x8, #0x60]
L0031  ldr      x0, [x19, #0x190]
L0032  cbz      x0, L0046
L0033  ldr      x1, [x20, #0x18]
L0034  mov      x2, xzr
L0035  bl       ActorConfigData::set_CapusRadius
L0036  ldr      x0, [x19, #0x190]
L0037  cbz      x0, L0046
L0038  ldr      x1, [x20, #0x20]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      x2, xzr
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        ActorConfigData::set_CapusHeight
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 100411  WarPartnerEntity::AfterCreated()
L0000  b        WarPartnerEntity::LearnBornSkillOrBuff

; 100412  WarPartnerEntity::LearnBornSkillOrBuff()
L0000  sub      sp, sp, #0xc0
L0001  str      x28, [sp, #0x60]
L0002  stp      x27, x26, [sp, #0x70]
L0003  stp      x25, x24, [sp, #0x80]
L0004  stp      x23, x22, [sp, #0x90]
L0005  stp      x21, x20, [sp, #0xa0]
L0006  stp      x19, x30, [sp, #0xb0]
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0xca]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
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
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x4a8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x368]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x370]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x4b0]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x20, #0xca]
L0037  stp      xzr, xzr, [sp, #0x48]
L0038  str      xzr, [sp, #0x40]
L0039  stp      xzr, xzr, [sp, #0x28]
L0040  str      xzr, [sp, #0x20]
L0041  ldr      x8, [x19, #0x90]
L0042  cbz      x8, L0072
L0043  adrp     x21, ext_00202
L0044  adrp     x26, ext_00202
L0045  adrp     x27, ext_00202
L0046  adrp     x28, ext_00202
L0047  adrp     x25, ext_00202
L0048  ldr      x21, [x21, #0x370]
L0049  ldr      x26, [x26, #0x4b0]
L0050  ldr      x27, [x27, #0x4e0]
L0051  ldr      x28, [x28, #0x4d0]
L0052  ldr      x25, [x25, #0x4c8]
L0053  mov      w20, wzr
L0054  ldr      x8, [x8, #0x58]
L0055  cbz      x8, L0072
L0056  ldr      x0, [x8, #0x40]
L0057  cbz      x0, L0072
L0058  ldr      w9, [x0, #0x18]
L0059  cmp      w20, w9
L0060  b.ge     L0073
L0061  ldr      x2, [x21]
L0062  mov      w1, w20
L0063  bl       ext_00039
L0064  cbz      x0, L0072
L0065  ldr      x8, [x0]
L0066  mov      x1, x19
L0067  ldp      x9, x2, [x8, #0x198]
L0068  blr      x9
L0069  ldr      x8, [x19, #0x90]
L0070  add      w20, w20, #1
L0071  cbnz     x8, L0054
L0072  bl       ext_00011
L0073  ldr      x20, [x8, #0x58]
L0074  cbz      x20, L0072
L0075  ldr      w8, [x20, #0x18]
L0076  cmp      w8, #1
L0077  b.lt     L0215
L0078  mov      w21, wzr
L0079  ldr      x2, [x26]
L0080  add      x8, sp, #8
L0081  mov      x0, x20
L0082  mov      w1, w21
L0083  bl       ext_00279
L0084  ldrb     w8, [sp, #0x1c]
L0085  cbnz     w8, L0193
L0086  ldr      x2, [x26]
L0087  add      x8, sp, #8
L0088  mov      x0, x20
L0089  mov      w1, w21
L0090  bl       ext_00279
L0091  ldrb     w8, [sp, #0x14]
L0092  cmp      w8, #1
L0093  b.ne     L0154
L0094  ldr      x2, [x26]
L0095  add      x8, sp, #8
L0096  mov      x0, x20
L0097  mov      w1, w21
L0098  bl       ext_00279
L0099  ldr      x0, [sp, #8]
L0100  cbz      x0, L0072
L0101  ldr      x1, [x27]
L0102  add      x8, sp, #8
L0103  bl       ext_00203
L0104  ldur     q0, [sp, #8]
L0105  ldr      x8, [sp, #0x18]
L0106  str      q0, [sp, #0x40]
L0107  str      x8, [sp, #0x50]
L0108  ldr      x1, [x28]
L0109  add      x0, sp, #0x40
L0110  bl       ext_00204
L0111  tbz      w0, #0, L0136
L0112  ldr      w22, [sp, #0x50]
L0113  ldr      x23, [x19, #0xa0]
L0114  ldr      x2, [x26]
L0115  add      x8, sp, #8
L0116  mov      x0, x20
L0117  mov      w1, w21
L0118  bl       ext_00279
L0119  ldr      w24, [sp, #0x10]
L0120  ldr      x2, [x26]
L0121  add      x8, sp, #8
L0122  mov      x0, x20
L0123  mov      w1, w21
L0124  bl       ext_00279
L0125  cbz      x23, L0139
L0126  ldr      w5, [sp, #0x10]
L0127  mov      x0, x23
L0128  mov      w1, w22
L0129  mov      x2, x19
L0130  mov      w3, wzr
L0131  mov      w4, w24
L0132  mov      w6, wzr
L0133  mov      x7, xzr
L0134  bl       BuffManger::AddBuff
L0135  b        L0108
L0136  ldr      x1, [x25]
L0137  add      x0, sp, #0x40
L0138  b        L0192
L0139  bl       ext_00011
L0140  b        L0223
L0141  b        L0145
L0142  b        L0145
L0143  b        L0145
L0144  b        L0145
L0145  cmp      w1, #1
L0146  b.ne     L0223
L0147  bl       ext_00129
L0148  ldr      x22, [x0]
L0149  bl       ext_00130
L0150  ldr      x1, [x25]
L0151  add      x0, sp, #0x40
L0152  bl       ext_00205
L0153  cbnz     x22, L0213
L0154  ldr      x2, [x26]
L0155  add      x8, sp, #8
L0156  mov      x0, x20
L0157  mov      w1, w21
L0158  bl       ext_00279
L0159  ldrb     w8, [sp, #0x14]
L0160  cmp      w8, #2
L0161  b.ne     L0193
L0162  ldr      x2, [x26]
L0163  add      x8, sp, #8
L0164  mov      x0, x20
L0165  mov      w1, w21
L0166  bl       ext_00279
L0167  ldr      x0, [sp, #8]
L0168  cbz      x0, L0072
L0169  ldr      x1, [x27]
L0170  add      x8, sp, #8
L0171  bl       ext_00203
L0172  ldur     q0, [sp, #8]
L0173  ldr      x8, [sp, #0x18]
L0174  str      q0, [sp, #0x20]
L0175  str      x8, [sp, #0x30]
L0176  ldr      x1, [x28]
L0177  add      x0, sp, #0x20
L0178  bl       ext_00204
L0179  tbz      w0, #0, L0190
L0180  ldr      x0, [x19, #0x228]
L0181  cbz      x0, L0198
L0182  ldr      w1, [sp, #0x30]
L0183  mov      w3, #1
L0184  mov      x2, xzr
L0185  mov      w4, wzr
L0186  mov      x5, xzr
L0187  mov      x6, xzr
L0188  bl       SkillCaster::PlaySkill
L0189  b        L0176
L0190  ldr      x1, [x25]
L0191  add      x0, sp, #0x20
L0192  bl       ext_00205
L0193  ldr      w8, [x20, #0x18]
L0194  add      w21, w21, #1
L0195  cmp      w21, w8
L0196  b.lt     L0079
L0197  b        L0215
L0198  bl       ext_00011
L0199  b        L0223
L0200  b        L0202
L0201  b        L0202
L0202  cmp      w1, #1
L0203  str      x0, [sp, #0x68]
L0204  b.ne     L0226
L0205  ldr      x0, [sp, #0x68]
L0206  bl       ext_00129
L0207  ldr      x22, [x0]
L0208  bl       ext_00130
L0209  ldr      x1, [x25]
L0210  add      x0, sp, #0x20
L0211  bl       ext_00205
L0212  cbz      x22, L0193
L0213  mov      x0, x22
L0214  bl       ext_00131
L0215  ldp      x19, x30, [sp, #0xb0]
L0216  ldp      x21, x20, [sp, #0xa0]
L0217  ldp      x23, x22, [sp, #0x90]
L0218  ldp      x25, x24, [sp, #0x80]
L0219  ldp      x27, x26, [sp, #0x70]
L0220  ldr      x28, [sp, #0x60]
L0221  add      sp, sp, #0xc0
L0222  ret
L0223  str      x0, [sp, #0x68]
L0224  mov      x22, xzr
L0225  b        L0236
L0226  mov      x22, xzr
L0227  b        L0229
L0228  str      x0, [sp, #0x68]
L0229  ldr      x1, [x25]
L0230  add      x0, sp, #0x20
L0231  bl       ext_00205
L0232  cbz      x22, L0240
L0233  mov      x0, x22
L0234  bl       ext_00131
L0235  str      x0, [sp, #0x68]
L0236  ldr      x1, [x25]
L0237  add      x0, sp, #0x40
L0238  bl       ext_00205
L0239  cbnz     x22, L0242
L0240  ldr      x0, [sp, #0x68]
L0241  bl       ext_00132
L0242  mov      x0, x22
L0243  bl       ext_00131
L0244  bl       ext_00133

; 100413  WarPartnerEntity::CollectAttrData(dataType, addType, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  ldrb     w8, [x23, #0xcb]
L0006  mov      x20, x3
L0007  mov      w21, w2
L0008  mov      w22, w1
L0009  mov      x19, x0
L0010  str      x3, [sp, #8]
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0xcb]
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  cmp      w22, #0x12
L0023  b.le     L0043
L0024  cmp      w22, #0x38
L0025  b.eq     L0079
L0026  cmp      w22, #0x39
L0027  b.ne     L0252
L0028  cmp      w21, #2
L0029  b.eq     L0176
L0030  cmp      w21, #1
L0031  b.ne     L0252
L0032  ldr      x0, [x8]
L0033  ldr      x21, [x19, #0x310]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x21
L0038  mov      x1, x20
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  str      x0, [x19, #0x310]
L0042  b        L0252
L0043  sub      w9, w22, #1
L0044  cmp      w9, #3
L0045  b.hi     L0094
L0046  adrp     x10, ext_00114
L0047  add      x10, x10, #0xd9c
L0048  adrp     x22, ext_00001
L0049  adr      x11, L0054
L0050  ldrb     w12, [x10, x9]
L0051  add      x11, x11, x12, lsl #2
L0052  ldr      x22, [x22, #0xa50]
L0053  br       x11
L0054  cmp      w21, #2
L0055  b.eq     L0198
L0056  cmp      w21, #1
L0057  b.ne     L0252
L0058  ldr      x0, [x8]
L0059  ldr      x21, [x19, #0x2c8]
L0060  ldr      x23, [x19, #0x2d0]
L0061  ldr      w8, [x0, #0xe0]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  add      x0, sp, #8
L0065  mov      x1, xzr
L0066  bl       FP::AsLong
L0067  ldr      x8, [x22]
L0068  mov      x20, x0
L0069  ldr      w9, [x8, #0xe0]
L0070  cbnz     w9, L0073
L0071  mov      x0, x8
L0072  bl       ext_00016
L0073  adds     x8, x20, x21
L0074  add      x9, x23, x20, asr #63
L0075  cinc     x9, x9, hs
L0076  str      x8, [x19, #0x2c8]
L0077  str      x9, [x19, #0x2d0]
L0078  b        L0252
L0079  cmp      w21, #2
L0080  b.eq     L0187
L0081  cmp      w21, #1
L0082  b.ne     L0252
L0083  ldr      x0, [x8]
L0084  ldr      x21, [x19, #0x308]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0088
L0087  bl       ext_00016
L0088  mov      x0, x21
L0089  mov      x1, x20
L0090  mov      x2, xzr
L0091  bl       FP::op_Addition
L0092  str      x0, [x19, #0x308]
L0093  b        L0252
L0094  cmp      w22, #0x12
L0095  b.ne     L0252
L0096  cmp      w21, #2
L0097  b.eq     L0209
L0098  cmp      w21, #1
L0099  b.ne     L0252
L0100  ldr      x0, [x8]
L0101  ldr      x21, [x19, #0x300]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      x0, x21
L0106  mov      x1, x20
L0107  mov      x2, xzr
L0108  bl       FP::op_Addition
L0109  str      x0, [x19, #0x300]
L0110  b        L0252
L0111  cmp      w21, #2
L0112  b.eq     L0220
L0113  cmp      w21, #1
L0114  b.ne     L0252
L0115  ldr      x0, [x8]
L0116  ldr      x21, [x19, #0x2e8]
L0117  ldr      x23, [x19, #0x2f0]
L0118  ldr      w8, [x0, #0xe0]
L0119  cbnz     w8, L0121
L0120  bl       ext_00016
L0121  add      x0, sp, #8
L0122  mov      x1, xzr
L0123  bl       FP::AsLong
L0124  ldr      x8, [x22]
L0125  mov      x20, x0
L0126  ldr      w9, [x8, #0xe0]
L0127  cbnz     w9, L0130
L0128  mov      x0, x8
L0129  bl       ext_00016
L0130  adds     x8, x20, x21
L0131  add      x9, x23, x20, asr #63
L0132  cinc     x9, x9, hs
L0133  str      x8, [x19, #0x2e8]
L0134  str      x9, [x19, #0x2f0]
L0135  b        L0252
L0136  cmp      w21, #2
L0137  b.eq     L0231
L0138  cmp      w21, #1
L0139  b.ne     L0252
L0140  ldr      x0, [x8]
L0141  ldr      x21, [x19, #0x2d8]
L0142  ldr      x23, [x19, #0x2e0]
L0143  ldr      w8, [x0, #0xe0]
L0144  cbnz     w8, L0146
L0145  bl       ext_00016
L0146  add      x0, sp, #8
L0147  mov      x1, xzr
L0148  bl       FP::AsLong
L0149  ldr      x8, [x22]
L0150  mov      x20, x0
L0151  ldr      w9, [x8, #0xe0]
L0152  cbnz     w9, L0155
L0153  mov      x0, x8
L0154  bl       ext_00016
L0155  adds     x8, x20, x21
L0156  add      x9, x23, x20, asr #63
L0157  cinc     x9, x9, hs
L0158  str      x8, [x19, #0x2d8]
L0159  str      x9, [x19, #0x2e0]
L0160  b        L0252
L0161  cmp      w21, #2
L0162  b.eq     L0242
L0163  cmp      w21, #1
L0164  b.ne     L0252
L0165  ldr      x0, [x8]
L0166  ldr      x21, [x19, #0x2f8]
L0167  ldr      w8, [x0, #0xe0]
L0168  cbnz     w8, L0170
L0169  bl       ext_00016
L0170  mov      x0, x21
L0171  mov      x1, x20
L0172  mov      x2, xzr
L0173  bl       FP::op_Addition
L0174  str      x0, [x19, #0x2f8]
L0175  b        L0252
L0176  ldr      x0, [x8]
L0177  ldr      x21, [x19, #0x348]
L0178  ldr      w8, [x0, #0xe0]
L0179  cbnz     w8, L0181
L0180  bl       ext_00016
L0181  mov      x0, x21
L0182  mov      x1, x20
L0183  mov      x2, xzr
L0184  bl       FP::op_Addition
L0185  str      x0, [x19, #0x348]
L0186  b        L0252
L0187  ldr      x0, [x8]
L0188  ldr      x21, [x19, #0x340]
L0189  ldr      w8, [x0, #0xe0]
L0190  cbnz     w8, L0192
L0191  bl       ext_00016
L0192  mov      x0, x21
L0193  mov      x1, x20
L0194  mov      x2, xzr
L0195  bl       FP::op_Addition
L0196  str      x0, [x19, #0x340]
L0197  b        L0252
L0198  ldr      x0, [x8]
L0199  ldr      x21, [x19, #0x318]
L0200  ldr      w8, [x0, #0xe0]
L0201  cbnz     w8, L0203
L0202  bl       ext_00016
L0203  mov      x0, x21
L0204  mov      x1, x20
L0205  mov      x2, xzr
L0206  bl       FP::op_Addition
L0207  str      x0, [x19, #0x318]
L0208  b        L0252
L0209  ldr      x0, [x8]
L0210  ldr      x21, [x19, #0x338]
L0211  ldr      w8, [x0, #0xe0]
L0212  cbnz     w8, L0214
L0213  bl       ext_00016
L0214  mov      x0, x21
L0215  mov      x1, x20
L0216  mov      x2, xzr
L0217  bl       FP::op_Addition
L0218  str      x0, [x19, #0x338]
L0219  b        L0252
L0220  ldr      x0, [x8]
L0221  ldr      x21, [x19, #0x328]
L0222  ldr      w8, [x0, #0xe0]
L0223  cbnz     w8, L0225
L0224  bl       ext_00016
L0225  mov      x0, x21
L0226  mov      x1, x20
L0227  mov      x2, xzr
L0228  bl       FP::op_Addition
L0229  str      x0, [x19, #0x328]
L0230  b        L0252
L0231  ldr      x0, [x8]
L0232  ldr      x21, [x19, #0x320]
L0233  ldr      w8, [x0, #0xe0]
L0234  cbnz     w8, L0236
L0235  bl       ext_00016
L0236  mov      x0, x21
L0237  mov      x1, x20
L0238  mov      x2, xzr
L0239  bl       FP::op_Addition
L0240  str      x0, [x19, #0x320]
L0241  b        L0252
L0242  ldr      x0, [x8]
L0243  ldr      x21, [x19, #0x330]
L0244  ldr      w8, [x0, #0xe0]
L0245  cbnz     w8, L0247
L0246  bl       ext_00016
L0247  mov      x0, x21
L0248  mov      x1, x20
L0249  mov      x2, xzr
L0250  bl       FP::op_Addition
L0251  str      x0, [x19, #0x330]
L0252  ldp      x19, x30, [sp, #0x30]
L0253  ldp      x21, x20, [sp, #0x20]
L0254  ldp      x23, x22, [sp, #0x10]
L0255  add      sp, sp, #0x40
L0256  ret

; 100414  WarPartnerEntity::OnInitActorAttr()
L0000  sub      sp, sp, #0x90
L0001  stp      x28, x27, [sp, #0x30]
L0002  stp      x26, x25, [sp, #0x40]
L0003  stp      x24, x23, [sp, #0x50]
L0004  stp      x22, x21, [sp, #0x60]
L0005  stp      x20, x19, [sp, #0x70]
L0006  stp      x29, x30, [sp, #0x80]
L0007  adrp     x20, ext_00336
L0008  ldrb     w8, [x20, #0xcc]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0103
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x970]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcc8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xf40]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x990]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xe70]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xa50]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x3d8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00191
L0036  ldr      x0, [x0, #0xea8]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0xf60]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00137
L0042  ldr      x0, [x0, #0xe50]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00001
L0045  ldr      x0, [x0, #0x9d8]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00191
L0048  ldr      x0, [x0, #0xdd0]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00191
L0051  ldr      x0, [x0, #0xf68]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00202
L0054  ldr      x0, [x0, #0x3e0]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00001
L0057  ldr      x0, [x0, #0x9e0]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00137
L0060  ldr      x0, [x0, #0xe58]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00191
L0063  ldr      x0, [x0, #0xb60]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00332
L0066  ldr      x0, [x0, #0x718]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00332
L0069  ldr      x0, [x0, #0x720]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00332
L0072  ldr      x0, [x0, #0x728]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00332
L0075  ldr      x0, [x0, #0x730]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00332
L0078  ldr      x0, [x0, #0x738]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00332
L0081  ldr      x0, [x0, #0x740]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00332
L0084  ldr      x0, [x0, #0x748]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00241
L0087  ldr      x0, [x0, #0x5a8]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00332
L0090  ldr      x0, [x0, #0x750]
L0091  bl       ext_00002
L0092  adrp     x0, ext_00241
L0093  ldr      x0, [x0, #0x3e8]
L0094  bl       ext_00002
L0095  adrp     x0, ext_00332
L0096  ldr      x0, [x0, #0x758]
L0097  bl       ext_00002
L0098  adrp     x0, ext_00332
L0099  ldr      x0, [x0, #0x760]
L0100  bl       ext_00002
L0101  mov      w8, #1
L0102  strb     w8, [x20, #0xcc]
L0103  stp      xzr, xzr, [sp, #0x20]
L0104  str      xzr, [sp, #0x18]
L0105  ldr      x8, [x19, #0x90]
L0106  cbz      x8, L1031
L0107  ldr      x9, [x8, #0x28]
L0108  cbz      x9, L1031
L0109  adrp     x26, ext_00191
L0110  adrp     x27, ext_00001
L0111  adrp     x29, ext_00001
L0112  ldr      x21, [x9, #0x28]
L0113  ldr      x26, [x26, #0xdd0]
L0114  ldr      x27, [x27, #0xa50]
L0115  ldr      x29, [x29, #0x698]
L0116  cbz      x21, L0300
L0117  ldr      w9, [x21, #0x18]
L0118  cmp      w9, #1
L0119  b.lt     L0300
L0120  adrp     x25, ext_00001
L0121  adrp     x28, ext_00332
L0122  ldr      x25, [x25, #0x9e0]
L0123  ldr      x28, [x28, #0x758]
L0124  mov      w22, wzr
L0125  ldr      x2, [x25]
L0126  mov      x0, x21
L0127  mov      w1, w22
L0128  bl       ext_00039
L0129  cbz      x0, L1031
L0130  ldr      w8, [x0, #0x28]
L0131  mov      x20, x0
L0132  cmp      w8, #1
L0133  b.lt     L0163
L0134  mov      w23, wzr
L0135  ldr      x0, [x20, #0x30]
L0136  cbz      x0, L1031
L0137  ldr      x2, [x26]
L0138  mov      w1, w23
L0139  bl       ext_00039
L0140  cbz      x0, L1031
L0141  ldrsh    w1, [x0, #0x10]
L0142  ldrb     w2, [x0, #0x12]
L0143  ldr      x3, [x0, #0x18]
L0144  mov      x24, x0
L0145  mov      x0, x19
L0146  bl       WarPartnerEntity::CollectAttrData
L0147  ldr      x8, [x19]
L0148  mov      x0, x19
L0149  ldp      x9, x1, [x8, #0x1a8]
L0150  blr      x9
L0151  ldrsh    w3, [x24, #0x10]
L0152  ldrb     w4, [x24, #0x12]
L0153  ldr      x5, [x24, #0x18]
L0154  ldr      x1, [x28]
L0155  mov      w2, w0
L0156  mov      x0, x19
L0157  mov      x6, xzr
L0158  bl       ActorEntity::DebugAttrData
L0159  ldr      w8, [x20, #0x28]
L0160  add      w23, w23, #1
L0161  cmp      w23, w8
L0162  b.lt     L0135
L0163  ldr      w20, [x21, #0x18]
L0164  add      w22, w22, #1
L0165  cmp      w22, w20
L0166  b.lt     L0125
L0167  ldr      x0, [x27]
L0168  ldr      x21, [x19, #0x2c8]
L0169  ldr      x22, [x19, #0x2d0]
L0170  ldr      w8, [x0, #0xe0]
L0171  cbnz     w8, L0173
L0172  bl       ext_00016
L0173  mov      x0, x21
L0174  mov      x1, x22
L0175  mov      w2, w20
L0176  bl       Int128::op_Division
L0177  ldr      x8, [x19, #0x2d8]
L0178  ldr      x9, [x19, #0x2e0]
L0179  str      x0, [x19, #0x2c8]
L0180  str      x1, [x19, #0x2d0]
L0181  mov      x0, x8
L0182  mov      x1, x9
L0183  mov      w2, w20
L0184  bl       Int128::op_Division
L0185  ldr      x8, [x19, #0x2e8]
L0186  ldr      x9, [x19, #0x2f0]
L0187  str      x0, [x19, #0x2d8]
L0188  str      x1, [x19, #0x2e0]
L0189  mov      x0, x8
L0190  mov      x1, x9
L0191  mov      w2, w20
L0192  bl       Int128::op_Division
L0193  str      x0, [x19, #0x2e8]
L0194  str      x1, [x19, #0x2f0]
L0195  ldr      x0, [x29]
L0196  ldr      x21, [x19, #0x2f8]
L0197  ldr      w8, [x0, #0xe0]
L0198  cbnz     w8, L0200
L0199  bl       ext_00016
L0200  mov      w0, w20
L0201  mov      x1, xzr
L0202  bl       FP::op_Implicit
L0203  mov      x1, x0
L0204  mov      x0, x21
L0205  mov      x2, xzr
L0206  bl       FP::op_Division
L0207  ldr      x21, [x19, #0x300]
L0208  str      x0, [x19, #0x2f8]
L0209  mov      w0, w20
L0210  mov      x1, xzr
L0211  bl       FP::op_Implicit
L0212  mov      x1, x0
L0213  mov      x0, x21
L0214  mov      x2, xzr
L0215  bl       FP::op_Division
L0216  ldr      x21, [x19, #0x308]
L0217  str      x0, [x19, #0x300]
L0218  mov      w0, w20
L0219  mov      x1, xzr
L0220  bl       FP::op_Implicit
L0221  mov      x1, x0
L0222  mov      x0, x21
L0223  mov      x2, xzr
L0224  bl       FP::op_Division
L0225  ldr      x21, [x19, #0x310]
L0226  str      x0, [x19, #0x308]
L0227  mov      w0, w20
L0228  mov      x1, xzr
L0229  bl       FP::op_Implicit
L0230  mov      x1, x0
L0231  mov      x0, x21
L0232  mov      x2, xzr
L0233  bl       FP::op_Division
L0234  ldr      x21, [x19, #0x318]
L0235  str      x0, [x19, #0x310]
L0236  mov      w0, w20
L0237  mov      x1, xzr
L0238  bl       FP::op_Implicit
L0239  mov      x1, x0
L0240  mov      x0, x21
L0241  mov      x2, xzr
L0242  bl       FP::op_Division
L0243  ldr      x21, [x19, #0x320]
L0244  str      x0, [x19, #0x318]
L0245  mov      w0, w20
L0246  mov      x1, xzr
L0247  bl       FP::op_Implicit
L0248  mov      x1, x0
L0249  mov      x0, x21
L0250  mov      x2, xzr
L0251  bl       FP::op_Division
L0252  ldr      x21, [x19, #0x328]
L0253  str      x0, [x19, #0x320]
L0254  mov      w0, w20
L0255  mov      x1, xzr
L0256  bl       FP::op_Implicit
L0257  mov      x1, x0
L0258  mov      x0, x21
L0259  mov      x2, xzr
L0260  bl       FP::op_Division
L0261  ldr      x21, [x19, #0x330]
L0262  str      x0, [x19, #0x328]
L0263  mov      w0, w20
L0264  mov      x1, xzr
L0265  bl       FP::op_Implicit
L0266  mov      x1, x0
L0267  mov      x0, x21
L0268  mov      x2, xzr
L0269  bl       FP::op_Division
L0270  ldr      x21, [x19, #0x338]
L0271  str      x0, [x19, #0x330]
L0272  mov      w0, w20
L0273  mov      x1, xzr
L0274  bl       FP::op_Implicit
L0275  mov      x1, x0
L0276  mov      x0, x21
L0277  mov      x2, xzr
L0278  bl       FP::op_Division
L0279  ldr      x21, [x19, #0x340]
L0280  str      x0, [x19, #0x338]
L0281  mov      w0, w20
L0282  mov      x1, xzr
L0283  bl       FP::op_Implicit
L0284  mov      x1, x0
L0285  mov      x0, x21
L0286  mov      x2, xzr
L0287  bl       FP::op_Division
L0288  ldr      x21, [x19, #0x348]
L0289  str      x0, [x19, #0x340]
L0290  mov      w0, w20
L0291  mov      x1, xzr
L0292  bl       FP::op_Implicit
L0293  mov      x1, x0
L0294  mov      x0, x21
L0295  mov      x2, xzr
L0296  bl       FP::op_Division
L0297  ldr      x8, [x19, #0x90]
L0298  str      x0, [x19, #0x348]
L0299  cbz      x8, L1031
L0300  ldr      x8, [x8, #0xd8]
L0301  cbz      x8, L1031
L0302  ldr      w9, [x8, #0xc0]
L0303  cmp      w9, #1
L0304  b.lt     L0342
L0305  ldr      x20, [x8, #0xc8]
L0306  cbz      x20, L1031
L0307  ldr      w8, [x20, #0x18]
L0308  cmp      w8, #1
L0309  b.lt     L0342
L0310  adrp     x23, ext_00332
L0311  ldr      x23, [x23, #0x718]
L0312  mov      w21, wzr
L0313  ldr      x2, [x26]
L0314  mov      x0, x20
L0315  mov      w1, w21
L0316  bl       ext_00039
L0317  cbz      x0, L1031
L0318  ldrsh    w1, [x0, #0x10]
L0319  mov      x22, x0
L0320  cmp      w1, #1
L0321  b.lt     L0338
L0322  ldrb     w2, [x22, #0x12]
L0323  ldr      x3, [x22, #0x18]
L0324  mov      x0, x19
L0325  bl       WarPartnerEntity::CollectAttrData
L0326  ldr      x8, [x19]
L0327  mov      x0, x19
L0328  ldp      x9, x1, [x8, #0x1a8]
L0329  blr      x9
L0330  ldrsh    w3, [x22, #0x10]
L0331  ldrb     w4, [x22, #0x12]
L0332  ldr      x5, [x22, #0x18]
L0333  ldr      x1, [x23]
L0334  mov      w2, w0
L0335  mov      x0, x19
L0336  mov      x6, xzr
L0337  bl       ActorEntity::DebugAttrData
L0338  ldr      w8, [x20, #0x18]
L0339  add      w21, w21, #1
L0340  cmp      w21, w8
L0341  b.lt     L0313
L0342  ldr      x0, [x19, #0x10]
L0343  cbz      x0, L1031
L0344  adrp     x22, ext_00191
L0345  ldr      x22, [x22, #0xe70]
L0346  mov      x1, xzr
L0347  bl       BattleContext::IsSeasonChapterType
L0348  tbnz     w0, #0, L0414
L0349  ldr      x0, [x22]
L0350  bl       ext_00030
L0351  ldr      x8, [x19, #0x90]
L0352  cbz      x8, L1031
L0353  ldr      x8, [x8, #0xd8]
L0354  cbz      x8, L1031
L0355  ldr      x8, [x8, #0xb8]
L0356  cbz      x8, L1031
L0357  cbz      x0, L1031
L0358  ldr      w1, [x8, #0x10]
L0359  mov      x2, xzr
L0360  bl       HeroConfigMgr::GetNormalTalentConfigListByIndex
L0361  cbz      x0, L1031
L0362  ldr      w8, [x0, #0x18]
L0363  mov      x20, x0
L0364  cmp      w8, #1
L0365  b.lt     L0414
L0366  adrp     x23, ext_00137
L0367  adrp     x24, ext_00332
L0368  ldr      x23, [x23, #0xe58]
L0369  ldr      x24, [x24, #0x728]
L0370  mov      w21, wzr
L0371  ldr      x2, [x23]
L0372  mov      x0, x20
L0373  mov      w1, w21
L0374  bl       ext_00039
L0375  cbz      x0, L1031
L0376  ldr      x25, [x0, #0x18]
L0377  cbz      x25, L1031
L0378  ldr      w8, [x25, #0x18]
L0379  cmp      w8, #1
L0380  b.lt     L0410
L0381  mov      w26, wzr
L0382  cmp      w26, w8
L0383  b.hs     L1032
L0384  add      x8, x25, w26, sxtw #3
L0385  ldr      x28, [x8, #0x20]
L0386  cbz      x28, L1031
L0387  ldrsh    w1, [x28, #0x10]
L0388  cmp      w1, #1
L0389  b.lt     L0406
L0390  ldrb     w2, [x28, #0x12]
L0391  ldr      x3, [x28, #0x18]
L0392  mov      x0, x19
L0393  bl       WarPartnerEntity::CollectAttrData
L0394  ldr      x8, [x19]
L0395  mov      x0, x19
L0396  ldp      x9, x1, [x8, #0x1a8]
L0397  blr      x9
L0398  ldrsh    w3, [x28, #0x10]
L0399  ldrb     w4, [x28, #0x12]
L0400  ldr      x5, [x28, #0x18]
L0401  ldr      x1, [x24]
L0402  mov      w2, w0
L0403  mov      x0, x19
L0404  mov      x6, xzr
L0405  bl       ActorEntity::DebugAttrData
L0406  ldr      w8, [x25, #0x18]
L0407  add      w26, w26, #1
L0408  cmp      w26, w8
L0409  b.lt     L0382
L0410  ldr      w8, [x20, #0x18]
L0411  add      w21, w21, #1
L0412  cmp      w21, w8
L0413  b.lt     L0371
L0414  ldr      x0, [x22]
L0415  bl       ext_00030
L0416  ldr      x8, [x19, #0x90]
L0417  cbz      x8, L1031
L0418  ldr      x8, [x8, #0xd8]
L0419  cbz      x8, L1031
L0420  cbz      x0, L1031
L0421  ldr      x1, [x8, #0xb8]
L0422  mov      x2, xzr
L0423  bl       HeroConfigMgr::GetSpecialTalentConfigs
L0424  cbz      x0, L0495
L0425  ldr      w8, [x0, #0x18]
L0426  mov      x20, x0
L0427  cmp      w8, #1
L0428  b.lt     L0495
L0429  adrp     x22, ext_00202
L0430  adrp     x23, ext_00332
L0431  ldr      x22, [x22, #0x3e0]
L0432  ldr      x23, [x23, #0x738]
L0433  mov      w21, wzr
L0434  ldr      x2, [x22]
L0435  mov      x0, x20
L0436  mov      w1, w21
L0437  bl       ext_00039
L0438  cbz      x0, L1031
L0439  ldr      x8, [x0, #0x18]
L0440  cbz      x8, L0491
L0441  ldr      x2, [x22]
L0442  mov      x0, x20
L0443  mov      w1, w21
L0444  bl       ext_00039
L0445  cbz      x0, L1031
L0446  mov      x24, xzr
L0447  ldr      x8, [x0, #0x18]
L0448  cbz      x8, L1031
L0449  ldr      w8, [x8, #0x18]
L0450  cmp      w24, w8
L0451  b.ge     L0491
L0452  ldr      x2, [x22]
L0453  mov      x0, x20
L0454  mov      w1, w21
L0455  bl       ext_00039
L0456  cbz      x0, L1031
L0457  ldr      x8, [x0, #0x18]
L0458  cbz      x8, L1031
L0459  ldr      w9, [x8, #0x18]
L0460  cmp      w24, w9
L0461  b.hs     L1032
L0462  add      x8, x8, x24, lsl #3
L0463  ldr      x25, [x8, #0x20]
L0464  cbz      x25, L1031
L0465  ldrsh    w1, [x25, #0x10]
L0466  cmp      w1, #1
L0467  b.lt     L0484
L0468  ldrb     w2, [x25, #0x12]
L0469  ldr      x3, [x25, #0x18]
L0470  mov      x0, x19
L0471  bl       WarPartnerEntity::CollectAttrData
L0472  ldr      x8, [x19]
L0473  mov      x0, x19
L0474  ldp      x9, x1, [x8, #0x1a8]
L0475  blr      x9
L0476  ldrsh    w3, [x25, #0x10]
L0477  ldrb     w4, [x25, #0x12]
L0478  ldr      x5, [x25, #0x18]
L0479  ldr      x1, [x23]
L0480  mov      w2, w0
L0481  mov      x0, x19
L0482  mov      x6, xzr
L0483  bl       ActorEntity::DebugAttrData
L0484  ldr      x2, [x22]
L0485  mov      x0, x20
L0486  mov      w1, w21
L0487  bl       ext_00039
L0488  add      x24, x24, #1
L0489  cbnz     x0, L0447
L0490  b        L1031
L0491  ldr      w8, [x20, #0x18]
L0492  add      w21, w21, #1
L0493  cmp      w21, w8
L0494  b.lt     L0434
L0495  adrp     x25, ext_00001
L0496  ldr      x25, [x25, #0xcc8]
L0497  adrp     x20, ext_00241
L0498  ldr      x0, [x25]
L0499  ldr      x20, [x20, #0x3e8]
L0500  bl       ext_00004
L0501  ldr      x1, [x20]
L0502  mov      x2, xzr
L0503  mov      x23, x0
L0504  bl       ActorAttrImpactMgr::.ctor
L0505  ldr      x0, [x27]
L0506  add      x20, x19, #0x2c8
L0507  ldr      w8, [x0, #0xe0]
L0508  cbnz     w8, L0510
L0509  bl       ext_00016
L0510  mov      x0, x20
L0511  bl       Int128::ClampToFP
L0512  cbz      x23, L1031
L0513  adrp     x24, ext_00184
L0514  ldr      x24, [x24, #0x970]
L0515  mov      x3, x0
L0516  mov      w1, #1
L0517  mov      w2, #1
L0518  mov      x0, x23
L0519  mov      x4, xzr
L0520  bl       ActorAttrImpactMgr::AddAttrImpact
L0521  ldr      x3, [x19, #0x318]
L0522  mov      w1, #1
L0523  mov      w2, #2
L0524  mov      x0, x23
L0525  mov      x4, xzr
L0526  bl       ActorAttrImpactMgr::AddAttrImpact
L0527  add      x21, x19, #0x2d8
L0528  mov      x0, x21
L0529  bl       Int128::ClampToFP
L0530  mov      x3, x0
L0531  mov      w1, #2
L0532  mov      w2, #1
L0533  mov      x0, x23
L0534  mov      x4, xzr
L0535  bl       ActorAttrImpactMgr::AddAttrImpact
L0536  ldr      x3, [x19, #0x320]
L0537  mov      w1, #2
L0538  mov      w2, #2
L0539  mov      x0, x23
L0540  mov      x4, xzr
L0541  bl       ActorAttrImpactMgr::AddAttrImpact
L0542  add      x22, x19, #0x2e8
L0543  mov      x0, x22
L0544  bl       Int128::ClampToFP
L0545  mov      x3, x0
L0546  mov      w1, #3
L0547  mov      w2, #1
L0548  mov      x0, x23
L0549  mov      x4, xzr
L0550  bl       ActorAttrImpactMgr::AddAttrImpact
L0551  ldr      x3, [x19, #0x328]
L0552  mov      w1, #3
L0553  mov      w2, #2
L0554  mov      x0, x23
L0555  mov      x4, xzr
L0556  bl       ActorAttrImpactMgr::AddAttrImpact
L0557  ldr      x3, [x19, #0x2f8]
L0558  mov      w1, #4
L0559  mov      w2, #1
L0560  mov      x0, x23
L0561  mov      x4, xzr
L0562  bl       ActorAttrImpactMgr::AddAttrImpact
L0563  ldr      x3, [x19, #0x330]
L0564  mov      w1, #4
L0565  mov      w2, #2
L0566  mov      x0, x23
L0567  mov      x4, xzr
L0568  bl       ActorAttrImpactMgr::AddAttrImpact
L0569  ldr      x3, [x19, #0x300]
L0570  mov      w1, #0x12
L0571  mov      w2, #1
L0572  mov      x0, x23
L0573  mov      x4, xzr
L0574  bl       ActorAttrImpactMgr::AddAttrImpact
L0575  ldr      x3, [x19, #0x338]
L0576  mov      w1, #0x12
L0577  mov      w2, #2
L0578  mov      x0, x23
L0579  mov      x4, xzr
L0580  bl       ActorAttrImpactMgr::AddAttrImpact
L0581  ldr      x3, [x19, #0x308]
L0582  mov      w1, #0x38
L0583  mov      w2, #1
L0584  mov      x0, x23
L0585  mov      x4, xzr
L0586  bl       ActorAttrImpactMgr::AddAttrImpact
L0587  ldr      x3, [x19, #0x340]
L0588  mov      w1, #0x38
L0589  mov      w2, #2
L0590  mov      x0, x23
L0591  mov      x4, xzr
L0592  bl       ActorAttrImpactMgr::AddAttrImpact
L0593  ldr      x3, [x19, #0x310]
L0594  mov      w1, #0x39
L0595  mov      w2, #1
L0596  mov      x0, x23
L0597  mov      x4, xzr
L0598  bl       ActorAttrImpactMgr::AddAttrImpact
L0599  ldr      x3, [x19, #0x348]
L0600  mov      w1, #0x39
L0601  mov      w2, #2
L0602  mov      x0, x23
L0603  mov      x4, xzr
L0604  bl       ActorAttrImpactMgr::AddAttrImpact
L0605  ldr      x0, [x24]
L0606  bl       ext_00004
L0607  mov      x1, xzr
L0608  mov      x24, x0
L0609  bl       ActorAttrData::.ctor
L0610  mov      x0, x23
L0611  mov      x1, x24
L0612  mov      x2, xzr
L0613  bl       ActorAttrImpactMgr::RefreshFinalAttr
L0614  cbz      x24, L1031
L0615  ldr      q0, [x24, #0x10]
L0616  str      q0, [x20]
L0617  ldr      q0, [x24, #0x20]
L0618  str      q0, [x21]
L0619  ldur     q0, [x24, #0x38]
L0620  str      q0, [x22]
L0621  ldr      x0, [x29]
L0622  ldr      w23, [x24, #0x48]
L0623  ldr      w8, [x0, #0xe0]
L0624  cbnz     w8, L0626
L0625  bl       ext_00016
L0626  mov      w0, w23
L0627  mov      x1, xzr
L0628  bl       FP::op_Implicit
L0629  str      x0, [x19, #0x2f8]
L0630  ldr      x8, [x24, #0xb8]
L0631  mov      x1, xzr
L0632  str      x8, [x19, #0x300]
L0633  ldr      w0, [x24, #0x1e4]
L0634  bl       FP::op_Implicit
L0635  str      x0, [x19, #0x308]
L0636  ldr      w0, [x24, #0x1e8]
L0637  mov      x1, xzr
L0638  bl       FP::op_Implicit
L0639  ldr      x8, [x19, #0x260]
L0640  str      x0, [x19, #0x310]
L0641  cbz      x8, L1031
L0642  ldr      x1, [x19, #0x2d0]
L0643  ldr      x0, [x19, #0x2c8]
L0644  ldr      x2, [x8, #0x30]
L0645  bl       Int128::op_Multiply
L0646  ldr      x8, [x19, #0x270]
L0647  cbz      x8, L1031
L0648  ldr      x2, [x8, #0x30]
L0649  bl       Int128::op_Multiply
L0650  ldr      x8, [x19, #0x260]
L0651  str      x0, [x19, #0x2c8]
L0652  str      x1, [x19, #0x2d0]
L0653  cbz      x8, L1031
L0654  ldr      x1, [x19, #0x2e0]
L0655  ldr      x0, [x19, #0x2d8]
L0656  ldr      x2, [x8, #0x28]
L0657  bl       Int128::op_Multiply
L0658  ldr      x8, [x19, #0x270]
L0659  cbz      x8, L1031
L0660  ldr      x2, [x8, #0x30]
L0661  bl       Int128::op_Multiply
L0662  ldr      x8, [x19, #0x270]
L0663  str      x0, [x19, #0x2d8]
L0664  str      x1, [x19, #0x2e0]
L0665  cbz      x8, L1031
L0666  ldr      x1, [x19, #0x2f0]
L0667  ldr      x0, [x19, #0x2e8]
L0668  ldr      x2, [x8, #0x30]
L0669  bl       Int128::op_Multiply
L0670  ldr      x8, [x19, #0x270]
L0671  str      x0, [x19, #0x2e8]
L0672  str      x1, [x19, #0x2f0]
L0673  cbz      x8, L1031
L0674  ldr      x0, [x19, #0x2f8]
L0675  ldr      x1, [x8, #0x30]
L0676  mov      x2, xzr
L0677  bl       FP::op_Multiply
L0678  ldr      x8, [x19, #0x270]
L0679  str      x0, [x19, #0x2f8]
L0680  cbz      x8, L1031
L0681  ldr      x0, [x19, #0x300]
L0682  ldr      x1, [x8, #0x30]
L0683  mov      x2, xzr
L0684  bl       FP::op_Multiply
L0685  ldr      x8, [x19, #0x270]
L0686  str      x0, [x19, #0x300]
L0687  cbz      x8, L1031
L0688  ldr      x0, [x19, #0x308]
L0689  ldr      x1, [x8, #0x30]
L0690  mov      x2, xzr
L0691  bl       FP::op_Multiply
L0692  ldr      x8, [x19, #0x270]
L0693  str      x0, [x19, #0x308]
L0694  cbz      x8, L1031
L0695  ldr      x0, [x19, #0x310]
L0696  ldr      x1, [x8, #0x30]
L0697  mov      x2, xzr
L0698  bl       FP::op_Multiply
L0699  ldr      x8, [x19, #0x188]
L0700  str      x0, [x19, #0x310]
L0701  cbz      x8, L1031
L0702  ldr      x23, [x8, #0x30]
L0703  ldr      q0, [x20]
L0704  str      q0, [sp]
L0705  cbz      x23, L1031
L0706  ldr      q0, [sp]
L0707  adrp     x20, ext_00332
L0708  add      x0, x19, #0x2f8
L0709  mov      x1, xzr
L0710  str      q0, [x23, #0x10]
L0711  ldr      q0, [x21]
L0712  adrp     x21, ext_00332
L0713  str      q0, [x23, #0x20]
L0714  ldr      q0, [x22]
L0715  ldr      x20, [x20, #0x720]
L0716  ldr      x21, [x21, #0x740]
L0717  stur     q0, [x23, #0x38]
L0718  bl       FP::AsInt
L0719  str      w0, [x23, #0x48]
L0720  ldr      x8, [x19, #0x300]
L0721  add      x0, x19, #0x308
L0722  mov      x1, xzr
L0723  str      x8, [x23, #0xb8]
L0724  bl       FP::AsInt
L0725  str      w0, [x23, #0x1e4]
L0726  add      x0, x19, #0x310
L0727  mov      x1, xzr
L0728  bl       FP::AsInt
L0729  ldr      q0, [x23, #0x10]
L0730  str      w0, [x23, #0x1e8]
L0731  add      x0, sp, #0x20
L0732  str      q0, [sp, #0x20]
L0733  bl       Int128::ToString
L0734  ldr      x8, [x20]
L0735  mov      x1, x0
L0736  mov      x2, xzr
L0737  mov      x0, x8
L0738  bl       ext_00067
L0739  ldr      x8, [x19]
L0740  mov      x20, x0
L0741  mov      x0, x19
L0742  ldp      x9, x1, [x8, #0x1a8]
L0743  blr      x9
L0744  mov      w2, w0
L0745  mov      x0, x19
L0746  mov      x1, x20
L0747  mov      x3, xzr
L0748  bl       ActorEntity::DebugAttrData
L0749  ldr      q0, [x23, #0x20]
L0750  add      x0, sp, #0x20
L0751  str      q0, [sp, #0x20]
L0752  bl       Int128::ToString
L0753  ldr      x8, [x21]
L0754  mov      x1, x0
L0755  mov      x2, xzr
L0756  mov      x0, x8
L0757  bl       ext_00067
L0758  ldr      x8, [x19]
L0759  mov      x20, x0
L0760  mov      x0, x19
L0761  ldp      x9, x1, [x8, #0x1a8]
L0762  blr      x9
L0763  mov      w2, w0
L0764  mov      x0, x19
L0765  mov      x1, x20
L0766  mov      x3, xzr
L0767  bl       ActorEntity::DebugAttrData
L0768  ldr      x8, [x19, #0x268]
L0769  cbz      x8, L0811
L0770  ldr      x20, [x8, #0x28]
L0771  cbz      x20, L1031
L0772  ldr      w8, [x20, #0x18]
L0773  cmp      w8, #1
L0774  b.lt     L0811
L0775  adrp     x22, ext_00332
L0776  ldr      x22, [x22, #0x760]
L0777  mov      w21, wzr
L0778  cmp      w21, w8
L0779  b.hs     L1032
L0780  add      x23, x20, w21, sxtw #3
L0781  ldr      x1, [x23, #0x20]!
L0782  cbz      x1, L1031
L0783  ldrsh    w8, [x1, #0x10]
L0784  cmp      w8, #1
L0785  b.lt     L0807
L0786  ldr      x0, [x19, #0x2c0]
L0787  cbz      x0, L1031
L0788  mov      x2, xzr
L0789  bl       ActorAttrImpactMgr::AddAttrImpact
L0790  ldr      x8, [x19]
L0791  mov      x0, x19
L0792  ldp      x9, x1, [x8, #0x1a8]
L0793  blr      x9
L0794  ldr      w8, [x20, #0x18]
L0795  cmp      w21, w8
L0796  b.hs     L1032
L0797  ldr      x8, [x23]
L0798  cbz      x8, L1031
L0799  ldrsh    w3, [x8, #0x10]
L0800  ldrb     w4, [x8, #0x12]
L0801  ldr      x5, [x8, #0x18]
L0802  ldr      x1, [x22]
L0803  mov      w2, w0
L0804  mov      x0, x19
L0805  mov      x6, xzr
L0806  bl       ActorEntity::DebugAttrData
L0807  ldr      w8, [x20, #0x18]
L0808  add      w21, w21, #1
L0809  cmp      w21, w8
L0810  b.lt     L0778
L0811  ldr      x0, [x19, #0x188]
L0812  cbz      x0, L1031
L0813  ldr      x1, [x19, #0x2c0]
L0814  adrp     x20, ext_00332
L0815  ldr      x20, [x20, #0x748]
L0816  mov      x2, xzr
L0817  bl       ActorData::RegAttrImpact
L0818  ldr      x0, [x25]
L0819  bl       ext_00004
L0820  ldr      x1, [x20]
L0821  mov      x2, xzr
L0822  mov      x20, x0
L0823  bl       ActorAttrImpactMgr::.ctor
L0824  ldr      x8, [x19, #0x90]
L0825  cbz      x8, L1031
L0826  adrp     x25, ext_00191
L0827  adrp     x24, ext_00191
L0828  adrp     x26, ext_00332
L0829  adrp     x29, ext_00191
L0830  adrp     x28, ext_00001
L0831  ldr      x25, [x25, #0xf68]
L0832  ldr      x24, [x24, #0xf40]
L0833  ldr      x26, [x26, #0x730]
L0834  ldr      x29, [x29, #0xb60]
L0835  ldr      x28, [x28, #0x990]
L0836  mov      w21, wzr
L0837  ldr      x8, [x8, #0xd8]
L0838  cbz      x8, L1031
L0839  ldr      x0, [x8, #0x60]
L0840  cbz      x0, L1031
L0841  ldr      w8, [x0, #0x18]
L0842  cmp      w21, w8
L0843  b.ge     L0898
L0844  ldr      x2, [x25]
L0845  mov      w1, w21
L0846  bl       ext_00039
L0847  ldr      x8, [x24]
L0848  mov      x22, x0
L0849  mov      x0, x8
L0850  bl       ext_00030
L0851  cbz      x22, L1031
L0852  cbz      x0, L1031
L0853  ldp      w2, w3, [x22, #0x14]
L0854  ldr      w1, [x22, #0x10]
L0855  mov      x4, xzr
L0856  bl       WarPartnerConfigMgr::GetWarPartnerUpQualityConfig
L0857  cbz      x0, L0894
L0858  ldr      x8, [x0, #0x38]
L0859  mov      x22, x0
L0860  cbz      x8, L1031
L0861  mov      x27, xzr
L0862  ldr      w9, [x8, #0x18]
L0863  cmp      w27, w9
L0864  b.ge     L0894
L0865  cmp      w27, w9
L0866  b.hs     L1032
L0867  add      x9, x8, x27, lsl #3
L0868  ldr      x23, [x9, #0x20]
L0869  cbz      x23, L1031
L0870  ldrsh    w9, [x23, #0x10]
L0871  cmp      w9, #1
L0872  b.lt     L0891
L0873  cbz      x20, L1031
L0874  mov      x0, x20
L0875  mov      x1, x23
L0876  mov      x2, xzr
L0877  bl       ActorAttrImpactMgr::AddAttrImpact
L0878  ldr      x8, [x19]
L0879  mov      x0, x19
L0880  ldp      x9, x1, [x8, #0x1a8]
L0881  blr      x9
L0882  ldrsh    w3, [x23, #0x10]
L0883  ldrb     w4, [x23, #0x12]
L0884  ldr      x5, [x23, #0x18]
L0885  ldr      x1, [x26]
L0886  mov      w2, w0
L0887  mov      x0, x19
L0888  mov      x6, xzr
L0889  bl       ActorEntity::DebugAttrData
L0890  ldr      x8, [x22, #0x38]
L0891  add      x27, x27, #1
L0892  cbnz     x8, L0862
L0893  b        L1031
L0894  ldr      x8, [x19, #0x90]
L0895  add      w21, w21, #1
L0896  cbnz     x8, L0837
L0897  b        L1031
L0898  ldr      x0, [x19, #0x188]
L0899  cbz      x0, L1031
L0900  mov      x1, x20
L0901  mov      x2, xzr
L0902  bl       ActorData::RegAttrImpact
L0903  ldr      x0, [x19, #0x188]
L0904  cbz      x0, L1031
L0905  ldr      x8, [x0, #0x28]
L0906  cbz      x8, L1031
L0907  ldr      w1, [x8, #0x1c0]
L0908  mov      x2, xzr
L0909  bl       ActorData::set_CurMagazinesNum
L0910  ldr      x8, [x19, #0x10]
L0911  cbz      x8, L1031
L0912  ldr      x8, [x8, #0x78]
L0913  cbz      x8, L0926
L0914  ldr      x10, [x8]
L0915  ldr      x9, [x29]
L0916  ldrb     w12, [x10, #0x130]
L0917  ldrb     w11, [x9, #0x130]
L0918  cmp      w12, w11
L0919  b.lo     L0926
L0920  ldr      x10, [x10, #0xc8]
L0921  add      x10, x10, x11, lsl #3
L0922  ldur     x10, [x10, #-8]
L0923  cmp      x10, x9
L0924  csel     x22, x8, xzr, eq
L0925  b.eq     L0935
L0926  ldp      x29, x30, [sp, #0x80]
L0927  ldp      x20, x19, [sp, #0x70]
L0928  ldp      x22, x21, [sp, #0x60]
L0929  ldp      x24, x23, [sp, #0x50]
L0930  ldp      x26, x25, [sp, #0x40]
L0931  ldp      x28, x27, [sp, #0x30]
L0932  mov      w0, #1
L0933  add      sp, sp, #0x90
L0934  ret
L0935  ldr      x0, [x28]
L0936  bl       ext_00030
L0937  cbz      x22, L1031
L0938  cbz      x0, L1031
L0939  ldr      w1, [x19, #0x278]
L0940  ldr      w2, [x19, #0x27c]
L0941  ldrb     w3, [x22, #0xd8]
L0942  mov      x4, xzr
L0943  bl       PVPConfigMgr::GetWarPartnerPvpHpRatioConfig
L0944  cbz      x0, L0926
L0945  ldr      x8, [x22, #0xa0]
L0946  cbz      x8, L1031
L0947  ldr      w8, [x8, #0x44]
L0948  sub      w8, w8, #1
L0949  cmp      w8, #4
L0950  b.hi     L0926
L0951  adrp     x8, ext_00001
L0952  ldr      x8, [x8, #0xcc8]
L0953  mov      x21, x0
L0954  ldr      x0, [x8]
L0955  bl       ext_00004
L0956  adrp     x8, ext_00241
L0957  ldr      x8, [x8, #0x5a8]
L0958  mov      x2, xzr
L0959  mov      x20, x0
L0960  ldr      x1, [x8]
L0961  bl       ActorAttrImpactMgr::.ctor
L0962  ldr      x8, [x22, #0xa0]
L0963  cbz      x8, L1031
L0964  adrp     x23, ext_00001
L0965  ldr      x9, [x19, #0x10]
L0966  ldr      x23, [x23, #0x698]
L0967  cbz      x9, L1031
L0968  ldr      x0, [x9, #0x78]
L0969  cbz      x0, L1031
L0970  ldr      w22, [x8, #0x44]
L0971  mov      x1, xzr
L0972  bl       BattleLevelLogic::GetChapterType
L0973  cmp      w0, #0xc
L0974  b.eq     L0983
L0975  ldr      x8, [x19, #0x10]
L0976  cbz      x8, L1031
L0977  ldr      x0, [x8, #0x78]
L0978  cbz      x0, L1031
L0979  mov      x1, xzr
L0980  bl       BattleLevelLogic::CurBattleType
L0981  cmp      w0, #0xe
L0982  b.ne     L0985
L0983  mov      w8, #4
L0984  b        L0986
L0985  sub      w8, w22, #1
L0986  ldr      x9, [x21, #0x20]
L0987  cbz      x9, L1031
L0988  ldr      w10, [x9, #0x18]
L0989  cmp      w8, w10
L0990  b.hs     L1032
L0991  cbz      x20, L1031
L0992  add      x8, x9, w8, sxtw #3
L0993  ldr      x21, [x8, #0x20]
L0994  mov      w1, #2
L0995  mov      w2, #3
L0996  mov      x0, x20
L0997  mov      x3, x21
L0998  mov      x4, xzr
L0999  bl       ActorAttrImpactMgr::AddAttrImpact
L1000  ldr      x0, [x23]
L1001  str      x21, [sp, #0x18]
L1002  ldr      w8, [x0, #0xe0]
L1003  cbnz     w8, L1005
L1004  bl       ext_00016
L1005  add      x0, sp, #0x18
L1006  mov      x1, xzr
L1007  bl       FP::ToString
L1008  adrp     x8, ext_00332
L1009  ldr      x8, [x8, #0x750]
L1010  mov      x1, x0
L1011  mov      x2, xzr
L1012  ldr      x8, [x8]
L1013  mov      x0, x8
L1014  bl       ext_00067
L1015  ldr      x8, [x19]
L1016  mov      x21, x0
L1017  mov      x0, x19
L1018  ldp      x9, x1, [x8, #0x1a8]
L1019  blr      x9
L1020  mov      w2, w0
L1021  mov      x0, x19
L1022  mov      x1, x21
L1023  mov      x3, xzr
L1024  bl       ActorEntity::DebugAttrData
L1025  ldr      x0, [x19, #0x188]
L1026  cbz      x0, L1031
L1027  mov      x1, x20
L1028  mov      x2, xzr
L1029  bl       ActorData::RegAttrImpact
L1030  b        L0926
L1031  bl       ext_00011
L1032  bl       ext_00012

; 100415  WarPartnerEntity::GetTypeId()
L0000  mov      w0, #4
L0001  ret

; 100416  WarPartnerEntity::get_ActorType()
L0000  mov      w0, #5
L0001  ret

; 100417  WarPartnerEntity::GetMainHeroSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x268]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x1c]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 100418  WarPartnerEntity::GetSecondHeroSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x250]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        HeroAttackCmpt::get_SecondSkillID
L0006  bl       ext_00011

; 100419  WarPartnerEntity::get_IsReload()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x250]
L0002  cbz      x8, L0009
L0003  ldr      x8, [x8, #0x20]
L0004  cbz      x8, L0012
L0005  ldrb     w8, [x8, #0x90]
L0006  cmp      w8, #0
L0007  cset     w0, ne
L0008  b        L0010
L0009  mov      w0, wzr
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011

; 100420  WarPartnerEntity::get_ReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xcd]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcd]
L0011  ldr      x8, [x19, #0x250]
L0012  cbz      x8, L0019
L0013  ldr      x0, [x8, #0x20]
L0014  cbz      x0, L0030
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x1, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        HeroSkill::get_ReloadTime
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        FP::op_Implicit
L0030  bl       ext_00011

; 100421  WarPartnerEntity::get_StartReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xce]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xce]
L0011  ldr      x8, [x19, #0x250]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x20]
L0014  cbz      x8, L0030
L0015  ldr      x0, [x8, #0x98]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        FP::op_Implicit
L0030  bl       ext_00011

; 100422  WarPartnerEntity::get_SecondIsReload()
L0000  ldr      x8, [x0, #0x250]
L0001  cbz      x8, L0008
L0002  ldr      x8, [x8, #0x28]
L0003  cbz      x8, L0008
L0004  ldrb     w8, [x8, #0x90]
L0005  cmp      w8, #0
L0006  cset     w0, ne
L0007  ret
L0008  mov      w0, wzr
L0009  ret

; 100423  WarPartnerEntity::get_SecondReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xcf]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcf]
L0011  ldr      x8, [x19, #0x250]
L0012  cbz      x8, L0019
L0013  ldr      x0, [x8, #0x28]
L0014  cbz      x0, L0019
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x1, xzr
L0017  ldr      x20, [sp], #0x20
L0018  b        HeroSkill::get_ReloadTime
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        FP::op_Implicit

; 100424  WarPartnerEntity::get_SecondStartReloadTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xd0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd0]
L0011  ldr      x8, [x19, #0x250]
L0012  cbz      x8, L0019
L0013  ldr      x8, [x8, #0x28]
L0014  cbz      x8, L0019
L0015  ldr      x0, [x8, #0x98]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0x698]
L0021  ldr      x0, [x8]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  ldr      x20, [sp], #0x20
L0029  b        FP::op_Implicit

; 100425  WarPartnerEntity::get_MagazinesNum()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x250]
L0002  cbz      x8, L0007
L0003  ldr      x8, [x8, #0x20]
L0004  cbz      x8, L0010
L0005  ldr      w0, [x8, #0xac]
L0006  b        L0008
L0007  mov      w0, wzr
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 100426  WarPartnerEntity::get_SecondMagazinesNum()
L0000  ldr      x8, [x0, #0x250]
L0001  cbz      x8, L0006
L0002  ldr      x8, [x8, #0x28]
L0003  cbz      x8, L0006
L0004  ldr      w0, [x8, #0xac]
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 100427  WarPartnerEntity::GetSkillByIdx(idx)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x268]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x1c]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 100428  WarPartnerEntity::RecordDamage(damage)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0]
L0004  mov      x21, x1
L0005  mov      x20, x2
L0006  mov      x19, x0
L0007  ldp      x9, x8, [x8, #0x1e8]
L0008  mov      x1, x8
L0009  blr      x9
L0010  cmp      w0, #5
L0011  b.ne     L0039
L0012  ldr      x8, [x19, #0x90]
L0013  cbz      x8, L0043
L0014  ldr      x9, [x19]
L0015  ldr      x22, [x8, #0x30]
L0016  mov      x0, x19
L0017  ldp      x8, x1, [x9, #0x1a8]
L0018  blr      x8
L0019  cbz      x22, L0043
L0020  mov      w1, w0
L0021  mov      x0, x22
L0022  mov      x2, x21
L0023  mov      x3, x20
L0024  mov      x4, xzr
L0025  bl       BattleWarPartnerMgr::RecordDamage
L0026  ldr      x8, [x19, #0x10]
L0027  cbz      x8, L0043
L0028  ldr      x0, [x8, #0x78]
L0029  cbz      x0, L0043
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  mov      w1, #0x402
L0033  mov      w3, #1
L0034  mov      x2, xzr
L0035  mov      w4, wzr
L0036  mov      x5, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        Entity::SendVisualEvent
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret
L0043  bl       ext_00011

; 100429  WarPartnerEntity::RecordHealing(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0]
L0004  mov      x20, x1
L0005  mov      x19, x2
L0006  mov      x21, x0
L0007  ldp      x9, x8, [x8, #0x1e8]
L0008  mov      x1, x8
L0009  blr      x9
L0010  cmp      w0, #5
L0011  b.ne     L0029
L0012  ldr      x8, [x21, #0x90]
L0013  cbz      x8, L0033
L0014  ldr      x9, [x21]
L0015  ldr      x22, [x8, #0x30]
L0016  mov      x0, x21
L0017  ldp      x8, x1, [x9, #0x1a8]
L0018  blr      x8
L0019  cbz      x22, L0033
L0020  mov      x2, x20
L0021  mov      x3, x19
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, w0
L0025  mov      x0, x22
L0026  mov      x4, xzr
L0027  ldr      x22, [sp], #0x30
L0028  b        BattleWarPartnerMgr::RecordHealingValue
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011

; 100430  WarPartnerEntity::RecordShield(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0]
L0004  mov      x20, x1
L0005  mov      x19, x2
L0006  mov      x21, x0
L0007  ldp      x9, x8, [x8, #0x1e8]
L0008  mov      x1, x8
L0009  blr      x9
L0010  cmp      w0, #5
L0011  b.ne     L0029
L0012  ldr      x8, [x21, #0x90]
L0013  cbz      x8, L0033
L0014  ldr      x9, [x21]
L0015  ldr      x22, [x8, #0x30]
L0016  mov      x0, x21
L0017  ldp      x8, x1, [x9, #0x1a8]
L0018  blr      x8
L0019  cbz      x22, L0033
L0020  mov      x2, x20
L0021  mov      x3, x19
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, w0
L0025  mov      x0, x22
L0026  mov      x4, xzr
L0027  ldr      x22, [sp], #0x30
L0028  b        BattleWarPartnerMgr::RecordShieldValue
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011

; 100431  WarPartnerEntity::RecordDamageTaken(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0]
L0004  mov      x20, x1
L0005  mov      x19, x2
L0006  mov      x21, x0
L0007  ldp      x9, x8, [x8, #0x1e8]
L0008  mov      x1, x8
L0009  blr      x9
L0010  cmp      w0, #5
L0011  b.ne     L0029
L0012  ldr      x8, [x21, #0x90]
L0013  cbz      x8, L0033
L0014  ldr      x9, [x21]
L0015  ldr      x22, [x8, #0x30]
L0016  mov      x0, x21
L0017  ldp      x8, x1, [x9, #0x1a8]
L0018  blr      x8
L0019  cbz      x22, L0033
L0020  mov      x2, x20
L0021  mov      x3, x19
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, w0
L0025  mov      x0, x22
L0026  mov      x4, xzr
L0027  ldr      x22, [sp], #0x30
L0028  b        BattleWarPartnerMgr::RecordDamageTaken
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011

; 100432  WarPartnerEntity::IsMaxComposeLv()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0xd1]
L0005  ldr      x21, [x21, #0xf40]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xf40]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xd1]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  ldr      x8, [x19]
L0016  mov      x20, x0
L0017  mov      x0, x19
L0018  ldp      x9, x1, [x8, #0x1a8]
L0019  blr      x9
L0020  cbz      x20, L0029
L0021  ldr      w3, [x19, #0x280]
L0022  ldr      w2, [x19, #0x278]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w1, w0
L0025  mov      x0, x20
L0026  mov      x4, xzr
L0027  ldp      x21, x20, [sp], #0x20
L0028  b        WarPartnerConfigMgr::IsMaxLevel
L0029  bl       ext_00011

; 100433  WarPartnerEntity::Upgrade(needVisual, upToLevel)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00336
L0006  ldrb     w8, [x22, #0xd2]
L0007  mov      w21, w2
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xf40]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xbf0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00018
L0021  ldr      x0, [x0, #0xb58]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00137
L0024  ldr      x0, [x0, #0x148]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00332
L0027  ldr      x0, [x0, #0x768]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00332
L0030  ldr      x0, [x0, #0x760]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x22, #0xd2]
L0034  ldr      x8, [x19]
L0035  mov      x0, x19
L0036  ldr      x9, [x8, #0x3b8]
L0037  ldr      x1, [x8, #0x3c0]
L0038  blr      x9
L0039  tbnz     w0, #0, L0258
L0040  mov      x0, x19
L0041  mov      w1, wzr
L0042  bl       WarPartnerEntity::ProcessWarPartnerLevelBuff
L0043  ldr      x8, [x19, #0x268]
L0044  cbz      x8, L0264
L0045  ldr      w1, [x8, #0x1c]
L0046  mov      x0, x19
L0047  mov      x2, xzr
L0048  bl       ActorEntity::RemoversLibrarySkill
L0049  ldr      x8, [x19, #0x268]
L0050  cbz      x8, L0264
L0051  ldr      w1, [x8, #0x20]
L0052  cbz      w1, L0057
L0053  ldr      x0, [x19, #0x228]
L0054  cbz      x0, L0264
L0055  mov      x2, xzr
L0056  bl       SkillCaster::StopAttachSkill
L0057  cmp      w21, #0
L0058  b.gt     L0061
L0059  ldr      w8, [x19, #0x280]
L0060  add      w21, w8, #1
L0061  ldr      x8, [x19, #0x90]
L0062  str      w21, [x19, #0x280]
L0063  cbz      x8, L0264
L0064  ldr      x9, [x19]
L0065  ldr      x21, [x8, #0x30]
L0066  mov      x0, x19
L0067  ldp      x8, x1, [x9, #0x1a8]
L0068  blr      x8
L0069  cbz      x21, L0264
L0070  ldr      w2, [x19, #0x280]
L0071  adrp     x22, ext_00191
L0072  ldr      x22, [x22, #0xf40]
L0073  mov      w1, w0
L0074  mov      x0, x21
L0075  mov      x3, xzr
L0076  bl       BattleWarPartnerMgr::RecordLevel
L0077  ldr      x0, [x22]
L0078  bl       ext_00030
L0079  ldr      x8, [x19]
L0080  mov      x21, x0
L0081  mov      x0, x19
L0082  ldp      x9, x1, [x8, #0x1a8]
L0083  blr      x9
L0084  cbz      x21, L0264
L0085  ldr      w3, [x19, #0x280]
L0086  ldr      w2, [x19, #0x278]
L0087  mov      w1, w0
L0088  mov      x0, x21
L0089  mov      x4, xzr
L0090  bl       WarPartnerConfigMgr::GetWarPartnerBattleUpLevelConfig
L0091  str      x0, [x19, #0x268]
L0092  cbz      x0, L0184
L0093  ldr      x8, [x19, #0x2c0]
L0094  cbz      x8, L0264
L0095  ldr      x21, [x0, #0x28]
L0096  mov      x0, x8
L0097  mov      x1, xzr
L0098  bl       ActorAttrImpactMgr::ClearImpact
L0099  cbz      x21, L0264
L0100  ldr      w8, [x21, #0x18]
L0101  cmp      w8, #1
L0102  b.lt     L0139
L0103  adrp     x23, ext_00332
L0104  ldr      x23, [x23, #0x760]
L0105  mov      w22, wzr
L0106  cmp      w22, w8
L0107  b.hs     L0265
L0108  add      x24, x21, w22, sxtw #3
L0109  ldr      x1, [x24, #0x20]!
L0110  cbz      x1, L0264
L0111  ldrsh    w8, [x1, #0x10]
L0112  cmp      w8, #1
L0113  b.lt     L0135
L0114  ldr      x0, [x19, #0x2c0]
L0115  cbz      x0, L0264
L0116  mov      x2, xzr
L0117  bl       ActorAttrImpactMgr::AddAttrImpact
L0118  ldr      x8, [x19]
L0119  mov      x0, x19
L0120  ldp      x9, x1, [x8, #0x1a8]
L0121  blr      x9
L0122  ldr      w8, [x21, #0x18]
L0123  cmp      w22, w8
L0124  b.hs     L0265
L0125  ldr      x8, [x24]
L0126  cbz      x8, L0264
L0127  ldrsh    w3, [x8, #0x10]
L0128  ldrb     w4, [x8, #0x12]
L0129  ldr      x5, [x8, #0x18]
L0130  ldr      x1, [x23]
L0131  mov      w2, w0
L0132  mov      x0, x19
L0133  mov      x6, xzr
L0134  bl       ActorEntity::DebugAttrData
L0135  ldr      w8, [x21, #0x18]
L0136  add      w22, w22, #1
L0137  cmp      w22, w8
L0138  b.lt     L0106
L0139  mov      w1, #1
L0140  mov      x0, x19
L0141  bl       WarPartnerEntity::ProcessWarPartnerLevelBuff
L0142  ldr      x8, [x19, #0x268]
L0143  cbz      x8, L0264
L0144  ldr      w1, [x8, #0x1c]
L0145  mov      x0, x19
L0146  mov      x2, xzr
L0147  bl       ActorEntity::ProcessLibrarySkill
L0148  ldr      x8, [x19, #0x268]
L0149  cbz      x8, L0264
L0150  ldr      w1, [x8, #0x20]
L0151  cbz      w1, L0160
L0152  ldr      x0, [x19, #0x228]
L0153  cbz      x0, L0264
L0154  mov      w3, #1
L0155  mov      x2, xzr
L0156  mov      w4, wzr
L0157  mov      x5, xzr
L0158  mov      x6, xzr
L0159  bl       SkillCaster::PlaySkill
L0160  ldr      x0, [x19, #0x188]
L0161  cbz      x0, L0264
L0162  mov      x1, xzr
L0163  bl       ActorData::RefreshAttr
L0164  tbz      w20, #0, L0172
L0165  mov      w1, #0x7e
L0166  mov      w3, #1
L0167  mov      x0, x19
L0168  mov      x2, xzr
L0169  mov      w4, wzr
L0170  mov      x5, xzr
L0171  bl       Entity::SendVisualEvent
L0172  ldr      x8, [x19, #0x90]
L0173  cbz      x8, L0264
L0174  ldr      x0, [x8, #0x90]
L0175  cbz      x0, L0264
L0176  mov      x1, x19
L0177  ldp      x19, x30, [sp, #0x40]
L0178  ldp      x21, x20, [sp, #0x30]
L0179  ldp      x23, x22, [sp, #0x20]
L0180  ldr      x24, [sp, #0x10]
L0181  mov      x2, xzr
L0182  add      sp, sp, #0x50
L0183  b        BattleGlobalEvent::TriggerUpLevelEvent
L0184  adrp     x8, ext_00018
L0185  ldr      x8, [x8, #0xb58]
L0186  adrp     x21, ext_00137
L0187  mov      w1, #3
L0188  ldr      x0, [x8]
L0189  ldr      x21, [x21, #0x148]
L0190  bl       ext_00007
L0191  ldr      x8, [x19]
L0192  mov      x20, x0
L0193  mov      x0, x19
L0194  ldp      x9, x1, [x8, #0x1a8]
L0195  blr      x9
L0196  ldr      x8, [x21]
L0197  str      w0, [sp, #0x1c]
L0198  add      x1, sp, #0x1c
L0199  mov      x0, x8
L0200  bl       ext_00040
L0201  cbz      x20, L0264
L0202  mov      x21, x0
L0203  cbz      x0, L0209
L0204  ldr      x8, [x20]
L0205  mov      x0, x21
L0206  ldr      x1, [x8, #0x40]
L0207  bl       ext_00019
L0208  cbz      x0, L0266
L0209  ldr      w8, [x20, #0x18]
L0210  cbz      w8, L0265
L0211  adrp     x22, ext_00018
L0212  ldr      x22, [x22, #0xbf0]
L0213  str      x21, [x20, #0x20]
L0214  ldr      w8, [x19, #0x278]
L0215  add      x1, sp, #0x18
L0216  ldr      x0, [x22]
L0217  str      w8, [sp, #0x18]
L0218  bl       ext_00040
L0219  mov      x21, x0
L0220  cbz      x0, L0226
L0221  ldr      x8, [x20]
L0222  mov      x0, x21
L0223  ldr      x1, [x8, #0x40]
L0224  bl       ext_00019
L0225  cbz      x0, L0266
L0226  ldr      w8, [x20, #0x18]
L0227  cmp      w8, #1
L0228  b.ls     L0265
L0229  str      x21, [x20, #0x28]
L0230  ldr      w8, [x19, #0x280]
L0231  ldr      x0, [x22]
L0232  add      x1, sp, #0xc
L0233  str      w8, [sp, #0xc]
L0234  bl       ext_00040
L0235  mov      x19, x0
L0236  cbz      x0, L0242
L0237  ldr      x8, [x20]
L0238  mov      x0, x19
L0239  ldr      x1, [x8, #0x40]
L0240  bl       ext_00019
L0241  cbz      x0, L0266
L0242  ldr      w8, [x20, #0x18]
L0243  cmp      w8, #2
L0244  b.ls     L0265
L0245  adrp     x8, ext_00023
L0246  ldr      x8, [x8, #0x498]
L0247  str      x19, [x20, #0x30]
L0248  adrp     x19, ext_00332
L0249  ldr      x0, [x8]
L0250  ldr      w8, [x0, #0xe0]
L0251  ldr      x19, [x19, #0x768]
L0252  cbnz     w8, L0254
L0253  bl       ext_00016
L0254  ldr      x0, [x19]
L0255  mov      x1, x20
L0256  mov      x2, xzr
L0257  bl       ext_00262
L0258  ldp      x19, x30, [sp, #0x40]
L0259  ldp      x21, x20, [sp, #0x30]
L0260  ldp      x23, x22, [sp, #0x20]
L0261  ldr      x24, [sp, #0x10]
L0262  add      sp, sp, #0x50
L0263  ret
L0264  bl       ext_00011
L0265  bl       ext_00012
L0266  bl       ext_00020
L0267  mov      x1, xzr
L0268  bl       ext_00021

; 100434  WarPartnerEntity::Relive()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00336
L0004  adrp     x20, ext_00001
L0005  ldrb     w8, [x21, #0xd3]
L0006  ldr      x20, [x20, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xd3]
L0014  ldr      x0, [x20]
L0015  stp      xzr, xzr, [sp, #0x30]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, #0x2710
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  mov      x8, x0
L0023  ldr      x0, [x19, #0x248]
L0024  ldr      q0, [sp, #0x30]
L0025  str      q0, [sp, #0x20]
L0026  cbz      x0, L0037
L0027  ldr      q0, [sp, #0x20]
L0028  mov      x1, sp
L0029  mov      x2, xzr
L0030  stp      xzr, x8, [sp]
L0031  str      q0, [sp, #0x10]
L0032  bl       ActorReliveCmpt::CreateRelive
L0033  ldp      x19, x30, [sp, #0x50]
L0034  ldp      x21, x20, [sp, #0x40]
L0035  add      sp, sp, #0x60
L0036  ret
L0037  bl       ext_00011

; 100435  WarPartnerEntity::ProcessWarPartnerLevelBuff(isAddBuff)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x268]
L0003  mov      x19, x0
L0004  tbz      w1, #0, L0029
L0005  cbz      x8, L0047
L0006  mov      x20, xzr
L0007  ldr      x8, [x8, #0x30]
L0008  cbz      x8, L0047
L0009  ldr      w9, [x8, #0x18]
L0010  cmp      x20, w9, sxtw
L0011  b.ge     L0048
L0012  cmp      x20, x9
L0013  b.hs     L0051
L0014  ldr      x0, [x19, #0xa0]
L0015  cbz      x0, L0047
L0016  add      x8, x8, x20, lsl #2
L0017  ldr      w1, [x8, #0x20]
L0018  mov      w6, #1
L0019  mov      x2, x19
L0020  mov      w3, wzr
L0021  mov      w4, wzr
L0022  mov      w5, wzr
L0023  mov      x7, xzr
L0024  bl       BuffManger::AddBuff
L0025  ldr      x8, [x19, #0x268]
L0026  add      x20, x20, #1
L0027  cbnz     x8, L0007
L0028  b        L0047
L0029  cbz      x8, L0047
L0030  mov      x20, xzr
L0031  ldr      x8, [x8, #0x30]
L0032  cbz      x8, L0047
L0033  ldr      w9, [x8, #0x18]
L0034  cmp      x20, w9, sxtw
L0035  b.ge     L0048
L0036  cmp      x20, x9
L0037  b.hs     L0051
L0038  ldr      x0, [x19, #0xa0]
L0039  cbz      x0, L0047
L0040  add      x8, x8, x20, lsl #2
L0041  ldr      w1, [x8, #0x20]
L0042  mov      x2, xzr
L0043  bl       BuffManger::RmvBuffStack
L0044  ldr      x8, [x19, #0x268]
L0045  add      x20, x20, #1
L0046  cbnz     x8, L0031
L0047  bl       ext_00011
L0048  ldp      x19, x30, [sp, #0x10]
L0049  ldr      x20, [sp], #0x20
L0050  ret
L0051  bl       ext_00012
