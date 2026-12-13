; 98949  FriendDieThenReviveAndAddBuff::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd74]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd74]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0051
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0051
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cmp      w8, #2
L0023  b.ls     L0052
L0024  add      x0, x20, #0x30
L0025  mov      x1, xzr
L0026  bl       FP::AsInt
L0027  ldr      x8, [x19, #0x18]
L0028  str      w0, [x19, #0x38]
L0029  cbz      x8, L0051
L0030  ldr      x8, [x8, #0x18]
L0031  cbz      x8, L0051
L0032  ldr      w9, [x8, #0x18]
L0033  cmp      w9, #3
L0034  b.ls     L0052
L0035  add      x0, x8, #0x38
L0036  mov      x1, xzr
L0037  bl       FP::AsInt
L0038  ldr      x8, [x19, #0x18]
L0039  str      w0, [x19, #0x3c]
L0040  cbz      x8, L0051
L0041  ldr      x8, [x8, #0x18]
L0042  cbz      x8, L0051
L0043  ldr      w9, [x8, #0x18]
L0044  cmp      w9, #4
L0045  b.ls     L0052
L0046  ldr      x8, [x8, #0x40]
L0047  str      x8, [x19, #0x40]
L0048  ldp      x19, x30, [sp, #0x10]
L0049  ldr      x20, [sp], #0x20
L0050  ret
L0051  bl       ext_00011
L0052  bl       ext_00012

; 98950  FriendDieThenReviveAndAddBuff::IsFriend(actorEntity)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x1, L0018
L0002  ldrb     w8, [x1, #0x89]
L0003  mov      x19, x1
L0004  cbz      w8, L0011
L0005  mov      x0, x19
L0006  mov      x1, xzr
L0007  bl       ActorEntity::get_IsHero
L0008  tbz      w0, #0, L0014
L0009  mov      w0, #1
L0010  b        L0012
L0011  mov      w0, wzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret
L0014  mov      x0, x19
L0015  mov      x1, xzr
L0016  ldp      x19, x30, [sp], #0x10
L0017  b        ActorEntity::get_IsWarPartner
L0018  bl       ext_00011

; 98951  FriendDieThenReviveAndAddBuff::CanHelp(beHelpActorEntity)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xd75]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0038
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x80]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x90]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xf00]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xf18]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xea8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0x98]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x21, #0xd75]
L0038  ldr      x0, [x19, #0x20]
L0039  cbz      x0, L0237
L0040  mov      x1, xzr
L0041  bl       ActorEntity::get_IsDied
L0042  tbz      w0, #0, L0045
L0043  mov      w0, wzr
L0044  b        L0232
L0045  ldr      w8, [x19, #0x38]
L0046  cbnz     w8, L0051
L0047  mov      x1, x20
L0048  bl       FriendDieThenReviveAndAddBuff::IsFriend
L0049  tbz      w0, #0, L0043
L0050  ldr      w8, [x19, #0x38]
L0051  cmp      w8, #1
L0052  b.ne     L0058
L0053  cbz      x20, L0237
L0054  mov      x0, x20
L0055  mov      x1, xzr
L0056  bl       ActorEntity::get_IsInBattleHero
L0057  tbz      w0, #0, L0043
L0058  adrp     x25, ext_00001
L0059  ldr      x25, [x25, #0x698]
L0060  ldr      x21, [x19, #0x40]
L0061  ldr      x0, [x25]
L0062  ldr      w8, [x0, #0xe0]
L0063  cbnz     w8, L0066
L0064  bl       ext_00016
L0065  ldr      x0, [x25]
L0066  ldr      x8, [x0, #0xb8]
L0067  mov      x0, x21
L0068  mov      x2, xzr
L0069  ldr      x1, [x8, #0x58]
L0070  bl       FP::op_GreaterThanOrEqual
L0071  tbz      w0, #0, L0163
L0072  adrp     x8, ext_00241
L0073  ldr      x8, [x8, #0x80]
L0074  adrp     x22, ext_00001
L0075  adrp     x23, ext_00001
L0076  ldr      x0, [x8]
L0077  ldr      x22, [x22, #0xea8]
L0078  ldr      x23, [x23, #0xf18]
L0079  bl       ext_00004
L0080  mov      x1, xzr
L0081  mov      x21, x0
L0082  bl       ext_00015
L0083  ldr      x0, [x22]
L0084  bl       ext_00004
L0085  ldr      x2, [x23]
L0086  mov      w1, #1
L0087  mov      x22, x0
L0088  bl       ext_00073
L0089  cbz      x22, L0237
L0090  adrp     x9, ext_00001
L0091  ldr      x9, [x9, #0xf00]
L0092  ldr      w10, [x22, #0x1c]
L0093  ldr      x8, [x22, #0x10]
L0094  ldr      x9, [x9]
L0095  add      w10, w10, #1
L0096  str      w10, [x22, #0x1c]
L0097  cbz      x8, L0237
L0098  ldrsw    x10, [x22, #0x18]
L0099  ldr      w11, [x8, #0x18]
L0100  cmp      w10, w11
L0101  b.hs     L0108
L0102  add      w9, w10, #1
L0103  add      x8, x8, x10, lsl #3
L0104  str      w9, [x22, #0x18]
L0105  str      x20, [x8, #0x20]
L0106  cbnz     x21, L0115
L0107  b        L0237
L0108  ldr      x8, [x9, #0x20]
L0109  mov      x0, x22
L0110  mov      x1, x20
L0111  ldr      x8, [x8, #0xc0]
L0112  ldr      x2, [x8, #0x70]
L0113  bl       ext_00075
L0114  cbz      x21, L0237
L0115  str      x22, [x21, #0x10]
L0116  ldr      w8, [x19, #0x3c]
L0117  str      w8, [x21, #0x18]
L0118  ldr      x0, [x19, #0x20]
L0119  cbz      x0, L0237
L0120  mov      w1, #0x74
L0121  mov      w3, #1
L0122  mov      x2, x21
L0123  mov      w4, wzr
L0124  mov      x5, xzr
L0125  bl       Entity::SendVisualEvent
L0126  mov      x0, x19
L0127  mov      x1, xzr
L0128  bl       BuffBaseFunc::get_Context
L0129  cbz      x0, L0237
L0130  ldr      x0, [x0, #0x58]
L0131  cbz      x0, L0237
L0132  add      x21, x19, #0x48
L0133  mov      x1, x21
L0134  mov      x2, xzr
L0135  bl       FTimerMgr::DestroyTimer
L0136  mov      x0, x19
L0137  mov      x1, xzr
L0138  bl       BuffBaseFunc::get_Context
L0139  cbz      x0, L0237
L0140  adrp     x8, ext_00023
L0141  ldr      x8, [x8, #0xb28]
L0142  ldr      x23, [x0, #0x58]
L0143  adrp     x24, ext_00241
L0144  ldr      x22, [x19, #0x40]
L0145  ldr      x0, [x8]
L0146  ldr      x24, [x24, #0x90]
L0147  bl       ext_00004
L0148  ldr      x2, [x24]
L0149  mov      x1, x19
L0150  mov      x3, xzr
L0151  mov      x24, x0
L0152  bl       ext_00024
L0153  cbz      x23, L0237
L0154  adrp     x8, ext_00241
L0155  ldr      x8, [x8, #0x98]
L0156  mov      x0, x23
L0157  mov      x2, x22
L0158  mov      x3, x24
L0159  ldr      x1, [x8]
L0160  mov      x4, xzr
L0161  bl       FTimerMgr::CreateOnceTimer
L0162  str      x0, [x21]
L0163  ldr      x8, [x19, #0x18]
L0164  cbz      x8, L0237
L0165  ldr      x8, [x8, #0x18]
L0166  cbz      x8, L0237
L0167  ldr      w9, [x8, #0x18]
L0168  cbz      w9, L0238
L0169  ldr      x0, [x25]
L0170  ldr      x21, [x8, #0x20]
L0171  ldr      w9, [x0, #0xe0]
L0172  cbnz     w9, L0174
L0173  bl       ext_00016
L0174  mov      w0, #0x2710
L0175  mov      x1, xzr
L0176  bl       FP::op_Implicit
L0177  mov      x1, x0
L0178  mov      x0, x21
L0179  mov      x2, xzr
L0180  bl       FP::op_Division
L0181  cbz      x20, L0237
L0182  ldr      x21, [x20, #0x188]
L0183  cbz      x21, L0237
L0184  adrp     x24, ext_00001
L0185  ldr      x24, [x24, #0xa50]
L0186  mov      x22, x0
L0187  mov      x0, x21
L0188  mov      x1, xzr
L0189  bl       ActorData::get_SingleHpRealMaxHp
L0190  mov      x23, x0
L0191  ldr      x0, [x24]
L0192  mov      x24, x1
L0193  ldr      w8, [x0, #0xe0]
L0194  cbnz     w8, L0196
L0195  bl       ext_00016
L0196  mov      x0, x23
L0197  mov      x1, x24
L0198  mov      x2, x22
L0199  mov      x3, xzr
L0200  bl       Int128::op_Multiply
L0201  mov      x2, x0
L0202  mov      x3, x1
L0203  mov      x0, x21
L0204  mov      x1, x2
L0205  mov      x2, x3
L0206  mov      x3, xzr
L0207  bl       ActorData::set_HP
L0208  ldr      x8, [x19, #0x18]
L0209  cbz      x8, L0237
L0210  ldr      x8, [x8, #0x18]
L0211  cbz      x8, L0237
L0212  ldr      w9, [x8, #0x18]
L0213  cmp      w9, #1
L0214  b.ls     L0238
L0215  add      x0, x8, #0x28
L0216  mov      x1, xzr
L0217  bl       FP::AsInt
L0218  ldr      x8, [x20, #0xa0]
L0219  cbz      x8, L0237
L0220  mov      w1, w0
L0221  mov      x0, x8
L0222  mov      x2, x20
L0223  mov      w3, wzr
L0224  mov      w4, wzr
L0225  mov      w5, wzr
L0226  mov      w6, wzr
L0227  bl       BuffManger::AddBuff
L0228  ldr      x0, [x19, #0x20]
L0229  mov      x1, xzr
L0230  bl       ActorEntityHelper::TriggerActorDie
L0231  mov      w0, #1
L0232  ldp      x19, x30, [sp, #0x30]
L0233  ldp      x21, x20, [sp, #0x20]
L0234  ldp      x23, x22, [sp, #0x10]
L0235  ldp      x25, x24, [sp], #0x40
L0236  ret
L0237  bl       ext_00011
L0238  bl       ext_00012

; 98952  FriendDieThenReviveAndAddBuff::DestroyEffect()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::get_Context
L0004  cbz      x0, L0019
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0019
L0007  add      x1, x19, #0x48
L0008  mov      x2, xzr
L0009  bl       FTimerMgr::DestroyTimer
L0010  ldr      x0, [x19, #0x20]
L0011  cbz      x0, L0019
L0012  mov      w1, #0x75
L0013  mov      w3, #1
L0014  mov      x2, xzr
L0015  mov      w4, wzr
L0016  mov      x5, xzr
L0017  ldp      x19, x30, [sp], #0x10
L0018  b        Entity::SendVisualEvent
L0019  bl       ext_00011

; 98953  FriendDieThenReviveAndAddBuff::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       BuffBaseFunc::OnDestroy
L0004  mov      x0, x19
L0005  mov      x1, xzr
L0006  bl       BuffBaseFunc::get_Context
L0007  cbz      x0, L0014
L0008  ldr      x0, [x0, #0x58]
L0009  cbz      x0, L0014
L0010  add      x1, x19, #0x48
L0011  mov      x2, xzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        FTimerMgr::DestroyTimer
L0014  bl       ext_00011

; 98954  FriendDieThenReviveAndAddBuff::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
