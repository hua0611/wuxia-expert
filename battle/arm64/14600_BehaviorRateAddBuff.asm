; 98536  BehaviorRateAddBuff::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xc71]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xc71]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0135
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0135
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0136
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x3c]
L0028  cbz      x8, L0135
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0135
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0136
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x38]
L0039  cbz      x8, L0135
L0040  ldr      x9, [x8, #0x18]
L0041  cbz      x9, L0135
L0042  ldr      w10, [x9, #0x18]
L0043  cmp      w10, #2
L0044  b.ls     L0136
L0045  ldr      x9, [x9, #0x30]
L0046  str      x9, [x19, #0x48]
L0047  ldr      x9, [x8, #0x18]
L0048  cbz      x9, L0135
L0049  ldr      w10, [x9, #0x18]
L0050  cmp      w10, #3
L0051  b.ls     L0136
L0052  ldr      x9, [x9, #0x38]
L0053  str      x9, [x19, #0x50]
L0054  ldr      x8, [x8, #0x18]
L0055  cbz      x8, L0135
L0056  ldr      w9, [x8, #0x18]
L0057  cmp      w9, #4
L0058  b.ls     L0136
L0059  add      x0, x8, #0x40
L0060  mov      x1, xzr
L0061  bl       FP::AsInt
L0062  ldr      x8, [x19, #0x18]
L0063  str      w0, [x19, #0x58]
L0064  cbz      x8, L0135
L0065  ldr      x9, [x8, #0x18]
L0066  cbz      x9, L0135
L0067  ldr      w10, [x9, #0x18]
L0068  cmp      w10, #5
L0069  b.ls     L0136
L0070  ldr      x9, [x9, #0x48]
L0071  str      x9, [x19, #0x60]
L0072  ldr      x9, [x8, #0x18]
L0073  cbz      x9, L0135
L0074  ldr      w10, [x9, #0x18]
L0075  cmp      w10, #6
L0076  b.ls     L0136
L0077  ldr      x9, [x9, #0x50]
L0078  str      x9, [x19, #0x68]
L0079  ldr      x8, [x8, #0x18]
L0080  cbz      x8, L0135
L0081  ldr      w9, [x8, #0x18]
L0082  cmp      w9, #7
L0083  b.ls     L0136
L0084  add      x0, x8, #0x58
L0085  mov      x1, xzr
L0086  bl       FP::AsInt
L0087  ldr      x8, [x19, #0x18]
L0088  str      w0, [x19, #0x70]
L0089  cbz      x8, L0135
L0090  ldr      x8, [x8, #0x18]
L0091  cbz      x8, L0135
L0092  ldr      w9, [x8, #0x18]
L0093  cmp      w9, #8
L0094  b.ls     L0136
L0095  add      x0, x8, #0x60
L0096  mov      x1, xzr
L0097  bl       FP::AsInt
L0098  ldr      x8, [x19, #0x18]
L0099  str      w0, [x19, #0x74]
L0100  cbz      x8, L0135
L0101  ldr      x9, [x8, #0x18]
L0102  cbz      x9, L0135
L0103  ldr      w10, [x9, #0x18]
L0104  cmp      w10, #9
L0105  b.ls     L0136
L0106  ldr      x9, [x9, #0x68]
L0107  str      x9, [x19, #0x78]
L0108  ldr      x8, [x8, #0x18]
L0109  cbz      x8, L0135
L0110  ldr      w9, [x8, #0x18]
L0111  cmp      w9, #0xa
L0112  b.ls     L0136
L0113  add      x0, x8, #0x70
L0114  mov      x1, xzr
L0115  bl       FP::AsInt
L0116  ldr      x8, [x19, #0x18]
L0117  str      w0, [x19, #0x80]
L0118  cbz      x8, L0135
L0119  ldr      x8, [x8, #0x18]
L0120  cbz      x8, L0135
L0121  ldr      w9, [x8, #0x18]
L0122  cmp      w9, #0xb
L0123  b.ls     L0136
L0124  add      x0, x8, #0x78
L0125  mov      x1, xzr
L0126  bl       FP::AsInt
L0127  str      w0, [x19, #0x40]
L0128  mov      x0, x19
L0129  bl       BehaviorRateAddBuff::RegisterEvent
L0130  mov      x0, x19
L0131  ldp      x19, x30, [sp, #0x10]
L0132  mov      w1, #1
L0133  ldr      x20, [sp], #0x20
L0134  b        BehaviorRateAddBuff::AddOrRemoveInCDOKBuff
L0135  bl       ext_00011
L0136  bl       ext_00012

; 98537  BehaviorRateAddBuff::RegisterEvent()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc72]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0048
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xcf8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x988]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0xb28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x9d0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x9d8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x9e0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x9e8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x9f0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0x9f8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00184
L0038  ldr      x0, [x0, #0xa00]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00184
L0041  ldr      x0, [x0, #0xa08]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00184
L0044  ldr      x0, [x0, #0xa10]
L0045  bl       ext_00002
L0046  mov      w8, #1
L0047  strb     w8, [x20, #0xc72]
L0048  ldr      x8, [x19, #0x20]
L0049  cbz      x8, L0258
L0050  ldr      x8, [x8, #0x10]
L0051  cbz      x8, L0258
L0052  adrp     x22, ext_00001
L0053  ldr      x22, [x22, #0x980]
L0054  adrp     x21, ext_00184
L0055  ldr      x20, [x8, #0x40]
L0056  ldr      x0, [x22]
L0057  ldr      x21, [x21, #0x9d8]
L0058  bl       ext_00004
L0059  ldr      x2, [x21]
L0060  mov      x1, x19
L0061  mov      x3, xzr
L0062  mov      x21, x0
L0063  bl       ext_00028
L0064  cbz      x20, L0258
L0065  mov      x0, x20
L0066  mov      x1, x21
L0067  mov      x2, xzr
L0068  bl       ActorEntityMgr::add_OnActorDieAction
L0069  ldr      x8, [x19, #0x20]
L0070  cbz      x8, L0258
L0071  ldr      x8, [x8, #0x10]
L0072  cbz      x8, L0258
L0073  ldr      x0, [x22]
L0074  adrp     x21, ext_00184
L0075  ldr      x20, [x8, #0x40]
L0076  ldr      x21, [x21, #0x9e0]
L0077  bl       ext_00004
L0078  ldr      x2, [x21]
L0079  mov      x1, x19
L0080  mov      x3, xzr
L0081  mov      x21, x0
L0082  bl       ext_00028
L0083  cbz      x20, L0258
L0084  mov      x0, x20
L0085  mov      x1, x21
L0086  mov      x2, xzr
L0087  bl       ActorEntityMgr::add_OnActorReliveAction
L0088  ldr      x8, [x19, #0x20]
L0089  cbz      x8, L0258
L0090  ldr      x8, [x8, #0x10]
L0091  cbz      x8, L0258
L0092  ldr      x0, [x22]
L0093  adrp     x21, ext_00184
L0094  ldr      x20, [x8, #0x40]
L0095  ldr      x21, [x21, #0x9d0]
L0096  bl       ext_00004
L0097  ldr      x2, [x21]
L0098  mov      x1, x19
L0099  mov      x3, xzr
L0100  mov      x21, x0
L0101  bl       ext_00028
L0102  cbz      x20, L0258
L0103  mov      x0, x20
L0104  mov      x1, x21
L0105  mov      x2, xzr
L0106  bl       ActorEntityMgr::add_OnActorCreate
L0107  ldr      x8, [x19, #0x20]
L0108  cbz      x8, L0258
L0109  ldr      x8, [x8, #0x10]
L0110  cbz      x8, L0258
L0111  ldr      x8, [x8, #0x78]
L0112  cbz      x8, L0258
L0113  adrp     x9, ext_00001
L0114  ldr      x9, [x9, #0x988]
L0115  adrp     x21, ext_00184
L0116  ldr      x20, [x8, #0x58]
L0117  ldr      x0, [x9]
L0118  ldr      x21, [x21, #0x9f0]
L0119  bl       ext_00004
L0120  ldr      x2, [x21]
L0121  mov      x1, x19
L0122  mov      x3, xzr
L0123  mov      x21, x0
L0124  bl       ext_00029
L0125  cbz      x20, L0258
L0126  mov      x0, x20
L0127  mov      x1, x21
L0128  mov      x2, xzr
L0129  bl       BattleGlobalEvent::AddChangeHeroEventListener
L0130  ldr      w8, [x19, #0x38]
L0131  sub      w8, w8, #1
L0132  cmp      w8, #4
L0133  b.hi     L0254
L0134  adrp     x9, ext_00114
L0135  add      x9, x9, #0xb5e
L0136  adr      x10, L0140
L0137  ldrb     w11, [x9, x8]
L0138  add      x10, x10, x11, lsl #2
L0139  br       x10
L0140  ldr      x8, [x19, #0x20]
L0141  cbz      x8, L0258
L0142  ldr      x8, [x8, #0x10]
L0143  cbz      x8, L0258
L0144  ldr      x0, [x8, #0x58]
L0145  cbz      x0, L0258
L0146  add      x20, x19, #0x88
L0147  mov      x1, x20
L0148  mov      x2, xzr
L0149  bl       FTimerMgr::DestroyTimer
L0150  ldr      x8, [x19, #0x20]
L0151  cbz      x8, L0258
L0152  ldr      x8, [x8, #0x10]
L0153  cbz      x8, L0258
L0154  adrp     x9, ext_00023
L0155  ldr      x9, [x9, #0xb28]
L0156  adrp     x23, ext_00184
L0157  ldr      x22, [x8, #0x58]
L0158  ldr      x21, [x19, #0x48]
L0159  ldr      x0, [x9]
L0160  ldr      x23, [x23, #0xa08]
L0161  bl       ext_00004
L0162  ldr      x2, [x23]
L0163  mov      x1, x19
L0164  mov      x3, xzr
L0165  mov      x23, x0
L0166  bl       ext_00024
L0167  cbz      x22, L0258
L0168  adrp     x8, ext_00184
L0169  ldr      x8, [x8, #0xa10]
L0170  mov      x1, x20
L0171  mov      x3, x21
L0172  ldp      x19, x30, [sp, #0x20]
L0173  ldr      x2, [x8]
L0174  ldp      x21, x20, [sp, #0x10]
L0175  mov      x0, x22
L0176  mov      x4, x23
L0177  mov      x5, xzr
L0178  ldp      x23, x22, [sp], #0x30
L0179  b        FTimerMgr::CreateLoopTimer
L0180  ldr      x8, [x19, #0x20]
L0181  cbz      x8, L0258
L0182  ldr      x8, [x8, #0x10]
L0183  cbz      x8, L0258
L0184  ldr      x8, [x8, #0x78]
L0185  cbz      x8, L0258
L0186  ldr      x0, [x22]
L0187  adrp     x21, ext_00184
L0188  ldr      x20, [x8, #0x58]
L0189  ldr      x21, [x21, #0x9e8]
L0190  bl       ext_00004
L0191  ldr      x2, [x21]
L0192  mov      x1, x19
L0193  mov      x3, xzr
L0194  mov      x21, x0
L0195  bl       ext_00028
L0196  cbz      x20, L0258
L0197  mov      x0, x20
L0198  mov      x1, x21
L0199  ldp      x19, x30, [sp, #0x20]
L0200  ldp      x21, x20, [sp, #0x10]
L0201  mov      x2, xzr
L0202  ldp      x23, x22, [sp], #0x30
L0203  b        BattleGlobalEvent::AddBeAttackEventListener
L0204  ldr      x8, [x19, #0x20]
L0205  cbz      x8, L0258
L0206  ldr      x8, [x8, #0x10]
L0207  cbz      x8, L0258
L0208  ldr      x8, [x8, #0x78]
L0209  cbz      x8, L0258
L0210  ldr      x0, [x22]
L0211  adrp     x21, ext_00184
L0212  ldr      x20, [x8, #0x58]
L0213  ldr      x21, [x21, #0x9f8]
L0214  bl       ext_00004
L0215  ldr      x2, [x21]
L0216  mov      x1, x19
L0217  mov      x3, xzr
L0218  mov      x21, x0
L0219  bl       ext_00028
L0220  cbz      x20, L0258
L0221  mov      x0, x20
L0222  mov      x1, x21
L0223  ldp      x19, x30, [sp, #0x20]
L0224  ldp      x21, x20, [sp, #0x10]
L0225  mov      x2, xzr
L0226  ldp      x23, x22, [sp], #0x30
L0227  b        BattleGlobalEvent::AddHpChangeEventListener
L0228  ldr      x8, [x19, #0x20]
L0229  cbz      x8, L0258
L0230  ldr      x8, [x8, #0x10]
L0231  cbz      x8, L0258
L0232  ldr      x8, [x8, #0x78]
L0233  cbz      x8, L0258
L0234  adrp     x9, ext_00191
L0235  ldr      x9, [x9, #0xcf8]
L0236  adrp     x21, ext_00184
L0237  ldr      x20, [x8, #0x58]
L0238  ldr      x0, [x9]
L0239  ldr      x21, [x21, #0xa00]
L0240  bl       ext_00004
L0241  ldr      x2, [x21]
L0242  mov      x1, x19
L0243  mov      x3, xzr
L0244  mov      x21, x0
L0245  bl       ext_00196
L0246  cbz      x20, L0258
L0247  mov      x0, x20
L0248  mov      x1, x21
L0249  ldp      x19, x30, [sp, #0x20]
L0250  ldp      x21, x20, [sp, #0x10]
L0251  mov      x2, xzr
L0252  ldp      x23, x22, [sp], #0x30
L0253  b        BattleGlobalEvent::AddShieldChangeEventListener
L0254  ldp      x19, x30, [sp, #0x20]
L0255  ldp      x21, x20, [sp, #0x10]
L0256  ldp      x23, x22, [sp], #0x30
L0257  ret
L0258  bl       ext_00011

; 98538  BehaviorRateAddBuff::OnDestroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc73]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0039
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xcf8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x988]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x9d0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x9d8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x9e0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x9e8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x9f0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x9f8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00184
L0035  ldr      x0, [x0, #0xa00]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x20, #0xc73]
L0039  mov      x0, x19
L0040  mov      w1, wzr
L0041  bl       BehaviorRateAddBuff::AddOrRemoveInCDOKBuff
L0042  ldr      x8, [x19, #0x20]
L0043  cbz      x8, L0224
L0044  ldr      x8, [x8, #0x10]
L0045  cbz      x8, L0224
L0046  adrp     x22, ext_00001
L0047  ldr      x22, [x22, #0x980]
L0048  adrp     x21, ext_00184
L0049  ldr      x20, [x8, #0x40]
L0050  ldr      x0, [x22]
L0051  ldr      x21, [x21, #0x9d8]
L0052  bl       ext_00004
L0053  ldr      x2, [x21]
L0054  mov      x1, x19
L0055  mov      x3, xzr
L0056  mov      x21, x0
L0057  bl       ext_00028
L0058  cbz      x20, L0224
L0059  mov      x0, x20
L0060  mov      x1, x21
L0061  mov      x2, xzr
L0062  bl       ActorEntityMgr::remove_OnActorDieAction
L0063  ldr      x8, [x19, #0x20]
L0064  cbz      x8, L0224
L0065  ldr      x8, [x8, #0x10]
L0066  cbz      x8, L0224
L0067  ldr      x0, [x22]
L0068  adrp     x21, ext_00184
L0069  ldr      x20, [x8, #0x40]
L0070  ldr      x21, [x21, #0x9e0]
L0071  bl       ext_00004
L0072  ldr      x2, [x21]
L0073  mov      x1, x19
L0074  mov      x3, xzr
L0075  mov      x21, x0
L0076  bl       ext_00028
L0077  cbz      x20, L0224
L0078  mov      x0, x20
L0079  mov      x1, x21
L0080  mov      x2, xzr
L0081  bl       ActorEntityMgr::remove_OnActorReliveAction
L0082  ldr      x8, [x19, #0x20]
L0083  cbz      x8, L0224
L0084  ldr      x8, [x8, #0x10]
L0085  cbz      x8, L0224
L0086  ldr      x0, [x22]
L0087  adrp     x21, ext_00184
L0088  ldr      x20, [x8, #0x40]
L0089  ldr      x21, [x21, #0x9d0]
L0090  bl       ext_00004
L0091  ldr      x2, [x21]
L0092  mov      x1, x19
L0093  mov      x3, xzr
L0094  mov      x21, x0
L0095  bl       ext_00028
L0096  cbz      x20, L0224
L0097  mov      x0, x20
L0098  mov      x1, x21
L0099  mov      x2, xzr
L0100  bl       ActorEntityMgr::remove_OnActorCreate
L0101  ldr      x8, [x19, #0x20]
L0102  cbz      x8, L0224
L0103  ldr      x8, [x8, #0x10]
L0104  cbz      x8, L0224
L0105  ldr      x8, [x8, #0x78]
L0106  cbz      x8, L0224
L0107  adrp     x9, ext_00001
L0108  ldr      x9, [x9, #0x988]
L0109  adrp     x21, ext_00184
L0110  ldr      x20, [x8, #0x58]
L0111  ldr      x0, [x9]
L0112  ldr      x21, [x21, #0x9f0]
L0113  bl       ext_00004
L0114  ldr      x2, [x21]
L0115  mov      x1, x19
L0116  mov      x3, xzr
L0117  mov      x21, x0
L0118  bl       ext_00029
L0119  cbz      x20, L0224
L0120  mov      x0, x20
L0121  mov      x1, x21
L0122  mov      x2, xzr
L0123  bl       BattleGlobalEvent::RemoveChangeHeroEventListener
L0124  ldr      w8, [x19, #0x38]
L0125  sub      w8, w8, #1
L0126  cmp      w8, #4
L0127  b.hi     L0220
L0128  adrp     x9, ext_00114
L0129  add      x9, x9, #0xb69
L0130  adr      x10, L0134
L0131  ldrb     w11, [x9, x8]
L0132  add      x10, x10, x11, lsl #2
L0133  br       x10
L0134  ldr      x8, [x19, #0x20]
L0135  cbz      x8, L0224
L0136  ldr      x8, [x8, #0x10]
L0137  cbz      x8, L0224
L0138  ldr      x0, [x8, #0x58]
L0139  cbz      x0, L0224
L0140  add      x1, x19, #0x88
L0141  ldp      x19, x30, [sp, #0x20]
L0142  ldp      x21, x20, [sp, #0x10]
L0143  mov      x2, xzr
L0144  ldr      x22, [sp], #0x30
L0145  b        FTimerMgr::DestroyTimer
L0146  ldr      x8, [x19, #0x20]
L0147  cbz      x8, L0224
L0148  ldr      x8, [x8, #0x10]
L0149  cbz      x8, L0224
L0150  ldr      x8, [x8, #0x78]
L0151  cbz      x8, L0224
L0152  ldr      x0, [x22]
L0153  adrp     x21, ext_00184
L0154  ldr      x20, [x8, #0x58]
L0155  ldr      x21, [x21, #0x9e8]
L0156  bl       ext_00004
L0157  ldr      x2, [x21]
L0158  mov      x1, x19
L0159  mov      x3, xzr
L0160  mov      x21, x0
L0161  bl       ext_00028
L0162  cbz      x20, L0224
L0163  mov      x0, x20
L0164  mov      x1, x21
L0165  ldp      x19, x30, [sp, #0x20]
L0166  ldp      x21, x20, [sp, #0x10]
L0167  mov      x2, xzr
L0168  ldr      x22, [sp], #0x30
L0169  b        BattleGlobalEvent::RemoveBeAttackEventListener
L0170  ldr      x8, [x19, #0x20]
L0171  cbz      x8, L0224
L0172  ldr      x8, [x8, #0x10]
L0173  cbz      x8, L0224
L0174  ldr      x8, [x8, #0x78]
L0175  cbz      x8, L0224
L0176  ldr      x0, [x22]
L0177  adrp     x21, ext_00184
L0178  ldr      x20, [x8, #0x58]
L0179  ldr      x21, [x21, #0x9f8]
L0180  bl       ext_00004
L0181  ldr      x2, [x21]
L0182  mov      x1, x19
L0183  mov      x3, xzr
L0184  mov      x21, x0
L0185  bl       ext_00028
L0186  cbz      x20, L0224
L0187  mov      x0, x20
L0188  mov      x1, x21
L0189  ldp      x19, x30, [sp, #0x20]
L0190  ldp      x21, x20, [sp, #0x10]
L0191  mov      x2, xzr
L0192  ldr      x22, [sp], #0x30
L0193  b        BattleGlobalEvent::RemoveHpChangeEventListener
L0194  ldr      x8, [x19, #0x20]
L0195  cbz      x8, L0224
L0196  ldr      x8, [x8, #0x10]
L0197  cbz      x8, L0224
L0198  ldr      x8, [x8, #0x78]
L0199  cbz      x8, L0224
L0200  adrp     x9, ext_00191
L0201  ldr      x9, [x9, #0xcf8]
L0202  adrp     x21, ext_00184
L0203  ldr      x20, [x8, #0x58]
L0204  ldr      x0, [x9]
L0205  ldr      x21, [x21, #0xa00]
L0206  bl       ext_00004
L0207  ldr      x2, [x21]
L0208  mov      x1, x19
L0209  mov      x3, xzr
L0210  mov      x21, x0
L0211  bl       ext_00196
L0212  cbz      x20, L0224
L0213  mov      x0, x20
L0214  mov      x1, x21
L0215  ldp      x19, x30, [sp, #0x20]
L0216  ldp      x21, x20, [sp, #0x10]
L0217  mov      x2, xzr
L0218  ldr      x22, [sp], #0x30
L0219  b        BattleGlobalEvent::RemoveShieldChangeListener
L0220  ldp      x19, x30, [sp, #0x20]
L0221  ldp      x21, x20, [sp, #0x10]
L0222  ldr      x22, [sp], #0x30
L0223  ret
L0224  bl       ext_00011

; 98539  BehaviorRateAddBuff::TimeTrigger()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xc74]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0033
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0, #0x70]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf00]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xee8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xf18]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xd60]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xcb8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xea8]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x20, #0xc74]
L0033  ldr      x0, [x19, #0x20]
L0034  cbz      x0, L0201
L0035  mov      x1, xzr
L0036  bl       ActorEntity::get_IsDied
L0037  tbnz     w0, #0, L0197
L0038  ldr      w8, [x19, #0x3c]
L0039  sub      w9, w8, #1
L0040  cmp      w9, #5
L0041  b.hi     L0197
L0042  adrp     x10, ext_00114
L0043  adrp     x8, ext_00001
L0044  add      x10, x10, #0xb6e
L0045  adrp     x20, ext_00001
L0046  ldr      x8, [x8, #0xea8]
L0047  adr      x11, L0052
L0048  ldrb     w12, [x10, x9]
L0049  add      x11, x11, x12, lsl #2
L0050  ldr      x20, [x20, #0xf18]
L0051  br       x11
L0052  ldr      x8, [x19, #0x20]
L0053  cbz      x8, L0201
L0054  ldr      x9, [x8, #0x10]
L0055  cbz      x9, L0201
L0056  ldr      x0, [x9, #0x40]
L0057  cbz      x0, L0201
L0058  ldr      w1, [x8, #0x58]
L0059  mov      w5, #1
L0060  mov      w2, wzr
L0061  mov      w3, wzr
L0062  mov      w4, wzr
L0063  mov      x6, xzr
L0064  bl       ActorEntityMgr::GetAllActorsBySide
L0065  cbz      x0, L0197
L0066  ldr      x1, [x19, #0x20]
L0067  mov      w2, #1
L0068  mov      x3, xzr
L0069  bl       BuffFuncHelper::GetSamePlayerActors
L0070  b        L0090
L0071  ldr      x8, [x19, #0x20]
L0072  cbz      x8, L0201
L0073  ldr      x9, [x8, #0x10]
L0074  cbz      x9, L0201
L0075  ldr      x0, [x9, #0x40]
L0076  cbz      x0, L0201
L0077  ldr      w1, [x8, #0x58]
L0078  mov      x2, xzr
L0079  bl       ActorEntityMgr::GetAllEnemyActors
L0080  b        L0090
L0081  ldr      x8, [x19, #0x20]
L0082  cbz      x8, L0201
L0083  ldr      x8, [x8, #0x10]
L0084  cbz      x8, L0201
L0085  ldr      x0, [x8, #0x40]
L0086  cbz      x0, L0201
L0087  mov      w1, wzr
L0088  mov      x2, xzr
L0089  bl       ActorEntityMgr::GetAllActors
L0090  mov      x20, x0
L0091  cbnz     x20, L0175
L0092  b        L0197
L0093  ldr      x8, [x19, #0x20]
L0094  cbz      x8, L0201
L0095  ldr      x9, [x8, #0x10]
L0096  cbz      x9, L0201
L0097  ldr      x0, [x9, #0x40]
L0098  cbz      x0, L0201
L0099  ldr      w1, [x8, #0x58]
L0100  mov      w5, #1
L0101  mov      w2, wzr
L0102  mov      w3, wzr
L0103  mov      w4, wzr
L0104  mov      x6, xzr
L0105  bl       ActorEntityMgr::GetAllActorsBySide
L0106  cbz      x0, L0197
L0107  ldr      x1, [x19, #0x20]
L0108  mov      w2, #1
L0109  mov      x3, xzr
L0110  bl       BuffFuncHelper::GetSamePlayerActors
L0111  cbz      x0, L0201
L0112  adrp     x8, ext_00001
L0113  ldr      x8, [x8, #0xee8]
L0114  ldr      x1, [x19, #0x20]
L0115  mov      x20, x0
L0116  ldr      x2, [x8]
L0117  bl       ext_00115
L0118  b        L0175
L0119  ldr      x9, [x19, #0x20]
L0120  cbz      x9, L0201
L0121  ldr      x9, [x9, #0x90]
L0122  cbz      x9, L0201
L0123  ldr      x9, [x9, #0x28]
L0124  cbz      x9, L0201
L0125  ldr      x21, [x9, #0x40]
L0126  cbz      x21, L0201
L0127  ldr      w22, [x21, #0x18]
L0128  cmp      w22, #1
L0129  b.lt     L0197
L0130  ldr      x0, [x8]
L0131  bl       ext_00004
L0132  ldr      x2, [x20]
L0133  mov      w1, w22
L0134  mov      x20, x0
L0135  bl       ext_00073
L0136  cbz      x20, L0201
L0137  adrp     x8, ext_00137
L0138  ldr      x8, [x8, #0x70]
L0139  mov      x0, x20
L0140  mov      x1, x21
L0141  ldr      x2, [x8]
L0142  bl       ext_00155
L0143  cbnz     x20, L0175
L0144  b        L0197
L0145  ldr      x0, [x8]
L0146  bl       ext_00004
L0147  ldr      x2, [x20]
L0148  mov      w1, #1
L0149  mov      x20, x0
L0150  bl       ext_00073
L0151  cbz      x20, L0201
L0152  adrp     x9, ext_00001
L0153  ldr      x9, [x9, #0xf00]
L0154  ldr      w10, [x20, #0x1c]
L0155  ldr      x1, [x19, #0x20]
L0156  ldr      x8, [x20, #0x10]
L0157  ldr      x9, [x9]
L0158  add      w10, w10, #1
L0159  str      w10, [x20, #0x1c]
L0160  cbz      x8, L0201
L0161  ldrsw    x10, [x20, #0x18]
L0162  ldr      w11, [x8, #0x18]
L0163  cmp      w10, w11
L0164  b.hs     L0170
L0165  add      w9, w10, #1
L0166  add      x8, x8, x10, lsl #3
L0167  str      w9, [x20, #0x18]
L0168  str      x1, [x8, #0x20]
L0169  b        L0175
L0170  ldr      x8, [x9, #0x20]
L0171  mov      x0, x20
L0172  ldr      x8, [x8, #0xc0]
L0173  ldr      x2, [x8, #0x70]
L0174  bl       ext_00075
L0175  ldr      w8, [x20, #0x18]
L0176  cmp      w8, #1
L0177  b.lt     L0197
L0178  adrp     x23, ext_00001
L0179  ldr      x23, [x23, #0xcb8]
L0180  mov      w21, wzr
L0181  ldr      x2, [x23]
L0182  mov      x0, x20
L0183  mov      w1, w21
L0184  bl       ext_00039
L0185  cbz      x0, L0201
L0186  mov      x1, xzr
L0187  mov      x22, x0
L0188  bl       ActorEntity::get_IsWarSoul
L0189  tbnz     w0, #0, L0193
L0190  mov      x0, x19
L0191  mov      x1, x22
L0192  bl       BehaviorRateAddBuff::CheckRateAddBuff
L0193  ldr      w8, [x20, #0x18]
L0194  add      w21, w21, #1
L0195  cmp      w21, w8
L0196  b.lt     L0181
L0197  ldp      x19, x30, [sp, #0x20]
L0198  ldp      x21, x20, [sp, #0x10]
L0199  ldp      x23, x22, [sp], #0x30
L0200  ret
L0201  bl       ext_00011

; 98540  BehaviorRateAddBuff::OnBeAttack(beAttackActor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x20, x0
L0004  bl       BehaviorRateAddBuff::CanTrigger
L0005  tbz      w0, #0, L0011
L0006  mov      x1, x19
L0007  ldp      x19, x30, [sp, #0x10]
L0008  mov      x0, x20
L0009  ldr      x20, [sp], #0x20
L0010  b        BehaviorRateAddBuff::CheckRateAddBuff
L0011  ldp      x19, x30, [sp, #0x10]
L0012  ldr      x20, [sp], #0x20
L0013  ret

; 98541  BehaviorRateAddBuff::OnActorCreate(actorEntity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x80]
L0003  cmp      w8, #1
L0004  b.lt     L0026
L0005  mov      x19, x0
L0006  mov      x20, x1
L0007  bl       BehaviorRateAddBuff::IsThisType
L0008  tbz      w0, #0, L0026
L0009  mov      x0, x19
L0010  mov      x1, x20
L0011  bl       BehaviorRateAddBuff::CheckCDIsOk
L0012  tbz      w0, #0, L0026
L0013  cbz      x20, L0029
L0014  ldr      x0, [x20, #0xa0]
L0015  cbz      x0, L0029
L0016  ldr      x2, [x19, #0x20]
L0017  ldr      w1, [x19, #0x80]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      w6, #1
L0020  mov      w3, wzr
L0021  mov      w4, wzr
L0022  mov      w5, wzr
L0023  mov      x7, xzr
L0024  ldr      x20, [sp], #0x20
L0025  b        BuffManger::AddBuff
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x20, [sp], #0x20
L0028  ret
L0029  bl       ext_00011

; 98542  BehaviorRateAddBuff::OnActorRelive(actor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x80]
L0003  cmp      w8, #1
L0004  b.lt     L0023
L0005  cbz      x1, L0026
L0006  mov      x19, x0
L0007  mov      x0, x1
L0008  mov      x1, xzr
L0009  bl       ActorEntity::get_ActorID
L0010  ldr      x8, [x19, #0x20]
L0011  cbz      x8, L0026
L0012  mov      w20, w0
L0013  mov      x0, x8
L0014  mov      x1, xzr
L0015  bl       ActorEntity::get_ActorID
L0016  cmp      w20, w0
L0017  b.ne     L0023
L0018  mov      x0, x19
L0019  ldp      x19, x30, [sp, #0x10]
L0020  mov      w1, #1
L0021  ldr      x20, [sp], #0x20
L0022  b        BehaviorRateAddBuff::AddOrRemoveInCDOKBuff
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 98543  BehaviorRateAddBuff::OnChangeHero(sourceEntity, targetEntity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0037
L0003  mov      x19, x0
L0004  ldr      x0, [x1, #0xa0]
L0005  cbz      x0, L0037
L0006  ldr      w1, [x19, #0x80]
L0007  mov      x20, x2
L0008  mov      x2, xzr
L0009  bl       BuffManger::RmvBuff
L0010  ldr      w8, [x19, #0x80]
L0011  cmp      w8, #1
L0012  b.lt     L0034
L0013  mov      x0, x19
L0014  mov      x1, x20
L0015  bl       BehaviorRateAddBuff::IsThisType
L0016  tbz      w0, #0, L0034
L0017  mov      x0, x19
L0018  mov      x1, x20
L0019  bl       BehaviorRateAddBuff::CheckCDIsOk
L0020  tbz      w0, #0, L0034
L0021  cbz      x20, L0037
L0022  ldr      x0, [x20, #0xa0]
L0023  cbz      x0, L0037
L0024  ldr      x2, [x19, #0x20]
L0025  ldr      w1, [x19, #0x80]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      w6, #1
L0028  mov      w3, wzr
L0029  mov      w4, wzr
L0030  mov      w5, wzr
L0031  mov      x7, xzr
L0032  ldr      x20, [sp], #0x20
L0033  b        BuffManger::AddBuff
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 98544  BehaviorRateAddBuff::OnActorDie(actor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x38]
L0003  mov      x19, x0
L0004  mov      x20, x1
L0005  cmp      w8, #4
L0006  b.ne     L0014
L0007  mov      x0, x19
L0008  mov      x1, x20
L0009  bl       BehaviorRateAddBuff::CanTrigger
L0010  tbz      w0, #0, L0014
L0011  mov      x0, x19
L0012  mov      x1, x20
L0013  bl       BehaviorRateAddBuff::CheckRateAddBuff
L0014  ldr      w8, [x19, #0x80]
L0015  cmp      w8, #1
L0016  b.lt     L0034
L0017  cbz      x20, L0037
L0018  mov      x0, x20
L0019  mov      x1, xzr
L0020  bl       ActorEntity::get_ActorID
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0037
L0023  mov      w20, w0
L0024  mov      x0, x8
L0025  mov      x1, xzr
L0026  bl       ActorEntity::get_ActorID
L0027  cmp      w20, w0
L0028  b.ne     L0034
L0029  mov      x0, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w1, wzr
L0032  ldr      x20, [sp], #0x20
L0033  b        BehaviorRateAddBuff::AddOrRemoveInCDOKBuff
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011

; 98545  BehaviorRateAddBuff::OnHpChange(actorEntity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc75]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc75]
L0013  mov      x0, x20
L0014  mov      x1, x19
L0015  bl       BehaviorRateAddBuff::CanTrigger
L0016  tbz      w0, #0, L0039
L0017  cbz      x19, L0043
L0018  ldr      x8, [x19, #0x188]
L0019  cbz      x8, L0043
L0020  adrp     x9, ext_00001
L0021  ldr      x9, [x9, #0x698]
L0022  ldr      x21, [x8, #0x50]
L0023  ldr      x22, [x20, #0x78]
L0024  ldr      x0, [x9]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      x0, x21
L0029  mov      x1, x22
L0030  mov      x2, xzr
L0031  bl       FP::op_LessThanOrEqual
L0032  tbz      w0, #0, L0039
L0033  mov      x0, x20
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  b        BehaviorRateAddBuff::CheckRateAddBuff
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldr      x22, [sp], #0x30
L0042  ret
L0043  bl       ext_00011

; 98546  BehaviorRateAddBuff::OnShieldChange(actorEntity, nowValue)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0xc76]
L0005  mov      x21, x3
L0006  mov      x22, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa50]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0xc76]
L0015  mov      x0, x20
L0016  mov      x1, x19
L0017  bl       BehaviorRateAddBuff::CanTrigger
L0018  tbz      w0, #0, L0039
L0019  adrp     x23, ext_00001
L0020  ldr      x23, [x23, #0xa50]
L0021  ldr      x0, [x23]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x23]
L0026  ldr      x8, [x0, #0xb8]
L0027  mov      x0, x22
L0028  mov      x1, x21
L0029  mov      x4, xzr
L0030  ldp      x2, x3, [x8]
L0031  bl       Int128::op_GreaterThan
L0032  tbz      w0, #0, L0039
L0033  mov      x0, x20
L0034  mov      x1, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  b        BehaviorRateAddBuff::CheckRateAddBuff
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  ldp      x23, x22, [sp], #0x30
L0042  ret

; 98547  BehaviorRateAddBuff::CanTrigger(actorEntity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x20]
L0004  cbz      x0, L0038
L0005  mov      x20, x1
L0006  mov      x1, xzr
L0007  bl       ActorEntity::get_IsDied
L0008  tbnz     w0, #0, L0034
L0009  ldr      x8, [x19, #0x20]
L0010  cbz      x8, L0038
L0011  ldrb     w8, [x8, #0x89]
L0012  cbz      w8, L0034
L0013  cbz      x20, L0038
L0014  mov      x0, x20
L0015  mov      x1, xzr
L0016  bl       ActorEntity::get_IsDoor
L0017  tbz      w0, #0, L0021
L0018  ldr      w8, [x19, #0x3c]
L0019  cmp      w8, #6
L0020  b.ne     L0034
L0021  mov      x0, x20
L0022  mov      x1, xzr
L0023  bl       ActorEntity::get_IsWarSoul
L0024  tbnz     w0, #0, L0034
L0025  mov      x0, x19
L0026  mov      x1, x20
L0027  bl       BehaviorRateAddBuff::CheckCDIsOk
L0028  tbz      w0, #0, L0034
L0029  mov      x0, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      x1, x20
L0032  ldr      x20, [sp], #0x20
L0033  b        BehaviorRateAddBuff::IsThisType
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w0, wzr
L0036  ldr      x20, [sp], #0x20
L0037  ret
L0038  bl       ext_00011

; 98548  BehaviorRateAddBuff::GetAddBuffTargetList(triggerActor)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0xc77]
L0005  mov      x20, x1
L0006  mov      x21, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xf00]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf18]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xea8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0xc77]
L0019  ldr      w9, [x21, #0x40]
L0020  cmp      w9, #2
L0021  b.eq     L0053
L0022  adrp     x8, ext_00001
L0023  adrp     x19, ext_00001
L0024  adrp     x22, ext_00001
L0025  ldr      x8, [x8, #0xea8]
L0026  ldr      x19, [x19, #0xf18]
L0027  ldr      x22, [x22, #0xf00]
L0028  cmp      w9, #1
L0029  b.ne     L0065
L0030  ldr      x0, [x8]
L0031  bl       ext_00004
L0032  ldr      x2, [x19]
L0033  mov      w1, #1
L0034  mov      x19, x0
L0035  bl       ext_00073
L0036  cbz      x19, L0101
L0037  ldr      w10, [x19, #0x1c]
L0038  ldr      x1, [x21, #0x20]
L0039  ldr      x8, [x19, #0x10]
L0040  ldr      x9, [x22]
L0041  add      w10, w10, #1
L0042  str      w10, [x19, #0x1c]
L0043  cbz      x8, L0101
L0044  ldrsw    x10, [x19, #0x18]
L0045  ldr      w11, [x8, #0x18]
L0046  cmp      w10, w11
L0047  b.hs     L0087
L0048  add      w9, w10, #1
L0049  add      x8, x8, x10, lsl #3
L0050  str      w9, [x19, #0x18]
L0051  str      x1, [x8, #0x20]
L0052  b        L0096
L0053  ldr      x8, [x21, #0x20]
L0054  cbz      x8, L0101
L0055  ldr      x9, [x8, #0x10]
L0056  cbz      x9, L0101
L0057  ldr      x0, [x9, #0x40]
L0058  cbz      x0, L0101
L0059  ldr      w1, [x8, #0x58]
L0060  ldp      x19, x30, [sp, #0x20]
L0061  ldp      x21, x20, [sp, #0x10]
L0062  mov      x2, xzr
L0063  ldr      x22, [sp], #0x30
L0064  b        ActorEntityMgr::GetAllEnemyActors
L0065  ldr      x0, [x8]
L0066  bl       ext_00004
L0067  ldr      x2, [x19]
L0068  mov      w1, #1
L0069  mov      x19, x0
L0070  bl       ext_00073
L0071  cbz      x19, L0101
L0072  ldr      w10, [x19, #0x1c]
L0073  ldr      x8, [x19, #0x10]
L0074  ldr      x9, [x22]
L0075  add      w10, w10, #1
L0076  str      w10, [x19, #0x1c]
L0077  cbz      x8, L0101
L0078  ldrsw    x10, [x19, #0x18]
L0079  ldr      w11, [x8, #0x18]
L0080  cmp      w10, w11
L0081  b.hs     L0090
L0082  add      w9, w10, #1
L0083  add      x8, x8, x10, lsl #3
L0084  str      w9, [x19, #0x18]
L0085  str      x20, [x8, #0x20]
L0086  b        L0096
L0087  ldr      x8, [x9, #0x20]
L0088  mov      x0, x19
L0089  b        L0093
L0090  ldr      x8, [x9, #0x20]
L0091  mov      x0, x19
L0092  mov      x1, x20
L0093  ldr      x8, [x8, #0xc0]
L0094  ldr      x2, [x8, #0x70]
L0095  bl       ext_00075
L0096  mov      x0, x19
L0097  ldp      x19, x30, [sp, #0x20]
L0098  ldp      x21, x20, [sp, #0x10]
L0099  ldr      x22, [sp], #0x30
L0100  ret
L0101  bl       ext_00011

; 98549  BehaviorRateAddBuff::CheckCDIsOk(actorEntity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xc78]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0x1c8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xc78]
L0018  ldr      x0, [x21]
L0019  str      xzr, [sp, #8]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x21]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [sp, #8]
L0027  cbz      x20, L0071
L0028  ldr      x8, [x19, #0x10]
L0029  cbz      x8, L0071
L0030  ldr      x0, [x20, #0x108]
L0031  cbz      x0, L0071
L0032  adrp     x9, ext_00191
L0033  ldr      x9, [x9, #0x1c8]
L0034  ldr      w1, [x8, #0x14]
L0035  add      x2, sp, #8
L0036  ldr      x3, [x9]
L0037  bl       ext_00197
L0038  ldr      x8, [x21]
L0039  ldr      x0, [sp, #8]
L0040  mov      x2, xzr
L0041  ldr      x8, [x8, #0xb8]
L0042  ldr      x1, [x8, #0x30]
L0043  bl       FP::op_Equality
L0044  tbz      w0, #0, L0047
L0045  mov      w0, #1
L0046  b        L0066
L0047  ldr      x8, [x19, #0x20]
L0048  cbz      x8, L0071
L0049  ldr      x8, [x8, #0x10]
L0050  cbz      x8, L0071
L0051  ldr      x0, [x21]
L0052  ldr      x20, [x8, #0x20]
L0053  ldr      x21, [sp, #8]
L0054  ldr      x19, [x19, #0x48]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  mov      x0, x21
L0059  mov      x1, x19
L0060  mov      x2, xzr
L0061  bl       FP::op_Addition
L0062  mov      x1, x0
L0063  mov      x0, x20
L0064  mov      x2, xzr
L0065  bl       FP::op_GreaterThanOrEqual
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  and      w0, w0, #1
L0069  ldr      x22, [sp], #0x30
L0070  ret
L0071  bl       ext_00011

; 98550  BehaviorRateAddBuff::IsThisType(actorEntity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0078
L0003  mov      x19, x1
L0004  mov      x20, x0
L0005  mov      x0, x1
L0006  mov      x1, xzr
L0007  bl       ActorEntity::get_IsWarSoul
L0008  tbz      w0, #0, L0011
L0009  mov      w0, wzr
L0010  b        L0075
L0011  ldr      w8, [x20, #0x3c]
L0012  sub      w8, w8, #1
L0013  cmp      w8, #5
L0014  b.hi     L0074
L0015  adrp     x9, ext_00114
L0016  add      x9, x9, #0xb74
L0017  adr      x10, L0021
L0018  ldrb     w11, [x9, x8]
L0019  add      x10, x10, x11, lsl #2
L0020  br       x10
L0021  ldr      x8, [x20, #0x20]
L0022  cbz      x8, L0078
L0023  ldr      w9, [x19, #0x58]
L0024  ldr      w10, [x8, #0x58]
L0025  cmp      w9, w10
L0026  b.ne     L0009
L0027  ldr      x9, [x19, #0x90]
L0028  cbz      x9, L0074
L0029  ldr      x8, [x8, #0x90]
L0030  cbnz     x8, L0065
L0031  b        L0074
L0032  ldr      x1, [x20, #0x20]
L0033  cbz      x1, L0078
L0034  ldr      w8, [x19, #0x58]
L0035  ldr      w9, [x1, #0x58]
L0036  cmp      w8, w9
L0037  b.ne     L0009
L0038  ldr      x8, [x19, #0x90]
L0039  cbz      x8, L0044
L0040  ldr      x9, [x1, #0x90]
L0041  cbz      x9, L0044
L0042  cmp      x8, x9
L0043  b.ne     L0009
L0044  ldr      x8, [x19]
L0045  mov      x0, x19
L0046  ldp      x9, x2, [x8, #0x138]
L0047  blr      x9
L0048  tbnz     w0, #0, L0009
L0049  b        L0074
L0050  ldr      x8, [x20, #0x20]
L0051  cbz      x8, L0078
L0052  ldr      w9, [x19, #0x58]
L0053  ldr      w8, [x8, #0x58]
L0054  cmp      w9, w8
L0055  b.eq     L0009
L0056  b        L0074
L0057  mov      x0, x19
L0058  mov      x1, xzr
L0059  bl       ActorEntity::get_IsHero
L0060  tbz      w0, #0, L0009
L0061  ldr      x8, [x20, #0x20]
L0062  cbz      x8, L0078
L0063  ldr      x9, [x19, #0x90]
L0064  ldr      x8, [x8, #0x90]
L0065  cmp      x9, x8
L0066  b.ne     L0009
L0067  b        L0074
L0068  ldr      x8, [x19]
L0069  ldr      x1, [x20, #0x20]
L0070  mov      x0, x19
L0071  ldp      x9, x2, [x8, #0x138]
L0072  blr      x9
L0073  tbz      w0, #0, L0009
L0074  mov      w0, #1
L0075  ldp      x19, x30, [sp, #0x10]
L0076  ldr      x20, [sp], #0x20
L0077  ret
L0078  bl       ext_00011

; 98551  BehaviorRateAddBuff::CheckRateAddBuff(actorEntity)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xc79]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0x198]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xaa0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xc79]
L0026  cbz      x20, L0185
L0027  mov      x0, x20
L0028  mov      x1, xzr
L0029  bl       ActorEntity::get_IsWarSoul
L0030  tbnz     w0, #0, L0180
L0031  ldr      x8, [x19, #0x20]
L0032  cbz      x8, L0185
L0033  ldr      x8, [x8, #0x188]
L0034  cbz      x8, L0185
L0035  ldr      x0, [x8, #0x28]
L0036  cbz      x0, L0185
L0037  ldr      w1, [x19, #0x58]
L0038  adrp     x24, ext_00001
L0039  ldr      x24, [x24, #0x698]
L0040  bl       ActorAttrData::GetAttr
L0041  ldr      x8, [x24]
L0042  ldr      x21, [x19, #0x60]
L0043  mov      x22, x0
L0044  ldr      w9, [x8, #0xe0]
L0045  cbnz     w9, L0048
L0046  mov      x0, x8
L0047  bl       ext_00016
L0048  mov      x0, x22
L0049  mov      x1, x21
L0050  mov      x2, xzr
L0051  bl       FP::op_Multiply
L0052  ldr      x8, [x19, #0x50]
L0053  mov      x1, x0
L0054  mov      x2, xzr
L0055  mov      x0, x8
L0056  bl       FP::op_Addition
L0057  ldr      x8, [x24]
L0058  mov      x21, x0
L0059  mov      x2, xzr
L0060  ldr      x9, [x8, #0xb8]
L0061  ldr      x8, [x19, #0x68]
L0062  ldr      x1, [x9, #0x30]
L0063  mov      x0, x8
L0064  bl       FP::op_GreaterThan
L0065  tbz      w0, #0, L0086
L0066  ldr      x0, [x24]
L0067  adrp     x22, ext_00001
L0068  ldr      w8, [x0, #0xe0]
L0069  ldr      x22, [x22, #0xaa0]
L0070  cbnz     w8, L0073
L0071  bl       ext_00016
L0072  ldr      x0, [x24]
L0073  ldr      x8, [x0, #0xb8]
L0074  ldr      x0, [x22]
L0075  ldr      x23, [x19, #0x68]
L0076  ldr      x22, [x8, #0x30]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  mov      x0, x21
L0081  mov      x1, x22
L0082  mov      x2, x23
L0083  mov      x3, xzr
L0084  bl       TSMath::Clamp
L0085  mov      x21, x0
L0086  ldr      x8, [x19, #0x20]
L0087  cbz      x8, L0185
L0088  ldr      x8, [x8, #0x10]
L0089  cbz      x8, L0185
L0090  ldr      x0, [x8, #0x30]
L0091  cbz      x0, L0185
L0092  mov      x1, xzr
L0093  bl       TSRandom::Next01
L0094  ldr      x8, [x24]
L0095  mov      x22, x0
L0096  ldr      w9, [x8, #0xe0]
L0097  cbnz     w9, L0100
L0098  mov      x0, x8
L0099  bl       ext_00016
L0100  mov      x0, x21
L0101  mov      x1, x22
L0102  mov      x2, xzr
L0103  bl       FP::op_LessThan
L0104  tbnz     w0, #0, L0180
L0105  mov      x0, x19
L0106  mov      x1, x20
L0107  bl       BehaviorRateAddBuff::GetAddBuffTargetList
L0108  cbz      x0, L0180
L0109  ldr      w8, [x0, #0x18]
L0110  mov      x20, x0
L0111  cmp      w8, #1
L0112  b.lt     L0180
L0113  adrp     x23, ext_00001
L0114  adrp     x24, ext_00191
L0115  ldr      x23, [x23, #0xcb8]
L0116  ldr      x24, [x24, #0x198]
L0117  mov      w21, wzr
L0118  ldr      x2, [x23]
L0119  mov      x0, x20
L0120  mov      w1, w21
L0121  bl       ext_00039
L0122  mov      x1, xzr
L0123  mov      x2, xzr
L0124  mov      x22, x0
L0125  bl       ActorEntity::op_Equality
L0126  tbnz     w0, #0, L0176
L0127  cbz      x22, L0185
L0128  mov      x0, x22
L0129  mov      x1, xzr
L0130  bl       ActorEntity::get_IsWarSoul
L0131  tbnz     w0, #0, L0176
L0132  ldr      x8, [x19, #0x10]
L0133  cbz      x8, L0185
L0134  ldr      x9, [x19, #0x20]
L0135  cbz      x9, L0185
L0136  ldr      x9, [x9, #0x10]
L0137  cbz      x9, L0185
L0138  ldr      x0, [x22, #0x108]
L0139  cbz      x0, L0185
L0140  ldr      w1, [x8, #0x14]
L0141  ldr      x2, [x9, #0x20]
L0142  ldr      x3, [x24]
L0143  bl       ext_00198
L0144  ldr      x0, [x22, #0xa0]
L0145  cbz      x0, L0185
L0146  ldr      x2, [x19, #0x20]
L0147  ldr      w1, [x19, #0x70]
L0148  mov      w3, wzr
L0149  mov      w4, wzr
L0150  mov      w5, wzr
L0151  mov      w6, wzr
L0152  mov      x7, xzr
L0153  bl       BuffManger::AddBuff
L0154  ldr      x0, [x22, #0xa0]
L0155  cbz      x0, L0185
L0156  ldr      x2, [x19, #0x20]
L0157  ldr      w1, [x19, #0x74]
L0158  mov      w3, wzr
L0159  mov      w4, wzr
L0160  mov      w5, wzr
L0161  mov      w6, wzr
L0162  mov      x7, xzr
L0163  bl       BuffManger::AddBuff
L0164  ldr      x0, [x22, #0xa0]
L0165  cbz      x0, L0185
L0166  ldr      w1, [x19, #0x80]
L0167  mov      x2, xzr
L0168  bl       BuffManger::RmvBuff
L0169  ldr      x8, [x19, #0x20]
L0170  mov      x0, x22
L0171  mov      x3, xzr
L0172  str      x8, [x22, #0x128]
L0173  ldr      x1, [x19, #0x48]
L0174  ldr      w2, [x19, #0x80]
L0175  bl       ActorEntity::SomeTimeAddBuff58InCDOKBuff
L0176  ldr      w8, [x20, #0x18]
L0177  add      w21, w21, #1
L0178  cmp      w21, w8
L0179  b.lt     L0118
L0180  ldp      x19, x30, [sp, #0x30]
L0181  ldp      x21, x20, [sp, #0x20]
L0182  ldp      x23, x22, [sp, #0x10]
L0183  ldr      x24, [sp], #0x40
L0184  ret
L0185  bl       ext_00011

; 98552  BehaviorRateAddBuff::AddOrRemoveInCDOKBuff(isAdd)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xc7a]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0032
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xf00]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xee8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xf18]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xea0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xcb0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xcb8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xea8]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x21, #0xc7a]
L0032  ldr      w8, [x20, #0x80]
L0033  cmp      w8, #1
L0034  b.lt     L0165
L0035  adrp     x22, ext_00001
L0036  ldr      x22, [x22, #0xea8]
L0037  adrp     x21, ext_00001
L0038  ldr      x0, [x22]
L0039  ldr      x21, [x21, #0xea0]
L0040  bl       ext_00004
L0041  ldr      x1, [x21]
L0042  mov      x21, x0
L0043  bl       ext_00055
L0044  ldr      w8, [x20, #0x3c]
L0045  sub      w8, w8, #1
L0046  cmp      w8, #5
L0047  b.hi     L0120
L0048  adrp     x9, ext_00114
L0049  add      x9, x9, #0xb63
L0050  adr      x10, L0054
L0051  ldrb     w11, [x9, x8]
L0052  add      x10, x10, x11, lsl #2
L0053  br       x10
L0054  ldr      x8, [x20, #0x20]
L0055  cbz      x8, L0203
L0056  ldr      x9, [x8, #0x10]
L0057  cbz      x9, L0203
L0058  ldr      x0, [x9, #0x40]
L0059  cbz      x0, L0203
L0060  ldr      w1, [x8, #0x58]
L0061  mov      w5, #1
L0062  mov      w2, wzr
L0063  mov      w3, wzr
L0064  b        L0116
L0065  ldr      x8, [x20, #0x20]
L0066  cbz      x8, L0203
L0067  ldr      x9, [x8, #0x10]
L0068  cbz      x9, L0203
L0069  ldr      x0, [x9, #0x40]
L0070  cbz      x0, L0203
L0071  ldr      w1, [x8, #0x58]
L0072  mov      x2, xzr
L0073  bl       ActorEntityMgr::GetAllEnemyActors
L0074  b        L0119
L0075  ldr      x8, [x20, #0x20]
L0076  cbz      x8, L0203
L0077  ldr      x8, [x8, #0x10]
L0078  cbz      x8, L0203
L0079  ldr      x0, [x8, #0x40]
L0080  cbz      x0, L0203
L0081  mov      w1, wzr
L0082  mov      x2, xzr
L0083  bl       ActorEntityMgr::GetAllActors
L0084  b        L0119
L0085  ldr      x8, [x20, #0x20]
L0086  cbz      x8, L0203
L0087  ldr      x9, [x8, #0x10]
L0088  cbz      x9, L0203
L0089  ldr      x0, [x9, #0x40]
L0090  cbz      x0, L0203
L0091  ldr      w1, [x8, #0x58]
L0092  mov      w2, #1
L0093  mov      w5, #1
L0094  mov      w3, wzr
L0095  mov      w4, wzr
L0096  mov      x6, xzr
L0097  bl       ActorEntityMgr::GetAllActorsBySide
L0098  cbz      x0, L0203
L0099  adrp     x8, ext_00001
L0100  ldr      x8, [x8, #0xee8]
L0101  ldr      x1, [x20, #0x20]
L0102  mov      x21, x0
L0103  ldr      x2, [x8]
L0104  bl       ext_00115
L0105  b        L0121
L0106  ldr      x8, [x20, #0x20]
L0107  cbz      x8, L0203
L0108  ldr      x9, [x8, #0x10]
L0109  cbz      x9, L0203
L0110  ldr      x0, [x9, #0x40]
L0111  cbz      x0, L0203
L0112  ldr      w1, [x8, #0x58]
L0113  mov      w3, #1
L0114  mov      w5, #1
L0115  mov      w2, wzr
L0116  mov      w4, wzr
L0117  mov      x6, xzr
L0118  bl       ActorEntityMgr::GetAllActorsBySide
L0119  mov      x21, x0
L0120  cbz      x21, L0165
L0121  ldr      w8, [x21, #0x18]
L0122  cmp      w8, #1
L0123  b.lt     L0165
L0124  ldr      x1, [x20, #0x20]
L0125  mov      w2, #1
L0126  mov      x0, x21
L0127  mov      x3, xzr
L0128  bl       BuffFuncHelper::GetSamePlayerActors
L0129  cbz      x0, L0203
L0130  ldr      w8, [x0, #0x18]
L0131  mov      x21, x0
L0132  cmp      w8, #1
L0133  b.lt     L0165
L0134  adrp     x24, ext_00001
L0135  ldr      x24, [x24, #0xcb8]
L0136  mov      w22, wzr
L0137  ldr      x2, [x24]
L0138  mov      x0, x21
L0139  mov      w1, w22
L0140  bl       ext_00039
L0141  cbz      x0, L0203
L0142  mov      x1, xzr
L0143  mov      x23, x0
L0144  bl       ActorEntity::get_IsWarSoul
L0145  tbnz     w0, #0, L0161
L0146  ldr      x0, [x23, #0xa0]
L0147  ldr      w1, [x20, #0x80]
L0148  tbz      w19, #0, L0158
L0149  cbz      x0, L0203
L0150  ldr      x2, [x20, #0x20]
L0151  mov      w6, #1
L0152  mov      w3, wzr
L0153  mov      w4, wzr
L0154  mov      w5, wzr
L0155  mov      x7, xzr
L0156  bl       BuffManger::AddBuff
L0157  b        L0161
L0158  cbz      x0, L0203
L0159  mov      x2, xzr
L0160  bl       BuffManger::RmvBuff
L0161  ldr      w8, [x21, #0x18]
L0162  add      w22, w22, #1
L0163  cmp      w22, w8
L0164  b.lt     L0137
L0165  ldp      x19, x30, [sp, #0x30]
L0166  ldp      x21, x20, [sp, #0x20]
L0167  ldp      x23, x22, [sp, #0x10]
L0168  ldr      x24, [sp], #0x40
L0169  ret
L0170  ldr      x0, [x22]
L0171  adrp     x21, ext_00001
L0172  ldr      x21, [x21, #0xf18]
L0173  bl       ext_00004
L0174  ldr      x2, [x21]
L0175  mov      w1, #1
L0176  mov      x21, x0
L0177  bl       ext_00073
L0178  cbz      x21, L0203
L0179  adrp     x9, ext_00001
L0180  ldr      x9, [x9, #0xf00]
L0181  ldr      w10, [x21, #0x1c]
L0182  ldr      x1, [x20, #0x20]
L0183  ldr      x8, [x21, #0x10]
L0184  ldr      x9, [x9]
L0185  add      w10, w10, #1
L0186  str      w10, [x21, #0x1c]
L0187  cbz      x8, L0203
L0188  ldrsw    x10, [x21, #0x18]
L0189  ldr      w11, [x8, #0x18]
L0190  cmp      w10, w11
L0191  b.hs     L0197
L0192  add      w9, w10, #1
L0193  add      x8, x8, x10, lsl #3
L0194  str      w9, [x21, #0x18]
L0195  str      x1, [x8, #0x20]
L0196  b        L0121
L0197  ldr      x8, [x9, #0x20]
L0198  mov      x0, x21
L0199  ldr      x8, [x8, #0xc0]
L0200  ldr      x2, [x8, #0x70]
L0201  bl       ext_00075
L0202  b        L0121
L0203  bl       ext_00011

; 98553  BehaviorRateAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
