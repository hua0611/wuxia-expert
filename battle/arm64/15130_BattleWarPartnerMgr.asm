; 101860  BattleWarPartnerMgr::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x18]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattlePlayer::get_Context
L0006  bl       ext_00011

; 101861  BattleWarPartnerMgr::.ctor(ownPlayer)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x27, ext_00000
L0006  adrp     x26, ext_00202
L0007  adrp     x21, ext_00202
L0008  adrp     x25, ext_00202
L0009  adrp     x24, ext_00202
L0010  adrp     x23, ext_00202
L0011  adrp     x22, ext_00202
L0012  ldr      x26, [x26, #0x870]
L0013  ldrb     w8, [x27, #0xa43]
L0014  ldr      x21, [x21, #0x878]
L0015  ldr      x25, [x25, #0x240]
L0016  ldr      x24, [x24, #0x880]
L0017  ldr      x23, [x23, #0x888]
L0018  ldr      x22, [x22, #0x890]
L0019  mov      x19, x1
L0020  mov      x20, x0
L0021  tbnz     w8, #0, L0042
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x890]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x888]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0x880]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0x878]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0x240]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00202
L0038  ldr      x0, [x0, #0x870]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x27, #0xa43]
L0042  mov      w8, #2
L0043  str      w8, [x20, #0x10]
L0044  ldr      x0, [x26]
L0045  bl       ext_00004
L0046  ldr      x1, [x21]
L0047  mov      x21, x0
L0048  bl       ext_00055
L0049  str      x21, [x20, #0x30]
L0050  ldr      x0, [x25]
L0051  bl       ext_00004
L0052  ldr      x1, [x24]
L0053  mov      x21, x0
L0054  bl       ext_00055
L0055  str      x21, [x20, #0x38]
L0056  ldr      x0, [x23]
L0057  bl       ext_00004
L0058  ldr      x1, [x22]
L0059  mov      x21, x0
L0060  bl       ext_00006
L0061  mov      x0, x20
L0062  mov      x1, xzr
L0063  str      x21, [x20, #0x48]
L0064  bl       ext_00015
L0065  str      x19, [x20, #0x18]
L0066  ldp      x19, x30, [sp, #0x40]
L0067  ldp      x21, x20, [sp, #0x30]
L0068  ldp      x23, x22, [sp, #0x20]
L0069  ldp      x25, x24, [sp, #0x10]
L0070  ldp      x27, x26, [sp], #0x50
L0071  ret

; 101862  BattleWarPartnerMgr::get_WarPartnerEntityList()
L0000  ldr      x0, [x0, #0x30]
L0001  ret

; 101863  BattleWarPartnerMgr::get_NoToBattleDataList()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 101864  BattleWarPartnerMgr::Init(createParam)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa44]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x898]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8a0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x8a8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x8b0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x8b8]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xa44]
L0028  ldr      x0, [x20, #0x18]
L0029  cbz      x0, L0158
L0030  ldr      w8, [x0, #0x24]
L0031  str      w8, [x20, #0x20]
L0032  cbz      x19, L0158
L0033  ldr      x8, [x19, #0x60]
L0034  mov      x1, xzr
L0035  str      x8, [x20, #0x28]
L0036  bl       BattlePlayer::get_Context
L0037  cbz      x0, L0158
L0038  adrp     x23, ext_00001
L0039  ldr      x23, [x23, #0x980]
L0040  ldr      x21, [x0, #0x40]
L0041  adrp     x22, ext_00202
L0042  ldr      x0, [x23]
L0043  ldr      x22, [x22, #0x898]
L0044  bl       ext_00004
L0045  ldr      x2, [x22]
L0046  mov      x1, x20
L0047  mov      x3, xzr
L0048  mov      x22, x0
L0049  bl       ext_00028
L0050  cbz      x21, L0158
L0051  mov      x0, x21
L0052  mov      x1, x22
L0053  mov      x2, xzr
L0054  bl       ActorEntityMgr::add_OnActorCreate
L0055  ldr      x0, [x20, #0x18]
L0056  cbz      x0, L0158
L0057  mov      x1, xzr
L0058  bl       BattlePlayer::get_Context
L0059  cbz      x0, L0158
L0060  ldr      x21, [x0, #0x40]
L0061  ldr      x0, [x23]
L0062  adrp     x22, ext_00202
L0063  ldr      x22, [x22, #0x8a8]
L0064  bl       ext_00004
L0065  ldr      x2, [x22]
L0066  mov      x1, x20
L0067  mov      x3, xzr
L0068  mov      x22, x0
L0069  bl       ext_00028
L0070  cbz      x21, L0158
L0071  mov      x0, x21
L0072  mov      x1, x22
L0073  mov      x2, xzr
L0074  bl       ActorEntityMgr::add_OnActorDieAction
L0075  ldr      x0, [x20, #0x18]
L0076  cbz      x0, L0158
L0077  mov      x1, xzr
L0078  bl       BattlePlayer::get_Context
L0079  cbz      x0, L0158
L0080  ldr      x21, [x0, #0x40]
L0081  ldr      x0, [x23]
L0082  adrp     x22, ext_00202
L0083  ldr      x22, [x22, #0x8a0]
L0084  bl       ext_00004
L0085  ldr      x2, [x22]
L0086  mov      x1, x20
L0087  mov      x3, xzr
L0088  mov      x22, x0
L0089  bl       ext_00028
L0090  cbz      x21, L0158
L0091  mov      x0, x21
L0092  mov      x1, x22
L0093  mov      x2, xzr
L0094  bl       ActorEntityMgr::add_OnActorDestroy
L0095  ldr      x0, [x19, #0x70]
L0096  cbz      x0, L0158
L0097  adrp     x23, ext_00202
L0098  ldr      x23, [x23, #0x8b8]
L0099  mov      w21, wzr
L0100  ldr      w8, [x0, #0x18]
L0101  cmp      w21, w8
L0102  b.ge     L0159
L0103  ldr      x2, [x23]
L0104  mov      w1, w21
L0105  bl       ext_00039
L0106  cbz      x0, L0158
L0107  ldr      x8, [x19, #0x70]
L0108  cbz      x8, L0158
L0109  ldr      x2, [x23]
L0110  ldr      w22, [x0, #0x14]
L0111  mov      x0, x8
L0112  mov      w1, w21
L0113  bl       ext_00039
L0114  cbz      x0, L0158
L0115  ldrb     w2, [x0, #0x10]
L0116  mov      x0, x20
L0117  mov      w1, w22
L0118  bl       BattleWarPartnerMgr::RecordIsInherit
L0119  ldr      x0, [x19, #0x70]
L0120  cbz      x0, L0158
L0121  ldr      x2, [x23]
L0122  mov      w1, w21
L0123  bl       ext_00039
L0124  cbz      x0, L0158
L0125  ldr      x8, [x19, #0x70]
L0126  cbz      x8, L0158
L0127  ldr      x2, [x23]
L0128  ldr      w22, [x0, #0x14]
L0129  mov      x0, x8
L0130  mov      w1, w21
L0131  bl       ext_00039
L0132  cbz      x0, L0158
L0133  ldp      x2, x3, [x0, #0x18]
L0134  mov      x0, x20
L0135  mov      w1, w22
L0136  bl       BattleWarPartnerMgr::RecordHp
L0137  ldr      x0, [x19, #0x70]
L0138  cbz      x0, L0158
L0139  ldr      x2, [x23]
L0140  mov      w1, w21
L0141  bl       ext_00039
L0142  cbz      x0, L0158
L0143  ldr      x8, [x19, #0x70]
L0144  cbz      x8, L0158
L0145  ldr      x2, [x23]
L0146  ldr      w22, [x0, #0x14]
L0147  mov      x0, x8
L0148  mov      w1, w21
L0149  bl       ext_00039
L0150  cbz      x0, L0158
L0151  ldp      x2, x3, [x0, #0x28]
L0152  mov      x0, x20
L0153  mov      w1, w22
L0154  bl       BattleWarPartnerMgr::RecordTotalHp
L0155  ldr      x0, [x19, #0x70]
L0156  add      w21, w21, #1
L0157  cbnz     x0, L0100
L0158  bl       ext_00011
L0159  ldp      x19, x30, [sp, #0x20]
L0160  ldp      x21, x20, [sp, #0x10]
L0161  mov      w0, #1
L0162  ldp      x23, x22, [sp], #0x30
L0163  ret

; 101865  BattleWarPartnerMgr::StopCreatePrevHero()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x8, [x19, #0x50]!
L0003  cbz      x8, L0015
L0004  ldr      x0, [x0, #0x18]
L0005  cbz      x0, L0017
L0006  mov      x1, xzr
L0007  bl       BattlePlayer::get_Context
L0008  cbz      x0, L0017
L0009  ldr      x0, [x0, #0x58]
L0010  cbz      x0, L0017
L0011  mov      x1, x19
L0012  mov      x2, xzr
L0013  bl       FTimerMgr::DestroyTimer
L0014  str      xzr, [x19]
L0015  ldp      x19, x30, [sp], #0x10
L0016  ret
L0017  bl       ext_00011

; 101866  BattleWarPartnerMgr::Destroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa45]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x898]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x8a0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x8a8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x8c8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x8d0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xa45]
L0027  mov      x0, x19
L0028  bl       BattleWarPartnerMgr::StopCreatePrevHero
L0029  ldr      x0, [x19, #0x18]
L0030  cbz      x0, L0112
L0031  mov      x1, xzr
L0032  bl       BattlePlayer::get_Context
L0033  cbz      x0, L0112
L0034  adrp     x22, ext_00001
L0035  ldr      x22, [x22, #0x980]
L0036  ldr      x20, [x0, #0x40]
L0037  adrp     x21, ext_00202
L0038  ldr      x0, [x22]
L0039  ldr      x21, [x21, #0x898]
L0040  bl       ext_00004
L0041  ldr      x2, [x21]
L0042  mov      x1, x19
L0043  mov      x3, xzr
L0044  mov      x21, x0
L0045  bl       ext_00028
L0046  cbz      x20, L0112
L0047  mov      x0, x20
L0048  mov      x1, x21
L0049  mov      x2, xzr
L0050  bl       ActorEntityMgr::remove_OnActorCreate
L0051  ldr      x0, [x19, #0x18]
L0052  cbz      x0, L0112
L0053  mov      x1, xzr
L0054  bl       BattlePlayer::get_Context
L0055  cbz      x0, L0112
L0056  ldr      x20, [x0, #0x40]
L0057  ldr      x0, [x22]
L0058  adrp     x21, ext_00202
L0059  ldr      x21, [x21, #0x8a8]
L0060  bl       ext_00004
L0061  ldr      x2, [x21]
L0062  mov      x1, x19
L0063  mov      x3, xzr
L0064  mov      x21, x0
L0065  bl       ext_00028
L0066  cbz      x20, L0112
L0067  mov      x0, x20
L0068  mov      x1, x21
L0069  mov      x2, xzr
L0070  bl       ActorEntityMgr::remove_OnActorDieAction
L0071  ldr      x0, [x19, #0x18]
L0072  cbz      x0, L0112
L0073  mov      x1, xzr
L0074  bl       BattlePlayer::get_Context
L0075  cbz      x0, L0112
L0076  ldr      x20, [x0, #0x40]
L0077  ldr      x0, [x22]
L0078  adrp     x21, ext_00202
L0079  ldr      x21, [x21, #0x8a0]
L0080  bl       ext_00004
L0081  ldr      x2, [x21]
L0082  mov      x1, x19
L0083  mov      x3, xzr
L0084  mov      x21, x0
L0085  bl       ext_00028
L0086  cbz      x20, L0112
L0087  mov      x0, x20
L0088  mov      x1, x21
L0089  mov      x2, xzr
L0090  bl       ActorEntityMgr::remove_OnActorDestroy
L0091  ldr      x8, [x19, #0x30]
L0092  cbz      x8, L0112
L0093  ldp      w2, w9, [x8, #0x18]
L0094  add      w9, w9, #1
L0095  cmp      w2, #1
L0096  stp      wzr, w9, [x8, #0x18]
L0097  b.lt     L0102
L0098  ldr      x0, [x8, #0x10]
L0099  mov      w1, wzr
L0100  mov      x3, xzr
L0101  bl       ext_00059
L0102  ldr      x0, [x19, #0x48]
L0103  str      xzr, [x19, #0x18]
L0104  cbz      x0, L0112
L0105  adrp     x8, ext_00202
L0106  ldr      x8, [x8, #0x8c8]
L0107  ldp      x19, x30, [sp, #0x20]
L0108  ldp      x21, x20, [sp, #0x10]
L0109  ldr      x1, [x8]
L0110  ldr      x22, [sp], #0x30
L0111  b        ext_00266
L0112  bl       ext_00011

; 101867  BattleWarPartnerMgr::OnActorCreate(entity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa46]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x8d8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf08]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xa46]
L0015  cbz      x19, L0087
L0016  ldr      x8, [x19]
L0017  mov      x0, x19
L0018  ldp      x9, x1, [x8, #0x1e8]
L0019  blr      x9
L0020  cmp      w0, #5
L0021  b.ne     L0070
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xf08]
L0024  ldr      x9, [x19]
L0025  ldr      x8, [x8]
L0026  ldrb     w11, [x9, #0x130]
L0027  ldrb     w10, [x8, #0x130]
L0028  cmp      w11, w10
L0029  b.hs     L0032
L0030  mov      x19, xzr
L0031  b        L0037
L0032  ldr      x9, [x9, #0xc8]
L0033  add      x9, x9, x10, lsl #3
L0034  ldur     x9, [x9, #-8]
L0035  cmp      x9, x8
L0036  csel     x19, x19, xzr, eq
L0037  mov      x0, x19
L0038  mov      x1, xzr
L0039  mov      x2, xzr
L0040  bl       ActorEntity::op_Equality
L0041  tbnz     w0, #0, L0070
L0042  cbz      x19, L0087
L0043  ldr      x8, [x19, #0x90]
L0044  cbz      x8, L0087
L0045  ldr      x9, [x20, #0x18]
L0046  cbz      x9, L0087
L0047  ldr      x8, [x8, #0x18]
L0048  ldr      x9, [x9, #0x18]
L0049  cmp      x8, x9
L0050  b.ne     L0070
L0051  ldr      x0, [x20, #0x30]
L0052  cbz      x0, L0087
L0053  adrp     x9, ext_00202
L0054  ldr      x9, [x9, #0x8d8]
L0055  ldr      w10, [x0, #0x1c]
L0056  ldr      x8, [x0, #0x10]
L0057  ldr      x9, [x9]
L0058  add      w10, w10, #1
L0059  str      w10, [x0, #0x1c]
L0060  cbz      x8, L0087
L0061  ldrsw    x10, [x0, #0x18]
L0062  ldr      w11, [x8, #0x18]
L0063  cmp      w10, w11
L0064  b.hs     L0073
L0065  add      w9, w10, #1
L0066  add      x8, x8, x10, lsl #3
L0067  str      w9, [x0, #0x18]
L0068  str      x19, [x8, #0x20]
L0069  b        L0078
L0070  ldp      x19, x30, [sp, #0x10]
L0071  ldp      x21, x20, [sp], #0x20
L0072  ret
L0073  ldr      x8, [x9, #0x20]
L0074  mov      x1, x19
L0075  ldr      x8, [x8, #0xc0]
L0076  ldr      x2, [x8, #0x70]
L0077  bl       ext_00075
L0078  ldr      x8, [x19, #0x90]
L0079  cbz      x8, L0087
L0080  ldr      x0, [x8, #0x90]
L0081  cbz      x0, L0087
L0082  mov      x1, x19
L0083  ldp      x19, x30, [sp, #0x10]
L0084  mov      x2, xzr
L0085  ldp      x21, x20, [sp], #0x20
L0086  b        BattleGlobalEvent::TriggerUpLevelEvent
L0087  bl       ext_00011

; 101868  BattleWarPartnerMgr::OnActorDied(entity)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0007
L0002  ldr      x8, [x1]
L0003  mov      x0, x1
L0004  ldp      x2, x1, [x8, #0x1e8]
L0005  ldr      x30, [sp], #0x10
L0006  br       x2
L0007  bl       ext_00011

; 101869  BattleWarPartnerMgr::OnActorDestroy(entity)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0007
L0002  ldr      x8, [x1]
L0003  mov      x0, x1
L0004  ldp      x2, x1, [x8, #0x1e8]
L0005  ldr      x30, [sp], #0x10
L0006  br       x2
L0007  bl       ext_00011

; 101870  BattleWarPartnerMgr::GetEntityByWarPartnerID(warPartnerId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa47]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa08]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa47]
L0016  ldr      x0, [x20, #0x30]
L0017  cbz      x0, L0050
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0xa10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0037
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0050
L0028  ldr      x8, [x0]
L0029  ldp      x9, x1, [x8, #0x1a8]
L0030  blr      x9
L0031  cmp      w0, w19
L0032  b.eq     L0042
L0033  ldr      x0, [x20, #0x30]
L0034  add      w21, w21, #1
L0035  cbnz     x0, L0021
L0036  b        L0050
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  mov      x0, xzr
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  ldr      x0, [x20, #0x30]
L0043  cbz      x0, L0050
L0044  ldr      x2, [x22]
L0045  mov      w1, w21
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  b        ext_00039
L0050  bl       ext_00011

; 101871  BattleWarPartnerMgr::CheckCanCreateWarPartner(warPartnerId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x22, ext_00191
L0006  ldrb     w8, [x21, #0xa48]
L0007  ldr      x22, [x22, #0xf40]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xf40]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa08]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa10]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00017
L0021  ldr      x0, [x0, #0x958]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00017
L0024  ldr      x0, [x0, #0x980]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00017
L0027  ldr      x0, [x0, #0x960]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xa48]
L0031  ldr      x0, [x22]
L0032  bl       ext_00030
L0033  cbz      x0, L0088
L0034  mov      w1, w20
L0035  mov      x2, xzr
L0036  bl       WarPartnerConfigMgr::GetWarPartnerBaseConfig
L0037  cbz      x0, L0083
L0038  mov      x20, x0
L0039  ldr      x0, [x19, #0x30]
L0040  cbz      x0, L0088
L0041  ldr      w8, [x0, #0x18]
L0042  ldr      w9, [x19, #0x10]
L0043  cmp      w8, w9
L0044  b.ge     L0082
L0045  cmp      w8, #1
L0046  b.lt     L0080
L0047  adrp     x23, ext_00001
L0048  adrp     x24, ext_00017
L0049  ldr      x23, [x23, #0xa10]
L0050  ldr      x24, [x24, #0x980]
L0051  mov      x22, xzr
L0052  mov      w21, wzr
L0053  ldr      x2, [x23]
L0054  mov      w1, w21
L0055  bl       ext_00039
L0056  cbz      x0, L0088
L0057  ldr      x8, [x0, #0x260]
L0058  cmp      x8, #0
L0059  csel     x22, x22, x8, eq
L0060  cbz      x8, L0068
L0061  cbz      x22, L0088
L0062  ldr      w1, [x22, #0x18]
L0063  ldr      x2, [x24]
L0064  add      x0, sp, #8
L0065  str      xzr, [sp, #8]
L0066  bl       ext_00227
L0067  ldr      x8, [sp, #8]
L0068  tst      w8, #0xff
L0069  b.eq     L0074
L0070  ldr      w9, [x20, #0x18]
L0071  lsr      x8, x8, #0x20
L0072  cmp      w9, w8
L0073  b.eq     L0082
L0074  ldr      x0, [x19, #0x30]
L0075  cbz      x0, L0088
L0076  ldr      w8, [x0, #0x18]
L0077  add      w21, w21, #1
L0078  cmp      w21, w8
L0079  b.lt     L0053
L0080  mov      w0, #1
L0081  b        L0083
L0082  mov      w0, wzr
L0083  ldp      x19, x30, [sp, #0x30]
L0084  ldp      x21, x20, [sp, #0x20]
L0085  ldp      x23, x22, [sp, #0x10]
L0086  ldr      x24, [sp], #0x40
L0087  ret
L0088  bl       ext_00011

; 101872  BattleWarPartnerMgr::OnCreateAllWarPartner()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xa49]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa50]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x8e0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xf60]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xf68]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xa49]
L0023  ldr      x0, [x19, #0x28]
L0024  cbz      x0, L0114
L0025  adrp     x24, ext_00191
L0026  adrp     x25, ext_00001
L0027  adrp     x26, ext_00202
L0028  ldr      x24, [x24, #0xf68]
L0029  ldr      x25, [x25, #0xa50]
L0030  ldr      x26, [x26, #0x8e0]
L0031  mov      w20, wzr
L0032  ldr      w8, [x0, #0x18]
L0033  cmp      w20, w8
L0034  b.ge     L0108
L0035  ldr      x2, [x24]
L0036  mov      w1, w20
L0037  bl       ext_00039
L0038  ldr      x8, [x19, #0x18]
L0039  cbz      x8, L0114
L0040  mov      x21, x0
L0041  mov      x0, x8
L0042  mov      x1, xzr
L0043  bl       BattlePlayer::get_Context
L0044  cbz      x0, L0114
L0045  ldr      x0, [x0, #0x78]
L0046  cbz      x0, L0114
L0047  mov      x1, xzr
L0048  bl       BattleLevelLogic::CurBattleType
L0049  orr      w8, w0, #2
L0050  cmp      w8, #0xe
L0051  b.ne     L0095
L0052  ldr      x8, [x19, #0x18]
L0053  cbz      x8, L0114
L0054  cbz      x21, L0114
L0055  ldr      x0, [x8, #0x30]
L0056  cbz      x0, L0114
L0057  ldr      w1, [x21, #0x10]
L0058  bl       BattleWarPartnerMgr::GetWarPartnerRunData
L0059  cbz      x0, L0095
L0060  ldrb     w8, [x0, #0x10]
L0061  cbz      w8, L0095
L0062  ldr      x8, [x25]
L0063  ldp      x23, x22, [x0, #0x18]
L0064  ldr      w9, [x8, #0xe0]
L0065  cbnz     w9, L0068
L0066  mov      x0, x8
L0067  bl       ext_00016
L0068  mov      w0, wzr
L0069  mov      x1, xzr
L0070  bl       Int128::op_Implicit
L0071  mov      x2, x0
L0072  mov      x3, x1
L0073  mov      x0, x23
L0074  mov      x1, x22
L0075  mov      x4, xzr
L0076  bl       Int128::op_LessThanOrEqual
L0077  tbz      w0, #0, L0095
L0078  ldr      x0, [x19, #0x38]
L0079  cbz      x0, L0114
L0080  ldr      w10, [x0, #0x1c]
L0081  ldr      x8, [x0, #0x10]
L0082  ldr      x9, [x26]
L0083  add      w10, w10, #1
L0084  str      w10, [x0, #0x1c]
L0085  cbz      x8, L0114
L0086  ldrsw    x10, [x0, #0x18]
L0087  ldr      w11, [x8, #0x18]
L0088  cmp      w10, w11
L0089  b.hs     L0102
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #3
L0092  str      w9, [x0, #0x18]
L0093  str      x21, [x8, #0x20]
L0094  b        L0098
L0095  mov      x0, x19
L0096  mov      x1, x21
L0097  bl       BattleWarPartnerMgr::CreateWarPartner
L0098  ldr      x0, [x19, #0x28]
L0099  add      w20, w20, #1
L0100  cbnz     x0, L0032
L0101  b        L0114
L0102  ldr      x8, [x9, #0x20]
L0103  mov      x1, x21
L0104  ldr      x8, [x8, #0xc0]
L0105  ldr      x2, [x8, #0x70]
L0106  bl       ext_00075
L0107  b        L0098
L0108  ldp      x19, x30, [sp, #0x40]
L0109  ldp      x21, x20, [sp, #0x30]
L0110  ldp      x23, x22, [sp, #0x20]
L0111  ldp      x25, x24, [sp, #0x10]
L0112  ldr      x26, [sp], #0x50
L0113  ret
L0114  bl       ext_00011

; 101873  BattleWarPartnerMgr::GetWarPartnerEntityByPosType(posType)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa4a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa08]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa4a]
L0016  ldr      x0, [x20, #0x30]
L0017  cbz      x0, L0040
L0018  adrp     x23, ext_00001
L0019  ldr      x23, [x23, #0xa10]
L0020  mov      w21, wzr
L0021  mov      x22, xzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w21, w8
L0024  b.ge     L0041
L0025  ldr      x2, [x23]
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0040
L0029  ldr      x8, [x0, #0x260]
L0030  cmp      x8, #0
L0031  csel     x22, x22, x8, eq
L0032  cbz      x8, L0037
L0033  cbz      x22, L0040
L0034  ldr      w8, [x22, #0x18]
L0035  cmp      w8, w19
L0036  b.eq     L0042
L0037  ldr      x0, [x20, #0x30]
L0038  add      w21, w21, #1
L0039  cbnz     x0, L0022
L0040  bl       ext_00011
L0041  mov      x0, xzr
L0042  ldp      x19, x30, [sp, #0x20]
L0043  ldp      x21, x20, [sp, #0x10]
L0044  ldp      x23, x22, [sp], #0x30
L0045  ret

; 101874  BattleWarPartnerMgr::CreateWarPartner(warPartnerData)
L0000  sub      sp, sp, #0xe0
L0001  stp      x25, x24, [sp, #0xa0]
L0002  stp      x23, x22, [sp, #0xb0]
L0003  stp      x21, x20, [sp, #0xc0]
L0004  stp      x19, x30, [sp, #0xd0]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xa4b]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0039
L0010  adrp     x0, ext_00018
L0011  ldr      x0, [x0, #0xb50]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xf00]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xf40]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x8e8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xb60]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0x688]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0x8f0]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x21, #0xa4b]
L0039  str      wzr, [sp, #0x9c]
L0040  stp      xzr, xzr, [sp, #0x88]
L0041  str      xzr, [sp, #0x80]
L0042  cbz      x20, L0239
L0043  ldr      w1, [x20, #0x10]
L0044  mov      x0, x19
L0045  bl       BattleWarPartnerMgr::CheckCanCreateWarPartner
L0046  tbz      w0, #0, L0239
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xf40]
L0049  ldr      x0, [x8]
L0050  bl       ext_00030
L0051  cbz      x0, L0266
L0052  ldr      w1, [x20, #0x10]
L0053  mov      x2, xzr
L0054  bl       WarPartnerConfigMgr::GetWarPartnerBaseConfig
L0055  cbz      x0, L0240
L0056  ldr      x1, [x19, #0x18]
L0057  cbz      x1, L0266
L0058  ldr      w2, [x1, #0x24]
L0059  mov      x22, x0
L0060  mov      x0, x20
L0061  mov      x3, xzr
L0062  bl       ActorEntityCreateData::CreateWarPartnerCreateData
L0063  ldr      w21, [x22, #0x1c]
L0064  str      w21, [sp, #0x9c]
L0065  ldr      x8, [x19, #0x18]
L0066  cbz      x8, L0266
L0067  mov      x20, x0
L0068  mov      x0, x8
L0069  mov      x1, xzr
L0070  bl       BattlePlayer::get_Context
L0071  cbz      x0, L0087
L0072  ldr      x8, [x0, #0x78]
L0073  cbz      x8, L0087
L0074  adrp     x10, ext_00191
L0075  ldr      x10, [x10, #0xb60]
L0076  ldr      x9, [x8]
L0077  ldr      x8, [x10]
L0078  ldrb     w11, [x9, #0x130]
L0079  ldrb     w10, [x8, #0x130]
L0080  cmp      w11, w10
L0081  b.lo     L0087
L0082  ldr      x9, [x9, #0xc8]
L0083  add      x9, x9, x10, lsl #3
L0084  ldur     x9, [x9, #-8]
L0085  cmp      x9, x8
L0086  b.eq     L0246
L0087  adrp     x8, ext_00191
L0088  ldr      x8, [x8, #0xf00]
L0089  ldr      x0, [x8]
L0090  bl       ext_00030
L0091  cbz      x0, L0266
L0092  mov      w1, w21
L0093  mov      x2, xzr
L0094  bl       LevelCfgMgr::GetBornAreaCfg
L0095  cbz      x0, L0195
L0096  adrp     x24, ext_00001
L0097  ldr      x24, [x24, #0x688]
L0098  mov      x21, x0
L0099  ldr      x0, [x24]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0104
L0102  bl       ext_00016
L0103  ldr      x0, [x24]
L0104  ldr      x8, [x0, #0xb8]
L0105  ldr      x9, [x8, #0x48]
L0106  ldur     q0, [x8, #0x38]
L0107  str      x9, [sp, #0x90]
L0108  str      q0, [sp, #0x80]
L0109  ldr      x0, [x19, #0x18]
L0110  cbz      x0, L0266
L0111  mov      x1, xzr
L0112  bl       BattlePlayer::get_Context
L0113  cbz      x0, L0266
L0114  adrp     x8, ext_00202
L0115  ldr      x8, [x8, #0x8e8]
L0116  ldr      x23, [x0, #0x78]
L0117  adrp     x25, ext_00001
L0118  ldr      x0, [x8]
L0119  ldr      x25, [x25, #0x698]
L0120  bl       ext_00004
L0121  mov      x1, x23
L0122  mov      x2, xzr
L0123  mov      x22, x0
L0124  bl       LevelBronHelp::.ctor
L0125  ldr      x0, [x25]
L0126  ldr      w8, [x0, #0xe0]
L0127  cbnz     w8, L0129
L0128  bl       ext_00016
L0129  mov      w0, #1
L0130  mov      x1, xzr
L0131  bl       FP::op_Implicit
L0132  cbz      x22, L0266
L0133  mov      x2, x0
L0134  mov      x0, x22
L0135  mov      x1, x21
L0136  mov      x3, xzr
L0137  bl       LevelBronHelp::Init
L0138  add      x1, sp, #0x80
L0139  mov      w2, #1
L0140  mov      x0, x22
L0141  mov      x3, xzr
L0142  bl       LevelBronHelp::GetBronVector
L0143  ldr      q0, [sp, #0x80]
L0144  ldr      x8, [sp, #0x90]
L0145  ldr      x9, [x24]
L0146  str      q0, [sp, #0x60]
L0147  str      x8, [sp, #0x70]
L0148  ldr      x8, [x9, #0xb8]
L0149  ldur     q0, [x8, #0xc8]
L0150  ldr      x8, [x8, #0xd8]
L0151  str      q0, [sp, #0x40]
L0152  str      x8, [sp, #0x50]
L0153  cbz      x20, L0266
L0154  ldr      q0, [sp, #0x60]
L0155  ldr      x8, [sp, #0x70]
L0156  ldr      q1, [sp, #0x40]
L0157  ldr      x9, [sp, #0x50]
L0158  add      x1, sp, #0x20
L0159  mov      x2, sp
L0160  mov      x0, x20
L0161  mov      x3, xzr
L0162  str      q0, [sp, #0x20]
L0163  str      x8, [sp, #0x30]
L0164  str      q1, [sp]
L0165  str      x9, [sp, #0x10]
L0166  bl       ActorEntityCreateData::SetBornPos
L0167  ldr      x0, [x19, #0x18]
L0168  cbz      x0, L0266
L0169  mov      x1, xzr
L0170  bl       BattlePlayer::get_Context
L0171  cbz      x0, L0266
L0172  ldr      x0, [x0, #0x40]
L0173  cbz      x0, L0266
L0174  mov      x1, x20
L0175  mov      x2, xzr
L0176  bl       ActorEntityMgr::CreateActorEntity
L0177  mov      x1, xzr
L0178  mov      x2, xzr
L0179  mov      x19, x0
L0180  bl       ActorEntity::op_Inequality
L0181  mov      w8, w0
L0182  mov      x0, xzr
L0183  tbz      w8, #0, L0240
L0184  mov      w1, #0xb
L0185  mov      x0, x19
L0186  mov      x2, xzr
L0187  mov      x3, xzr
L0188  bl       ActorEntityEventHelper::SendStateEvent
L0189  cbz      x19, L0266
L0190  mov      x0, x19
L0191  mov      x1, xzr
L0192  bl       Entity::FlushVisualEvent
L0193  mov      x0, x19
L0194  b        L0240
L0195  adrp     x19, ext_00202
L0196  adrp     x20, ext_00018
L0197  ldr      x19, [x19, #0x8f0]
L0198  ldr      x20, [x20, #0xb50]
L0199  add      x0, sp, #0x9c
L0200  mov      x1, xzr
L0201  bl       ext_00066
L0202  ldr      x8, [x19]
L0203  mov      x1, x0
L0204  mov      x2, xzr
L0205  mov      x0, x8
L0206  bl       ext_00067
L0207  ldr      x20, [x20]
L0208  mov      x19, x0
L0209  ldr      x8, [x20, #0x38]
L0210  cbnz     x8, L0214
L0211  mov      x0, x20
L0212  bl       ext_00068
L0213  ldr      x8, [x20, #0x38]
L0214  ldr      x0, [x8, #0x10]
L0215  ldrb     w8, [x0, #0x135]
L0216  tbnz     w8, #0, L0218
L0217  bl       ext_00069
L0218  ldr      w8, [x0, #0xe0]
L0219  cbnz     w8, L0221
L0220  bl       ext_00016
L0221  ldr      x8, [x20, #0x38]
L0222  adrp     x20, ext_00023
L0223  ldr      x0, [x8, #0x10]
L0224  ldrb     w8, [x0, #0x135]
L0225  ldr      x20, [x20, #0x498]
L0226  tbnz     w8, #0, L0228
L0227  bl       ext_00069
L0228  ldr      x8, [x20]
L0229  ldr      x9, [x0, #0xb8]
L0230  ldr      w10, [x8, #0xe0]
L0231  ldr      x20, [x9]
L0232  cbnz     w10, L0235
L0233  mov      x0, x8
L0234  bl       ext_00016
L0235  mov      x0, x19
L0236  mov      x1, x20
L0237  mov      x2, xzr
L0238  bl       ext_00070
L0239  mov      x0, xzr
L0240  ldp      x19, x30, [sp, #0xd0]
L0241  ldp      x21, x20, [sp, #0xc0]
L0242  ldp      x23, x22, [sp, #0xb0]
L0243  ldp      x25, x24, [sp, #0xa0]
L0244  add      sp, sp, #0xe0
L0245  ret
L0246  ldr      x0, [x19, #0x18]
L0247  cbz      x0, L0266
L0248  mov      x1, xzr
L0249  bl       BattlePlayer::get_Context
L0250  cbz      x0, L0266
L0251  ldr      x0, [x0, #0x38]
L0252  cbz      x0, L0266
L0253  mov      w1, wzr
L0254  mov      x2, xzr
L0255  bl       PlayerManager::GetPlayerByIdx
L0256  cbz      x0, L0087
L0257  ldr      x8, [x19, #0x18]
L0258  cbz      x8, L0266
L0259  ldr      x9, [x0, #0x18]
L0260  ldr      x8, [x8, #0x18]
L0261  cmp      x9, x8
L0262  b.eq     L0087
L0263  ldr      w21, [x22, #0x20]
L0264  str      w21, [sp, #0x9c]
L0265  b        L0087
L0266  bl       ext_00011

; 101875  BattleWarPartnerMgr::AllWarPartnerIsDead()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa4c]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xa4c]
L0019  ldr      x0, [x19, #0x30]
L0020  cbz      x0, L0066
L0021  adrp     x24, ext_00001
L0022  adrp     x25, ext_00001
L0023  ldr      x24, [x24, #0xa10]
L0024  ldr      x25, [x25, #0xa50]
L0025  mov      w20, wzr
L0026  ldr      w8, [x0, #0x18]
L0027  cmp      w20, w8
L0028  b.ge     L0069
L0029  ldr      x2, [x24]
L0030  mov      w1, w20
L0031  bl       ext_00039
L0032  cbz      x0, L0066
L0033  mov      x1, xzr
L0034  mov      x21, x0
L0035  bl       ActorEntity::get_IsDied
L0036  tbnz     w0, #0, L0059
L0037  ldrb     w8, [x21, #0x1a0]
L0038  cbnz     w8, L0059
L0039  ldr      x0, [x21, #0x188]
L0040  cbz      x0, L0066
L0041  mov      x1, xzr
L0042  bl       ActorData::get_RealHp
L0043  mov      x22, x0
L0044  ldr      x0, [x25]
L0045  mov      x23, x1
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  mov      w0, wzr
L0050  mov      x1, xzr
L0051  bl       Int128::op_Implicit
L0052  mov      x2, x0
L0053  mov      x3, x1
L0054  mov      x0, x22
L0055  mov      x1, x23
L0056  mov      x4, xzr
L0057  bl       Int128::op_GreaterThan
L0058  tbnz     w0, #0, L0067
L0059  mov      x0, x21
L0060  mov      x1, xzr
L0061  bl       ActorEntity::get_CanRelive
L0062  tbnz     w0, #0, L0067
L0063  ldr      x0, [x19, #0x30]
L0064  add      w20, w20, #1
L0065  cbnz     x0, L0026
L0066  bl       ext_00011
L0067  mov      w0, wzr
L0068  b        L0070
L0069  mov      w0, #1
L0070  ldp      x19, x30, [sp, #0x30]
L0071  ldp      x21, x20, [sp, #0x20]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  ldp      x25, x24, [sp], #0x40
L0074  ret

; 101876  BattleWarPartnerMgr::OnUpgradeWarPartner()
L0000  sub      sp, sp, #0x90
L0001  str      x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x22, ext_00000
L0007  adrp     x21, ext_00202
L0008  adrp     x20, ext_00202
L0009  ldrb     w8, [x22, #0xa4d]
L0010  ldr      x21, [x21, #0x870]
L0011  ldr      x20, [x20, #0x8f8]
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0043
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x900]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x908]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x910]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x8d8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x918]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x8f8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xa08]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0x870]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00137
L0039  ldr      x0, [x0, #0x148]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x22, #0xa4d]
L0043  ldr      x0, [x21]
L0044  stp      xzr, xzr, [sp, #0x28]
L0045  str      xzr, [sp, #0x20]
L0046  bl       ext_00004
L0047  ldr      x2, [x20]
L0048  mov      w1, #2
L0049  mov      x20, x0
L0050  bl       ext_00073
L0051  ldr      x0, [x19, #0x30]
L0052  cbz      x0, L0166
L0053  adrp     x8, ext_00202
L0054  ldr      x8, [x8, #0x918]
L0055  adrp     x24, ext_00202
L0056  ldr      x24, [x24, #0x908]
L0057  adrp     x25, ext_00202
L0058  ldr      x1, [x8]
L0059  adrp     x26, ext_00137
L0060  adrp     x23, ext_00202
L0061  ldr      x25, [x25, #0x8d8]
L0062  ldr      x26, [x26, #0x148]
L0063  ldr      x23, [x23, #0x900]
L0064  add      x8, sp, #8
L0065  bl       ext_00126
L0066  ldur     q0, [sp, #8]
L0067  ldr      x8, [sp, #0x18]
L0068  str      q0, [sp, #0x20]
L0069  str      x8, [sp, #0x30]
L0070  ldr      x1, [x24]
L0071  add      x0, sp, #0x20
L0072  bl       ext_00127
L0073  tbz      w0, #0, L0133
L0074  ldr      x21, [sp, #0x30]
L0075  cbz      x21, L0160
L0076  ldr      x8, [x21]
L0077  ldr      x1, [x8, #0x3c0]
L0078  ldr      x9, [x8, #0x3b8]
L0079  mov      x0, x21
L0080  blr      x9
L0081  tbnz     w0, #0, L0070
L0082  mov      w1, #1
L0083  mov      x0, x21
L0084  mov      w2, wzr
L0085  mov      x3, xzr
L0086  bl       WarPartnerEntity::Upgrade
L0087  cbz      x20, L0164
L0088  ldr      w10, [x20, #0x1c]
L0089  ldr      x8, [x20, #0x10]
L0090  ldr      x9, [x25]
L0091  add      w10, w10, #1
L0092  str      w10, [x20, #0x1c]
L0093  cbz      x8, L0161
L0094  ldrsw    x10, [x20, #0x18]
L0095  ldr      w11, [x8, #0x18]
L0096  cmp      w10, w11
L0097  b.hs     L0103
L0098  add      w9, w10, #1
L0099  add      x8, x8, x10, lsl #3
L0100  str      w9, [x20, #0x18]
L0101  str      x21, [x8, #0x20]
L0102  b        L0109
L0103  ldr      x8, [x9, #0x20]
L0104  ldr      x8, [x8, #0xc0]
L0105  ldr      x2, [x8, #0x70]
L0106  mov      x0, x20
L0107  mov      x1, x21
L0108  bl       ext_00075
L0109  ldr      x0, [x19, #0x18]
L0110  cbz      x0, L0165
L0111  mov      x1, xzr
L0112  bl       BattlePlayer::get_Context
L0113  cbz      x0, L0162
L0114  ldr      x8, [x21]
L0115  ldr      x22, [x0, #0x78]
L0116  ldp      x9, x1, [x8, #0x1a8]
L0117  mov      x0, x21
L0118  blr      x9
L0119  ldr      x8, [x26]
L0120  str      w0, [sp, #8]
L0121  add      x1, sp, #8
L0122  mov      x0, x8
L0123  bl       ext_00040
L0124  cbz      x22, L0163
L0125  mov      x2, x0
L0126  mov      w1, #0x413
L0127  mov      x0, x22
L0128  mov      w3, wzr
L0129  mov      w4, wzr
L0130  mov      x5, xzr
L0131  bl       Entity::SendVisualEvent
L0132  b        L0070
L0133  ldr      x1, [x23]
L0134  add      x0, sp, #0x20
L0135  bl       ext_00128
L0136  cbz      x20, L0166
L0137  ldr      w8, [x20, #0x18]
L0138  cmp      w8, #0
L0139  b.le     L0153
L0140  ldr      x0, [x19, #0x18]
L0141  cbz      x0, L0166
L0142  mov      x1, xzr
L0143  bl       BattlePlayer::get_Context
L0144  cbz      x0, L0166
L0145  ldr      x0, [x0, #0x78]
L0146  cbz      x0, L0166
L0147  mov      w1, #0x414
L0148  mov      x2, x20
L0149  mov      w3, wzr
L0150  mov      w4, wzr
L0151  mov      x5, xzr
L0152  bl       Entity::SendVisualEvent
L0153  ldp      x19, x30, [sp, #0x80]
L0154  ldp      x21, x20, [sp, #0x70]
L0155  ldp      x23, x22, [sp, #0x60]
L0156  ldp      x25, x24, [sp, #0x50]
L0157  ldr      x26, [sp, #0x40]
L0158  add      sp, sp, #0x90
L0159  ret
L0160  bl       ext_00011
L0161  bl       ext_00011
L0162  bl       ext_00011
L0163  bl       ext_00011
L0164  bl       ext_00011
L0165  bl       ext_00011
L0166  bl       ext_00011
L0167  b        L0177
L0168  b        L0177
L0169  b        L0177
L0170  b        L0177
L0171  b        L0177
L0172  b        L0177
L0173  b        L0177
L0174  b        L0177
L0175  b        L0177
L0176  b        L0177
L0177  mov      x8, x1
L0178  cmp      w8, #1
L0179  b.ne     L0189
L0180  bl       ext_00129
L0181  ldr      x21, [x0]
L0182  bl       ext_00130
L0183  ldr      x1, [x23]
L0184  add      x0, sp, #0x20
L0185  bl       ext_00128
L0186  cbz      x21, L0136
L0187  mov      x0, x21
L0188  bl       ext_00131
L0189  mov      x19, x0
L0190  mov      x21, xzr
L0191  b        L0193
L0192  mov      x19, x0
L0193  ldr      x1, [x23]
L0194  add      x0, sp, #0x20
L0195  bl       ext_00128
L0196  cbnz     x21, L0199
L0197  mov      x0, x19
L0198  bl       ext_00132
L0199  mov      x0, x21
L0200  bl       ext_00131
L0201  bl       ext_00133

; 101877  BattleWarPartnerMgr::ReliveWarPartner(warPartnerId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  bl       BattleWarPartnerMgr::GetEntityByWarPartnerID
L0002  mov      x1, xzr
L0003  mov      x2, xzr
L0004  mov      x19, x0
L0005  bl       ActorEntity::op_Equality
L0006  tbnz     w0, #0, L0016
L0007  cbz      x19, L0018
L0008  mov      x0, x19
L0009  mov      x1, xzr
L0010  bl       ActorEntity::get_IsDied
L0011  tbz      w0, #0, L0016
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  ldp      x19, x30, [sp], #0x10
L0015  b        WarPartnerEntity::Relive
L0016  ldp      x19, x30, [sp], #0x10
L0017  ret
L0018  bl       ext_00011

; 101878  BattleWarPartnerMgr::GetWarPartnerRunData(actorConfigId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa4e]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x800]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa4e]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x48]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x800]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00013
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 101879  BattleWarPartnerMgr::RecordLevel(actorConfigId, level)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xa4f]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x7b0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x8c0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x800]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xa4f]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x48]
L0022  cbz      x0, L0055
L0023  adrp     x8, ext_00202
L0024  ldr      x8, [x8, #0x800]
L0025  add      x2, sp, #8
L0026  mov      w1, w20
L0027  ldr      x3, [x8]
L0028  bl       ext_00013
L0029  tbnz     w0, #0, L0048
L0030  adrp     x8, ext_00202
L0031  ldr      x8, [x8, #0x7b0]
L0032  ldr      x0, [x8]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x22, x0
L0036  bl       ext_00015
L0037  str      x22, [sp, #8]
L0038  cbz      x22, L0055
L0039  str      w20, [x22, #0x14]
L0040  ldr      x0, [x21, #0x48]
L0041  cbz      x0, L0055
L0042  adrp     x8, ext_00202
L0043  ldr      x8, [x8, #0x8c0]
L0044  mov      w1, w20
L0045  mov      x2, x22
L0046  ldr      x3, [x8]
L0047  bl       ext_00090
L0048  ldr      x8, [sp, #8]
L0049  cbz      x8, L0055
L0050  str      w19, [x8, #0x38]
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldr      x22, [sp], #0x30
L0054  ret
L0055  bl       ext_00011

; 101880  BattleWarPartnerMgr::RecordIsInherit(actorConfigId, isInherit)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xa50]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x7b0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x8c0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x800]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xa50]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x48]
L0022  cbz      x0, L0055
L0023  adrp     x8, ext_00202
L0024  ldr      x8, [x8, #0x800]
L0025  add      x2, sp, #8
L0026  mov      w1, w20
L0027  ldr      x3, [x8]
L0028  bl       ext_00013
L0029  tbnz     w0, #0, L0048
L0030  adrp     x8, ext_00202
L0031  ldr      x8, [x8, #0x7b0]
L0032  ldr      x0, [x8]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x22, x0
L0036  bl       ext_00015
L0037  str      x22, [sp, #8]
L0038  cbz      x22, L0055
L0039  str      w20, [x22, #0x14]
L0040  ldr      x0, [x21, #0x48]
L0041  cbz      x0, L0055
L0042  adrp     x8, ext_00202
L0043  ldr      x8, [x8, #0x8c0]
L0044  mov      w1, w20
L0045  mov      x2, x22
L0046  ldr      x3, [x8]
L0047  bl       ext_00090
L0048  ldr      x8, [sp, #8]
L0049  cbz      x8, L0055
L0050  strb     w19, [x8, #0x10]
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldr      x22, [sp], #0x30
L0054  ret
L0055  bl       ext_00011

; 101881  BattleWarPartnerMgr::RecordHp(actorConfigId, hp)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa51]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x800]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xa51]
L0022  str      xzr, [sp, #8]
L0023  ldr      x0, [x22, #0x48]
L0024  cbz      x0, L0058
L0025  adrp     x8, ext_00202
L0026  ldr      x8, [x8, #0x800]
L0027  add      x2, sp, #8
L0028  mov      w1, w21
L0029  ldr      x3, [x8]
L0030  bl       ext_00013
L0031  tbnz     w0, #0, L0050
L0032  adrp     x8, ext_00202
L0033  ldr      x8, [x8, #0x7b0]
L0034  ldr      x0, [x8]
L0035  bl       ext_00004
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       ext_00015
L0039  str      x23, [sp, #8]
L0040  cbz      x23, L0058
L0041  str      w21, [x23, #0x14]
L0042  ldr      x0, [x22, #0x48]
L0043  cbz      x0, L0058
L0044  adrp     x8, ext_00202
L0045  ldr      x8, [x8, #0x8c0]
L0046  mov      w1, w21
L0047  mov      x2, x23
L0048  ldr      x3, [x8]
L0049  bl       ext_00090
L0050  ldr      x8, [sp, #8]
L0051  cbz      x8, L0058
L0052  stp      x20, x19, [x8, #0x18]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  add      sp, sp, #0x40
L0057  ret
L0058  bl       ext_00011

; 101882  BattleWarPartnerMgr::RecordTotalHp(actorConfigId, totalHp)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa52]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x800]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xa52]
L0022  str      xzr, [sp, #8]
L0023  ldr      x0, [x22, #0x48]
L0024  cbz      x0, L0058
L0025  adrp     x8, ext_00202
L0026  ldr      x8, [x8, #0x800]
L0027  add      x2, sp, #8
L0028  mov      w1, w21
L0029  ldr      x3, [x8]
L0030  bl       ext_00013
L0031  tbnz     w0, #0, L0050
L0032  adrp     x8, ext_00202
L0033  ldr      x8, [x8, #0x7b0]
L0034  ldr      x0, [x8]
L0035  bl       ext_00004
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       ext_00015
L0039  str      x23, [sp, #8]
L0040  cbz      x23, L0058
L0041  str      w21, [x23, #0x14]
L0042  ldr      x0, [x22, #0x48]
L0043  cbz      x0, L0058
L0044  adrp     x8, ext_00202
L0045  ldr      x8, [x8, #0x8c0]
L0046  mov      w1, w21
L0047  mov      x2, x23
L0048  ldr      x3, [x8]
L0049  bl       ext_00090
L0050  ldr      x8, [sp, #8]
L0051  cbz      x8, L0058
L0052  stp      x20, x19, [x8, #0x28]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  add      sp, sp, #0x40
L0057  ret
L0058  bl       ext_00011

; 101883  BattleWarPartnerMgr::RecordDamage(actorConfigId, damage)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa53]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x800]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xa53]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x48]
L0027  cbz      x0, L0074
L0028  adrp     x8, ext_00202
L0029  ldr      x8, [x8, #0x800]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00013
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00202
L0036  ldr      x8, [x8, #0x7b0]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       ext_00015
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0074
L0044  str      w21, [x23, #0x14]
L0045  ldr      x0, [x22, #0x48]
L0046  cbz      x0, L0074
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x8c0]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00090
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0074
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x40]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x22
L0063  mov      x1, x21
L0064  mov      x2, x20
L0065  mov      x3, x19
L0066  mov      x4, xzr
L0067  bl       Int128::op_Addition
L0068  stp      x0, x1, [x23, #0x40]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  add      sp, sp, #0x40
L0073  ret
L0074  bl       ext_00011

; 101884  BattleWarPartnerMgr::RecordHealingValue(actorConfigId, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa54]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x800]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xa54]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x48]
L0027  cbz      x0, L0078
L0028  adrp     x8, ext_00202
L0029  ldr      x8, [x8, #0x800]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00013
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00202
L0036  ldr      x8, [x8, #0x7b0]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       ext_00015
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0078
L0044  str      w21, [x23, #0x14]
L0045  ldr      x0, [x22, #0x48]
L0046  cbz      x0, L0078
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x8c0]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00090
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0078
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x78]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x20
L0063  mov      x1, x19
L0064  mov      x2, xzr
L0065  bl       Int128::Abs
L0066  mov      x2, x0
L0067  mov      x3, x1
L0068  mov      x0, x22
L0069  mov      x1, x21
L0070  mov      x4, xzr
L0071  bl       Int128::op_Addition
L0072  stp      x0, x1, [x23, #0x78]
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  add      sp, sp, #0x40
L0077  ret
L0078  bl       ext_00011

; 101885  BattleWarPartnerMgr::RecordShieldValue(actorConfigId, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa55]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x800]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xa55]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x48]
L0027  cbz      x0, L0078
L0028  adrp     x8, ext_00202
L0029  ldr      x8, [x8, #0x800]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00013
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00202
L0036  ldr      x8, [x8, #0x7b0]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       ext_00015
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0078
L0044  str      w21, [x23, #0x14]
L0045  ldr      x0, [x22, #0x48]
L0046  cbz      x0, L0078
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x8c0]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00090
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0078
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x88]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x20
L0063  mov      x1, x19
L0064  mov      x2, xzr
L0065  bl       Int128::Abs
L0066  mov      x2, x0
L0067  mov      x3, x1
L0068  mov      x0, x22
L0069  mov      x1, x21
L0070  mov      x4, xzr
L0071  bl       Int128::op_Addition
L0072  stp      x0, x1, [x23, #0x88]
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  add      sp, sp, #0x40
L0077  ret
L0078  bl       ext_00011

; 101886  BattleWarPartnerMgr::RecordDamageTaken(actorConfigId, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa56]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x8c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x800]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xa56]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x48]
L0027  cbz      x0, L0074
L0028  adrp     x8, ext_00202
L0029  ldr      x8, [x8, #0x800]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00013
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00202
L0036  ldr      x8, [x8, #0x7b0]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       ext_00015
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0074
L0044  str      w21, [x23, #0x14]
L0045  ldr      x0, [x22, #0x48]
L0046  cbz      x0, L0074
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x8c0]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00090
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0074
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x68]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x22
L0063  mov      x1, x21
L0064  mov      x2, x20
L0065  mov      x3, x19
L0066  mov      x4, xzr
L0067  bl       Int128::op_Addition
L0068  stp      x0, x1, [x23, #0x68]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  add      sp, sp, #0x40
L0073  ret
L0074  bl       ext_00011

; 101887  BattleWarPartnerMgr::GetTotalDamage()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0xa57]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x920]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x928]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x930]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xa57]
L0025  ldr      x0, [x25]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x21, x0
L0033  ldr      x0, [x19, #0x48]
L0034  cbz      x0, L0066
L0035  adrp     x26, ext_00202
L0036  adrp     x27, ext_00202
L0037  ldr      x26, [x26, #0x920]
L0038  ldr      x27, [x27, #0x928]
L0039  mov      x22, x1
L0040  mov      w20, wzr
L0041  ldr      x1, [x26]
L0042  bl       ext_00501
L0043  cmp      w20, w0
L0044  b.ge     L0067
L0045  ldr      x0, [x19, #0x48]
L0046  ldr      x2, [x27]
L0047  mov      w1, w20
L0048  bl       ext_00502
L0049  cbz      x1, L0066
L0050  ldr      x0, [x25]
L0051  ldp      x24, x23, [x1, #0x40]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x21
L0056  mov      x1, x22
L0057  mov      x2, x24
L0058  mov      x3, x23
L0059  mov      x4, xzr
L0060  bl       Int128::op_Addition
L0061  mov      x21, x0
L0062  ldr      x0, [x19, #0x48]
L0063  mov      x22, x1
L0064  add      w20, w20, #1
L0065  cbnz     x0, L0041
L0066  bl       ext_00011
L0067  mov      x0, x21
L0068  mov      x1, x22
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldp      x27, x26, [sp], #0x50
L0074  ret

; 101888  BattleWarPartnerMgr::GetTotalRecoverHp()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0xa58]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x920]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x928]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x930]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xa58]
L0025  ldr      x0, [x25]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x21, x0
L0033  ldr      x0, [x19, #0x48]
L0034  cbz      x0, L0066
L0035  adrp     x26, ext_00202
L0036  adrp     x27, ext_00202
L0037  ldr      x26, [x26, #0x920]
L0038  ldr      x27, [x27, #0x928]
L0039  mov      x22, x1
L0040  mov      w20, wzr
L0041  ldr      x1, [x26]
L0042  bl       ext_00501
L0043  cmp      w20, w0
L0044  b.ge     L0067
L0045  ldr      x0, [x19, #0x48]
L0046  ldr      x2, [x27]
L0047  mov      w1, w20
L0048  bl       ext_00502
L0049  cbz      x1, L0066
L0050  ldr      x0, [x25]
L0051  ldp      x24, x23, [x1, #0x78]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x21
L0056  mov      x1, x22
L0057  mov      x2, x24
L0058  mov      x3, x23
L0059  mov      x4, xzr
L0060  bl       Int128::op_Addition
L0061  mov      x21, x0
L0062  ldr      x0, [x19, #0x48]
L0063  mov      x22, x1
L0064  add      w20, w20, #1
L0065  cbnz     x0, L0041
L0066  bl       ext_00011
L0067  mov      x0, x21
L0068  mov      x1, x22
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldp      x27, x26, [sp], #0x50
L0074  ret

; 101889  BattleWarPartnerMgr::GetTotalRecoverShield()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0xa59]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x920]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x928]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x930]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xa59]
L0025  ldr      x0, [x25]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x21, x0
L0033  ldr      x0, [x19, #0x48]
L0034  cbz      x0, L0066
L0035  adrp     x26, ext_00202
L0036  adrp     x27, ext_00202
L0037  ldr      x26, [x26, #0x920]
L0038  ldr      x27, [x27, #0x928]
L0039  mov      x22, x1
L0040  mov      w20, wzr
L0041  ldr      x1, [x26]
L0042  bl       ext_00501
L0043  cmp      w20, w0
L0044  b.ge     L0067
L0045  ldr      x0, [x19, #0x48]
L0046  ldr      x2, [x27]
L0047  mov      w1, w20
L0048  bl       ext_00502
L0049  cbz      x1, L0066
L0050  ldr      x0, [x25]
L0051  ldp      x24, x23, [x1, #0x88]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x21
L0056  mov      x1, x22
L0057  mov      x2, x24
L0058  mov      x3, x23
L0059  mov      x4, xzr
L0060  bl       Int128::op_Addition
L0061  mov      x21, x0
L0062  ldr      x0, [x19, #0x48]
L0063  mov      x22, x1
L0064  add      w20, w20, #1
L0065  cbnz     x0, L0041
L0066  bl       ext_00011
L0067  mov      x0, x21
L0068  mov      x1, x22
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldp      x27, x26, [sp], #0x50
L0074  ret

; 101890  BattleWarPartnerMgr::GetTotalDamageTaken()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0xa5a]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x920]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x928]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa50]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x930]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0xa5a]
L0025  ldr      x0, [x25]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       Int128::op_Implicit
L0032  mov      x21, x0
L0033  ldr      x0, [x19, #0x48]
L0034  cbz      x0, L0066
L0035  adrp     x26, ext_00202
L0036  adrp     x27, ext_00202
L0037  ldr      x26, [x26, #0x920]
L0038  ldr      x27, [x27, #0x928]
L0039  mov      x22, x1
L0040  mov      w20, wzr
L0041  ldr      x1, [x26]
L0042  bl       ext_00501
L0043  cmp      w20, w0
L0044  b.ge     L0067
L0045  ldr      x0, [x19, #0x48]
L0046  ldr      x2, [x27]
L0047  mov      w1, w20
L0048  bl       ext_00502
L0049  cbz      x1, L0066
L0050  ldr      x0, [x25]
L0051  ldp      x24, x23, [x1, #0x68]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      x0, x21
L0056  mov      x1, x22
L0057  mov      x2, x24
L0058  mov      x3, x23
L0059  mov      x4, xzr
L0060  bl       Int128::op_Addition
L0061  mov      x21, x0
L0062  ldr      x0, [x19, #0x48]
L0063  mov      x22, x1
L0064  add      w20, w20, #1
L0065  cbnz     x0, L0041
L0066  bl       ext_00011
L0067  mov      x0, x21
L0068  mov      x1, x22
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldp      x27, x26, [sp], #0x50
L0074  ret
