; 99429  MonsterEntity::get_Cfg()
L0000  ldr      x0, [x0, #0x248]
L0001  ret

; 99430  MonsterEntity::get_ActorConfigId()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99431  MonsterEntity::GetActorName()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00241
L0005  ldrb     w8, [x21, #0xe8c]
L0006  ldr      x20, [x20, #0x768]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x768]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xe8c]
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

; 99432  MonsterEntity::.ctor(context)
L0000  mov      x2, xzr
L0001  b        ActorEntity::.ctor

; 99433  MonsterEntity::OnCreate(createData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00137
L0005  ldrb     w8, [x21, #0xe8d]
L0006  ldr      x22, [x22, #0x140]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x140]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xe8d]
L0015  ldr      x0, [x22]
L0016  bl       ext_00030
L0017  cbz      x20, L0037
L0018  cbz      x0, L0037
L0019  ldr      w1, [x20, #0x78]
L0020  mov      x2, xzr
L0021  bl       MonsterConfigMgr::GetMonsterCfg
L0022  str      x0, [x19, #0x248]
L0023  cbz      x0, L0031
L0024  mov      w1, #1
L0025  mov      x0, x19
L0026  str      wzr, [x19, #0x150]
L0027  str      wzr, [x19, #0x14c]
L0028  mov      w20, #1
L0029  bl       MonsterEntity::OnBossBornOrDead
L0030  b        L0032
L0031  mov      w20, wzr
L0032  mov      w0, w20
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  ret
L0037  bl       ext_00011

; 99434  MonsterEntity::OnDestroy()
L0000  mov      w1, wzr
L0001  b        MonsterEntity::OnBossBornOrDead

; 99435  MonsterEntity::OnEnterMap()
L0000  sub      sp, sp, #0x60
L0001  str      x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe8e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x770]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x778]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x780]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xe8e]
L0021  stp      xzr, xzr, [sp, #0x28]
L0022  str      xzr, [sp, #0x20]
L0023  ldr      x8, [x19, #0x50]
L0024  cbz      x8, L0100
L0025  adrp     x9, ext_00241
L0026  ldr      x9, [x9, #0x778]
L0027  ldr      x10, [x8, #0x68]
L0028  ldur     q0, [x8, #0x58]
L0029  mov      x0, x19
L0030  ldr      x1, [x9]
L0031  str      x10, [sp, #0x30]
L0032  str      q0, [sp, #0x20]
L0033  bl       ext_00064
L0034  str      x0, [x19, #0xa8]
L0035  cbz      x0, L0043
L0036  ldr      q0, [sp, #0x20]
L0037  ldr      x8, [sp, #0x30]
L0038  mov      x1, sp
L0039  mov      x2, xzr
L0040  str      q0, [sp]
L0041  str      x8, [sp, #0x10]
L0042  bl       ActorMoveCmpt::SetEndTargetPos
L0043  mov      x0, x19
L0044  mov      x1, xzr
L0045  bl       ActorEntity::AddSkillCaster
L0046  ldr      x8, [x19, #0x10]
L0047  cbz      x8, L0100
L0048  ldrb     w8, [x8, #0x50]
L0049  cbz      w8, L0052
L0050  ldrb     w8, [x19, #0x80]
L0051  cbz      w8, L0063
L0052  ldr      x8, [x19]
L0053  mov      x0, x19
L0054  ldr      x9, [x8, #0x238]
L0055  ldr      x1, [x8, #0x240]
L0056  blr      x9
L0057  cbz      w0, L0063
L0058  adrp     x8, ext_00241
L0059  ldr      x8, [x8, #0x770]
L0060  mov      x0, x19
L0061  ldr      x1, [x8]
L0062  bl       ext_00064
L0063  ldr      x8, [x19, #0x190]
L0064  cbz      x8, L0100
L0065  adrp     x9, ext_00001
L0066  ldr      x9, [x9, #0x698]
L0067  ldr      x20, [x8, #0x58]
L0068  ldr      x0, [x9]
L0069  ldr      w9, [x0, #0xe0]
L0070  cbnz     w9, L0072
L0071  bl       ext_00016
L0072  mov      w0, wzr
L0073  mov      x1, xzr
L0074  bl       FP::op_Implicit
L0075  mov      x1, x0
L0076  mov      x0, x20
L0077  mov      x2, xzr
L0078  bl       FP::op_GreaterThan
L0079  tbz      w0, #0, L0085
L0080  mov      w1, #0xb
L0081  mov      x0, x19
L0082  mov      x2, xzr
L0083  mov      x3, xzr
L0084  bl       ActorEntityEventHelper::SendStateEvent
L0085  ldr      x8, [x19, #0x248]
L0086  cbz      x8, L0100
L0087  ldrb     w8, [x8, #0xa1]
L0088  cmp      w8, #1
L0089  b.ne     L0095
L0090  adrp     x8, ext_00241
L0091  ldr      x8, [x8, #0x780]
L0092  mov      x0, x19
L0093  ldr      x1, [x8]
L0094  bl       ext_00064
L0095  ldp      x19, x30, [sp, #0x50]
L0096  ldr      x20, [sp, #0x40]
L0097  mov      w0, #1
L0098  add      sp, sp, #0x60
L0099  ret
L0100  bl       ext_00011

; 99436  MonsterEntity::IsMoreAnimMonster()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0008
L0003  ldrb     w8, [x8, #0xa1]
L0004  cmp      w8, #1
L0005  cset     w0, eq
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 99437  MonsterEntity::ChangeToNextAnimState()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe8f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x788]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe8f]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0028
L0013  ldrb     w8, [x8, #0xa1]
L0014  cmp      w8, #1
L0015  b.ne     L0025
L0016  adrp     x8, ext_00241
L0017  ldr      x8, [x8, #0x788]
L0018  mov      x0, x19
L0019  ldr      x1, [x8]
L0020  bl       ext_00051
L0021  cbz      x0, L0025
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  b        MonsterMoreAnimStateCmpt::ChangeToNextAnimState
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret
L0028  bl       ext_00011

; 99438  MonsterEntity::get_IsNotToBeSelected()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe90]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0x958]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x980]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xed8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xee0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xe90]
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  bl       ActorEntity::get_IsNotToBeSelected
L0027  tbz      w0, #0, L0030
L0028  mov      w0, #1
L0029  b        L0054
L0030  ldr      x8, [x19, #0x248]
L0031  cbz      x8, L0053
L0032  adrp     x9, ext_00191
L0033  ldr      x9, [x9, #0xed8]
L0034  ldrb     w1, [x8, #0xb0]
L0035  add      x0, sp, #0x1c
L0036  strh     wzr, [sp, #0x1c]
L0037  ldr      x2, [x9]
L0038  bl       ext_00256
L0039  ldrh     w8, [sp, #0x1c]
L0040  tst      w8, #0xff
L0041  b.eq     L0053
L0042  adrp     x9, ext_00017
L0043  ldr      x9, [x9, #0x980]
L0044  lsr      w1, w8, #8
L0045  add      x0, sp, #8
L0046  str      xzr, [sp, #8]
L0047  ldr      x2, [x9]
L0048  bl       ext_00227
L0049  ldr      w8, [sp, #0xc]
L0050  cmp      x8, #1
L0051  cset     w0, eq
L0052  b        L0054
L0053  mov      w0, wzr
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldr      x20, [sp, #0x10]
L0056  add      sp, sp, #0x30
L0057  ret

; 99439  MonsterEntity::CanBeBackOff()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe91]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0x958]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x980]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xed8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xee0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xe91]
L0027  ldr      x8, [x19, #0x248]
L0028  cbz      x8, L0058
L0029  adrp     x9, ext_00191
L0030  ldr      x9, [x9, #0xed8]
L0031  ldrb     w1, [x8, #0x60]
L0032  add      x0, sp, #0x1c
L0033  strh     wzr, [sp, #0x1c]
L0034  ldr      x2, [x9]
L0035  bl       ext_00256
L0036  ldrh     w8, [sp, #0x1c]
L0037  tst      w8, #0xff
L0038  b.eq     L0058
L0039  adrp     x9, ext_00017
L0040  ldr      x9, [x9, #0x980]
L0041  lsr      w1, w8, #8
L0042  add      x0, sp, #8
L0043  str      xzr, [sp, #8]
L0044  ldr      x2, [x9]
L0045  bl       ext_00227
L0046  ldr      x8, [sp, #8]
L0047  mov      w0, wzr
L0048  lsr      x9, x8, #0x20
L0049  cbnz     x9, L0059
L0050  tst      w8, #0xff
L0051  b.eq     L0059
L0052  ldr      x8, [x19, #0xa0]
L0053  cbz      x8, L0063
L0054  ldrb     w8, [x8, #0xac]
L0055  cmp      w8, #0
L0056  cset     w0, eq
L0057  b        L0059
L0058  mov      w0, wzr
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldr      x20, [sp, #0x10]
L0061  add      sp, sp, #0x30
L0062  ret
L0063  bl       ext_00011

; 99440  MonsterEntity::AfterCreated()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xe92]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x790]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00241
L0013  ldr      x0, [x0, #0x798]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0x9b8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xa80]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x538]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa88]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0x548]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xb58]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xe92]
L0035  mov      x0, x19
L0036  str      xzr, [sp, #8]
L0037  bl       MonsterEntity::OnMonsterBornAddBuff
L0038  ldr      x8, [x19, #0x248]
L0039  cbz      x8, L0087
L0040  ldr      w1, [x8, #0x40]
L0041  cbz      w1, L0052
L0042  ldr      x0, [x19, #0x228]
L0043  cbz      x0, L0087
L0044  mov      w3, #1
L0045  mov      x2, xzr
L0046  mov      w4, wzr
L0047  mov      x5, xzr
L0048  mov      x6, xzr
L0049  bl       SkillCaster::PlaySkill
L0050  ldr      x8, [x19, #0x248]
L0051  cbz      x8, L0087
L0052  adrp     x25, ext_00191
L0053  adrp     x20, ext_00241
L0054  adrp     x24, ext_00001
L0055  adrp     x23, ext_00023
L0056  adrp     x22, ext_00191
L0057  adrp     x21, ext_00241
L0058  ldr      x25, [x25, #0xb58]
L0059  ldr      x20, [x20, #0x790]
L0060  ldr      x24, [x24, #0xa88]
L0061  ldr      x23, [x23, #0x548]
L0062  ldr      x22, [x22, #0x9b8]
L0063  ldr      x21, [x21, #0x798]
L0064  mov      x26, xzr
L0065  ldr      x9, [x8, #0x38]
L0066  cbz      x9, L0087
L0067  ldr      w10, [x9, #0x18]
L0068  cmp      x26, w10, sxtw
L0069  b.ge     L0088
L0070  cmp      x26, x10
L0071  b.hs     L0229
L0072  add      x9, x9, x26, lsl #2
L0073  ldr      w1, [x9, #0x20]
L0074  cbz      w1, L0085
L0075  ldr      x0, [x19, #0xa0]
L0076  cbz      x0, L0087
L0077  mov      x2, x19
L0078  mov      w3, wzr
L0079  mov      w4, wzr
L0080  mov      w5, wzr
L0081  mov      w6, wzr
L0082  mov      x7, xzr
L0083  bl       BuffManger::AddBuff
L0084  ldr      x8, [x19, #0x248]
L0085  add      x26, x26, #1
L0086  cbnz     x8, L0065
L0087  bl       ext_00011
L0088  ldr      x9, [x19, #0x10]
L0089  cbz      x9, L0087
L0090  ldr      x9, [x9, #0x78]
L0091  cbz      x9, L0103
L0092  ldr      x11, [x9]
L0093  ldr      x10, [x25]
L0094  ldrb     w13, [x11, #0x130]
L0095  ldrb     w12, [x10, #0x130]
L0096  cmp      w13, w12
L0097  b.lo     L0103
L0098  ldr      x11, [x11, #0xc8]
L0099  add      x11, x11, x12, lsl #3
L0100  ldur     x11, [x11, #-8]
L0101  cmp      x11, x10
L0102  b.eq     L0203
L0103  ldr      x8, [x19]
L0104  mov      x0, x19
L0105  ldr      x9, [x8, #0x248]
L0106  ldr      x1, [x8, #0x250]
L0107  blr      x9
L0108  tbz      w0, #0, L0163
L0109  ldr      x0, [x22]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  ldr      x1, [x21]
L0114  mov      w0, #0x415
L0115  bl       ext_00258
L0116  mov      x20, x0
L0117  mov      x0, x19
L0118  mov      x1, xzr
L0119  bl       ActorEntity::get_ActorID
L0120  cbz      x20, L0087
L0121  str      w0, [x20, #0x10]
L0122  ldr      x8, [x19, #0x10]
L0123  cbz      x8, L0087
L0124  ldr      x0, [x8, #0x78]
L0125  cbz      x0, L0087
L0126  mov      w1, #0x415
L0127  mov      x2, x20
L0128  mov      w3, wzr
L0129  mov      w4, wzr
L0130  mov      x5, xzr
L0131  bl       Entity::SendVisualEvent
L0132  ldr      x8, [x19, #0x10]
L0133  cbz      x8, L0087
L0134  ldr      x0, [x8, #0x78]
L0135  cbz      x0, L0087
L0136  mov      x1, xzr
L0137  bl       BattleLevelLogic::GetBossBuffIdList
L0138  cbz      x0, L0163
L0139  ldr      w8, [x0, #0x18]
L0140  mov      x20, x0
L0141  cmp      w8, #1
L0142  b.lt     L0163
L0143  mov      w21, wzr
L0144  ldr      x2, [x23]
L0145  ldr      x22, [x19, #0xa0]
L0146  mov      x0, x20
L0147  mov      w1, w21
L0148  bl       ext_00193
L0149  cbz      x22, L0087
L0150  mov      w1, w0
L0151  mov      x0, x22
L0152  mov      x2, x19
L0153  mov      w3, wzr
L0154  mov      w4, wzr
L0155  mov      w5, wzr
L0156  mov      w6, wzr
L0157  mov      x7, xzr
L0158  bl       BuffManger::AddBuff
L0159  ldr      w8, [x20, #0x18]
L0160  add      w21, w21, #1
L0161  cmp      w21, w8
L0162  b.lt     L0144
L0163  ldrb     w8, [x19, #0x80]
L0164  cbz      w8, L0171
L0165  ldp      x19, x30, [sp, #0x40]
L0166  ldp      x21, x20, [sp, #0x30]
L0167  ldp      x23, x22, [sp, #0x20]
L0168  ldp      x25, x24, [sp, #0x10]
L0169  ldr      x26, [sp], #0x50
L0170  ret
L0171  ldr      x8, [x19, #0x10]
L0172  cbz      x8, L0087
L0173  ldr      x0, [x8, #0x78]
L0174  cbz      x0, L0087
L0175  mov      x1, xzr
L0176  bl       BattleLevelLogic::GetMonsterBuffIdList
L0177  cbz      x0, L0165
L0178  ldr      w8, [x0, #0x18]
L0179  mov      x20, x0
L0180  cmp      w8, #1
L0181  b.lt     L0165
L0182  mov      w21, wzr
L0183  ldr      x2, [x23]
L0184  ldr      x22, [x19, #0xa0]
L0185  mov      x0, x20
L0186  mov      w1, w21
L0187  bl       ext_00193
L0188  cbz      x22, L0087
L0189  mov      w1, w0
L0190  mov      x0, x22
L0191  mov      x2, x19
L0192  mov      w3, wzr
L0193  mov      w4, wzr
L0194  mov      w5, wzr
L0195  mov      w6, wzr
L0196  mov      x7, xzr
L0197  bl       BuffManger::AddBuff
L0198  ldr      w8, [x20, #0x18]
L0199  add      w21, w21, #1
L0200  cmp      w21, w8
L0201  b.lt     L0183
L0202  b        L0165
L0203  ldr      x9, [x9, #0xa0]
L0204  cbz      x9, L0103
L0205  ldr      x0, [x9, #0x28]
L0206  cbz      x0, L0087
L0207  ldr      x3, [x20]
L0208  ldrb     w1, [x8, #0x28]
L0209  add      x2, sp, #8
L0210  bl       ext_00071
L0211  tbz      w0, #0, L0103
L0212  ldr      x0, [sp, #8]
L0213  cbz      x0, L0087
L0214  mov      w20, wzr
L0215  ldr      w8, [x0, #0x18]
L0216  cmp      w20, w8
L0217  b.ge     L0103
L0218  ldr      x2, [x24]
L0219  mov      w1, w20
L0220  bl       ext_00038
L0221  mov      w1, w0
L0222  mov      x0, x19
L0223  mov      x2, xzr
L0224  bl       ActorEntity::ProcessLibrarySkill
L0225  ldr      x0, [sp, #8]
L0226  add      w20, w20, #1
L0227  cbnz     x0, L0215
L0228  b        L0087
L0229  bl       ext_00012

; 99441  MonsterEntity::OnSetInitHP()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe93]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe93]
L0013  ldr      x8, [x19, #0x10]
L0014  cbz      x8, L0133
L0015  ldr      x0, [x8, #0x78]
L0016  cbz      x0, L0133
L0017  mov      x1, xzr
L0018  bl       BattleLevelLogic::CurBattleType
L0019  cmp      w0, #0x16
L0020  b.ne     L0121
L0021  ldr      x8, [x19, #0x10]
L0022  cbz      x8, L0133
L0023  ldr      x0, [x8, #0x78]
L0024  cbz      x0, L0133
L0025  adrp     x25, ext_00001
L0026  ldr      x25, [x25, #0xa50]
L0027  mov      x1, xzr
L0028  bl       BattleLevelLogic::GetBossRemainHp
L0029  mov      x20, x0
L0030  ldr      x0, [x25]
L0031  mov      x21, x1
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, wzr
L0036  mov      x1, xzr
L0037  bl       Int128::op_Implicit
L0038  mov      x2, x0
L0039  mov      x3, x1
L0040  mov      x0, x20
L0041  mov      x1, x21
L0042  mov      x4, xzr
L0043  bl       Int128::op_GreaterThan
L0044  mov      w22, w0
L0045  mov      x0, x19
L0046  mov      x1, xzr
L0047  bl       ActorEntity::OnSetInitHP
L0048  tbz      w22, #0, L0128
L0049  ldr      x0, [x19, #0x188]
L0050  cbz      x0, L0133
L0051  mov      x1, xzr
L0052  bl       ActorData::get_MaxHp
L0053  mov      x22, x0
L0054  ldr      x0, [x19, #0x188]
L0055  cbz      x0, L0133
L0056  mov      x23, x1
L0057  mov      x1, xzr
L0058  bl       ActorData::get_MaxHpCount
L0059  ldr      x8, [x25]
L0060  mov      w24, w0
L0061  ldr      w9, [x8, #0xe0]
L0062  cbnz     w9, L0065
L0063  mov      x0, x8
L0064  bl       ext_00016
L0065  mov      x0, x22
L0066  mov      x1, x23
L0067  mov      w2, w24
L0068  mov      x3, xzr
L0069  bl       Int128::op_Multiply
L0070  ldr      x8, [x19, #0x10]
L0071  cbz      x8, L0133
L0072  ldr      x2, [x8, #0x90]
L0073  mov      x22, x0
L0074  mov      x23, x1
L0075  mov      x0, x20
L0076  mov      x1, x21
L0077  mov      x3, xzr
L0078  bl       Int128::op_Multiply
L0079  mov      x2, x0
L0080  mov      x3, x1
L0081  mov      x0, x22
L0082  mov      x1, x23
L0083  mov      x4, xzr
L0084  bl       Int128::op_Subtraction
L0085  mov      x20, x0
L0086  mov      x21, x1
L0087  mov      w0, wzr
L0088  mov      x1, xzr
L0089  bl       Int128::op_Implicit
L0090  mov      x2, x0
L0091  mov      x3, x1
L0092  mov      x0, x20
L0093  mov      x1, x21
L0094  mov      x4, xzr
L0095  bl       Int128::op_GreaterThan
L0096  tbz      w0, #0, L0128
L0097  ldr      x19, [x19, #0x188]
L0098  cbz      x19, L0133
L0099  ldr      x0, [x25]
L0100  ldp      x23, x22, [x19, #0x78]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  mov      x0, x23
L0105  mov      x1, x22
L0106  mov      x2, x20
L0107  mov      x3, x21
L0108  mov      x4, xzr
L0109  bl       Int128::op_Subtraction
L0110  mov      x2, x0
L0111  mov      x0, x19
L0112  ldp      x19, x30, [sp, #0x30]
L0113  ldp      x21, x20, [sp, #0x20]
L0114  ldp      x23, x22, [sp, #0x10]
L0115  mov      x3, x1
L0116  mov      x1, x2
L0117  mov      x2, x3
L0118  mov      x3, xzr
L0119  ldp      x25, x24, [sp], #0x40
L0120  b        ActorData::set_HP
L0121  mov      x0, x19
L0122  ldp      x19, x30, [sp, #0x30]
L0123  ldp      x21, x20, [sp, #0x20]
L0124  ldp      x23, x22, [sp, #0x10]
L0125  mov      x1, xzr
L0126  ldp      x25, x24, [sp], #0x40
L0127  b        ActorEntity::OnSetInitHP
L0128  ldp      x19, x30, [sp, #0x30]
L0129  ldp      x21, x20, [sp, #0x20]
L0130  ldp      x23, x22, [sp, #0x10]
L0131  ldp      x25, x24, [sp], #0x40
L0132  ret
L0133  bl       ext_00011

; 99442  MonsterEntity::OnInitActorAttr()
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xe94]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xb40]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xa50]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xe94]
L0021  str      xzr, [sp, #8]
L0022  ldr      x8, [x19, #0x188]
L0023  cbz      x8, L0383
L0024  ldr      x9, [x19, #0x10]
L0025  cbz      x9, L0383
L0026  ldr      x9, [x9, #0x78]
L0027  cbz      x9, L0383
L0028  ldr      x10, [x19, #0x248]
L0029  cbz      x10, L0383
L0030  adrp     x25, ext_00001
L0031  ldr      x25, [x25, #0xa50]
L0032  ldr      x24, [x8, #0x30]
L0033  ldr      x27, [x9, #0x60]
L0034  ldr      x20, [x10, #0x70]
L0035  ldr      x0, [x25]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  adrp     x26, ext_00001
L0040  ldr      x26, [x26, #0x698]
L0041  mov      x0, x20
L0042  mov      x1, xzr
L0043  bl       Int128::op_Implicit
L0044  cbz      x27, L0099
L0045  mov      x20, x0
L0046  ldr      x0, [x25]
L0047  mov      x21, x1
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      w0, #1
L0052  mov      x1, xzr
L0053  bl       Int128::op_Implicit
L0054  mov      x22, x0
L0055  ldr      x0, [x26]
L0056  mov      x23, x1
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0061
L0059  bl       ext_00016
L0060  ldr      x0, [x26]
L0061  ldr      x8, [x0, #0xb8]
L0062  ldr      x1, [x27, #0x28]
L0063  mov      x2, xzr
L0064  ldr      x0, [x8, #0x18]
L0065  bl       FP::op_Addition
L0066  mov      x2, x0
L0067  mov      x0, x20
L0068  mov      x1, x21
L0069  mov      x3, xzr
L0070  bl       Int128::op_Multiply
L0071  mov      x2, x0
L0072  mov      x3, x1
L0073  mov      x0, x22
L0074  mov      x1, x23
L0075  mov      x4, xzr
L0076  bl       Int128::Max
L0077  cbz      x24, L0383
L0078  stp      x0, x1, [x24, #0x20]
L0079  ldr      x8, [x19, #0x248]
L0080  cbz      x8, L0383
L0081  ldr      x0, [x8, #0x48]
L0082  mov      x1, xzr
L0083  bl       Int128::op_Implicit
L0084  ldr      x8, [x26]
L0085  mov      x20, x0
L0086  mov      x21, x1
L0087  mov      x2, xzr
L0088  ldr      x8, [x8, #0xb8]
L0089  ldr      x0, [x8, #0x18]
L0090  ldr      x8, [x27, #0x30]
L0091  mov      x1, x8
L0092  bl       FP::op_Addition
L0093  mov      x2, x0
L0094  mov      x0, x20
L0095  mov      x1, x21
L0096  mov      x3, xzr
L0097  bl       Int128::op_Multiply
L0098  b        L0116
L0099  ldr      x8, [x19, #0x248]
L0100  cbz      x8, L0383
L0101  ldr      x0, [x25]
L0102  ldr      x20, [x8, #0x70]
L0103  ldr      w9, [x0, #0xe0]
L0104  cbnz     w9, L0106
L0105  bl       ext_00016
L0106  mov      x0, x20
L0107  mov      x1, xzr
L0108  bl       Int128::op_Implicit
L0109  cbz      x24, L0383
L0110  stp      x0, x1, [x24, #0x20]
L0111  ldr      x8, [x19, #0x248]
L0112  cbz      x8, L0383
L0113  ldr      x0, [x8, #0x48]
L0114  mov      x1, xzr
L0115  bl       Int128::op_Implicit
L0116  stp      x0, x1, [x24, #0x10]
L0117  ldr      x8, [x19, #0x248]
L0118  cbz      x8, L0383
L0119  ldr      x0, [x8, #0x50]
L0120  mov      x1, xzr
L0121  bl       Int128::op_Implicit
L0122  stp      x0, x1, [x24, #0x38]
L0123  ldr      x8, [x19, #0x50]
L0124  cbz      x8, L0383
L0125  ldr      x8, [x8, #0x80]
L0126  cbz      x8, L0225
L0127  ldr      x0, [x25]
L0128  ldp      x21, x20, [x8, #0xa8]
L0129  ldr      w9, [x0, #0xe0]
L0130  cbnz     w9, L0132
L0131  bl       ext_00016
L0132  mov      w0, wzr
L0133  mov      x1, xzr
L0134  bl       Int128::op_Implicit
L0135  mov      x2, x0
L0136  mov      x3, x1
L0137  mov      x0, x21
L0138  mov      x1, x20
L0139  mov      x4, xzr
L0140  bl       Int128::op_GreaterThan
L0141  tbz      w0, #0, L0148
L0142  ldr      x8, [x19, #0x50]
L0143  cbz      x8, L0383
L0144  ldr      x8, [x8, #0x80]
L0145  cbz      x8, L0383
L0146  ldp      x0, x1, [x8, #0xa8]
L0147  b        L0174
L0148  ldr      x0, [x26]
L0149  ldp      x21, x20, [x24, #0x10]
L0150  ldr      w8, [x0, #0xe0]
L0151  cbnz     w8, L0154
L0152  bl       ext_00016
L0153  ldr      x0, [x26]
L0154  ldr      x8, [x19, #0x50]
L0155  cbz      x8, L0383
L0156  ldr      x8, [x8, #0x80]
L0157  cbz      x8, L0383
L0158  ldr      x9, [x0, #0xb8]
L0159  ldr      x1, [x8, #0x60]
L0160  mov      x2, xzr
L0161  ldr      x0, [x9, #0x18]
L0162  bl       FP::op_Addition
L0163  ldr      x8, [x25]
L0164  mov      x22, x0
L0165  ldr      w9, [x8, #0xe0]
L0166  cbnz     w9, L0169
L0167  mov      x0, x8
L0168  bl       ext_00016
L0169  mov      x0, x21
L0170  mov      x1, x20
L0171  mov      x2, x22
L0172  mov      x3, xzr
L0173  bl       Int128::op_Multiply
L0174  stp      x0, x1, [x24, #0x10]
L0175  ldr      x8, [x19, #0x50]
L0176  cbz      x8, L0383
L0177  ldr      x8, [x8, #0x80]
L0178  cbz      x8, L0383
L0179  ldr      x0, [x25]
L0180  ldp      x21, x20, [x8, #0x98]
L0181  ldr      w9, [x0, #0xe0]
L0182  cbnz     w9, L0185
L0183  bl       ext_00016
L0184  ldr      x0, [x25]
L0185  ldr      x8, [x0, #0xb8]
L0186  mov      x0, x21
L0187  mov      x1, x20
L0188  mov      x4, xzr
L0189  ldp      x2, x3, [x8]
L0190  bl       Int128::op_GreaterThan
L0191  tbz      w0, #0, L0198
L0192  ldr      x8, [x19, #0x50]
L0193  cbz      x8, L0383
L0194  ldr      x8, [x8, #0x80]
L0195  cbz      x8, L0383
L0196  ldp      x0, x1, [x8, #0x98]
L0197  b        L0224
L0198  ldr      x0, [x26]
L0199  ldp      x21, x20, [x24, #0x20]
L0200  ldr      w8, [x0, #0xe0]
L0201  cbnz     w8, L0204
L0202  bl       ext_00016
L0203  ldr      x0, [x26]
L0204  ldr      x8, [x19, #0x50]
L0205  cbz      x8, L0383
L0206  ldr      x8, [x8, #0x80]
L0207  cbz      x8, L0383
L0208  ldr      x9, [x0, #0xb8]
L0209  ldr      x1, [x8, #0x68]
L0210  mov      x2, xzr
L0211  ldr      x0, [x9, #0x18]
L0212  bl       FP::op_Addition
L0213  ldr      x8, [x25]
L0214  mov      x22, x0
L0215  ldr      w9, [x8, #0xe0]
L0216  cbnz     w9, L0219
L0217  mov      x0, x8
L0218  bl       ext_00016
L0219  mov      x0, x21
L0220  mov      x1, x20
L0221  mov      x2, x22
L0222  mov      x3, xzr
L0223  bl       Int128::op_Multiply
L0224  stp      x0, x1, [x24, #0x20]
L0225  ldr      x0, [x19, #0x248]
L0226  mov      x1, xzr
L0227  bl       ActorEntityHelper::IsBossMonsterActor
L0228  tbz      w0, #0, L0290
L0229  ldr      x8, [x19, #0x10]
L0230  cbz      x8, L0383
L0231  ldr      x0, [x26]
L0232  ldr      x20, [x8, #0x88]
L0233  ldr      w9, [x0, #0xe0]
L0234  cbnz     w9, L0237
L0235  bl       ext_00016
L0236  ldr      x0, [x26]
L0237  ldr      x8, [x0, #0xb8]
L0238  mov      x0, x20
L0239  mov      x2, xzr
L0240  ldr      x1, [x8, #0x60]
L0241  bl       FP::op_GreaterThan
L0242  tbz      w0, #0, L0262
L0243  ldr      x8, [x19, #0x10]
L0244  cbz      x8, L0383
L0245  ldr      x9, [x8, #0x78]
L0246  cbz      x9, L0383
L0247  ldr      w9, [x9, #0x68]
L0248  cmp      w9, #3
L0249  b.ne     L0262
L0250  ldr      x0, [x25]
L0251  ldp      x22, x20, [x24, #0x20]
L0252  ldr      x21, [x8, #0x88]
L0253  ldr      w9, [x0, #0xe0]
L0254  cbnz     w9, L0256
L0255  bl       ext_00016
L0256  mov      x0, x22
L0257  mov      x1, x20
L0258  mov      x2, x21
L0259  mov      x3, xzr
L0260  bl       Int128::op_Multiply
L0261  stp      x0, x1, [x24, #0x20]
L0262  ldr      x8, [x19, #0x10]
L0263  cbz      x8, L0383
L0264  ldr      x0, [x26]
L0265  ldr      x20, [x8, #0x90]
L0266  ldr      w9, [x0, #0xe0]
L0267  cbnz     w9, L0270
L0268  bl       ext_00016
L0269  ldr      x0, [x26]
L0270  ldr      x8, [x0, #0xb8]
L0271  mov      x0, x20
L0272  mov      x2, xzr
L0273  ldr      x1, [x8, #0x60]
L0274  bl       FP::op_GreaterThan
L0275  tbz      w0, #0, L0290
L0276  ldr      x8, [x19, #0x10]
L0277  cbz      x8, L0383
L0278  ldr      x0, [x25]
L0279  ldp      x22, x20, [x24, #0x20]
L0280  ldr      x21, [x8, #0x90]
L0281  ldr      w9, [x0, #0xe0]
L0282  cbnz     w9, L0284
L0283  bl       ext_00016
L0284  mov      x0, x22
L0285  mov      x1, x20
L0286  mov      x2, x21
L0287  mov      x3, xzr
L0288  bl       Int128::op_Multiply
L0289  stp      x0, x1, [x24, #0x20]
L0290  ldr      x8, [x19, #0x248]
L0291  cbz      x8, L0383
L0292  ldr      w9, [x8, #0x78]
L0293  str      w9, [x24, #0x30]
L0294  ldr      x8, [x8, #0x88]
L0295  str      x8, [x24, #0x58]
L0296  ldr      x8, [x19, #0x248]
L0297  cbz      x8, L0383
L0298  ldr      w8, [x8, #0x90]
L0299  mov      x0, x19
L0300  str      w8, [x24, #0x110]
L0301  bl       MonsterEntity::InitExtDefaultAttr
L0302  mov      x0, x19
L0303  bl       MonsterEntity::InitAttrAdditionByLevel
L0304  ldr      x8, [x19, #0x248]
L0305  cbz      x8, L0383
L0306  ldr      x9, [x19, #0x190]
L0307  cbz      x9, L0383
L0308  ldr      x8, [x8, #0x98]
L0309  str      x8, [x9, #0x20]
L0310  ldr      x8, [x19, #0x10]
L0311  cbz      x8, L0383
L0312  ldr      x8, [x8, #0x78]
L0313  cbz      x8, L0375
L0314  adrp     x9, ext_00191
L0315  ldr      x9, [x9, #0xb40]
L0316  ldr      x10, [x8]
L0317  ldr      x9, [x9]
L0318  ldrb     w12, [x10, #0x130]
L0319  ldrb     w11, [x9, #0x130]
L0320  cmp      w12, w11
L0321  b.lo     L0375
L0322  ldr      x10, [x10, #0xc8]
L0323  add      x10, x10, x11, lsl #3
L0324  ldur     x10, [x10, #-8]
L0325  cmp      x10, x9
L0326  csel     x20, x8, xzr, eq
L0327  b.ne     L0375
L0328  ldr      x8, [x19]
L0329  mov      x0, x19
L0330  ldr      x9, [x8, #0x248]
L0331  ldr      x1, [x8, #0x250]
L0332  blr      x9
L0333  tbnz     w0, #0, L0375
L0334  cbz      x20, L0383
L0335  mov      x0, x20
L0336  mov      x1, xzr
L0337  bl       BattleWorldBossLogic::get_m_worldBossMonsterAtkRatio
L0338  ldr      x8, [x26]
L0339  str      x0, [sp, #8]
L0340  ldr      w9, [x8, #0xe0]
L0341  cbnz     w9, L0344
L0342  mov      x0, x8
L0343  bl       ext_00016
L0344  add      x0, sp, #8
L0345  mov      x1, xzr
L0346  bl       FP::AsInt
L0347  ldr      x8, [x19, #0x248]
L0348  cbz      x8, L0383
L0349  mov      w21, w0
L0350  ldr      x0, [x25]
L0351  ldr      x22, [x8, #0x70]
L0352  ldr      w9, [x0, #0xe0]
L0353  cbnz     w9, L0355
L0354  bl       ext_00016
L0355  sxtw     x8, w21
L0356  mul      x0, x22, x8
L0357  mov      x1, xzr
L0358  bl       Int128::op_Implicit
L0359  stp      x0, x1, [x24, #0x20]
L0360  mov      x0, x20
L0361  mov      x1, xzr
L0362  bl       BattleWorldBossLogic::get_m_worldBossMonsterHpRatio
L0363  str      x0, [sp, #8]
L0364  add      x0, sp, #8
L0365  mov      x1, xzr
L0366  bl       FP::AsInt
L0367  ldr      x8, [x19, #0x248]
L0368  cbz      x8, L0383
L0369  ldr      x8, [x8, #0x48]
L0370  sxtw     x9, w0
L0371  mov      x1, xzr
L0372  sdiv     x0, x9, x8
L0373  bl       Int128::op_Implicit
L0374  stp      x0, x1, [x24, #0x10]
L0375  ldp      x19, x30, [sp, #0x50]
L0376  ldp      x21, x20, [sp, #0x40]
L0377  ldp      x23, x22, [sp, #0x30]
L0378  ldp      x25, x24, [sp, #0x20]
L0379  ldp      x27, x26, [sp, #0x10]
L0380  mov      w0, #1
L0381  add      sp, sp, #0x60
L0382  ret
L0383  bl       ext_00011

; 99443  MonsterEntity::OnUpdate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe95]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xc30]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe95]
L0011  mov      x0, x19
L0012  mov      x1, xzr
L0013  bl       ActorEntity::CheckDieBySummoner
L0014  tbz      w0, #0, L0025
L0015  adrp     x8, ext_00202
L0016  ldr      x8, [x8, #0xc30]
L0017  mov      x0, x19
L0018  ldr      x1, [x8]
L0019  bl       ext_00288
L0020  mov      x0, x19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      x1, xzr
L0023  ldr      x20, [sp], #0x20
L0024  b        ActorEntityHelper::TriggerActorDie
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret

; 99444  MonsterEntity::InitExtDefaultAttr()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe96]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xcc8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x7a0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xe96]
L0015  ldr      x8, [x19, #0x248]
L0016  cbz      x8, L0067
L0017  ldr      x21, [x8, #0x68]
L0018  cbz      x21, L0063
L0019  ldr      x8, [x21, #0x18]
L0020  cbz      x8, L0063
L0021  cbz      w8, L0068
L0022  ldr      x8, [x21, #0x20]
L0023  cbz      x8, L0067
L0024  ldrh     w8, [x8, #0x10]
L0025  cbz      w8, L0063
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0xcc8]
L0028  adrp     x20, ext_00241
L0029  ldr      x0, [x8]
L0030  ldr      x20, [x20, #0x7a0]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x2, xzr
L0034  mov      x20, x0
L0035  bl       ActorAttrImpactMgr::.ctor
L0036  ldr      x8, [x21, #0x18]
L0037  cmp      w8, #1
L0038  b.lt     L0055
L0039  mov      x22, xzr
L0040  add      x23, x21, #0x20
L0041  cmp      w22, w8
L0042  b.hs     L0068
L0043  ldr      x1, [x23, x22, lsl #3]
L0044  cbz      x1, L0067
L0045  ldrh     w9, [x1, #0x10]
L0046  cbz      w9, L0052
L0047  cbz      x20, L0067
L0048  mov      x0, x20
L0049  mov      x2, xzr
L0050  bl       ActorAttrImpactMgr::AddAttrImpact
L0051  ldr      x8, [x21, #0x18]
L0052  add      x22, x22, #1
L0053  cmp      w22, w8
L0054  b.lt     L0041
L0055  ldr      x0, [x19, #0x188]
L0056  cbz      x0, L0067
L0057  mov      x1, x20
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  mov      x2, xzr
L0061  ldp      x23, x22, [sp], #0x30
L0062  b        ActorData::RegAttrImpact
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldp      x23, x22, [sp], #0x30
L0066  ret
L0067  bl       ext_00011
L0068  bl       ext_00012

; 99445  MonsterEntity::InitAttrAdditionByLevel()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe97]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcc8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x7a8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe97]
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0053
L0016  ldr      x8, [x8, #0x78]
L0017  cbz      x8, L0053
L0018  ldr      x21, [x8, #0x60]
L0019  cbz      x21, L0050
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0xcc8]
L0022  adrp     x20, ext_00241
L0023  ldr      x0, [x8]
L0024  ldr      x20, [x20, #0x7a8]
L0025  bl       ext_00004
L0026  ldr      x1, [x20]
L0027  mov      x2, xzr
L0028  mov      x20, x0
L0029  bl       ActorAttrImpactMgr::.ctor
L0030  cbz      x20, L0053
L0031  ldr      x3, [x21, #0x38]
L0032  mov      w1, #0xf
L0033  mov      w2, #1
L0034  mov      x0, x20
L0035  mov      x4, xzr
L0036  bl       ActorAttrImpactMgr::AddAttrImpact
L0037  ldr      x3, [x21, #0x40]
L0038  mov      w1, #0x10
L0039  mov      w2, #1
L0040  mov      x0, x20
L0041  mov      x4, xzr
L0042  bl       ActorAttrImpactMgr::AddAttrImpact
L0043  ldr      x0, [x19, #0x188]
L0044  cbz      x0, L0053
L0045  ldp      x19, x30, [sp, #0x10]
L0046  mov      x1, x20
L0047  mov      x2, xzr
L0048  ldp      x21, x20, [sp], #0x20
L0049  b        ActorData::RegAttrImpact
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 99446  MonsterEntity::GetAITaskID()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x94]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 99447  MonsterEntity::GetTypeId()
L0000  mov      w0, #2
L0001  ret

; 99448  MonsterEntity::get_ActorType()
L0000  mov      w0, #2
L0001  ret

; 99449  MonsterEntity::get_IsBoss()
L0000  ldr      x0, [x0, #0x248]
L0001  cbz      x0, L0004
L0002  mov      x1, xzr
L0003  b        ActorEntityHelper::IsBossMonsterActor
L0004  ret

; 99450  MonsterEntity::get_IsNormalMonster()
L0000  ldr      x8, [x0, #0x248]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0x28]
L0003  cmp      w8, #0
L0004  cset     w0, eq
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 99451  MonsterEntity::GetCurPlaySkillIndex()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x248]
L0003  cbz      x8, L0024
L0004  mov      x20, x0
L0005  mov      x19, xzr
L0006  ldr      x8, [x8, #0x30]
L0007  cbz      x8, L0024
L0008  ldr      w9, [x8, #0x18]
L0009  cmp      w19, w9
L0010  b.ge     L0025
L0011  cmp      w19, w9
L0012  b.hs     L0030
L0013  ldr      x0, [x20, #0x228]
L0014  cbz      x0, L0024
L0015  add      x8, x8, x19, lsl #2
L0016  ldr      w21, [x8, #0x20]
L0017  mov      x1, xzr
L0018  bl       SkillCaster::get_CurrSkillId
L0019  cmp      w21, w0
L0020  b.eq     L0026
L0021  ldr      x8, [x20, #0x248]
L0022  add      x19, x19, #1
L0023  cbnz     x8, L0006
L0024  bl       ext_00011
L0025  mov      w19, #-1
L0026  mov      w0, w19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00012

; 99452  MonsterEntity::InitModelAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe98]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x3a0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe98]
L0011  ldr      x8, [x19, #0x248]
L0012  cbz      x8, L0050
L0013  ldr      x20, [x19, #0x190]
L0014  cbz      x20, L0050
L0015  ldr      x1, [x8, #0x20]
L0016  adrp     x21, ext_00241
L0017  ldr      x21, [x21, #0x3a0]
L0018  mov      x0, x20
L0019  mov      x2, xzr
L0020  bl       ActorConfigData::set_CapusRadius
L0021  ldr      x0, [x21]
L0022  bl       ext_00030
L0023  ldr      x8, [x19, #0x248]
L0024  cbz      x8, L0050
L0025  cbz      x0, L0050
L0026  ldr      w1, [x8, #0x18]
L0027  mov      x2, xzr
L0028  bl       ModelConfigMgr::GetModelConfig
L0029  cbz      x0, L0047
L0030  ldr      x8, [x0, #0x28]
L0031  mov      x21, x0
L0032  str      x8, [x20, #0x58]
L0033  ldr      x8, [x0, #0x30]
L0034  str      x8, [x20, #0x60]
L0035  ldr      x0, [x19, #0x190]
L0036  cbz      x0, L0050
L0037  ldr      x1, [x21, #0x18]
L0038  mov      x2, xzr
L0039  bl       ActorConfigData::set_CapusRadius
L0040  ldr      x0, [x19, #0x190]
L0041  cbz      x0, L0050
L0042  ldr      x1, [x21, #0x20]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  mov      x2, xzr
L0045  ldp      x21, x20, [sp], #0x20
L0046  b        ActorConfigData::set_CapusHeight
L0047  ldp      x19, x30, [sp, #0x10]
L0048  ldp      x21, x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 99453  MonsterEntity::GetSkillByIdx(idx)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x248]
L0002  cbz      x8, L0014
L0003  ldr      x8, [x8, #0x30]
L0004  cbz      x8, L0017
L0005  ldr      x10, [x8, #0x18]
L0006  mov      w9, w1
L0007  cmp      x9, w10, sxtw
L0008  b.ge     L0014
L0009  cmp      w10, w1
L0010  b.ls     L0018
L0011  add      x8, x8, x9, lsl #2
L0012  ldr      w0, [x8, #0x20]
L0013  b        L0015
L0014  mov      w0, wzr
L0015  ldr      x30, [sp], #0x10
L0016  ret
L0017  bl       ext_00011
L0018  bl       ext_00012

; 99454  MonsterEntity::OnBossBornOrDead(isBorn)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0]
L0003  mov      w19, w1
L0004  mov      x20, x0
L0005  ldr      x9, [x8, #0x248]
L0006  ldr      x8, [x8, #0x250]
L0007  mov      x1, x8
L0008  blr      x9
L0009  tbz      w0, #0, L0025
L0010  ldr      x8, [x20, #0x10]
L0011  cbz      x8, L0028
L0012  ldr      x0, [x8, #0x38]
L0013  cbz      x0, L0028
L0014  mov      w1, wzr
L0015  mov      x2, xzr
L0016  bl       PlayerManager::GetPlayerByIdx
L0017  cbz      x0, L0025
L0018  ldr      x0, [x0, #0x58]
L0019  cbz      x0, L0028
L0020  and      w1, w19, #1
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      x2, xzr
L0023  ldr      x20, [sp], #0x20
L0024  b        GamePlaySkillCtrl::OnBossBornOrDeadLearn
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret
L0028  bl       ext_00011

; 99455  MonsterEntity::OnMonsterBornAddBuff()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0020
L0003  ldrb     w9, [x8, #0xa8]
L0004  cbz      w9, L0007
L0005  ldp      x19, x30, [sp], #0x10
L0006  ret
L0007  mov      x19, x0
L0008  ldr      x0, [x8, #0x38]
L0009  cbz      x0, L0020
L0010  mov      w1, wzr
L0011  mov      x2, xzr
L0012  bl       PlayerManager::GetPlayerByIdx
L0013  cbz      x0, L0005
L0014  ldr      x0, [x0, #0x58]
L0015  cbz      x0, L0020
L0016  mov      x1, x19
L0017  mov      x2, xzr
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        GamePlaySkillCtrl::OnMonsterBornAddBuff
L0020  bl       ext_00011
