; 101891  BattleWarSoulMgr::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x10]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattlePlayer::get_Context
L0006  bl       ext_00011

; 101892  BattleWarSoulMgr::get_WarSoulDataList()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 101893  BattleWarSoulMgr::get_CurWarSoulEntity()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 101894  BattleWarSoulMgr::.ctor(ownPlayer)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x25, ext_00202
L0006  adrp     x21, ext_00202
L0007  adrp     x23, ext_00202
L0008  adrp     x22, ext_00202
L0009  ldrb     w8, [x24, #0xa5b]
L0010  ldr      x25, [x25, #0x190]
L0011  ldr      x21, [x21, #0x198]
L0012  ldr      x23, [x23, #0x938]
L0013  ldr      x22, [x22, #0x940]
L0014  mov      x20, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0031
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x940]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x938]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x198]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x190]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x24, #0xa5b]
L0031  ldr      x0, [x25]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x21, x0
L0035  bl       ext_00055
L0036  str      x21, [x19, #0x20]
L0037  ldr      x0, [x23]
L0038  bl       ext_00004
L0039  ldr      x1, [x22]
L0040  mov      x21, x0
L0041  bl       ext_00027
L0042  mov      x0, x19
L0043  mov      x1, xzr
L0044  str      x21, [x19, #0x58]
L0045  bl       ext_00015
L0046  str      x20, [x19, #0x10]
L0047  str      wzr, [x19, #0x44]
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldp      x23, x22, [sp, #0x10]
L0051  ldp      x25, x24, [sp], #0x40
L0052  ret

; 101895  BattleWarSoulMgr::Init(createParam)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa5c]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x948]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x950]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x958]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x7f0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x7f8]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xa5c]
L0028  ldr      x0, [x19, #0x10]
L0029  strb     wzr, [x19, #0x40]
L0030  cbz      x0, L0115
L0031  ldr      w8, [x0, #0x24]
L0032  str      w8, [x19, #0x18]
L0033  cbz      x20, L0115
L0034  ldr      x8, [x20, #0x50]
L0035  mov      x1, xzr
L0036  str      wzr, [x19, #0x50]
L0037  str      x8, [x19, #0x20]
L0038  bl       BattlePlayer::get_Context
L0039  cbz      x0, L0115
L0040  adrp     x22, ext_00001
L0041  ldr      x22, [x22, #0x980]
L0042  ldr      x20, [x0, #0x40]
L0043  adrp     x21, ext_00202
L0044  ldr      x0, [x22]
L0045  ldr      x21, [x21, #0x948]
L0046  bl       ext_00004
L0047  ldr      x2, [x21]
L0048  mov      x1, x19
L0049  mov      x3, xzr
L0050  mov      x21, x0
L0051  bl       ext_00028
L0052  cbz      x20, L0115
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, xzr
L0056  bl       ActorEntityMgr::add_OnActorCreate
L0057  ldr      x0, [x19, #0x10]
L0058  cbz      x0, L0115
L0059  mov      x1, xzr
L0060  bl       BattlePlayer::get_Context
L0061  cbz      x0, L0115
L0062  ldr      x20, [x0, #0x40]
L0063  ldr      x0, [x22]
L0064  adrp     x21, ext_00202
L0065  ldr      x21, [x21, #0x958]
L0066  bl       ext_00004
L0067  ldr      x2, [x21]
L0068  mov      x1, x19
L0069  mov      x3, xzr
L0070  mov      x21, x0
L0071  bl       ext_00028
L0072  cbz      x20, L0115
L0073  mov      x0, x20
L0074  mov      x1, x21
L0075  mov      x2, xzr
L0076  bl       ActorEntityMgr::add_OnActorDieAction
L0077  ldr      x0, [x19, #0x10]
L0078  cbz      x0, L0115
L0079  mov      x1, xzr
L0080  bl       BattlePlayer::get_Context
L0081  cbz      x0, L0115
L0082  ldr      x20, [x0, #0x40]
L0083  ldr      x0, [x22]
L0084  adrp     x21, ext_00202
L0085  ldr      x21, [x21, #0x950]
L0086  bl       ext_00004
L0087  ldr      x2, [x21]
L0088  mov      x1, x19
L0089  mov      x3, xzr
L0090  mov      x21, x0
L0091  bl       ext_00028
L0092  cbz      x20, L0115
L0093  mov      x0, x20
L0094  mov      x1, x21
L0095  mov      x2, xzr
L0096  bl       ActorEntityMgr::add_OnActorDestroy
L0097  ldr      x0, [x19, #0x20]
L0098  cbz      x0, L0115
L0099  ldr      w8, [x0, #0x18]
L0100  cmp      w8, #1
L0101  b.lt     L0110
L0102  adrp     x8, ext_00202
L0103  ldr      x8, [x8, #0x7f8]
L0104  mov      w1, wzr
L0105  ldr      x2, [x8]
L0106  bl       ext_00039
L0107  str      x0, [x19, #0x30]
L0108  mov      x0, x19
L0109  bl       BattleWarSoulMgr::CheckAutoCreateWarSoulByPVP
L0110  ldp      x19, x30, [sp, #0x20]
L0111  ldp      x21, x20, [sp, #0x10]
L0112  mov      w0, #1
L0113  ldr      x22, [sp], #0x30
L0114  ret
L0115  bl       ext_00011

; 101896  BattleWarSoulMgr::Destroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa5d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x948]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x950]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x958]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x978]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xa5d]
L0024  ldr      x0, [x19, #0x10]
L0025  cbz      x0, L0118
L0026  mov      x1, xzr
L0027  bl       BattlePlayer::get_Context
L0028  cbz      x0, L0118
L0029  adrp     x22, ext_00001
L0030  ldr      x22, [x22, #0x980]
L0031  ldr      x20, [x0, #0x40]
L0032  adrp     x21, ext_00202
L0033  ldr      x0, [x22]
L0034  ldr      x21, [x21, #0x948]
L0035  bl       ext_00004
L0036  ldr      x2, [x21]
L0037  mov      x1, x19
L0038  mov      x3, xzr
L0039  mov      x21, x0
L0040  bl       ext_00028
L0041  cbz      x20, L0118
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       ActorEntityMgr::remove_OnActorCreate
L0046  ldr      x0, [x19, #0x10]
L0047  cbz      x0, L0118
L0048  mov      x1, xzr
L0049  bl       BattlePlayer::get_Context
L0050  cbz      x0, L0118
L0051  ldr      x20, [x0, #0x40]
L0052  ldr      x0, [x22]
L0053  adrp     x21, ext_00202
L0054  ldr      x21, [x21, #0x958]
L0055  bl       ext_00004
L0056  ldr      x2, [x21]
L0057  mov      x1, x19
L0058  mov      x3, xzr
L0059  mov      x21, x0
L0060  bl       ext_00028
L0061  cbz      x20, L0118
L0062  mov      x0, x20
L0063  mov      x1, x21
L0064  mov      x2, xzr
L0065  bl       ActorEntityMgr::remove_OnActorDieAction
L0066  ldr      x0, [x19, #0x10]
L0067  cbz      x0, L0118
L0068  mov      x1, xzr
L0069  bl       BattlePlayer::get_Context
L0070  cbz      x0, L0118
L0071  ldr      x20, [x0, #0x40]
L0072  ldr      x0, [x22]
L0073  adrp     x21, ext_00202
L0074  ldr      x21, [x21, #0x950]
L0075  bl       ext_00004
L0076  ldr      x2, [x21]
L0077  mov      x1, x19
L0078  mov      x3, xzr
L0079  mov      x21, x0
L0080  bl       ext_00028
L0081  cbz      x20, L0118
L0082  mov      x0, x20
L0083  mov      x1, x21
L0084  mov      x2, xzr
L0085  bl       ActorEntityMgr::remove_OnActorDestroy
L0086  ldr      x0, [x19, #0x10]
L0087  cbz      x0, L0118
L0088  mov      x1, xzr
L0089  bl       BattlePlayer::get_Context
L0090  cbz      x0, L0118
L0091  ldr      x0, [x0, #0x58]
L0092  cbz      x0, L0118
L0093  add      x1, x19, #0x38
L0094  mov      x2, xzr
L0095  bl       FTimerMgr::DestroyTimer
L0096  ldr      x0, [x19, #0x10]
L0097  cbz      x0, L0118
L0098  mov      x1, xzr
L0099  bl       BattlePlayer::get_Context
L0100  cbz      x0, L0118
L0101  ldr      x0, [x0, #0x58]
L0102  cbz      x0, L0118
L0103  add      x1, x19, #0x48
L0104  mov      x2, xzr
L0105  bl       FTimerMgr::DestroyTimer
L0106  ldr      x0, [x19, #0x58]
L0107  str      xzr, [x19, #0x28]
L0108  str      xzr, [x19, #0x10]
L0109  strb     wzr, [x19, #0x40]
L0110  cbz      x0, L0118
L0111  adrp     x8, ext_00202
L0112  ldr      x8, [x8, #0x978]
L0113  ldp      x19, x30, [sp, #0x20]
L0114  ldp      x21, x20, [sp, #0x10]
L0115  ldr      x1, [x8]
L0116  ldr      x22, [sp], #0x30
L0117  b        ext_00031
L0118  bl       ext_00011

; 101897  BattleWarSoulMgr::OnActorCreate(entity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa5e]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xf10]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xa5e]
L0012  cbz      x20, L0056
L0013  ldr      x8, [x20]
L0014  mov      x0, x20
L0015  ldp      x9, x1, [x8, #0x1e8]
L0016  blr      x9
L0017  cmp      w0, #4
L0018  b.ne     L0053
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0xf10]
L0021  ldr      x9, [x20]
L0022  ldr      x8, [x8]
L0023  ldrb     w11, [x9, #0x130]
L0024  ldrb     w10, [x8, #0x130]
L0025  cmp      w11, w10
L0026  b.hs     L0029
L0027  mov      x20, xzr
L0028  b        L0034
L0029  ldr      x9, [x9, #0xc8]
L0030  add      x9, x9, x10, lsl #3
L0031  ldur     x9, [x9, #-8]
L0032  cmp      x9, x8
L0033  csel     x20, x20, xzr, eq
L0034  mov      x0, x20
L0035  mov      x1, xzr
L0036  mov      x2, xzr
L0037  bl       ActorEntity::op_Equality
L0038  tbnz     w0, #0, L0053
L0039  cbz      x20, L0056
L0040  ldr      x8, [x20, #0x90]
L0041  cbz      x8, L0056
L0042  ldr      x9, [x19, #0x10]
L0043  cbz      x9, L0056
L0044  ldr      x8, [x8, #0x18]
L0045  ldr      x9, [x9, #0x18]
L0046  cmp      x8, x9
L0047  b.ne     L0053
L0048  ldr      w8, [x19, #0x44]
L0049  str      x20, [x19, #0x28]
L0050  strb     wzr, [x19, #0x40]
L0051  add      w8, w8, #1
L0052  str      w8, [x19, #0x44]
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011

; 101898  BattleWarSoulMgr::OnActorDied(entity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa5f]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xf10]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa5f]
L0011  cbz      x19, L0041
L0012  ldr      x8, [x19]
L0013  mov      x0, x19
L0014  ldp      x9, x1, [x8, #0x1e8]
L0015  blr      x9
L0016  cmp      w0, #4
L0017  b.ne     L0028
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0xf10]
L0020  ldr      x9, [x19]
L0021  ldr      x8, [x8]
L0022  ldrb     w11, [x9, #0x130]
L0023  ldrb     w10, [x8, #0x130]
L0024  cmp      w11, w10
L0025  b.hs     L0031
L0026  mov      x0, xzr
L0027  b        L0036
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  ret
L0031  ldr      x9, [x9, #0xc8]
L0032  add      x9, x9, x10, lsl #3
L0033  ldur     x9, [x9, #-8]
L0034  cmp      x9, x8
L0035  csel     x0, x19, xzr, eq
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x1, xzr
L0038  mov      x2, xzr
L0039  ldr      x20, [sp], #0x20
L0040  b        ActorEntity::op_Equality
L0041  bl       ext_00011

; 101899  BattleWarSoulMgr::OnActorDestroy(entity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa60]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x960]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xf10]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x970]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xa60]
L0025  cbz      x20, L0099
L0026  ldr      x8, [x20]
L0027  mov      x0, x20
L0028  ldp      x9, x1, [x8, #0x1e8]
L0029  blr      x9
L0030  cmp      w0, #4
L0031  b.ne     L0095
L0032  adrp     x8, ext_00001
L0033  ldr      x8, [x8, #0xf10]
L0034  ldr      x9, [x20]
L0035  ldr      x8, [x8]
L0036  ldrb     w11, [x9, #0x130]
L0037  ldrb     w10, [x8, #0x130]
L0038  cmp      w11, w10
L0039  b.hs     L0042
L0040  mov      x0, xzr
L0041  b        L0047
L0042  ldr      x9, [x9, #0xc8]
L0043  add      x9, x9, x10, lsl #3
L0044  ldur     x9, [x9, #-8]
L0045  cmp      x9, x8
L0046  csel     x0, x20, xzr, eq
L0047  mov      x1, xzr
L0048  mov      x2, xzr
L0049  bl       ActorEntity::op_Equality
L0050  tbnz     w0, #0, L0095
L0051  mov      x0, x19
L0052  str      xzr, [x19, #0x28]
L0053  strb     wzr, [x19, #0x40]
L0054  bl       BattleWarSoulMgr::CanAutoCreateWarSoul
L0055  tbz      w0, #0, L0095
L0056  ldr      x8, [x19, #0x48]
L0057  cbnz     x8, L0095
L0058  ldr      x0, [x19, #0x10]
L0059  cbz      x0, L0099
L0060  mov      x1, xzr
L0061  bl       BattlePlayer::get_Context
L0062  cbz      x0, L0099
L0063  adrp     x21, ext_00001
L0064  ldr      x21, [x21, #0x698]
L0065  mov      x8, x0
L0066  adrp     x23, ext_00023
L0067  adrp     x22, ext_00202
L0068  ldr      x0, [x21]
L0069  ldr      x20, [x8, #0x58]
L0070  ldr      w9, [x0, #0xe0]
L0071  ldr      x23, [x23, #0xb28]
L0072  ldr      x22, [x22, #0x960]
L0073  cbnz     w9, L0076
L0074  bl       ext_00016
L0075  ldr      x0, [x21]
L0076  ldr      x8, [x0, #0xb8]
L0077  ldr      x0, [x23]
L0078  ldr      x21, [x8, #0x18]
L0079  bl       ext_00004
L0080  ldr      x2, [x22]
L0081  mov      x1, x19
L0082  mov      x3, xzr
L0083  mov      x22, x0
L0084  bl       ext_00024
L0085  cbz      x20, L0099
L0086  adrp     x8, ext_00202
L0087  ldr      x8, [x8, #0x970]
L0088  mov      x0, x20
L0089  mov      x2, x21
L0090  mov      x3, x22
L0091  ldr      x1, [x8]
L0092  mov      x4, xzr
L0093  bl       FTimerMgr::CreateOnceTimer
L0094  str      x0, [x19, #0x48]
L0095  ldp      x19, x30, [sp, #0x20]
L0096  ldp      x21, x20, [sp, #0x10]
L0097  ldp      x23, x22, [sp], #0x30
L0098  ret
L0099  bl       ext_00011

; 101900  BattleWarSoulMgr::GetWarSoulData(warSoulId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa61]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x7f0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7f8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa61]
L0016  ldr      x0, [x20, #0x20]
L0017  cbz      x0, L0042
L0018  ldr      w8, [x0, #0x18]
L0019  cmp      w8, #1
L0020  b.lt     L0037
L0021  adrp     x22, ext_00202
L0022  ldr      x22, [x22, #0x7f8]
L0023  mov      w21, wzr
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0042
L0028  ldr      w8, [x0, #0x10]
L0029  cmp      w8, w19
L0030  b.eq     L0038
L0031  ldr      x0, [x20, #0x20]
L0032  cbz      x0, L0042
L0033  ldr      w8, [x0, #0x18]
L0034  add      w21, w21, #1
L0035  cmp      w21, w8
L0036  b.lt     L0024
L0037  mov      x0, xzr
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  bl       ext_00011

; 101901  BattleWarSoulMgr::DelayCreateWarSoul(delayTime, warSoulId, bornPos)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x24, ext_00202
L0006  ldrb     w8, [x21, #0xa62]
L0007  b        ext_00503
L0008  mov      x22, x3
L0009  mov      w23, w2
L0010  mov      x19, x1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0027
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x988]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x980]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x990]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0xa62]
L0027  ldr      x0, [x24]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x21, x0
L0031  bl       ext_00015
L0032  cbz      x21, L0086
L0033  str      x20, [x21, #0x10]
L0034  str      w23, [x21, #0x18]
L0035  ldr      x8, [x22, #0x10]
L0036  ldr      q0, [x22]
L0037  str      x8, [x21, #0x30]
L0038  str      q0, [x21, #0x20]
L0039  ldrb     w8, [x20, #0x40]
L0040  cbnz     w8, L0081
L0041  ldr      x0, [x20, #0x10]
L0042  mov      w8, #1
L0043  strb     w8, [x20, #0x40]
L0044  cbz      x0, L0086
L0045  mov      x1, xzr
L0046  bl       BattlePlayer::get_Context
L0047  cbz      x0, L0086
L0048  ldr      x0, [x0, #0x58]
L0049  cbz      x0, L0086
L0050  add      x22, x20, #0x38
L0051  mov      x1, x22
L0052  mov      x2, xzr
L0053  bl       FTimerMgr::DestroyTimer
L0054  ldr      x0, [x20, #0x10]
L0055  cbz      x0, L0086
L0056  mov      x1, xzr
L0057  bl       BattlePlayer::get_Context
L0058  cbz      x0, L0086
L0059  adrp     x8, ext_00023
L0060  ldr      x8, [x8, #0xb28]
L0061  ldr      x20, [x0, #0x58]
L0062  adrp     x23, ext_00202
L0063  ldr      x0, [x8]
L0064  ldr      x23, [x23, #0x988]
L0065  bl       ext_00004
L0066  ldr      x2, [x23]
L0067  mov      x1, x21
L0068  mov      x3, xzr
L0069  mov      x23, x0
L0070  bl       ext_00024
L0071  cbz      x20, L0086
L0072  adrp     x8, ext_00202
L0073  ldr      x8, [x8, #0x990]
L0074  mov      x0, x20
L0075  mov      x2, x19
L0076  mov      x3, x23
L0077  ldr      x1, [x8]
L0078  mov      x4, xzr
L0079  bl       FTimerMgr::CreateOnceTimer
L0080  str      x0, [x22]
L0081  ldp      x19, x30, [sp, #0x30]
L0082  ldp      x21, x20, [sp, #0x20]
L0083  ldp      x23, x22, [sp, #0x10]
L0084  ldr      x24, [sp], #0x40
L0085  ret
L0086  bl       ext_00011

; 101902  BattleWarSoulMgr::CanCreateWarSoul()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x28]
L0003  mov      x1, xzr
L0004  mov      x2, xzr
L0005  bl       ActorEntity::op_Equality
L0006  tbz      w0, #0, L0011
L0007  ldrb     w8, [x19, #0x40]
L0008  cmp      w8, #0
L0009  cset     w0, eq
L0010  b        L0012
L0011  mov      w0, wzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret

; 101903  BattleWarSoulMgr::CanAutoCreateWarSoul()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa63]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x7f0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa63]
L0011  ldr      x0, [x19, #0x10]
L0012  cbz      x0, L0033
L0013  mov      x1, xzr
L0014  bl       BattlePlayer::get_Context
L0015  cbz      x0, L0033
L0016  mov      x1, xzr
L0017  bl       BattleContext::get_IsPVPLevel
L0018  tbz      w0, #0, L0029
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0033
L0021  ldr      w8, [x8, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0029
L0024  ldr      w9, [x19, #0x50]
L0025  tbnz     w9, #0x1f, L0029
L0026  cmp      w9, w8
L0027  cset     w0, lt
L0028  b        L0030
L0029  mov      w0, wzr
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldr      x20, [sp], #0x20
L0032  ret
L0033  bl       ext_00011

; 101904  BattleWarSoulMgr::CheckAutoCreateWarSoulByPVP()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa64]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x960]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x968]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x970]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xa64]
L0024  mov      x0, x19
L0025  bl       BattleWarSoulMgr::CanAutoCreateWarSoul
L0026  tbz      w0, #0, L0133
L0027  adrp     x20, ext_00202
L0028  ldr      x20, [x20, #0x968]
L0029  ldr      w21, [x19, #0x50]
L0030  ldr      x0, [x20]
L0031  bl       ext_00030
L0032  cbz      x0, L0137
L0033  cmp      w21, #2
L0034  mov      w8, #3
L0035  csinc    w8, w8, wzr, eq
L0036  cmp      w21, #1
L0037  mov      w9, #2
L0038  csel     w1, w9, w8, eq
L0039  mov      x2, xzr
L0040  bl       WarSoulConfigMgr::GetParamValue
L0041  ldr      x8, [x20]
L0042  mov      x20, x0
L0043  mov      x0, x8
L0044  bl       ext_00030
L0045  cbz      x0, L0137
L0046  mov      w1, #4
L0047  mov      x2, xzr
L0048  bl       WarSoulConfigMgr::GetParamValue
L0049  ldr      x8, [x19, #0x10]
L0050  cbz      x8, L0137
L0051  mov      x21, x0
L0052  mov      x0, x8
L0053  mov      x1, xzr
L0054  bl       BattlePlayer::get_Context
L0055  cbz      x0, L0137
L0056  adrp     x23, ext_00001
L0057  ldr      x23, [x23, #0x698]
L0058  ldr      x22, [x0, #0x30]
L0059  ldr      x8, [x23]
L0060  ldr      w9, [x8, #0xe0]
L0061  cbnz     w9, L0064
L0062  mov      x0, x8
L0063  bl       ext_00016
L0064  mov      x0, x21
L0065  mov      x1, xzr
L0066  bl       FP::op_UnaryNegation
L0067  cbz      x22, L0137
L0068  mov      x1, x0
L0069  mov      x0, x22
L0070  mov      x2, x21
L0071  mov      x3, xzr
L0072  bl       TSRandom::Next
L0073  mov      x1, x0
L0074  mov      x0, x20
L0075  mov      x2, xzr
L0076  bl       FP::op_Addition
L0077  ldr      x8, [x19, #0x10]
L0078  cbz      x8, L0137
L0079  mov      x20, x0
L0080  mov      x0, x8
L0081  mov      x1, xzr
L0082  bl       BattlePlayer::get_Context
L0083  cbz      x0, L0137
L0084  ldr      x1, [x0, #0x20]
L0085  mov      x0, x20
L0086  mov      x2, xzr
L0087  bl       FP::op_Subtraction
L0088  ldr      x8, [x23]
L0089  mov      x2, xzr
L0090  mov      x20, x0
L0091  ldr      x8, [x8, #0xb8]
L0092  ldr      x1, [x8, #0x30]
L0093  bl       FP::op_GreaterThan
L0094  tbz      w0, #0, L0133
L0095  ldr      x0, [x19, #0x10]
L0096  cbz      x0, L0137
L0097  mov      x1, xzr
L0098  bl       BattlePlayer::get_Context
L0099  cbz      x0, L0137
L0100  ldr      x0, [x0, #0x58]
L0101  cbz      x0, L0137
L0102  add      x21, x19, #0x48
L0103  mov      x1, x21
L0104  mov      x2, xzr
L0105  bl       FTimerMgr::DestroyTimer
L0106  ldr      x0, [x19, #0x10]
L0107  cbz      x0, L0137
L0108  mov      x1, xzr
L0109  bl       BattlePlayer::get_Context
L0110  cbz      x0, L0137
L0111  adrp     x8, ext_00023
L0112  ldr      x8, [x8, #0xb28]
L0113  ldr      x22, [x0, #0x58]
L0114  adrp     x23, ext_00202
L0115  ldr      x0, [x8]
L0116  ldr      x23, [x23, #0x960]
L0117  bl       ext_00004
L0118  ldr      x2, [x23]
L0119  mov      x1, x19
L0120  mov      x3, xzr
L0121  mov      x23, x0
L0122  bl       ext_00024
L0123  cbz      x22, L0137
L0124  adrp     x8, ext_00202
L0125  ldr      x8, [x8, #0x970]
L0126  mov      x0, x22
L0127  mov      x2, x20
L0128  mov      x3, x23
L0129  ldr      x1, [x8]
L0130  mov      x4, xzr
L0131  bl       FTimerMgr::CreateOnceTimer
L0132  str      x0, [x21]
L0133  ldp      x19, x30, [sp, #0x20]
L0134  ldp      x21, x20, [sp, #0x10]
L0135  ldp      x23, x22, [sp], #0x30
L0136  ret
L0137  bl       ext_00011

; 101905  BattleWarSoulMgr::CreateWarSoulByPVP()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa65]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x968]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x7f0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x7f8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xa65]
L0021  ldr      x0, [x19, #0x28]
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  str      xzr, [x19, #0x48]
L0025  bl       ActorEntity::op_Inequality
L0026  tbnz     w0, #0, L0071
L0027  ldr      w1, [x19, #0x50]
L0028  tbnz     w1, #0x1f, L0071
L0029  ldr      x0, [x19, #0x20]
L0030  cbz      x0, L0086
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w1, w8
L0033  b.ge     L0071
L0034  adrp     x8, ext_00202
L0035  ldr      x8, [x8, #0x7f8]
L0036  adrp     x20, ext_00202
L0037  ldr      x2, [x8]
L0038  ldr      x20, [x20, #0x968]
L0039  bl       ext_00039
L0040  ldr      x8, [x20]
L0041  mov      x20, x0
L0042  mov      x0, x8
L0043  bl       ext_00030
L0044  cbz      x20, L0086
L0045  cbz      x0, L0086
L0046  ldr      w1, [x20, #0x10]
L0047  mov      x2, xzr
L0048  bl       WarSoulConfigMgr::GetWarSoulBaseConfig
L0049  cbz      x0, L0071
L0050  adrp     x8, ext_00001
L0051  ldr      x8, [x8, #0x698]
L0052  mov      x21, x0
L0053  ldr      x22, [x21, #0x28]
L0054  ldr      x0, [x8]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0058
L0057  bl       ext_00016
L0058  mov      w0, wzr
L0059  mov      x1, xzr
L0060  bl       FP::op_Implicit
L0061  mov      x1, x0
L0062  mov      x0, x22
L0063  mov      x2, xzr
L0064  bl       FP::op_GreaterThan
L0065  tbz      w0, #0, L0075
L0066  ldr      x1, [x21, #0x28]
L0067  ldr      w2, [x20, #0x10]
L0068  mov      x0, x19
L0069  bl       BattleWarSoulMgr::DelayCreateWarSoulByPVP
L0070  b        L0078
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldp      x21, x20, [sp, #0x10]
L0073  ldr      x22, [sp], #0x30
L0074  ret
L0075  ldr      w1, [x20, #0x10]
L0076  mov      x0, x19
L0077  bl       BattleWarSoulMgr::CreateWarSoulByPVP
L0078  ldr      w8, [x19, #0x50]
L0079  mov      x0, x19
L0080  add      w8, w8, #1
L0081  str      w8, [x19, #0x50]
L0082  ldp      x19, x30, [sp, #0x20]
L0083  ldp      x21, x20, [sp, #0x10]
L0084  ldr      x22, [sp], #0x30
L0085  b        BattleWarSoulMgr::CheckAutoCreateWarSoulByPVP
L0086  bl       ext_00011

; 101906  BattleWarSoulMgr::DelayCreateWarSoulByPVP(delayTime, warSoulId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00202
L0005  ldrb     w8, [x21, #0xa66]
L0006  ldr      x23, [x23, #0x998]
L0007  mov      w22, w2
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x9a0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x998]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x9a8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xa66]
L0025  ldr      x0, [x23]
L0026  bl       ext_00004
L0027  mov      x1, xzr
L0028  mov      x21, x0
L0029  bl       ext_00015
L0030  cbz      x21, L0079
L0031  str      x20, [x21, #0x10]
L0032  str      w22, [x21, #0x18]
L0033  ldrb     w8, [x20, #0x40]
L0034  cbnz     w8, L0075
L0035  ldr      x0, [x20, #0x10]
L0036  mov      w8, #1
L0037  strb     w8, [x20, #0x40]
L0038  cbz      x0, L0079
L0039  mov      x1, xzr
L0040  bl       BattlePlayer::get_Context
L0041  cbz      x0, L0079
L0042  ldr      x0, [x0, #0x58]
L0043  cbz      x0, L0079
L0044  add      x22, x20, #0x38
L0045  mov      x1, x22
L0046  mov      x2, xzr
L0047  bl       FTimerMgr::DestroyTimer
L0048  ldr      x0, [x20, #0x10]
L0049  cbz      x0, L0079
L0050  mov      x1, xzr
L0051  bl       BattlePlayer::get_Context
L0052  cbz      x0, L0079
L0053  adrp     x8, ext_00023
L0054  ldr      x8, [x8, #0xb28]
L0055  ldr      x20, [x0, #0x58]
L0056  adrp     x23, ext_00202
L0057  ldr      x0, [x8]
L0058  ldr      x23, [x23, #0x9a0]
L0059  bl       ext_00004
L0060  ldr      x2, [x23]
L0061  mov      x1, x21
L0062  mov      x3, xzr
L0063  mov      x23, x0
L0064  bl       ext_00024
L0065  cbz      x20, L0079
L0066  adrp     x8, ext_00202
L0067  ldr      x8, [x8, #0x9a8]
L0068  mov      x0, x20
L0069  mov      x2, x19
L0070  mov      x3, x23
L0071  ldr      x1, [x8]
L0072  mov      x4, xzr
L0073  bl       FTimerMgr::CreateOnceTimer
L0074  str      x0, [x22]
L0075  ldp      x19, x30, [sp, #0x20]
L0076  ldp      x21, x20, [sp, #0x10]
L0077  ldp      x23, x22, [sp], #0x30
L0078  ret
L0079  bl       ext_00011

; 101907  BattleWarSoulMgr::CreateWarSoulByPVP(warSoulId)
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xa67]
L0007  mov      w21, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x968]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xf00]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x8e8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0x688]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xa67]
L0027  mov      x0, x19
L0028  mov      w1, w21
L0029  stp      xzr, xzr, [sp, #0x28]
L0030  str      xzr, [sp, #0x20]
L0031  bl       BattleWarSoulMgr::GetWarSoulData
L0032  cbz      x0, L0036
L0033  ldrb     w8, [x19, #0x40]
L0034  cbz      w8, L0042
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x70]
L0037  ldp      x21, x20, [sp, #0x60]
L0038  ldp      x23, x22, [sp, #0x50]
L0039  ldr      x24, [sp, #0x40]
L0040  add      sp, sp, #0x80
L0041  ret
L0042  adrp     x8, ext_00202
L0043  ldr      x8, [x8, #0x968]
L0044  mov      x20, x0
L0045  ldr      x0, [x8]
L0046  bl       ext_00030
L0047  cbz      x0, L0127
L0048  mov      w1, w21
L0049  mov      x2, xzr
L0050  bl       WarSoulConfigMgr::GetWarSoulBaseConfig
L0051  cbz      x0, L0036
L0052  mov      x21, x0
L0053  ldr      x0, [x19, #0x10]
L0054  cbz      x0, L0127
L0055  adrp     x22, ext_00191
L0056  ldr      x22, [x22, #0xf00]
L0057  mov      x1, xzr
L0058  bl       BattlePlayer::get_IsPVPSelf
L0059  tst      w0, #1
L0060  mov      w8, #0x50
L0061  mov      w9, #0x4c
L0062  csel     x8, x9, x8, ne
L0063  ldr      x0, [x22]
L0064  ldr      w21, [x21, x8]
L0065  bl       ext_00030
L0066  cbz      x0, L0127
L0067  mov      w1, w21
L0068  mov      x2, xzr
L0069  bl       LevelCfgMgr::GetBornAreaCfg
L0070  cbz      x0, L0036
L0071  adrp     x22, ext_00001
L0072  ldr      x22, [x22, #0x688]
L0073  mov      x21, x0
L0074  ldr      x0, [x22]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0079
L0077  bl       ext_00016
L0078  ldr      x0, [x22]
L0079  ldr      x8, [x0, #0xb8]
L0080  ldr      x9, [x8, #0x48]
L0081  ldur     q0, [x8, #0x38]
L0082  str      x9, [sp, #0x30]
L0083  str      q0, [sp, #0x20]
L0084  ldr      x0, [x19, #0x10]
L0085  cbz      x0, L0127
L0086  mov      x1, xzr
L0087  bl       BattlePlayer::get_Context
L0088  cbz      x0, L0127
L0089  adrp     x8, ext_00202
L0090  ldr      x8, [x8, #0x8e8]
L0091  ldr      x23, [x0, #0x78]
L0092  adrp     x24, ext_00001
L0093  ldr      x0, [x8]
L0094  ldr      x24, [x24, #0x698]
L0095  bl       ext_00004
L0096  mov      x1, x23
L0097  mov      x2, xzr
L0098  mov      x22, x0
L0099  bl       LevelBronHelp::.ctor
L0100  ldr      x0, [x24]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  mov      w0, #1
L0105  mov      x1, xzr
L0106  bl       FP::op_Implicit
L0107  cbz      x22, L0127
L0108  mov      x2, x0
L0109  mov      x0, x22
L0110  mov      x1, x21
L0111  mov      x3, xzr
L0112  bl       LevelBronHelp::Init
L0113  add      x1, sp, #0x20
L0114  mov      w2, #1
L0115  mov      x0, x22
L0116  mov      x3, xzr
L0117  bl       LevelBronHelp::GetBronVector
L0118  ldr      q0, [sp, #0x20]
L0119  ldr      x8, [sp, #0x30]
L0120  mov      x2, sp
L0121  mov      x0, x19
L0122  mov      x1, x20
L0123  str      q0, [sp]
L0124  str      x8, [sp, #0x10]
L0125  bl       BattleWarSoulMgr::CreateWarSoul
L0126  b        L0036
L0127  bl       ext_00011

; 101908  BattleWarSoulMgr::CreateWarSoul(warSoulId, bornPos)
L0000  sub      sp, sp, #0x40
L0001  str      x20, [sp, #0x20]
L0002  stp      x19, x30, [sp, #0x30]
L0003  mov      x20, x2
L0004  mov      x19, x0
L0005  bl       BattleWarSoulMgr::GetWarSoulData
L0006  cbz      x0, L0019
L0007  ldrb     w8, [x19, #0x40]
L0008  cbz      w8, L0011
L0009  mov      x0, xzr
L0010  b        L0019
L0011  ldr      x8, [x20, #0x10]
L0012  ldr      q0, [x20]
L0013  mov      x1, x0
L0014  mov      x2, sp
L0015  mov      x0, x19
L0016  str      x8, [sp, #0x10]
L0017  str      q0, [sp]
L0018  bl       BattleWarSoulMgr::CreateWarSoul
L0019  ldp      x19, x30, [sp, #0x30]
L0020  ldr      x20, [sp, #0x20]
L0021  add      sp, sp, #0x40
L0022  ret

; 101909  BattleWarSoulMgr::CreateWarSoul(warSoulData, bornPos)
L0000  sub      sp, sp, #0xb0
L0001  str      x22, [sp, #0x80]
L0002  stp      x21, x20, [sp, #0x90]
L0003  stp      x19, x30, [sp, #0xa0]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xa68]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00018
L0011  ldr      x0, [x0, #0xb50]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x498]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x968]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x688]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x9b0]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0xa68]
L0027  ldr      x0, [x19, #0x28]
L0028  mov      x1, xzr
L0029  mov      x2, xzr
L0030  bl       ActorEntity::op_Inequality
L0031  mov      w8, w0
L0032  mov      x0, xzr
L0033  tbnz     w8, #0, L0150
L0034  cbz      x21, L0114
L0035  ldr      w22, [x21, #0x10]
L0036  mov      w1, w22
L0037  bl       BattleWarSoulMgr::CheckCanCreateWarSoul
L0038  tbz      w0, #0, L0149
L0039  adrp     x8, ext_00202
L0040  ldr      x8, [x8, #0x968]
L0041  ldr      x0, [x8]
L0042  bl       ext_00030
L0043  cbz      x0, L0155
L0044  mov      w1, w22
L0045  mov      x2, xzr
L0046  bl       WarSoulConfigMgr::GetWarSoulBaseConfig
L0047  cbz      x0, L0150
L0048  ldr      x1, [x19, #0x10]
L0049  cbz      x1, L0155
L0050  ldr      w2, [x1, #0x24]
L0051  adrp     x22, ext_00001
L0052  ldr      x22, [x22, #0x688]
L0053  mov      x0, x21
L0054  mov      x3, xzr
L0055  bl       ActorEntityCreateData::CreateWarSoulCreateData
L0056  ldr      x9, [x20, #0x10]
L0057  ldr      q0, [x20]
L0058  ldr      x8, [x22]
L0059  mov      x20, x0
L0060  str      x9, [sp, #0x70]
L0061  str      q0, [sp, #0x60]
L0062  ldr      w9, [x8, #0xe0]
L0063  cbnz     w9, L0067
L0064  mov      x0, x8
L0065  bl       ext_00016
L0066  ldr      x8, [x22]
L0067  ldr      x8, [x8, #0xb8]
L0068  ldr      x9, [x8, #0xd8]
L0069  ldur     q0, [x8, #0xc8]
L0070  str      x9, [sp, #0x50]
L0071  str      q0, [sp, #0x40]
L0072  cbz      x20, L0155
L0073  ldr      q0, [sp, #0x60]
L0074  ldr      x8, [sp, #0x70]
L0075  ldr      q1, [sp, #0x40]
L0076  ldr      x9, [sp, #0x50]
L0077  add      x1, sp, #0x20
L0078  mov      x2, sp
L0079  mov      x0, x20
L0080  mov      x3, xzr
L0081  str      q0, [sp, #0x20]
L0082  str      x8, [sp, #0x30]
L0083  str      q1, [sp]
L0084  str      x9, [sp, #0x10]
L0085  bl       ActorEntityCreateData::SetBornPos
L0086  ldr      x0, [x19, #0x10]
L0087  cbz      x0, L0155
L0088  mov      x1, xzr
L0089  bl       BattlePlayer::get_Context
L0090  cbz      x0, L0155
L0091  ldr      x0, [x0, #0x40]
L0092  cbz      x0, L0155
L0093  mov      x1, x20
L0094  mov      x2, xzr
L0095  bl       ActorEntityMgr::CreateActorEntity
L0096  mov      x1, xzr
L0097  mov      x2, xzr
L0098  mov      x19, x0
L0099  bl       ActorEntity::op_Inequality
L0100  mov      w8, w0
L0101  mov      x0, xzr
L0102  tbz      w8, #0, L0150
L0103  mov      w1, #0xb
L0104  mov      x0, x19
L0105  mov      x2, xzr
L0106  mov      x3, xzr
L0107  bl       ActorEntityEventHelper::SendStateEvent
L0108  cbz      x19, L0155
L0109  mov      x0, x19
L0110  mov      x1, xzr
L0111  bl       Entity::FlushVisualEvent
L0112  mov      x0, x19
L0113  b        L0150
L0114  adrp     x8, ext_00018
L0115  ldr      x8, [x8, #0xb50]
L0116  ldr      x19, [x8]
L0117  ldr      x8, [x19, #0x38]
L0118  cbnz     x8, L0122
L0119  mov      x0, x19
L0120  bl       ext_00068
L0121  ldr      x8, [x19, #0x38]
L0122  ldr      x0, [x8, #0x10]
L0123  ldrb     w8, [x0, #0x135]
L0124  tbnz     w8, #0, L0126
L0125  bl       ext_00069
L0126  ldr      w8, [x0, #0xe0]
L0127  cbnz     w8, L0129
L0128  bl       ext_00016
L0129  ldr      x8, [x19, #0x38]
L0130  adrp     x19, ext_00023
L0131  ldr      x0, [x8, #0x10]
L0132  ldrb     w8, [x0, #0x135]
L0133  ldr      x19, [x19, #0x498]
L0134  tbnz     w8, #0, L0136
L0135  bl       ext_00069
L0136  ldr      x8, [x19]
L0137  ldr      x9, [x0, #0xb8]
L0138  adrp     x20, ext_00202
L0139  ldr      w10, [x8, #0xe0]
L0140  ldr      x19, [x9]
L0141  ldr      x20, [x20, #0x9b0]
L0142  cbnz     w10, L0145
L0143  mov      x0, x8
L0144  bl       ext_00016
L0145  ldr      x0, [x20]
L0146  mov      x1, x19
L0147  mov      x2, xzr
L0148  bl       ext_00262
L0149  mov      x0, xzr
L0150  ldp      x19, x30, [sp, #0xa0]
L0151  ldp      x21, x20, [sp, #0x90]
L0152  ldr      x22, [sp, #0x80]
L0153  add      sp, sp, #0xb0
L0154  ret
L0155  bl       ext_00011

; 101910  BattleWarSoulMgr::CheckCanCreateWarSoul(warSoulId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xa69]
L0005  ldr      x21, [x21, #0x968]
L0006  mov      w19, w1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x968]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa69]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0024
L0016  mov      w1, w19
L0017  mov      x2, xzr
L0018  bl       WarSoulConfigMgr::GetWarSoulBaseConfig
L0019  ldp      x19, x30, [sp, #0x10]
L0020  cmp      x0, #0
L0021  cset     w0, ne
L0022  ldp      x21, x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 101911  BattleWarSoulMgr::GetWarSoulRunData(actorConfigId)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa6a]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x808]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa6a]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x58]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0x808]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00032
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 101912  BattleWarSoulMgr::RecordDamage(actorConfigId, damage)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xa6b]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x7b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x9b8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x808]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0xa6b]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x58]
L0027  cbz      x0, L0074
L0028  adrp     x8, ext_00202
L0029  ldr      x8, [x8, #0x808]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00202
L0036  ldr      x8, [x8, #0x7b8]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       ext_00015
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0074
L0044  str      w21, [x23, #0x10]
L0045  ldr      x0, [x22, #0x58]
L0046  cbz      x0, L0074
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x9b8]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0074
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x18]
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
L0068  stp      x0, x1, [x23, #0x18]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  add      sp, sp, #0x40
L0073  ret
L0074  bl       ext_00011
