; 98202  ActorReliveCmpt::get_CanRelive()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x74f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xed8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x74f]
L0011  ldr      x8, [x19, #0x28]
L0012  cbz      x8, L0026
L0013  ldr      w8, [x8, #0x18]
L0014  cmp      w8, #0
L0015  b.le     L0018
L0016  mov      w0, #1
L0017  b        L0023
L0018  ldr      x8, [x19, #0x30]
L0019  cbz      x8, L0026
L0020  ldr      w8, [x8, #0x18]
L0021  cmp      w8, #0
L0022  cset     w0, gt
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldr      x20, [sp], #0x20
L0025  ret
L0026  bl       ext_00011

; 98203  ActorReliveCmpt::Awake()
L0000  ldr      x8, [x0, #0x10]
L0001  str      wzr, [x0, #0x38]
L0002  str      x8, [x0, #0x20]
L0003  ret

; 98204  ActorReliveCmpt::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ActorEntityCmpt::get_Context
L0004  cbz      x0, L0011
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0011
L0007  add      x1, x19, #0x40
L0008  mov      x2, xzr
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        FTimerMgr::DestroyTimer
L0011  bl       ext_00011

; 98205  ActorReliveCmpt::FixedUpdate(deltaTime)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x750]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xed8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x750]
L0014  ldr      x8, [x19, #0x20]
L0015  cbz      x8, L0069
L0016  ldr      x0, [x8, #0x188]
L0017  cbz      x0, L0069
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0xa50]
L0020  mov      x1, xzr
L0021  bl       ActorData::get_RealHp
L0022  mov      x20, x0
L0023  ldr      x0, [x21]
L0024  mov      x21, x1
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  mov      w0, wzr
L0029  mov      x1, xzr
L0030  bl       Int128::op_Implicit
L0031  mov      x2, x0
L0032  mov      x3, x1
L0033  mov      x0, x20
L0034  mov      x1, x21
L0035  mov      x4, xzr
L0036  bl       Int128::op_GreaterThan
L0037  tbnz     w0, #0, L0048
L0038  ldr      x8, [x19, #0x28]
L0039  cbz      x8, L0069
L0040  ldr      w8, [x8, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0048
L0043  ldr      x8, [x19, #0x30]
L0044  cbz      x8, L0069
L0045  ldr      w8, [x8, #0x18]
L0046  cmp      w8, #0
L0047  b.le     L0051
L0048  ldp      x19, x30, [sp, #0x10]
L0049  ldp      x21, x20, [sp], #0x20
L0050  ret
L0051  ldr      x0, [x19, #0x10]
L0052  cbz      x0, L0069
L0053  mov      x1, xzr
L0054  bl       ActorEntity::get_IsHero
L0055  tbnz     w0, #0, L0061
L0056  ldr      x0, [x19, #0x10]
L0057  cbz      x0, L0069
L0058  mov      x1, xzr
L0059  bl       ActorEntity::get_IsWarPartner
L0060  tbz      w0, #0, L0065
L0061  mov      x0, x19
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  b        ActorReliveCmpt::ActorRelive
L0065  mov      x0, x19
L0066  ldp      x19, x30, [sp, #0x10]
L0067  ldp      x21, x20, [sp], #0x20
L0068  b        ActorReliveCmpt::CreateReliveTimer
L0069  bl       ext_00011

; 98206  ActorReliveCmpt::DoAtkSideRelive(reliveData)
L0000  sub      sp, sp, #0x80
L0001  stp      x25, x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x751]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0xd0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xa50]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0xd8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0xe0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0x751]
L0030  ldp      q0, q1, [x20]
L0031  ldr      x0, [x19, #0x30]
L0032  stp      q0, q1, [sp]
L0033  cbz      x0, L0217
L0034  adrp     x8, ext_00137
L0035  ldp      q1, q0, [sp]
L0036  ldr      x8, [x8, #0xd8]
L0037  add      x1, sp, #0x20
L0038  stp      q1, q0, [sp, #0x20]
L0039  ldr      x2, [x8]
L0040  bl       ext_00162
L0041  ldr      x0, [x19, #0x20]
L0042  mov      w1, #0xd
L0043  mov      x2, xzr
L0044  mov      x3, xzr
L0045  bl       ActorEntityEventHelper::SendStateEvent
L0046  ldr      x8, [x19, #0x10]
L0047  cbz      x8, L0217
L0048  ldr      x0, [x8, #0x200]
L0049  cbz      x0, L0217
L0050  adrp     x25, ext_00001
L0051  ldr      x25, [x25, #0x698]
L0052  mov      w1, #0x1c
L0053  mov      x2, xzr
L0054  bl       ActorEntityEventDispatcher::SendEvent
L0055  ldr      x0, [x25]
L0056  ldr      x21, [x20, #8]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      w0, #0x2710
L0061  mov      x1, xzr
L0062  bl       FP::op_Implicit
L0063  mov      x1, x0
L0064  mov      x0, x21
L0065  mov      x2, xzr
L0066  bl       FP::op_Division
L0067  ldr      x8, [x19, #0x20]
L0068  cbz      x8, L0217
L0069  ldr      x21, [x8, #0x188]
L0070  cbz      x21, L0217
L0071  ldr      x8, [x21, #0x28]
L0072  cbz      x8, L0217
L0073  adrp     x9, ext_00001
L0074  ldr      x9, [x9, #0xa50]
L0075  mov      x22, x0
L0076  ldp      x24, x23, [x8, #0x20]
L0077  ldr      x0, [x9]
L0078  ldr      w9, [x0, #0xe0]
L0079  cbnz     w9, L0081
L0080  bl       ext_00016
L0081  mov      x0, x24
L0082  mov      x1, x23
L0083  mov      x2, x22
L0084  mov      x3, xzr
L0085  bl       Int128::op_Multiply
L0086  mov      x2, x0
L0087  mov      x3, x1
L0088  mov      x0, x21
L0089  mov      x1, x2
L0090  mov      x2, x3
L0091  mov      x3, xzr
L0092  bl       ActorData::set_HP
L0093  mov      x0, x19
L0094  mov      x1, xzr
L0095  bl       ActorEntityCmpt::get_Context
L0096  cbz      x0, L0217
L0097  ldr      x21, [x0, #0x40]
L0098  ldr      x22, [x19, #0x20]
L0099  mov      w0, #0x63
L0100  mov      x1, xzr
L0101  bl       FP::op_Implicit
L0102  cbz      x21, L0217
L0103  mov      x2, x0
L0104  mov      x0, x21
L0105  mov      x1, x22
L0106  bl       ActorEntityMgr::GetNearestTarget
L0107  ldr      x8, [x19, #0x20]
L0108  cbz      x8, L0217
L0109  mov      x2, x0
L0110  ldr      x0, [x8, #0x228]
L0111  cbz      x0, L0217
L0112  mov      w1, #0x64
L0113  mov      w4, #1
L0114  mov      w3, wzr
L0115  mov      x5, xzr
L0116  mov      x6, xzr
L0117  bl       SkillCaster::PlaySkill
L0118  ldr      x0, [x19, #0x20]
L0119  cbz      x0, L0217
L0120  mov      x1, xzr
L0121  bl       ActorEntity::get_IsHero
L0122  tbz      w0, #0, L0140
L0123  ldr      x0, [x19, #0x20]
L0124  cbz      x0, L0217
L0125  ldr      x8, [x0, #0x90]
L0126  cbz      x8, L0217
L0127  ldr      x9, [x0]
L0128  ldr      x21, [x8, #0x28]
L0129  ldp      x8, x1, [x9, #0x1a8]
L0130  blr      x8
L0131  cbz      x21, L0217
L0132  mov      w1, w0
L0133  mov      x0, x21
L0134  mov      x2, xzr
L0135  bl       BattleHeroMgr::GetHeroRunData
L0136  cbz      x0, L0161
L0137  ldr      w8, [x19, #0x38]
L0138  str      w8, [x0, #0x50]
L0139  b        L0161
L0140  ldr      x0, [x19, #0x10]
L0141  cbz      x0, L0217
L0142  mov      x1, xzr
L0143  bl       ActorEntity::get_IsWarPartner
L0144  tbz      w0, #0, L0161
L0145  ldr      x0, [x19, #0x20]
L0146  cbz      x0, L0217
L0147  ldr      x8, [x0, #0x90]
L0148  cbz      x8, L0217
L0149  ldr      x9, [x0]
L0150  ldr      x21, [x8, #0x30]
L0151  ldp      x8, x1, [x9, #0x1a8]
L0152  blr      x8
L0153  cbz      x21, L0217
L0154  mov      w1, w0
L0155  mov      x0, x21
L0156  mov      x2, xzr
L0157  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0158  cbz      x0, L0161
L0159  ldr      w8, [x19, #0x38]
L0160  str      w8, [x0, #0x60]
L0161  ldrb     w8, [x20, #0x18]
L0162  tbz      w8, #0, L0171
L0163  ldr      x8, [x19, #0x20]
L0164  cbz      x8, L0217
L0165  ldr      x0, [x8, #0xa0]
L0166  cbz      x0, L0217
L0167  ldr      w1, [x20]
L0168  mov      w2, #1
L0169  mov      x3, xzr
L0170  bl       BuffManger::RmvBuffStack
L0171  mov      x0, x19
L0172  mov      x1, xzr
L0173  bl       ActorEntityCmpt::get_Context
L0174  cbz      x0, L0217
L0175  ldr      x8, [x25]
L0176  adrp     x21, ext_00023
L0177  adrp     x22, ext_00137
L0178  ldr      x20, [x0, #0x58]
L0179  ldr      w9, [x8, #0xe0]
L0180  ldr      x21, [x21, #0xb28]
L0181  ldr      x22, [x22, #0xd0]
L0182  cbnz     w9, L0185
L0183  mov      x0, x8
L0184  bl       ext_00016
L0185  mov      w0, #5
L0186  mov      x1, xzr
L0187  bl       FP::op_Implicit
L0188  ldr      x8, [x25]
L0189  mov      x2, xzr
L0190  ldr      x8, [x8, #0xb8]
L0191  ldr      x1, [x8, #0x50]
L0192  bl       FP::op_Multiply
L0193  ldr      x8, [x21]
L0194  mov      x21, x0
L0195  mov      x0, x8
L0196  bl       ext_00004
L0197  ldr      x2, [x22]
L0198  mov      x1, x19
L0199  mov      x3, xzr
L0200  mov      x22, x0
L0201  bl       ext_00024
L0202  cbz      x20, L0217
L0203  adrp     x8, ext_00137
L0204  ldr      x8, [x8, #0xe0]
L0205  mov      x0, x20
L0206  mov      x2, x21
L0207  mov      x3, x22
L0208  ldr      x1, [x8]
L0209  mov      x4, xzr
L0210  bl       FTimerMgr::CreateOnceTimer
L0211  ldp      x19, x30, [sp, #0x70]
L0212  ldp      x21, x20, [sp, #0x60]
L0213  ldp      x23, x22, [sp, #0x50]
L0214  ldp      x25, x24, [sp, #0x40]
L0215  add      sp, sp, #0x80
L0216  ret
L0217  bl       ext_00011

; 98207  ActorReliveCmpt::ActorRelive()
L0000  sub      sp, sp, #0xb0
L0001  stp      x23, x22, [sp, #0x80]
L0002  stp      x21, x20, [sp, #0x90]
L0003  stp      x19, x30, [sp, #0xa0]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00137
L0006  ldrb     w8, [x20, #0x752]
L0007  ldr      x21, [x21, #0x98]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0039
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0xa0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0xa8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xed8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0xb0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0xb8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00137
L0032  ldr      x0, [x0, #0x98]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00137
L0035  ldr      x0, [x0, #0xc0]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x20, #0x752]
L0039  ldr      x0, [x21]
L0040  bl       ext_00004
L0041  mov      x1, xzr
L0042  mov      x20, x0
L0043  bl       ext_00015
L0044  cbz      x20, L0165
L0045  str      x19, [x20, #0x10]
L0046  ldr      x0, [x19, #0x28]
L0047  cbz      x0, L0165
L0048  ldr      w8, [x0, #0x18]
L0049  cmp      w8, #1
L0050  b.lt     L0160
L0051  adrp     x8, ext_00137
L0052  ldr      x8, [x8, #0xb0]
L0053  mov      w1, wzr
L0054  ldr      x2, [x8]
L0055  add      x8, sp, #0x40
L0056  bl       ext_00163
L0057  ldp      q1, q0, [sp, #0x40]
L0058  stp      q1, q0, [sp, #0x60]
L0059  stur     q0, [x20, #0x28]
L0060  stur     q1, [x20, #0x18]
L0061  ldr      x0, [x19, #0x28]
L0062  cbz      x0, L0165
L0063  adrp     x8, ext_00137
L0064  ldr      x8, [x8, #0xa8]
L0065  adrp     x22, ext_00001
L0066  mov      w1, wzr
L0067  add      x23, x20, #0x18
L0068  ldr      x2, [x8]
L0069  ldr      x22, [x22, #0x698]
L0070  bl       ext_00164
L0071  ldr      w8, [x19, #0x38]
L0072  add      w8, w8, #1
L0073  str      w8, [x19, #0x38]
L0074  ldr      x0, [x22]
L0075  ldr      x21, [x23, #0x10]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  mov      w0, wzr
L0080  mov      x1, xzr
L0081  bl       FP::op_Implicit
L0082  mov      x1, x0
L0083  mov      x0, x21
L0084  mov      x2, xzr
L0085  bl       FP::op_GreaterThan
L0086  tbz      w0, #0, L0111
L0087  ldp      q0, q1, [x23]
L0088  ldr      x0, [x19, #0x30]
L0089  stp      q0, q1, [sp, #0x20]
L0090  cbz      x0, L0165
L0091  ldp      q0, q1, [sp, #0x20]
L0092  adrp     x9, ext_00137
L0093  ldr      x9, [x9, #0xa0]
L0094  stp      q0, q1, [sp, #0x40]
L0095  ldr      w11, [x0, #0x1c]
L0096  ldr      x8, [x0, #0x10]
L0097  ldr      x10, [x9]
L0098  add      w9, w11, #1
L0099  str      w9, [x0, #0x1c]
L0100  cbz      x8, L0165
L0101  ldrsw    x9, [x0, #0x18]
L0102  ldr      w11, [x8, #0x18]
L0103  cmp      w9, w11
L0104  b.hs     L0117
L0105  add      w10, w9, #1
L0106  str      w10, [x0, #0x18]
L0107  ldp      q0, q1, [sp, #0x40]
L0108  add      x8, x8, x9, lsl #5
L0109  stp      q0, q1, [x8, #0x20]
L0110  b        L0124
L0111  ldp      q1, q0, [x23]
L0112  mov      x1, sp
L0113  mov      x0, x19
L0114  stp      q1, q0, [sp]
L0115  bl       ActorReliveCmpt::DoAtkSideRelive
L0116  b        L0160
L0117  ldr      x8, [x10, #0x20]
L0118  ldp      q1, q0, [sp, #0x40]
L0119  add      x1, sp, #0x60
L0120  ldr      x8, [x8, #0xc0]
L0121  ldr      x2, [x8, #0x70]
L0122  stp      q1, q0, [sp, #0x60]
L0123  bl       ext_00165
L0124  mov      x0, x19
L0125  mov      x1, xzr
L0126  bl       ActorEntityCmpt::get_Context
L0127  cbz      x0, L0165
L0128  ldr      x8, [x22]
L0129  adrp     x22, ext_00023
L0130  adrp     x23, ext_00137
L0131  ldr      x21, [x0, #0x58]
L0132  ldr      w9, [x8, #0xe0]
L0133  ldr      x22, [x22, #0xb28]
L0134  ldr      x23, [x23, #0xb8]
L0135  cbnz     w9, L0138
L0136  mov      x0, x8
L0137  bl       ext_00016
L0138  mov      w0, #2
L0139  mov      x1, xzr
L0140  bl       FP::op_Implicit
L0141  ldr      x8, [x22]
L0142  mov      x22, x0
L0143  mov      x0, x8
L0144  bl       ext_00004
L0145  ldr      x2, [x23]
L0146  mov      x1, x20
L0147  mov      x3, xzr
L0148  mov      x23, x0
L0149  bl       ext_00024
L0150  cbz      x21, L0165
L0151  adrp     x8, ext_00137
L0152  ldr      x8, [x8, #0xc0]
L0153  mov      x0, x21
L0154  mov      x2, x22
L0155  mov      x3, x23
L0156  ldr      x1, [x8]
L0157  mov      x4, xzr
L0158  bl       FTimerMgr::CreateOnceTimer
L0159  str      x0, [x19, #0x40]
L0160  ldp      x19, x30, [sp, #0xa0]
L0161  ldp      x21, x20, [sp, #0x90]
L0162  ldp      x23, x22, [sp, #0x80]
L0163  add      sp, sp, #0xb0
L0164  ret
L0165  bl       ext_00011

; 98208  ActorReliveCmpt::OnRelive()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x753]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x753]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0064
L0016  ldr      x8, [x0]
L0017  ldp      x9, x1, [x8, #0x1e8]
L0018  blr      x9
L0019  cmp      w0, #1
L0020  b.ne     L0061
L0021  mov      x0, x19
L0022  mov      x1, xzr
L0023  bl       ActorEntityCmpt::get_Context
L0024  cbz      x0, L0064
L0025  ldr      x8, [x19, #0x20]
L0026  cbz      x8, L0064
L0027  ldr      x19, [x0, #0x40]
L0028  cbz      x19, L0064
L0029  ldr      w0, [x8, #0x58]
L0030  mov      x1, xzr
L0031  bl       ActorEntityHelper::GetEnemySides
L0032  mov      w1, w0
L0033  mov      w5, #1
L0034  mov      x0, x19
L0035  mov      w2, wzr
L0036  mov      w3, wzr
L0037  mov      w4, wzr
L0038  bl       ActorEntityMgr::GetAllActorsBySide
L0039  cbz      x0, L0064
L0040  ldr      w8, [x0, #0x18]
L0041  mov      x19, x0
L0042  cmp      w8, #1
L0043  b.lt     L0061
L0044  adrp     x21, ext_00001
L0045  ldr      x21, [x21, #0xcb8]
L0046  mov      w20, wzr
L0047  ldr      x2, [x21]
L0048  mov      x0, x19
L0049  mov      w1, w20
L0050  bl       ext_00039
L0051  cbz      x0, L0064
L0052  ldr      x0, [x0, #0x200]
L0053  cbz      x0, L0064
L0054  mov      w1, #0x27
L0055  mov      x2, xzr
L0056  bl       ActorEntityEventDispatcher::SendEvent
L0057  ldr      w8, [x19, #0x18]
L0058  add      w20, w20, #1
L0059  cmp      w20, w8
L0060  b.lt     L0047
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldp      x21, x20, [sp], #0x20
L0063  ret
L0064  bl       ext_00011

; 98209  ActorReliveCmpt::CreateRelive(data)
L0000  sub      sp, sp, #0x80
L0001  stp      x21, x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x754]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0xa0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x754]
L0013  ldp      q0, q1, [x19]
L0014  ldr      x0, [x20, #0x28]
L0015  stp      q0, q1, [sp]
L0016  cbz      x0, L0048
L0017  ldp      q0, q1, [sp]
L0018  adrp     x9, ext_00137
L0019  ldr      x9, [x9, #0xa0]
L0020  stp      q0, q1, [sp, #0x20]
L0021  ldr      w11, [x0, #0x1c]
L0022  ldr      x8, [x0, #0x10]
L0023  ldr      x10, [x9]
L0024  add      w9, w11, #1
L0025  str      w9, [x0, #0x1c]
L0026  cbz      x8, L0048
L0027  ldrsw    x9, [x0, #0x18]
L0028  ldr      w11, [x8, #0x18]
L0029  cmp      w9, w11
L0030  b.hs     L0037
L0031  add      w10, w9, #1
L0032  str      w10, [x0, #0x18]
L0033  ldp      q0, q1, [sp, #0x20]
L0034  add      x8, x8, x9, lsl #5
L0035  stp      q0, q1, [x8, #0x20]
L0036  b        L0044
L0037  ldr      x8, [x10, #0x20]
L0038  ldp      q1, q0, [sp, #0x20]
L0039  add      x1, sp, #0x40
L0040  ldr      x8, [x8, #0xc0]
L0041  ldr      x2, [x8, #0x70]
L0042  stp      q1, q0, [sp, #0x40]
L0043  bl       ext_00165
L0044  ldp      x19, x30, [sp, #0x70]
L0045  ldp      x21, x20, [sp, #0x60]
L0046  add      sp, sp, #0x80
L0047  ret
L0048  bl       ext_00011

; 98210  ActorReliveCmpt::CreateReliveTimer()
L0000  sub      sp, sp, #0x90
L0001  str      x22, [sp, #0x60]
L0002  stp      x21, x20, [sp, #0x70]
L0003  stp      x19, x30, [sp, #0x80]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x755]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0034
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0xc8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0xa0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0xa8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xed8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00137
L0027  ldr      x0, [x0, #0xb0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00137
L0030  ldr      x0, [x0, #0xc0]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x20, #0x755]
L0034  ldr      x0, [x19, #0x28]
L0035  cbz      x0, L0134
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w8, #1
L0038  b.lt     L0069
L0039  adrp     x8, ext_00137
L0040  ldr      x8, [x8, #0xb0]
L0041  ldr      x20, [x19, #0x30]
L0042  mov      w1, wzr
L0043  ldr      x2, [x8]
L0044  add      x8, sp, #0x40
L0045  bl       ext_00163
L0046  ldp      q0, q1, [sp, #0x40]
L0047  stp      q0, q1, [sp]
L0048  cbz      x20, L0134
L0049  ldp      q0, q1, [sp]
L0050  adrp     x9, ext_00137
L0051  ldr      x9, [x9, #0xa0]
L0052  stp      q0, q1, [sp, #0x20]
L0053  ldr      w11, [x20, #0x1c]
L0054  ldr      x8, [x20, #0x10]
L0055  ldr      x10, [x9]
L0056  add      w9, w11, #1
L0057  str      w9, [x20, #0x1c]
L0058  cbz      x8, L0134
L0059  ldrsw    x9, [x20, #0x18]
L0060  ldr      w11, [x8, #0x18]
L0061  cmp      w9, w11
L0062  b.hs     L0071
L0063  add      w10, w9, #1
L0064  str      w10, [x20, #0x18]
L0065  ldp      q0, q1, [sp, #0x20]
L0066  add      x8, x8, x9, lsl #5
L0067  stp      q0, q1, [x8, #0x20]
L0068  b        L0079
L0069  mov      w0, wzr
L0070  b        L0129
L0071  ldr      x8, [x10, #0x20]
L0072  ldp      q1, q0, [sp, #0x20]
L0073  add      x1, sp, #0x40
L0074  mov      x0, x20
L0075  ldr      x8, [x8, #0xc0]
L0076  ldr      x2, [x8, #0x70]
L0077  stp      q1, q0, [sp, #0x40]
L0078  bl       ext_00165
L0079  mov      x0, x19
L0080  mov      x1, xzr
L0081  bl       ActorEntityCmpt::get_Context
L0082  cbz      x0, L0134
L0083  adrp     x8, ext_00001
L0084  ldr      x8, [x8, #0x698]
L0085  adrp     x21, ext_00023
L0086  adrp     x22, ext_00137
L0087  ldr      x20, [x0, #0x58]
L0088  ldr      x8, [x8]
L0089  ldr      w9, [x8, #0xe0]
L0090  ldr      x21, [x21, #0xb28]
L0091  ldr      x22, [x22, #0xc8]
L0092  cbnz     w9, L0095
L0093  mov      x0, x8
L0094  bl       ext_00016
L0095  mov      w0, #2
L0096  mov      x1, xzr
L0097  bl       FP::op_Implicit
L0098  ldr      x8, [x21]
L0099  mov      x21, x0
L0100  mov      x0, x8
L0101  bl       ext_00004
L0102  ldr      x2, [x22]
L0103  mov      x1, x19
L0104  mov      x3, xzr
L0105  mov      x22, x0
L0106  bl       ext_00024
L0107  cbz      x20, L0134
L0108  adrp     x8, ext_00137
L0109  ldr      x8, [x8, #0xc0]
L0110  mov      x0, x20
L0111  mov      x2, x21
L0112  mov      x3, x22
L0113  ldr      x1, [x8]
L0114  mov      x4, xzr
L0115  bl       FTimerMgr::CreateOnceTimer
L0116  ldr      x8, [x19, #0x28]
L0117  str      x0, [x19, #0x40]
L0118  cbz      x8, L0134
L0119  adrp     x9, ext_00137
L0120  ldr      x9, [x9, #0xa8]
L0121  mov      x0, x8
L0122  mov      w1, wzr
L0123  ldr      x2, [x9]
L0124  bl       ext_00164
L0125  ldr      w8, [x19, #0x38]
L0126  mov      w0, #1
L0127  add      w8, w8, #1
L0128  str      w8, [x19, #0x38]
L0129  ldp      x19, x30, [sp, #0x80]
L0130  ldp      x21, x20, [sp, #0x70]
L0131  ldr      x22, [sp, #0x60]
L0132  add      sp, sp, #0x90
L0133  ret
L0134  bl       ext_00011

; 98211  ActorReliveCmpt::DoRelive()
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x756]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0xa8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xed8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0xb0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x756]
L0025  ldr      x0, [x19, #0x30]
L0026  cbz      x0, L0165
L0027  ldr      w8, [x0, #0x18]
L0028  cmp      w8, #1
L0029  b.lt     L0160
L0030  adrp     x8, ext_00137
L0031  ldr      x8, [x8, #0xb0]
L0032  adrp     x20, ext_00001
L0033  mov      w1, wzr
L0034  ldr      x2, [x8]
L0035  ldr      x20, [x20, #0x698]
L0036  mov      x8, sp
L0037  bl       ext_00163
L0038  ldr      x0, [x20]
L0039  ldr      x20, [sp, #8]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      w0, #0x2710
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  mov      x1, x0
L0047  mov      x0, x20
L0048  mov      x2, xzr
L0049  bl       FP::op_Division
L0050  ldr      x8, [x19, #0x30]
L0051  cbz      x8, L0165
L0052  adrp     x9, ext_00137
L0053  ldr      x9, [x9, #0xa8]
L0054  mov      x20, x0
L0055  mov      x0, x8
L0056  mov      w1, wzr
L0057  ldr      x2, [x9]
L0058  bl       ext_00164
L0059  ldr      x0, [x19, #0x20]
L0060  cbz      x0, L0165
L0061  mov      x1, xzr
L0062  bl       ActorEntity::CheckDieBySummoner
L0063  tbz      w0, #0, L0068
L0064  ldr      x0, [x19, #0x10]
L0065  mov      x1, xzr
L0066  bl       ActorEntityHelper::ActorDie
L0067  b        L0160
L0068  ldr      x8, [x19, #0x20]
L0069  cbz      x8, L0165
L0070  ldr      x0, [x8, #0x188]
L0071  cbz      x0, L0165
L0072  mov      x1, xzr
L0073  bl       ActorData::get_MaxHpCount
L0074  ldr      x8, [x19, #0x20]
L0075  cbz      x8, L0165
L0076  ldr      x8, [x8, #0x188]
L0077  cbz      x8, L0165
L0078  ldr      x8, [x8, #0x28]
L0079  cbz      x8, L0165
L0080  adrp     x9, ext_00001
L0081  ldr      x9, [x9, #0xa50]
L0082  mov      w21, w0
L0083  ldp      x23, x22, [x8, #0x20]
L0084  ldr      x0, [x9]
L0085  ldr      w9, [x0, #0xe0]
L0086  cbnz     w9, L0088
L0087  bl       ext_00016
L0088  mov      w0, w21
L0089  mov      x1, x23
L0090  mov      x2, x22
L0091  mov      x3, xzr
L0092  bl       Int128::op_Multiply
L0093  mov      x2, x20
L0094  mov      x3, xzr
L0095  bl       Int128::op_Multiply
L0096  ldr      x8, [x19, #0x20]
L0097  cbz      x8, L0165
L0098  ldr      x8, [x8, #0x188]
L0099  cbz      x8, L0165
L0100  ldr      x8, [x8, #0x28]
L0101  cbz      x8, L0165
L0102  ldp      x2, x3, [x8, #0x20]
L0103  mov      x4, xzr
L0104  mov      x22, x0
L0105  mov      x23, x1
L0106  bl       Int128::op_Division
L0107  mov      x20, x0
L0108  mov      x21, x1
L0109  mov      w0, #1
L0110  mov      x1, xzr
L0111  bl       Int128::op_Implicit
L0112  mov      x2, x0
L0113  mov      x3, x1
L0114  mov      x0, x20
L0115  mov      x1, x21
L0116  mov      x4, xzr
L0117  bl       Int128::op_Subtraction
L0118  ldr      x8, [x19, #0x20]
L0119  cbz      x8, L0165
L0120  ldr      x8, [x8, #0x188]
L0121  cbz      x8, L0165
L0122  ldr      x8, [x8, #0x28]
L0123  cbz      x8, L0165
L0124  ldp      x2, x3, [x8, #0x20]
L0125  mov      x4, xzr
L0126  bl       Int128::op_Multiply
L0127  mov      x2, x0
L0128  mov      x3, x1
L0129  mov      x0, x22
L0130  mov      x1, x23
L0131  mov      x4, xzr
L0132  bl       Int128::op_Subtraction
L0133  ldr      x8, [x19, #0x20]
L0134  cbz      x8, L0165
L0135  mov      x2, x0
L0136  ldr      x0, [x8, #0x188]
L0137  cbz      x0, L0165
L0138  mov      x3, x1
L0139  mov      x1, x2
L0140  mov      x2, x3
L0141  mov      x3, xzr
L0142  bl       ActorData::set_HP
L0143  ldr      x8, [x19, #0x20]
L0144  cbz      x8, L0165
L0145  ldr      x22, [x8, #0x188]
L0146  mov      x0, x20
L0147  mov      x1, x21
L0148  mov      x2, xzr
L0149  bl       Int128::op_Explicit
L0150  cbz      x22, L0165
L0151  mov      w1, w0
L0152  mov      x0, x22
L0153  mov      x2, xzr
L0154  bl       ActorData::set_HpCount
L0155  ldr      x0, [x19, #0x20]
L0156  mov      w1, #0xd
L0157  mov      x2, xzr
L0158  mov      x3, xzr
L0159  bl       ActorEntityEventHelper::SendStateEvent
L0160  ldp      x19, x30, [sp, #0x40]
L0161  ldp      x21, x20, [sp, #0x30]
L0162  ldp      x23, x22, [sp, #0x20]
L0163  add      sp, sp, #0x50
L0164  ret
L0165  bl       ext_00011

; 98212  ActorReliveCmpt::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00137
L0005  adrp     x21, ext_00137
L0006  ldrb     w8, [x20, #0x757]
L0007  ldr      x22, [x22, #0xe8]
L0008  ldr      x21, [x21, #0xf0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0xf0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0xe8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x757]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x21]
L0022  mov      x20, x0
L0023  bl       ext_00166
L0024  str      x20, [x19, #0x28]
L0025  ldr      x0, [x22]
L0026  bl       ext_00004
L0027  ldr      x1, [x21]
L0028  mov      x20, x0
L0029  bl       ext_00166
L0030  str      x20, [x19, #0x30]
L0031  mov      x0, x19
L0032  ldp      x19, x30, [sp, #0x20]
L0033  ldp      x21, x20, [sp, #0x10]
L0034  mov      x1, xzr
L0035  ldr      x22, [sp], #0x30
L0036  b        ActorEntityCmpt::.ctor
