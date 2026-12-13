; 102283  BattleCmdSelectHeroRun::OnRun(player)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb35]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xbd0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb35]
L0012  cbz      x19, L0112
L0013  ldr      x8, [x20, #0x20]
L0014  cbz      x8, L0112
L0015  ldr      x0, [x19, #0x28]
L0016  cbz      x0, L0112
L0017  ldr      w1, [x8, #0x10]
L0018  mov      x2, xzr
L0019  bl       BattleHeroMgr::OnSelectHero
L0020  ldr      x0, [x19, #0x28]
L0021  cbz      x0, L0112
L0022  mov      x1, xzr
L0023  bl       BattleHeroMgr::CreateSlaveTeamHeros
L0024  ldr      x0, [x19, #0x30]
L0025  cbz      x0, L0112
L0026  mov      x1, xzr
L0027  bl       BattleWarPartnerMgr::OnCreateAllWarPartner
L0028  ldr      x8, [x20, #0x10]
L0029  cbz      x8, L0112
L0030  ldr      x0, [x8, #0x38]
L0031  cbz      x0, L0112
L0032  mov      w1, wzr
L0033  bl       PlayerManager::GetPlayerByIdx
L0034  cbz      x0, L0048
L0035  ldr      x8, [x0, #0x40]
L0036  mov      x21, x0
L0037  cbz      x8, L0112
L0038  ldr      x0, [x8, #0x20]
L0039  mov      x1, xzr
L0040  mov      x2, xzr
L0041  bl       ActorEntity::op_Equality
L0042  tbz      w0, #0, L0048
L0043  ldr      x0, [x21, #0x40]
L0044  cbz      x0, L0112
L0045  ldr      x1, [x0, #0x28]
L0046  mov      x2, xzr
L0047  bl       BattleDoorMgr::DelayCreateDoor
L0048  ldr      x8, [x20, #0x10]
L0049  cbz      x8, L0112
L0050  ldr      x8, [x8, #0x78]
L0051  cbz      x8, L0112
L0052  ldr      x8, [x8, #0x60]
L0053  cbz      x8, L0068
L0054  ldrb     w21, [x8, #0x20]
L0055  cmp      w21, #0x1c
L0056  b.hi     L0077
L0057  mov      w8, #1
L0058  mov      w9, #0x200
L0059  lsl      w8, w8, w21
L0060  movk     w9, #0x1771, lsl #16
L0061  tst      w8, w9
L0062  b.eq     L0070
L0063  ldr      x0, [x19, #0x28]
L0064  cbz      x0, L0112
L0065  mov      x1, xzr
L0066  bl       BattleHeroMgr::CreateOtherHeros
L0067  b        L0077
L0068  mov      w21, wzr
L0069  b        L0077
L0070  mov      w9, #0x2934
L0071  tst      w8, w9
L0072  b.eq     L0077
L0073  ldr      x0, [x19, #0x50]
L0074  cbz      x0, L0112
L0075  mov      x1, xzr
L0076  bl       RandomSkillCtrl::AutoRandomSelectHero
L0077  ldr      x8, [x20, #0x10]
L0078  cbz      x8, L0112
L0079  ldr      x0, [x8, #0x78]
L0080  cbz      x0, L0112
L0081  ldr      x8, [x0]
L0082  ldr      x9, [x8, #0x348]
L0083  ldr      x1, [x8, #0x350]
L0084  blr      x9
L0085  ldr      x8, [x19, #0x50]
L0086  cbz      x8, L0112
L0087  mov      w9, #1
L0088  cmp      w21, #0x12
L0089  strb     w9, [x8, #0x98]
L0090  b.eq     L0093
L0091  cmp      w21, #5
L0092  b.ne     L0109
L0093  ldr      x8, [x20, #0x10]
L0094  cbz      x8, L0112
L0095  ldr      x0, [x8, #0x78]
L0096  cbz      x0, L0112
L0097  mov      x1, xzr
L0098  bl       BattleLevelLogic::GetAllBattlePlayer
L0099  cbz      x0, L0112
L0100  ldr      w8, [x0, #0x18]
L0101  cmp      w8, #2
L0102  b.lt     L0109
L0103  ldr      x0, [x19, #0x50]
L0104  cbz      x0, L0112
L0105  ldp      x19, x30, [sp, #0x10]
L0106  mov      x1, xzr
L0107  ldp      x21, x20, [sp], #0x20
L0108  b        RandomSkillCtrl::TryPickDropItem
L0109  ldp      x19, x30, [sp, #0x10]
L0110  ldp      x21, x20, [sp], #0x20
L0111  ret
L0112  bl       ext_00011

; 102284  BattleCmdSelectHeroRun::OnClear()
L0000  ret

; 102285  BattleCmdSelectHeroRun::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb36]
L0005  ldr      x21, [x21, #0x260]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x260]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb36]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
