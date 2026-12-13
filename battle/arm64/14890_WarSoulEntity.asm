; 100436  WarSoulEntity::get_Cfg()
L0000  ldr      x0, [x0, #0x248]
L0001  ret

; 100437  WarSoulEntity::get_ActorConfigId()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 100438  WarSoulEntity::GetActorName()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x20, ext_00332
L0005  ldrb     w8, [x21, #0xd4]
L0006  ldr      x20, [x20, #0x770]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x770]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xd4]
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

; 100439  WarSoulEntity::get_WarSoulData()
L0000  ldr      x0, [x0, #0x258]
L0001  ret

; 100440  WarSoulEntity::get_LiveTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xd5]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xd5]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x260]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x30]
L0023  bl       FP::op_LessThanOrEqual
L0024  tbz      w0, #0, L0035
L0025  ldr      x0, [x21]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x21]
L0030  ldr      x8, [x0, #0xb8]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x0, [x8, #0x30]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  ldr      x8, [x19, #0x10]
L0036  cbz      x8, L0049
L0037  ldr      x0, [x21]
L0038  ldr      x20, [x8, #0x20]
L0039  ldr      x19, [x19, #0x260]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      x1, x19
L0044  ldp      x19, x30, [sp, #0x10]
L0045  mov      x0, x20
L0046  mov      x2, xzr
L0047  ldp      x21, x20, [sp], #0x20
L0048  b        FP::op_Subtraction
L0049  bl       ext_00011

; 100441  WarSoulEntity::get_IsExitSkilling()
L0000  ldrb     w0, [x0, #0x280]
L0001  ret

; 100442  WarSoulEntity::get_IsFinalSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x228]
L0002  cbz      x0, L0009
L0003  mov      x1, xzr
L0004  bl       SkillCaster::HaveWaitingSkillPlay
L0005  mvn      w8, w0
L0006  and      w0, w8, #1
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 100443  WarSoulEntity::.ctor(context)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00336
L0006  adrp     x26, ext_00001
L0007  adrp     x21, ext_00001
L0008  adrp     x24, ext_00001
L0009  adrp     x23, ext_00332
L0010  adrp     x22, ext_00001
L0011  ldrb     w8, [x25, #0xd6]
L0012  ldr      x26, [x26, #0xa70]
L0013  ldr      x21, [x21, #0xe28]
L0014  ldr      x24, [x24, #0xcc8]
L0015  ldr      x23, [x23, #0x778]
L0016  ldr      x22, [x22, #0x698]
L0017  mov      x19, x1
L0018  mov      x20, x0
L0019  tbnz     w8, #0, L0037
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcc8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x698]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xe28]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xa70]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00332
L0033  ldr      x0, [x0, #0x778]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x25, #0xd6]
L0037  ldr      x0, [x26]
L0038  bl       ext_00004
L0039  ldr      x1, [x21]
L0040  mov      x21, x0
L0041  bl       ext_00107
L0042  mov      w8, #1
L0043  str      x21, [x20, #0x278]
L0044  strb     w8, [x20, #0x281]
L0045  ldr      x0, [x24]
L0046  bl       ext_00004
L0047  ldr      x1, [x23]
L0048  mov      x2, xzr
L0049  mov      x21, x0
L0050  bl       ActorAttrImpactMgr::.ctor
L0051  str      x21, [x20, #0x288]
L0052  ldr      x0, [x22]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0057
L0055  bl       ext_00016
L0056  ldr      x0, [x22]
L0057  ldr      x8, [x0, #0xb8]
L0058  mov      x0, x20
L0059  mov      x1, x19
L0060  mov      x2, xzr
L0061  ldr      x8, [x8, #0x30]
L0062  str      x8, [x20, #0x290]
L0063  ldp      x19, x30, [sp, #0x40]
L0064  ldp      x21, x20, [sp, #0x30]
L0065  ldp      x23, x22, [sp, #0x20]
L0066  ldp      x25, x24, [sp, #0x10]
L0067  ldr      x26, [sp], #0x50
L0068  b        ActorEntity::.ctor

; 100444  WarSoulEntity::OnCreate(createData)
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x21, ext_00336
L0005  ldrb     w8, [x21, #0xd7]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x968]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x688]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xd7]
L0020  ldr      x8, [x19, #0x90]
L0021  cbz      x8, L0104
L0022  adrp     x21, ext_00001
L0023  ldr      x21, [x21, #0x688]
L0024  ldr      w22, [x8, #0x24]
L0025  ldr      x0, [x21]
L0026  ldr      w9, [x0, #0xe0]
L0027  cbnz     w9, L0029
L0028  bl       ext_00016
L0029  ldr      x8, [x21]
L0030  cmp      w22, #2
L0031  mov      w9, #0x68
L0032  mov      w10, #0x50
L0033  ldr      x8, [x8, #0xb8]
L0034  csel     x9, x10, x9, eq
L0035  mov      x11, sp
L0036  mov      x0, x19
L0037  add      x8, x8, x9
L0038  ldr      x9, [x8, #0x10]
L0039  ldr      q0, [x8]
L0040  add      x8, sp, #0x18
L0041  csel     x1, x8, x11, eq
L0042  mov      x2, xzr
L0043  str      x9, [x1, #0x10]
L0044  str      q0, [x1]
L0045  bl       ActorEntity::set_Forward
L0046  ldr      x0, [x19, #0x10]
L0047  cbz      x0, L0104
L0048  adrp     x21, ext_00001
L0049  ldr      x21, [x21, #0x698]
L0050  mov      x1, xzr
L0051  bl       BattleContext::get_IsPVPLevel
L0052  and      w8, w0, #1
L0053  strb     w8, [x19, #0x283]
L0054  ldr      x0, [x21]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  mov      w0, wzr
L0059  mov      x1, xzr
L0060  bl       FP::op_Implicit
L0061  str      x0, [x19, #0x260]
L0062  strb     wzr, [x19, #0x280]
L0063  cbz      x20, L0104
L0064  ldr      x8, [x20, #0x88]
L0065  str      x8, [x19, #0x258]
L0066  cbz      x8, L0098
L0067  adrp     x20, ext_00202
L0068  ldr      x20, [x20, #0x968]
L0069  ldr      x0, [x20]
L0070  bl       ext_00030
L0071  ldr      x8, [x19, #0x258]
L0072  cbz      x8, L0104
L0073  cbz      x0, L0104
L0074  ldr      w1, [x8, #0x10]
L0075  mov      x2, xzr
L0076  bl       WarSoulConfigMgr::GetWarSoulBaseConfig
L0077  str      x0, [x19, #0x248]
L0078  cbz      x0, L0099
L0079  ldr      x0, [x20]
L0080  bl       ext_00030
L0081  ldr      x8, [x19, #0x258]
L0082  cbz      x8, L0104
L0083  cbz      x0, L0104
L0084  ldr      w2, [x8, #0x18]
L0085  ldr      w1, [x8, #0x10]
L0086  mov      x3, xzr
L0087  bl       WarSoulConfigMgr::GetWarSoulStarConfig
L0088  str      x0, [x19, #0x250]
L0089  cbz      x0, L0099
L0090  mov      x0, x19
L0091  bl       WarSoulEntity::InitSkillData
L0092  mov      x0, x19
L0093  bl       WarSoulEntity::InitWarSoulAttr
L0094  mov      w0, #1
L0095  str      wzr, [x19, #0x150]
L0096  str      wzr, [x19, #0x14c]
L0097  b        L0099
L0098  mov      w0, wzr
L0099  ldp      x19, x30, [sp, #0x50]
L0100  ldp      x21, x20, [sp, #0x40]
L0101  ldr      x22, [sp, #0x30]
L0102  add      sp, sp, #0x60
L0103  ret
L0104  bl       ext_00011

; 100445  WarSoulEntity::InitWarSoulAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xd8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xea8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xdd0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd8]
L0014  ldr      x8, [x19, #0x258]
L0015  cbz      x8, L0053
L0016  ldr      x0, [x8, #0x20]
L0017  cbz      x0, L0050
L0018  adrp     x21, ext_00191
L0019  ldr      x21, [x21, #0xdd0]
L0020  mov      w20, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w20, w8
L0023  b.ge     L0039
L0024  ldr      x2, [x21]
L0025  mov      w1, w20
L0026  bl       ext_00039
L0027  ldr      x8, [x19, #0x288]
L0028  cbz      x8, L0053
L0029  mov      x1, x0
L0030  mov      x0, x8
L0031  mov      x2, xzr
L0032  bl       ActorAttrImpactMgr::AddAttrImpact
L0033  ldr      x8, [x19, #0x258]
L0034  cbz      x8, L0053
L0035  ldr      x0, [x8, #0x20]
L0036  add      w20, w20, #1
L0037  cbnz     x0, L0021
L0038  b        L0053
L0039  ldr      x0, [x19, #0x188]
L0040  cbz      x0, L0053
L0041  ldr      x1, [x19, #0x288]
L0042  mov      x2, xzr
L0043  bl       ActorData::RegAttrImpact
L0044  ldr      x0, [x19, #0x188]
L0045  cbz      x0, L0053
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      x1, xzr
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ActorData::RefreshAttr
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 100446  WarSoulEntity::InitSkillData()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00336
L0007  ldrb     w8, [x20, #0xd9]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x968]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x630]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x780]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x788]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xd9]
L0027  ldr      x8, [x19, #0x278]
L0028  cbz      x8, L0145
L0029  ldr      w9, [x8, #0x1c]
L0030  add      w9, w9, #1
L0031  stp      wzr, w9, [x8, #0x18]
L0032  ldr      x8, [x19, #0x258]
L0033  cbz      x8, L0145
L0034  ldr      x20, [x8, #0x28]
L0035  cbz      x20, L0138
L0036  ldr      w8, [x20, #0x18]
L0037  cmp      w8, #1
L0038  b.lt     L0138
L0039  adrp     x23, ext_00332
L0040  adrp     x24, ext_00202
L0041  ldr      x23, [x23, #0x788]
L0042  ldr      x24, [x24, #0x968]
L0043  mov      w21, wzr
L0044  mov      w27, #0x1c
L0045  mov      w28, #0x30
L0046  mov      w29, #0x20
L0047  ldr      x2, [x23]
L0048  mov      x0, x20
L0049  mov      w1, w21
L0050  bl       ext_00039
L0051  ldr      x8, [x24]
L0052  mov      x22, x0
L0053  mov      x0, x8
L0054  bl       ext_00030
L0055  ldr      x8, [x19, #0x258]
L0056  cbz      x8, L0145
L0057  cbz      x22, L0145
L0058  cbz      x0, L0145
L0059  ldr      w1, [x8, #0x10]
L0060  ldp      w2, w3, [x22, #0x10]
L0061  mov      x4, xzr
L0062  bl       WarSoulConfigMgr::GetWarSoulSkillConfig
L0063  cbz      x0, L0134
L0064  ldrb     w8, [x19, #0x283]
L0065  ldr      w9, [x0, #0x14]
L0066  mov      x22, x0
L0067  cmp      w8, #0
L0068  sub      w8, w9, #1
L0069  mov      w9, #0x28
L0070  csel     x9, x27, x9, eq
L0071  cmp      w8, #4
L0072  b.hi     L0107
L0073  ldr      w1, [x22, x9]
L0074  adrp     x11, ext_00114
L0075  add      x11, x11, #0xda0
L0076  adr      x9, L0080
L0077  ldrb     w10, [x11, x8]
L0078  add      x9, x9, x10, lsl #2
L0079  br       x9
L0080  ldr      x0, [x19, #0x278]
L0081  cbz      x0, L0145
L0082  adrp     x9, ext_00001
L0083  ldr      w10, [x0, #0x1c]
L0084  ldr      x8, [x0, #0x10]
L0085  ldr      x9, [x9, #0xa58]
L0086  add      w10, w10, #1
L0087  ldr      x9, [x9]
L0088  str      w10, [x0, #0x1c]
L0089  cbz      x8, L0145
L0090  ldrsw    x10, [x0, #0x18]
L0091  ldr      w11, [x8, #0x18]
L0092  cmp      w10, w11
L0093  b.hs     L0099
L0094  add      w9, w10, #1
L0095  add      x8, x8, x10, lsl #2
L0096  str      w9, [x0, #0x18]
L0097  str      w1, [x8, #0x20]
L0098  b        L0107
L0099  ldr      x8, [x9, #0x20]
L0100  ldr      x8, [x8, #0xc0]
L0101  ldr      x2, [x8, #0x70]
L0102  bl       ext_00037
L0103  b        L0107
L0104  str      w1, [x19, #0x274]
L0105  b        L0107
L0106  str      w1, [x19, #0x270]
L0107  ldrb     w8, [x19, #0x283]
L0108  cmp      w8, #0
L0109  csel     x8, x29, x28, eq
L0110  ldr      x22, [x22, x8]
L0111  cbz      x22, L0145
L0112  ldr      x8, [x22, #0x18]
L0113  cmp      w8, #1
L0114  b.lt     L0134
L0115  mov      x25, xzr
L0116  and      x8, x8, #0xffffffff
L0117  add      x26, x22, #0x20
L0118  cmp      x25, w8, uxtw
L0119  b.hs     L0146
L0120  ldr      x0, [x19, #0xa0]
L0121  cbz      x0, L0145
L0122  ldr      w1, [x26, x25, lsl #2]
L0123  mov      x2, x19
L0124  mov      w3, wzr
L0125  mov      w4, wzr
L0126  mov      w5, wzr
L0127  mov      w6, wzr
L0128  mov      x7, xzr
L0129  bl       BuffManger::AddBuff
L0130  ldr      w8, [x22, #0x18]
L0131  add      x25, x25, #1
L0132  cmp      x25, w8, sxtw
L0133  b.lt     L0118
L0134  ldr      w8, [x20, #0x18]
L0135  add      w21, w21, #1
L0136  cmp      w21, w8
L0137  b.lt     L0047
L0138  ldp      x29, x30, [sp, #0x50]
L0139  ldp      x20, x19, [sp, #0x40]
L0140  ldp      x22, x21, [sp, #0x30]
L0141  ldp      x24, x23, [sp, #0x20]
L0142  ldp      x26, x25, [sp, #0x10]
L0143  ldp      x28, x27, [sp], #0x60
L0144  ret
L0145  bl       ext_00011
L0146  bl       ext_00012

; 100447  WarSoulEntity::get_AllTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xda]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xda]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0040
L0013  adrp     x9, ext_00001
L0014  ldrb     w10, [x19, #0x283]
L0015  ldr      x9, [x9, #0x698]
L0016  cbz      w10, L0023
L0017  ldr      x10, [x19, #0x250]
L0018  cbz      x10, L0040
L0019  ldr      x0, [x9]
L0020  ldr      x20, [x8, #0x20]
L0021  ldr      x21, [x10, #0x28]
L0022  b        L0028
L0023  ldr      x10, [x19, #0x250]
L0024  cbz      x10, L0040
L0025  ldr      x0, [x9]
L0026  ldr      x20, [x8, #0x18]
L0027  ldr      x21, [x10, #0x18]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      x0, x20
L0032  mov      x1, x21
L0033  mov      x2, xzr
L0034  bl       FP::op_Addition
L0035  ldr      x1, [x19, #0x290]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x2, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        FP::op_Addition
L0040  bl       ext_00011

; 100448  WarSoulEntity::AddExtraLiveTime(addTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0xdb]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00332
L0017  ldr      x0, [x0, #0x790]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00332
L0020  ldr      x0, [x0, #0x798]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0xdb]
L0024  ldr      x0, [x22]
L0025  ldr      x21, [x19, #0x290]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  mov      x2, xzr
L0032  bl       FP::op_Addition
L0033  ldr      x8, [x19, #0x268]
L0034  str      x0, [x19, #0x290]
L0035  cbz      x8, L0086
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0090
L0038  ldr      x0, [x8, #0x58]
L0039  cbz      x0, L0090
L0040  add      x20, x19, #0x268
L0041  mov      x1, x20
L0042  bl       FTimerMgr::DestroyTimer
L0043  mov      x0, x19
L0044  bl       WarSoulEntity::get_AllTime
L0045  ldr      x8, [x19, #0x10]
L0046  cbz      x8, L0090
L0047  mov      x21, x0
L0048  ldr      x0, [x22]
L0049  ldr      x22, [x8, #0x20]
L0050  ldr      x23, [x19, #0x260]
L0051  ldr      w8, [x0, #0xe0]
L0052  cbnz     w8, L0054
L0053  bl       ext_00016
L0054  mov      x0, x22
L0055  mov      x1, x23
L0056  mov      x2, xzr
L0057  bl       FP::op_Subtraction
L0058  mov      x1, x0
L0059  mov      x0, x21
L0060  mov      x2, xzr
L0061  bl       FP::op_Subtraction
L0062  ldr      x8, [x19, #0x10]
L0063  cbz      x8, L0090
L0064  adrp     x9, ext_00023
L0065  ldr      x9, [x9, #0xb28]
L0066  mov      x21, x0
L0067  adrp     x23, ext_00332
L0068  ldr      x22, [x8, #0x58]
L0069  ldr      x0, [x9]
L0070  ldr      x23, [x23, #0x790]
L0071  bl       ext_00004
L0072  ldr      x2, [x23]
L0073  mov      x1, x19
L0074  mov      x3, xzr
L0075  mov      x23, x0
L0076  bl       ext_00024
L0077  cbz      x22, L0090
L0078  adrp     x8, ext_00332
L0079  ldr      x8, [x8, #0x798]
L0080  mov      x0, x22
L0081  mov      x2, x21
L0082  mov      x3, x23
L0083  ldr      x1, [x8]
L0084  bl       FTimerMgr::CreateOnceTimer
L0085  str      x0, [x20]
L0086  ldp      x19, x30, [sp, #0x20]
L0087  ldp      x21, x20, [sp, #0x10]
L0088  ldp      x23, x22, [sp], #0x30
L0089  ret
L0090  bl       ext_00011

; 100449  WarSoulEntity::OnTimeOver()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xdc]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00332
L0007  ldr      x0, [x0, #0x7a0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xdc]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0048
L0013  ldr      w8, [x19, #0x274]
L0014  cbz      w8, L0033
L0015  adrp     x8, ext_00332
L0016  ldr      x8, [x8, #0x7a0]
L0017  mov      w9, #1
L0018  strb     w9, [x19, #0x280]
L0019  mov      x0, x19
L0020  ldr      x1, [x8]
L0021  bl       ext_00288
L0022  ldr      x0, [x19, #0x228]
L0023  cbz      x0, L0051
L0024  ldr      w1, [x19, #0x274]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      w3, #1
L0027  mov      x2, xzr
L0028  mov      w4, wzr
L0029  mov      x5, xzr
L0030  mov      x6, xzr
L0031  ldr      x20, [sp], #0x20
L0032  b        SkillCaster::PlaySkill
L0033  ldrb     w8, [x19, #0x281]
L0034  cbz      w8, L0046
L0035  mov      w1, #1
L0036  mov      x0, x19
L0037  mov      x2, xzr
L0038  bl       ActorEntity::TriggerDie
L0039  ldr      x0, [x19, #0x200]
L0040  cbz      x0, L0051
L0041  ldp      x19, x30, [sp, #0x10]
L0042  mov      w1, #0x30
L0043  mov      x2, xzr
L0044  ldr      x20, [sp], #0x20
L0045  b        ActorEntityEventDispatcher::SendEvent
L0046  mov      w8, #1
L0047  strb     w8, [x19, #0x282]
L0048  ldp      x19, x30, [sp, #0x10]
L0049  ldr      x20, [sp], #0x20
L0050  ret
L0051  bl       ext_00011

; 100450  WarSoulEntity::OnPlaySkill(id)
L0000  strb     wzr, [x0, #0x281]
L0001  ret

; 100451  WarSoulEntity::OnPlaySkillEnd(finishSkillId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x280]
L0002  mov      x19, x0
L0003  mov      w9, #1
L0004  strb     w9, [x0, #0x281]
L0005  cbz      w8, L0019
L0006  ldr      w8, [x19, #0x274]
L0007  cmp      w8, w1
L0008  b.ne     L0019
L0009  mov      w1, #1
L0010  mov      x0, x19
L0011  mov      x2, xzr
L0012  strb     wzr, [x19, #0x280]
L0013  bl       ActorEntity::TriggerDie
L0014  ldr      x0, [x19, #0x200]
L0015  cbz      x0, L0034
L0016  mov      w1, #0x30
L0017  mov      x2, xzr
L0018  bl       ActorEntityEventDispatcher::SendEvent
L0019  ldrb     w8, [x19, #0x282]
L0020  cbz      w8, L0032
L0021  mov      w1, #1
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  strb     wzr, [x19, #0x282]
L0025  bl       ActorEntity::TriggerDie
L0026  ldr      x0, [x19, #0x200]
L0027  cbz      x0, L0034
L0028  mov      w1, #0x30
L0029  mov      x2, xzr
L0030  ldp      x19, x30, [sp], #0x10
L0031  b        ActorEntityEventDispatcher::SendEvent
L0032  ldp      x19, x30, [sp], #0x10
L0033  ret
L0034  bl       ext_00011

; 100452  WarSoulEntity::OnDestroy()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00336
L0005  adrp     x22, ext_00137
L0006  adrp     x21, ext_00332
L0007  ldrb     w8, [x20, #0xdd]
L0008  ldr      x22, [x22, #0x318]
L0009  ldr      x21, [x21, #0x7a8]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0026
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x318]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x338]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x7a8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x7b0]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0xdd]
L0026  ldr      x0, [x22]
L0027  ldr      x20, [x19, #0x200]
L0028  bl       ext_00004
L0029  ldr      x2, [x21]
L0030  mov      x1, x19
L0031  mov      x3, xzr
L0032  mov      x21, x0
L0033  bl       ext_00177
L0034  cbz      x20, L0071
L0035  adrp     x23, ext_00137
L0036  ldr      x23, [x23, #0x338]
L0037  adrp     x24, ext_00332
L0038  mov      w1, #0xf
L0039  mov      x0, x20
L0040  ldr      x3, [x23]
L0041  ldr      x24, [x24, #0x7b0]
L0042  mov      x2, x21
L0043  bl       ext_00179
L0044  ldr      x0, [x22]
L0045  ldr      x20, [x19, #0x200]
L0046  bl       ext_00004
L0047  ldr      x2, [x24]
L0048  mov      x1, x19
L0049  mov      x3, xzr
L0050  mov      x21, x0
L0051  bl       ext_00177
L0052  cbz      x20, L0071
L0053  ldr      x3, [x23]
L0054  mov      w1, #0xe
L0055  mov      x0, x20
L0056  mov      x2, x21
L0057  bl       ext_00179
L0058  ldr      x8, [x19, #0x10]
L0059  cbz      x8, L0071
L0060  ldr      x0, [x8, #0x58]
L0061  cbz      x0, L0071
L0062  add      x19, x19, #0x268
L0063  mov      x1, x19
L0064  bl       FTimerMgr::DestroyTimer
L0065  str      xzr, [x19]
L0066  ldp      x19, x30, [sp, #0x30]
L0067  ldp      x21, x20, [sp, #0x20]
L0068  ldp      x23, x22, [sp, #0x10]
L0069  ldr      x24, [sp], #0x40
L0070  ret
L0071  bl       ext_00011

; 100453  WarSoulEntity::AddAiCmpt()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xde]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x770]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xde]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0031
L0013  ldrb     w8, [x8, #0x50]
L0014  cbz      w8, L0018
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldr      x20, [sp], #0x20
L0017  ret
L0018  ldr      x8, [x19]
L0019  mov      x0, x19
L0020  ldr      x9, [x8, #0x238]
L0021  ldr      x1, [x8, #0x240]
L0022  blr      x9
L0023  cbz      w0, L0015
L0024  adrp     x8, ext_00241
L0025  ldr      x8, [x8, #0x770]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x1, [x8]
L0029  ldr      x20, [sp], #0x20
L0030  b        ext_00064
L0031  bl       ext_00011

; 100454  WarSoulEntity::AfterCreated()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00336
L0005  adrp     x21, ext_00241
L0006  ldrb     w8, [x20, #0xdf]
L0007  ldr      x21, [x21, #0x778]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x318]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x320]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x778]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00332
L0023  ldr      x0, [x0, #0x7a8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00332
L0026  ldr      x0, [x0, #0x7b0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00332
L0029  ldr      x0, [x0, #0x790]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00332
L0032  ldr      x0, [x0, #0x798]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xdf]
L0036  ldr      x1, [x21]
L0037  mov      x0, x19
L0038  bl       ext_00064
L0039  str      x0, [x19, #0xa8]
L0040  mov      x0, x19
L0041  mov      x1, xzr
L0042  bl       ActorEntity::AddSkillCaster
L0043  mov      x0, x19
L0044  bl       WarSoulEntity::AddSuitBuff
L0045  mov      x0, x19
L0046  bl       WarSoulEntity::get_HaveAppearTime
L0047  tbz      w0, #0, L0054
L0048  mov      w1, #0xb
L0049  mov      x0, x19
L0050  mov      x2, xzr
L0051  mov      x3, xzr
L0052  bl       ActorEntityEventHelper::SendStateEvent
L0053  b        L0092
L0054  mov      x0, x19
L0055  bl       WarSoulEntity::AddAiCmpt
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0171
L0058  ldr      x9, [x8, #0x20]
L0059  str      x9, [x19, #0x260]
L0060  ldr      x0, [x8, #0x58]
L0061  cbz      x0, L0171
L0062  add      x20, x19, #0x268
L0063  mov      x1, x20
L0064  bl       FTimerMgr::DestroyTimer
L0065  ldr      x8, [x19, #0x10]
L0066  cbz      x8, L0171
L0067  adrp     x22, ext_00023
L0068  adrp     x23, ext_00332
L0069  ldr      x21, [x8, #0x58]
L0070  ldr      x22, [x22, #0xb28]
L0071  ldr      x23, [x23, #0x790]
L0072  mov      x0, x19
L0073  bl       WarSoulEntity::get_AllTime
L0074  ldr      x8, [x22]
L0075  mov      x22, x0
L0076  mov      x0, x8
L0077  bl       ext_00004
L0078  ldr      x2, [x23]
L0079  mov      x1, x19
L0080  mov      x3, xzr
L0081  mov      x23, x0
L0082  bl       ext_00024
L0083  cbz      x21, L0171
L0084  adrp     x8, ext_00332
L0085  ldr      x8, [x8, #0x798]
L0086  mov      x0, x21
L0087  mov      x2, x22
L0088  mov      x3, x23
L0089  ldr      x1, [x8]
L0090  bl       FTimerMgr::CreateOnceTimer
L0091  str      x0, [x20]
L0092  ldr      w1, [x19, #0x270]
L0093  cbz      w1, L0102
L0094  ldr      x0, [x19, #0x228]
L0095  cbz      x0, L0171
L0096  mov      w3, #1
L0097  mov      x2, xzr
L0098  mov      w4, wzr
L0099  mov      x5, xzr
L0100  mov      x6, xzr
L0101  bl       SkillCaster::PlaySkill
L0102  adrp     x22, ext_00137
L0103  ldr      x22, [x22, #0x318]
L0104  adrp     x21, ext_00332
L0105  ldr      x20, [x19, #0x200]
L0106  ldr      x0, [x22]
L0107  ldr      x21, [x21, #0x7b0]
L0108  bl       ext_00004
L0109  ldr      x2, [x21]
L0110  mov      x1, x19
L0111  mov      x3, xzr
L0112  mov      x21, x0
L0113  bl       ext_00177
L0114  cbz      x20, L0171
L0115  adrp     x23, ext_00137
L0116  ldr      x23, [x23, #0x320]
L0117  adrp     x24, ext_00332
L0118  mov      w1, #0xe
L0119  mov      x0, x20
L0120  ldr      x4, [x23]
L0121  ldr      x24, [x24, #0x7a8]
L0122  mov      x2, x21
L0123  mov      x3, x19
L0124  bl       ext_00178
L0125  ldr      x0, [x22]
L0126  ldr      x20, [x19, #0x200]
L0127  bl       ext_00004
L0128  ldr      x2, [x24]
L0129  mov      x1, x19
L0130  mov      x3, xzr
L0131  mov      x21, x0
L0132  bl       ext_00177
L0133  cbz      x20, L0171
L0134  ldr      x4, [x23]
L0135  mov      w1, #0xf
L0136  mov      x0, x20
L0137  mov      x2, x21
L0138  mov      x3, x19
L0139  bl       ext_00178
L0140  ldr      x0, [x19, #0x200]
L0141  cbz      x0, L0171
L0142  mov      w1, #0x2f
L0143  mov      x2, xzr
L0144  bl       ActorEntityEventDispatcher::SendEvent
L0145  ldr      x8, [x19, #0x248]
L0146  cbz      x8, L0166
L0147  ldr      x0, [x19, #0xa0]
L0148  cbz      x0, L0171
L0149  ldrb     w9, [x19, #0x283]
L0150  mov      w10, #0x3c
L0151  mov      x2, x19
L0152  ldp      x19, x30, [sp, #0x30]
L0153  cmp      w9, #0
L0154  mov      w9, #0x38
L0155  csel     x9, x9, x10, eq
L0156  ldr      w1, [x8, x9]
L0157  ldp      x21, x20, [sp, #0x20]
L0158  ldp      x23, x22, [sp, #0x10]
L0159  mov      w3, wzr
L0160  mov      w4, wzr
L0161  mov      w5, wzr
L0162  mov      w6, wzr
L0163  mov      x7, xzr
L0164  ldr      x24, [sp], #0x40
L0165  b        BuffManger::AddBuff
L0166  ldp      x19, x30, [sp, #0x30]
L0167  ldp      x21, x20, [sp, #0x20]
L0168  ldp      x23, x22, [sp, #0x10]
L0169  ldr      x24, [sp], #0x40
L0170  ret
L0171  bl       ext_00011

; 100455  WarSoulEntity::AddSuitBuff()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xe0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0x538]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x548]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe0]
L0014  ldr      x8, [x19, #0x258]
L0015  cbz      x8, L0044
L0016  ldr      x0, [x8, #0x30]
L0017  cbz      x0, L0044
L0018  adrp     x21, ext_00023
L0019  ldr      x21, [x21, #0x548]
L0020  mov      w20, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w20, w8
L0023  b.ge     L0044
L0024  ldr      x2, [x21]
L0025  mov      w1, w20
L0026  bl       ext_00193
L0027  ldr      x8, [x19, #0xa0]
L0028  cbz      x8, L0043
L0029  mov      w1, w0
L0030  mov      x0, x8
L0031  mov      x2, x19
L0032  mov      w3, wzr
L0033  mov      w4, wzr
L0034  mov      w5, wzr
L0035  mov      w6, wzr
L0036  mov      x7, xzr
L0037  bl       BuffManger::AddBuff
L0038  ldr      x8, [x19, #0x258]
L0039  cbz      x8, L0043
L0040  ldr      x0, [x8, #0x30]
L0041  add      w20, w20, #1
L0042  cbnz     x0, L0021
L0043  bl       ext_00011
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldp      x21, x20, [sp], #0x20
L0046  ret

; 100456  WarSoulEntity::get_HaveAppearTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xe1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe1]
L0011  ldr      x8, [x19, #0x190]
L0012  cbz      x8, L0029
L0013  adrp     x9, ext_00001
L0014  ldr      x9, [x9, #0x698]
L0015  ldr      x19, [x8, #0x58]
L0016  ldr      x0, [x9]
L0017  ldr      w9, [x0, #0xe0]
L0018  cbnz     w9, L0020
L0019  bl       ext_00016
L0020  mov      w0, wzr
L0021  mov      x1, xzr
L0022  bl       FP::op_Implicit
L0023  mov      x1, x0
L0024  mov      x0, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  mov      x2, xzr
L0027  ldr      x20, [sp], #0x20
L0028  b        FP::op_GreaterThan
L0029  bl       ext_00011

; 100457  WarSoulEntity::OnActorStateChange(oldVal, newVal)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00336
L0004  ldrb     w8, [x22, #0xe2]
L0005  mov      w21, w2
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0xb28]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x790]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x798]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xe2]
L0020  mov      x0, x19
L0021  mov      w1, w20
L0022  mov      w2, w21
L0023  mov      x3, xzr
L0024  bl       ActorEntity::OnActorStateChange
L0025  cmp      w20, #7
L0026  b.ne     L0065
L0027  mov      x0, x19
L0028  bl       WarSoulEntity::AddAiCmpt
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0069
L0031  ldr      x9, [x8, #0x20]
L0032  str      x9, [x19, #0x260]
L0033  ldr      x0, [x8, #0x58]
L0034  cbz      x0, L0069
L0035  add      x20, x19, #0x268
L0036  mov      x1, x20
L0037  bl       FTimerMgr::DestroyTimer
L0038  ldr      x8, [x19, #0x10]
L0039  cbz      x8, L0069
L0040  adrp     x22, ext_00023
L0041  adrp     x23, ext_00332
L0042  ldr      x21, [x8, #0x58]
L0043  ldr      x22, [x22, #0xb28]
L0044  ldr      x23, [x23, #0x790]
L0045  mov      x0, x19
L0046  bl       WarSoulEntity::get_AllTime
L0047  ldr      x8, [x22]
L0048  mov      x22, x0
L0049  mov      x0, x8
L0050  bl       ext_00004
L0051  ldr      x2, [x23]
L0052  mov      x1, x19
L0053  mov      x3, xzr
L0054  mov      x23, x0
L0055  bl       ext_00024
L0056  cbz      x21, L0069
L0057  adrp     x8, ext_00332
L0058  ldr      x8, [x8, #0x798]
L0059  mov      x0, x21
L0060  mov      x2, x22
L0061  mov      x3, x23
L0062  ldr      x1, [x8]
L0063  bl       FTimerMgr::CreateOnceTimer
L0064  str      x0, [x20]
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011

; 100458  WarSoulEntity::CanBeBackOff()
L0000  mov      w0, wzr
L0001  ret

; 100459  WarSoulEntity::OnInitActorAttr()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x188]
L0002  cbz      x8, L0006
L0003  mov      w0, #1
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 100460  WarSoulEntity::GetAITaskID()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  ldrb     w8, [x20, #0xe3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x968]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe3]
L0011  ldr      x8, [x19, #0x258]
L0012  cbz      x8, L0029
L0013  adrp     x8, ext_00202
L0014  ldr      x8, [x8, #0x968]
L0015  ldr      x0, [x8]
L0016  bl       ext_00030
L0017  ldr      x8, [x19, #0x258]
L0018  cbz      x8, L0035
L0019  cbz      x0, L0035
L0020  ldr      w2, [x8, #0x18]
L0021  ldr      w1, [x8, #0x10]
L0022  mov      x3, xzr
L0023  bl       WarSoulConfigMgr::GetWarSoulStarConfig
L0024  cbz      x0, L0032
L0025  ldrb     w8, [x19, #0x283]
L0026  cbz      w8, L0031
L0027  ldr      w0, [x0, #0x30]
L0028  b        L0032
L0029  mov      w0, wzr
L0030  b        L0032
L0031  ldr      w0, [x0, #0x20]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldr      x20, [sp], #0x20
L0034  ret
L0035  bl       ext_00011

; 100461  WarSoulEntity::GetTypeId()
L0000  mov      w0, #3
L0001  ret

; 100462  WarSoulEntity::get_ActorType()
L0000  mov      w0, #4
L0001  ret

; 100463  WarSoulEntity::InitModelAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00336
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xe4]
L0005  ldr      x21, [x21, #0x3a0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x3a0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe4]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  ldr      x8, [x19, #0x248]
L0016  cbz      x8, L0050
L0017  cbz      x0, L0050
L0018  ldr      w1, [x8, #0x14]
L0019  mov      x2, xzr
L0020  bl       ModelConfigMgr::GetModelConfig
L0021  cbz      x0, L0047
L0022  ldr      x8, [x19, #0x190]
L0023  cbz      x8, L0050
L0024  ldr      x9, [x0, #0x28]
L0025  mov      x20, x0
L0026  str      x9, [x8, #0x58]
L0027  ldr      x8, [x19, #0x190]
L0028  cbz      x8, L0050
L0029  ldr      x9, [x20, #0x30]
L0030  str      x9, [x8, #0x60]
L0031  ldr      x0, [x19, #0x190]
L0032  cbz      x0, L0050
L0033  ldr      x1, [x20, #0x18]
L0034  mov      x2, xzr
L0035  bl       ActorConfigData::set_CapusRadius
L0036  ldr      x0, [x19, #0x190]
L0037  cbz      x0, L0050
L0038  ldr      x1, [x20, #0x20]
L0039  mov      x2, xzr
L0040  bl       ActorConfigData::set_CapusHeight
L0041  ldr      x8, [x19, #0x248]
L0042  cbz      x8, L0050
L0043  ldr      x9, [x19, #0x190]
L0044  cbz      x9, L0050
L0045  ldr      x8, [x8, #0x30]
L0046  str      x8, [x9, #0x20]
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 100464  WarSoulEntity::GetSkillByIdx(idx)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00336
L0003  ldrb     w8, [x21, #0xe5]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa80]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa88]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xe5]
L0015  ldr      x0, [x20, #0x278]
L0016  cbz      x0, L0034
L0017  ldrsw    x8, [x0, #0x18]
L0018  cmp      w8, #1
L0019  b.lt     L0030
L0020  mov      w9, w19
L0021  cmp      x9, x8
L0022  b.ge     L0030
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0xa88]
L0025  mov      w1, w19
L0026  ldp      x19, x30, [sp, #0x10]
L0027  ldr      x2, [x8]
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        ext_00038
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w0, wzr
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  bl       ext_00011

; 100465  WarSoulEntity::RecordDamage(damage)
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
L0010  cmp      w0, #4
L0011  b.ne     L0029
L0012  ldr      x8, [x21, #0x90]
L0013  cbz      x8, L0033
L0014  ldr      x9, [x21]
L0015  ldr      x22, [x8, #0x38]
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
L0028  b        BattleWarSoulMgr::RecordDamage
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011
