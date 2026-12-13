; 102327  BattleRuntimeInput::CollectInput(frameId)
L0000  sub      sp, sp, #0x100
L0001  str      x22, [sp, #0xd0]
L0002  stp      x21, x20, [sp, #0xe0]
L0003  stp      x19, x30, [sp, #0xf0]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xb4b]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xb4b]
L0019  ldrb     w8, [x19, #0x40]
L0020  cbz      w8, L0180
L0021  ldr      x0, [x19, #0x28]
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  bl       ActorEntity::op_Inequality
L0025  tbz      w0, #0, L0180
L0026  ldr      x0, [x19, #0x28]
L0027  cbz      x0, L0185
L0028  ldr      x8, [x0]
L0029  ldr      x9, [x8, #0x2a8]
L0030  ldr      x1, [x8, #0x2b0]
L0031  blr      x9
L0032  tbz      w0, #0, L0180
L0033  ldr      x0, [x19, #0x28]
L0034  cbz      x0, L0185
L0035  mov      x1, xzr
L0036  bl       ActorEntity::get_IsDied
L0037  tbnz     w0, #0, L0180
L0038  ldr      x0, [x19, #0x28]
L0039  cbz      x0, L0185
L0040  mov      x1, xzr
L0041  bl       HeroEntity::get_CanTrigger
L0042  tbz      w0, #0, L0045
L0043  ldr      x8, [x19, #0x30]
L0044  cbnz     x8, L0100
L0045  adrp     x20, ext_00001
L0046  ldr      x20, [x20, #0x688]
L0047  ldr      x8, [x19, #0x58]
L0048  ldur     q0, [x19, #0x48]
L0049  ldr      x0, [x20]
L0050  str      x8, [sp, #0xc0]
L0051  str      q0, [sp, #0xb0]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0056
L0054  bl       ext_00016
L0055  ldr      x0, [x20]
L0056  ldr      x8, [x0, #0xb8]
L0057  ldr      q0, [sp, #0xb0]
L0058  add      x0, sp, #0x90
L0059  add      x1, sp, #0x70
L0060  ldr      x9, [x8, #0x48]
L0061  ldur     q1, [x8, #0x38]
L0062  ldr      x8, [sp, #0xc0]
L0063  mov      x2, xzr
L0064  str      q0, [sp, #0x90]
L0065  str      x9, [sp, #0x80]
L0066  str      q1, [sp, #0x70]
L0067  str      x8, [sp, #0xa0]
L0068  bl       TSVector::op_Equality
L0069  tbz      w0, #0, L0180
L0070  ldr      x0, [x19, #0x28]
L0071  cbz      x0, L0185
L0072  ldr      x8, [x0]
L0073  ldr      x9, [x8, #0x268]
L0074  ldr      x1, [x8, #0x270]
L0075  add      x8, sp, #0x58
L0076  blr      x9
L0077  ldur     q0, [sp, #0x58]
L0078  ldr      x8, [sp, #0x68]
L0079  ldr      x0, [x20]
L0080  str      q0, [sp, #0xb0]
L0081  str      x8, [sp, #0xc0]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0086
L0084  bl       ext_00016
L0085  ldr      x0, [x20]
L0086  ldr      x8, [x0, #0xb8]
L0087  ldr      q0, [sp, #0xb0]
L0088  add      x0, sp, #0x40
L0089  add      x1, sp, #0x20
L0090  ldr      x9, [x8, #0x48]
L0091  ldur     q1, [x8, #0x38]
L0092  ldr      x8, [sp, #0xc0]
L0093  mov      x2, xzr
L0094  str      q0, [sp, #0x40]
L0095  str      x9, [sp, #0x30]
L0096  str      q1, [sp, #0x20]
L0097  str      x8, [sp, #0x50]
L0098  bl       TSVector::op_Inequality
L0099  tbz      w0, #0, L0180
L0100  ldr      x9, [x19, #0x18]
L0101  cbz      x9, L0185
L0102  ldr      x8, [x19, #0x30]
L0103  cbz      x8, L0185
L0104  ldr      x0, [x9, #0x38]
L0105  cbz      x0, L0185
L0106  ldr      x1, [x8, #0x18]
L0107  bl       PlayerManager::GetPlayerID
L0108  mov      w1, w0
L0109  mov      x0, x19
L0110  bl       BattleInput::FindCmdMgr
L0111  ldr      x8, [x19, #0x58]
L0112  ldur     q0, [x19, #0x48]
L0113  str      x8, [sp, #0xc0]
L0114  str      q0, [sp, #0xb0]
L0115  cbz      x0, L0185
L0116  ldr      q0, [sp, #0xb0]
L0117  ldr      x8, [sp, #0xc0]
L0118  mov      x1, sp
L0119  str      q0, [sp]
L0120  str      x8, [sp, #0x10]
L0121  bl       BattleCmdMgr::CanAddTouchScreenCmd
L0122  tbz      w0, #0, L0179
L0123  adrp     x8, ext_00202
L0124  ldr      x8, [x8, #0x408]
L0125  ldr      x0, [x8]
L0126  ldr      w8, [x0, #0xe0]
L0127  cbnz     w8, L0129
L0128  bl       ext_00016
L0129  mov      w0, #9
L0130  mov      x1, xzr
L0131  bl       FProtoUtil::BuildFrameCmdData
L0132  cbz      x0, L0185
L0133  ldr      x8, [x0, #0x18]
L0134  mov      x20, x0
L0135  cbz      x8, L0185
L0136  adrp     x9, ext_00001
L0137  ldr      x9, [x9, #0x698]
L0138  ldr      x22, [x8, #0x40]
L0139  ldr      x0, [x9]
L0140  add      x9, x19, #0x48
L0141  ldr      x21, [x9]
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  mov      w0, #0x64
L0146  mov      x1, xzr
L0147  bl       FP::op_Implicit
L0148  mov      x1, x0
L0149  mov      x0, x21
L0150  mov      x2, xzr
L0151  bl       FP::op_Multiply
L0152  mov      x1, xzr
L0153  bl       FP::op_Explicit
L0154  cbz      x22, L0185
L0155  strh     w0, [x22, #0x10]
L0156  ldr      x8, [x20, #0x18]
L0157  cbz      x8, L0185
L0158  ldr      x22, [x8, #0x40]
L0159  ldr      x21, [x19, #0x58]
L0160  mov      w0, #0x64
L0161  mov      x1, xzr
L0162  bl       FP::op_Implicit
L0163  mov      x1, x0
L0164  mov      x0, x21
L0165  mov      x2, xzr
L0166  bl       FP::op_Multiply
L0167  mov      x1, xzr
L0168  bl       FP::op_Explicit
L0169  cbz      x22, L0185
L0170  strh     w0, [x22, #0x12]
L0171  ldr      x8, [x19, #0x30]
L0172  cbz      x8, L0185
L0173  ldr      x9, [x19]
L0174  ldr      x2, [x8, #0x18]
L0175  mov      x0, x19
L0176  mov      x1, x20
L0177  ldp      x8, x3, [x9, #0x1c8]
L0178  blr      x8
L0179  strb     wzr, [x19, #0x40]
L0180  ldp      x19, x30, [sp, #0xf0]
L0181  ldp      x21, x20, [sp, #0xe0]
L0182  ldr      x22, [sp, #0xd0]
L0183  add      sp, sp, #0x100
L0184  ret
L0185  bl       ext_00011

; 102328  BattleRuntimeInput::SendGmCmd(gmCmd, playerID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x38]
L0002  cbz      x8, L0013
L0003  ldr      x9, [x8, #0x18]
L0004  cbz      x9, L0013
L0005  ldr      x9, [x9, #0x10]
L0006  cbz      x9, L0013
L0007  str      x1, [x9, #0x10]
L0008  ldr      x9, [x0]
L0009  mov      x1, x8
L0010  ldp      x4, x3, [x9, #0x1c8]
L0011  ldr      x30, [sp], #0x10
L0012  br       x4
L0013  bl       ext_00011

; 102329  BattleRuntimeInput::AddInputCmd(cmdData, roleID)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x18]
L0003  cbz      x8, L0016
L0004  mov      x19, x0
L0005  ldr      x0, [x8, #0x38]
L0006  cbz      x0, L0016
L0007  mov      x20, x1
L0008  mov      x1, x2
L0009  bl       PlayerManager::GetPlayerID
L0010  mov      w2, w0
L0011  mov      x0, x19
L0012  ldp      x19, x30, [sp, #0x10]
L0013  mov      x1, x20
L0014  ldr      x20, [sp], #0x20
L0015  b        BattleInput::AddCmdData
L0016  bl       ext_00011

; 102330  BattleRuntimeInput::LateUpdate()
L0000  ret

; 102331  BattleRuntimeInput::SendRelivePlayerCmd(player, actorConfigId, targetType)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  ldrb     w8, [x23, #0xb4c]
L0007  ldr      x24, [x24, #0x408]
L0008  mov      w21, w3
L0009  mov      w22, w2
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x408]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0xb4c]
L0018  ldr      x0, [x24]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, #1
L0023  mov      x1, xzr
L0024  bl       FProtoUtil::BuildFrameCmdData
L0025  cbz      x0, L0043
L0026  ldr      x8, [x0, #0x18]
L0027  mov      x1, x0
L0028  cbz      x8, L0043
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0043
L0031  str      w22, [x8, #0x14]
L0032  strb     w21, [x8, #0x10]
L0033  cbz      x20, L0043
L0034  ldr      x8, [x19]
L0035  ldr      x2, [x20, #0x18]
L0036  mov      x0, x19
L0037  ldp      x19, x30, [sp, #0x30]
L0038  ldp      x4, x3, [x8, #0x1c8]
L0039  ldp      x21, x20, [sp, #0x20]
L0040  ldp      x23, x22, [sp, #0x10]
L0041  ldr      x24, [sp], #0x40
L0042  br       x4
L0043  bl       ext_00011

; 102332  BattleRuntimeInput::SendReRandGPSkillCmd(player, cmdReRandType, gid, skillId, skillId2)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x26, ext_00202
L0007  ldrb     w8, [x25, #0xb4d]
L0008  ldr      x26, [x26, #0x408]
L0009  mov      w21, w5
L0010  mov      w22, w4
L0011  mov      w23, w3
L0012  mov      w24, w2
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0021
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x408]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x25, #0xb4d]
L0021  ldr      x0, [x26]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, #4
L0026  mov      x1, xzr
L0027  bl       FProtoUtil::BuildFrameCmdData
L0028  cbz      x0, L0048
L0029  ldr      x8, [x0, #0x18]
L0030  mov      x1, x0
L0031  cbz      x8, L0048
L0032  ldr      x8, [x8, #0x20]
L0033  cbz      x8, L0048
L0034  strb     w24, [x8, #0x14]
L0035  str      w23, [x8, #0x10]
L0036  stp      w22, w21, [x8, #0x18]
L0037  cbz      x20, L0048
L0038  ldr      x8, [x19]
L0039  ldr      x2, [x20, #0x18]
L0040  mov      x0, x19
L0041  ldp      x19, x30, [sp, #0x40]
L0042  ldp      x4, x3, [x8, #0x1c8]
L0043  ldp      x21, x20, [sp, #0x30]
L0044  ldp      x23, x22, [sp, #0x20]
L0045  ldp      x25, x24, [sp, #0x10]
L0046  ldr      x26, [sp], #0x50
L0047  br       x4
L0048  bl       ext_00011

; 102333  BattleRuntimeInput::SendSelectRandomSkillCmd(player, gid, skillIdx, skillIdx2)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x25, ext_00202
L0006  ldrb     w8, [x24, #0xb4e]
L0007  ldr      x25, [x25, #0x408]
L0008  mov      w21, w4
L0009  mov      w22, w3
L0010  mov      w23, w2
L0011  mov      x20, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0019
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x408]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x24, #0xb4e]
L0019  ldr      x0, [x25]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, #2
L0024  mov      x1, xzr
L0025  bl       FProtoUtil::BuildFrameCmdData
L0026  cbz      x0, L0044
L0027  ldr      x8, [x0, #0x18]
L0028  mov      x1, x0
L0029  cbz      x8, L0044
L0030  ldr      x8, [x8, #0x28]
L0031  cbz      x8, L0044
L0032  stp      w23, w22, [x8, #0x10]
L0033  str      w21, [x8, #0x18]
L0034  cbz      x20, L0044
L0035  ldr      x8, [x19]
L0036  ldr      x2, [x20, #0x18]
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x30]
L0039  ldp      x4, x3, [x8, #0x1c8]
L0040  ldp      x21, x20, [sp, #0x20]
L0041  ldp      x23, x22, [sp, #0x10]
L0042  ldp      x25, x24, [sp], #0x40
L0043  br       x4
L0044  bl       ext_00011

; 102334  BattleRuntimeInput::SendSelectHeroCmd(player, heroId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x22, #0xb4f]
L0006  ldr      x23, [x23, #0x408]
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xb4f]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, #8
L0021  mov      x1, xzr
L0022  bl       FProtoUtil::BuildFrameCmdData
L0023  cbz      x0, L0039
L0024  ldr      x8, [x0, #0x18]
L0025  mov      x1, x0
L0026  cbz      x8, L0039
L0027  ldr      x8, [x8, #0x38]
L0028  cbz      x8, L0039
L0029  str      w21, [x8, #0x10]
L0030  cbz      x20, L0039
L0031  ldr      x8, [x19]
L0032  ldr      x2, [x20, #0x18]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x4, x3, [x8, #0x1c8]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  br       x4
L0039  bl       ext_00011

; 102335  BattleRuntimeInput::SendTouchAttackCmd(player, captainHero, pos)
L0000  mov      w8, #1
L0001  stp      x2, x1, [x0, #0x28]
L0002  strb     w8, [x0, #0x40]
L0003  ldr      x8, [x3, #0x10]
L0004  ldr      q0, [x3]
L0005  str      x8, [x0, #0x58]
L0006  stur     q0, [x0, #0x48]
L0007  ret

; 102336  BattleRuntimeInput::SendAutoAtkCmd(player, isAutoAtk)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x22, #0xb50]
L0006  ldr      x23, [x23, #0x408]
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xb50]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, #0xa
L0021  mov      x1, xzr
L0022  bl       FProtoUtil::BuildFrameCmdData
L0023  cbz      x0, L0040
L0024  ldr      x8, [x0, #0x18]
L0025  mov      x1, x0
L0026  cbz      x8, L0040
L0027  ldr      x8, [x8, #0x48]
L0028  cbz      x8, L0040
L0029  and      w9, w21, #1
L0030  strb     w9, [x8, #0x10]
L0031  cbz      x20, L0040
L0032  ldr      x8, [x19]
L0033  ldr      x2, [x20, #0x18]
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x4, x3, [x8, #0x1c8]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  br       x4
L0040  bl       ext_00011

; 102337  BattleRuntimeInput::SendAutoPlaySuperSkill(player, isAuto)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x22, #0xb51]
L0006  ldr      x23, [x23, #0x408]
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xb51]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, #0x13
L0021  mov      x1, xzr
L0022  bl       FProtoUtil::BuildFrameCmdData
L0023  cbz      x0, L0040
L0024  ldr      x8, [x0, #0x18]
L0025  mov      x1, x0
L0026  cbz      x8, L0040
L0027  ldr      x8, [x8, #0x90]
L0028  cbz      x8, L0040
L0029  and      w9, w21, #1
L0030  strb     w9, [x8, #0x10]
L0031  cbz      x20, L0040
L0032  ldr      x8, [x19]
L0033  ldr      x2, [x20, #0x18]
L0034  mov      x0, x19
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x4, x3, [x8, #0x1c8]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  br       x4
L0040  bl       ext_00011

; 102338  BattleRuntimeInput::SendChangeHeroCmd(player, heroProfession)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x22, #0xb52]
L0006  ldr      x23, [x23, #0x408]
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xb52]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, #0x14
L0021  mov      x1, xzr
L0022  bl       FProtoUtil::BuildFrameCmdData
L0023  cbz      x0, L0039
L0024  ldr      x8, [x0, #0x18]
L0025  mov      x1, x0
L0026  cbz      x8, L0039
L0027  ldr      x8, [x8, #0x98]
L0028  cbz      x8, L0039
L0029  str      w21, [x8, #0x10]
L0030  cbz      x20, L0039
L0031  ldr      x8, [x19]
L0032  ldr      x2, [x20, #0x18]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x4, x3, [x8, #0x1c8]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  br       x4
L0039  bl       ext_00011

; 102339  BattleRuntimeInput::SendUpgradeHeroCmd(player, heroId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x22, #0xb53]
L0006  ldr      x23, [x23, #0x408]
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xb53]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, #0xb
L0021  mov      x1, xzr
L0022  bl       FProtoUtil::BuildFrameCmdData
L0023  cbz      x0, L0039
L0024  ldr      x8, [x0, #0x18]
L0025  mov      x1, x0
L0026  cbz      x8, L0039
L0027  ldr      x8, [x8, #0x50]
L0028  cbz      x8, L0039
L0029  str      w21, [x8, #0x10]
L0030  cbz      x20, L0039
L0031  ldr      x8, [x19]
L0032  ldr      x2, [x20, #0x18]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x4, x3, [x8, #0x1c8]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  br       x4
L0039  bl       ext_00011

; 102340  BattleRuntimeInput::SendClickDropItemCmd(player, itemId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xb54]
L0006  mov      w21, w2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x408]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xf68]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xf70]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xb54]
L0021  ldr      x8, [x20, #0x18]
L0022  cbz      x8, L0084
L0023  cbz      x19, L0084
L0024  ldr      x0, [x8, #0x38]
L0025  cbz      x0, L0084
L0026  ldr      x1, [x19, #0x18]
L0027  bl       PlayerManager::GetPlayerID
L0028  mov      w1, w0
L0029  mov      x0, x20
L0030  bl       BattleInput::FindCmdMgr
L0031  cbz      x0, L0084
L0032  mov      x22, x0
L0033  ldr      x0, [x0, #0x20]
L0034  cbz      x0, L0084
L0035  adrp     x25, ext_00202
L0036  adrp     x24, ext_00202
L0037  ldr      x25, [x25, #0xf70]
L0038  ldr      x24, [x24, #0x408]
L0039  mov      w23, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w23, w8
L0042  b.ge     L0056
L0043  ldr      x2, [x25]
L0044  mov      w1, w23
L0045  bl       ext_00039
L0046  cbz      x0, L0084
L0047  ldr      x8, [x0]
L0048  ldp      x9, x1, [x8, #0x1a8]
L0049  blr      x9
L0050  cmp      w0, #0xc
L0051  b.eq     L0079
L0052  ldr      x0, [x22, #0x20]
L0053  add      w23, w23, #1
L0054  cbnz     x0, L0040
L0055  b        L0084
L0056  ldr      x0, [x24]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      w0, #0xc
L0061  mov      x1, xzr
L0062  bl       FProtoUtil::BuildFrameCmdData
L0063  cbz      x0, L0084
L0064  ldr      x8, [x0, #0x18]
L0065  mov      x1, x0
L0066  cbz      x8, L0084
L0067  ldr      x8, [x8, #0x58]
L0068  cbz      x8, L0084
L0069  str      w21, [x8, #0x10]
L0070  ldr      x8, [x20]
L0071  ldr      x2, [x19, #0x18]
L0072  mov      x0, x20
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x4, x3, [x8, #0x1c8]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldp      x25, x24, [sp], #0x40
L0078  br       x4
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  ldp      x25, x24, [sp], #0x40
L0083  ret
L0084  bl       ext_00011

; 102341  BattleRuntimeInput::SendGetDummyPoint(player, actorID, dummyPoint, pos, forward)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x26, ext_00202
L0007  ldrb     w8, [x25, #0xb55]
L0008  ldr      x26, [x26, #0x408]
L0009  mov      x21, x5
L0010  mov      x22, x4
L0011  mov      w23, w3
L0012  mov      w24, w2
L0013  mov      x20, x1
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0021
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x408]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x25, #0xb55]
L0021  ldr      x0, [x26]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, #0xd
L0026  mov      x1, xzr
L0027  bl       FProtoUtil::BuildFrameCmdData
L0028  cbz      x0, L0055
L0029  ldr      x8, [x0, #0x18]
L0030  mov      x1, x0
L0031  cbz      x8, L0055
L0032  ldr      x8, [x8, #0x60]
L0033  cbz      x8, L0055
L0034  str      w24, [x8, #0x10]
L0035  strb     w23, [x8, #0x14]
L0036  ldr      x9, [x22]
L0037  str      x9, [x8, #0x18]
L0038  ldr      x9, [x22, #0x10]
L0039  str      x9, [x8, #0x20]
L0040  ldr      x9, [x21]
L0041  str      x9, [x8, #0x28]
L0042  ldr      x9, [x21, #0x10]
L0043  str      x9, [x8, #0x30]
L0044  cbz      x20, L0055
L0045  ldr      x8, [x19]
L0046  ldr      x2, [x20, #0x18]
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x40]
L0049  ldp      x4, x3, [x8, #0x1c8]
L0050  ldp      x21, x20, [sp, #0x30]
L0051  ldp      x23, x22, [sp, #0x20]
L0052  ldp      x25, x24, [sp, #0x10]
L0053  ldr      x26, [sp], #0x50
L0054  br       x4
L0055  bl       ext_00011

; 102342  BattleRuntimeInput::ReRandomSmallGameWeapon(player)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  ldrb     w8, [x21, #0xb56]
L0006  ldr      x22, [x22, #0x408]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x408]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xb56]
L0015  ldr      x0, [x22]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, #0xe
L0020  mov      x1, xzr
L0021  bl       FProtoUtil::BuildFrameCmdData
L0022  cbz      x20, L0032
L0023  ldr      x8, [x19]
L0024  mov      x1, x0
L0025  ldr      x2, [x20, #0x18]
L0026  mov      x0, x19
L0027  ldp      x4, x3, [x8, #0x1c8]
L0028  ldp      x19, x30, [sp, #0x20]
L0029  ldp      x21, x20, [sp, #0x10]
L0030  ldr      x22, [sp], #0x30
L0031  br       x4
L0032  bl       ext_00011

; 102343  BattleRuntimeInput::SmallGameMoveWeapon(player, gid, isMoveToSelectArea, selectGridIDList)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x25, ext_00202
L0006  ldrb     w8, [x22, #0xb57]
L0007  ldr      x25, [x25, #0x408]
L0008  mov      x21, x4
L0009  mov      w23, w3
L0010  mov      w24, w2
L0011  mov      x20, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x408]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x538]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x548]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xb57]
L0025  ldr      x0, [x25]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, #0xf
L0030  mov      x1, xzr
L0031  bl       FProtoUtil::BuildFrameCmdData
L0032  cbz      x0, L0079
L0033  ldr      x8, [x0, #0x18]
L0034  mov      x22, x0
L0035  cbz      x8, L0079
L0036  ldr      x8, [x8, #0x70]
L0037  cbz      x8, L0079
L0038  and      w9, w23, #1
L0039  str      w24, [x8, #0x10]
L0040  strb     w9, [x8, #0x14]
L0041  cbz      x21, L0079
L0042  ldr      w9, [x21, #0x18]
L0043  cmp      w9, #1
L0044  str      w9, [x8, #0x18]
L0045  b.lt     L0068
L0046  adrp     x24, ext_00023
L0047  ldr      x24, [x24, #0x548]
L0048  mov      x23, xzr
L0049  ldr      x2, [x24]
L0050  mov      x0, x21
L0051  mov      w1, w23
L0052  bl       ext_00193
L0053  ldr      x8, [x22, #0x18]
L0054  cbz      x8, L0079
L0055  ldr      x8, [x8, #0x70]
L0056  cbz      x8, L0079
L0057  ldr      x8, [x8, #0x20]
L0058  cbz      x8, L0079
L0059  ldr      w9, [x8, #0x18]
L0060  cmp      x23, x9
L0061  b.hs     L0080
L0062  add      x8, x8, x23, lsl #2
L0063  str      w0, [x8, #0x20]
L0064  ldrsw    x8, [x21, #0x18]
L0065  add      x23, x23, #1
L0066  cmp      x23, x8
L0067  b.lt     L0049
L0068  cbz      x20, L0079
L0069  ldr      x8, [x19]
L0070  ldr      x2, [x20, #0x18]
L0071  mov      x0, x19
L0072  mov      x1, x22
L0073  ldp      x4, x3, [x8, #0x1c8]
L0074  ldp      x19, x30, [sp, #0x30]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldp      x25, x24, [sp], #0x40
L0078  br       x4
L0079  bl       ext_00011
L0080  bl       ext_00012

; 102344  BattleRuntimeInput::WarSoulEnter(player, warSoulId, pos)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  ldrb     w8, [x23, #0xb58]
L0007  ldr      x24, [x24, #0x408]
L0008  mov      x21, x3
L0009  mov      w22, w2
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x408]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x23, #0xb58]
L0018  ldr      x0, [x24]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, #0x11
L0023  mov      x1, xzr
L0024  bl       FProtoUtil::BuildFrameCmdData
L0025  cbz      x0, L0046
L0026  ldr      x8, [x0, #0x18]
L0027  mov      x1, x0
L0028  cbz      x8, L0046
L0029  ldr      x8, [x8, #0x80]
L0030  cbz      x8, L0046
L0031  str      w22, [x8, #0x10]
L0032  ldr      x9, [x21]
L0033  str      x9, [x8, #0x18]
L0034  ldr      x9, [x21, #0x10]
L0035  str      x9, [x8, #0x20]
L0036  cbz      x20, L0046
L0037  ldr      x8, [x19]
L0038  ldr      x2, [x20, #0x18]
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldp      x4, x3, [x8, #0x1c8]
L0042  ldp      x21, x20, [sp, #0x20]
L0043  ldp      x23, x22, [sp, #0x10]
L0044  ldr      x24, [sp], #0x40
L0045  br       x4
L0046  bl       ext_00011

; 102345  BattleRuntimeInput::PlaySuperSkill(player, heroId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x22, #0xb59]
L0006  ldr      x23, [x23, #0x408]
L0007  mov      w21, w2
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x408]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xb59]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      w0, #0x12
L0021  mov      x1, xzr
L0022  bl       FProtoUtil::BuildFrameCmdData
L0023  cbz      x0, L0039
L0024  ldr      x8, [x0, #0x18]
L0025  mov      x1, x0
L0026  cbz      x8, L0039
L0027  ldr      x8, [x8, #0x88]
L0028  cbz      x8, L0039
L0029  str      w21, [x8, #0x10]
L0030  cbz      x20, L0039
L0031  ldr      x8, [x19]
L0032  ldr      x2, [x20, #0x18]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x4, x3, [x8, #0x1c8]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  br       x4
L0039  bl       ext_00011

; 102346  BattleRuntimeInput::TeamSendEmojiCmd(player, emojiID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xb5a]
L0006  mov      w21, w2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x408]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xf68]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xf70]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xb5a]
L0021  ldr      x8, [x20, #0x18]
L0022  cbz      x8, L0084
L0023  cbz      x19, L0084
L0024  ldr      x0, [x8, #0x38]
L0025  cbz      x0, L0084
L0026  ldr      x1, [x19, #0x18]
L0027  bl       PlayerManager::GetPlayerID
L0028  mov      w1, w0
L0029  mov      x0, x20
L0030  bl       BattleInput::FindCmdMgr
L0031  cbz      x0, L0084
L0032  mov      x22, x0
L0033  ldr      x0, [x0, #0x20]
L0034  cbz      x0, L0084
L0035  adrp     x25, ext_00202
L0036  adrp     x24, ext_00202
L0037  ldr      x25, [x25, #0xf70]
L0038  ldr      x24, [x24, #0x408]
L0039  mov      w23, wzr
L0040  ldr      w8, [x0, #0x18]
L0041  cmp      w23, w8
L0042  b.ge     L0056
L0043  ldr      x2, [x25]
L0044  mov      w1, w23
L0045  bl       ext_00039
L0046  cbz      x0, L0084
L0047  ldr      x8, [x0]
L0048  ldp      x9, x1, [x8, #0x1a8]
L0049  blr      x9
L0050  cmp      w0, #0x10
L0051  b.eq     L0079
L0052  ldr      x0, [x22, #0x20]
L0053  add      w23, w23, #1
L0054  cbnz     x0, L0040
L0055  b        L0084
L0056  ldr      x0, [x24]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      w0, #0x10
L0061  mov      x1, xzr
L0062  bl       FProtoUtil::BuildFrameCmdData
L0063  cbz      x0, L0084
L0064  ldr      x8, [x0, #0x18]
L0065  mov      x1, x0
L0066  cbz      x8, L0084
L0067  ldr      x8, [x8, #0x78]
L0068  cbz      x8, L0084
L0069  str      w21, [x8, #0x10]
L0070  ldr      x8, [x20]
L0071  ldr      x2, [x19, #0x18]
L0072  mov      x0, x20
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x4, x3, [x8, #0x1c8]
L0075  ldp      x21, x20, [sp, #0x20]
L0076  ldp      x23, x22, [sp, #0x10]
L0077  ldp      x25, x24, [sp], #0x40
L0078  br       x4
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  ldp      x25, x24, [sp], #0x40
L0083  ret
L0084  bl       ext_00011

; 102347  BattleRuntimeInput::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xb5b]
L0005  ldr      x21, [x21, #0x408]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x408]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb5b]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FProtoUtil::BuildFrameCmdData
L0020  str      x0, [x19, #0x38]
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  b        BattleInput::.ctor
