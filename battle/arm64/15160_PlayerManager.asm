; 102132  PlayerManager::get_BattlePlayerList()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 102133  PlayerManager::CreateBattlePlayer(playerCreateParams, side)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xae0]
L0008  mov      w19, w2
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xd30]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xd38]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xd40]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xa90]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa98]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x22, #0xae0]
L0029  cbz      x20, L0112
L0030  ldr      w8, [x20, #0x18]
L0031  cmp      w8, #1
L0032  b.lt     L0105
L0033  adrp     x25, ext_00202
L0034  adrp     x26, ext_00001
L0035  adrp     x27, ext_00202
L0036  adrp     x28, ext_00202
L0037  ldr      x25, [x25, #0xd30]
L0038  ldr      x26, [x26, #0xa98]
L0039  ldr      x27, [x27, #0xd38]
L0040  ldr      x28, [x28, #0xd40]
L0041  mov      w22, wzr
L0042  mov      x0, x21
L0043  mov      x1, xzr
L0044  bl       BattleSystem::get_Context
L0045  cbz      x0, L0112
L0046  ldr      x24, [x0, #0x28]
L0047  ldr      x0, [x25]
L0048  bl       ext_00004
L0049  mov      x1, x24
L0050  mov      x2, xzr
L0051  mov      x23, x0
L0052  bl       BattlePlayer::.ctor
L0053  ldr      x2, [x26]
L0054  mov      x0, x20
L0055  mov      w1, w22
L0056  bl       ext_00039
L0057  cbz      x23, L0112
L0058  mov      x1, x0
L0059  mov      x0, x23
L0060  mov      w2, w19
L0061  mov      x3, xzr
L0062  bl       BattlePlayer::Init
L0063  ldr      x0, [x21, #0x18]
L0064  cbz      x0, L0112
L0065  ldr      x1, [x23, #0x18]
L0066  ldr      x3, [x27]
L0067  mov      x2, x23
L0068  bl       ext_00510
L0069  ldr      x0, [x21, #0x20]
L0070  cbz      x0, L0112
L0071  ldr      w10, [x0, #0x1c]
L0072  ldr      x8, [x0, #0x10]
L0073  ldr      x9, [x28]
L0074  add      w10, w10, #1
L0075  str      w10, [x0, #0x1c]
L0076  cbz      x8, L0112
L0077  ldrsw    x10, [x0, #0x18]
L0078  ldr      w11, [x8, #0x18]
L0079  cmp      w10, w11
L0080  b.hs     L0086
L0081  add      w9, w10, #1
L0082  add      x8, x8, x10, lsl #3
L0083  str      w9, [x0, #0x18]
L0084  str      x23, [x8, #0x20]
L0085  b        L0091
L0086  ldr      x8, [x9, #0x20]
L0087  mov      x1, x23
L0088  ldr      x8, [x8, #0xc0]
L0089  ldr      x2, [x8, #0x70]
L0090  bl       ext_00075
L0091  mov      x0, x21
L0092  mov      x1, xzr
L0093  bl       BattleSystem::get_Context
L0094  cbz      x0, L0112
L0095  ldr      w8, [x21, #0x28]
L0096  ldr      x0, [x0, #0x48]
L0097  add      w1, w8, #1
L0098  str      w1, [x21, #0x28]
L0099  cbz      x0, L0112
L0100  bl       BattleInput::CreatePlayerCmdMgr
L0101  ldr      w8, [x20, #0x18]
L0102  add      w22, w22, #1
L0103  cmp      w22, w8
L0104  b.lt     L0042
L0105  ldp      x19, x30, [sp, #0x50]
L0106  ldp      x21, x20, [sp, #0x40]
L0107  ldp      x23, x22, [sp, #0x30]
L0108  ldp      x25, x24, [sp, #0x20]
L0109  ldp      x27, x26, [sp, #0x10]
L0110  ldr      x28, [sp], #0x60
L0111  ret
L0112  bl       ext_00011

; 102134  PlayerManager::GetPlayerByRoleID(playerID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xae1]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xd08]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xae1]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x18]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00202
L0017  ldr      x8, [x8, #0xd08]
L0018  add      x2, sp, #8
L0019  mov      x1, x19
L0020  ldr      x3, [x8]
L0021  bl       ext_00299
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 102135  PlayerManager::GetPlayerCnt()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xae2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xbd0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xae2]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0017
L0013  ldr      w0, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  ret
L0017  bl       ext_00011

; 102136  PlayerManager::GetPlayerIndex(roleID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xae3]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xbd0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xbd8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xae3]
L0016  ldr      x0, [x20, #0x20]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0xbd8]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0034
L0028  ldr      x8, [x0, #0x18]
L0029  cmp      x8, x19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x20]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_00011
L0035  mov      w21, wzr
L0036  mov      w0, w21
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret

; 102137  PlayerManager::GetPlayerByIdx(idx)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xae4]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00018
L0013  ldr      x0, [x0, #0xbf0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xbd0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xbd8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00018
L0022  ldr      x0, [x0, #0xb58]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0xbe0]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x21, #0xae4]
L0029  tbnz     w19, #0x1f, L0036
L0030  ldr      x8, [x20, #0x20]
L0031  cbz      x8, L0085
L0032  ldr      w8, [x8, #0x18]
L0033  cmp      w8, w19
L0034  cset     w21, gt
L0035  b        L0037
L0036  mov      w21, wzr
L0037  adrp     x8, ext_00018
L0038  ldr      x8, [x8, #0xb58]
L0039  adrp     x23, ext_00018
L0040  mov      w1, #1
L0041  ldr      x0, [x8]
L0042  ldr      x23, [x23, #0xbf0]
L0043  bl       ext_00007
L0044  mov      x22, x0
L0045  ldr      x0, [x23]
L0046  add      x1, sp, #0xc
L0047  str      w19, [sp, #0xc]
L0048  bl       ext_00040
L0049  cbz      x22, L0085
L0050  mov      x23, x0
L0051  cbz      x0, L0057
L0052  ldr      x8, [x22]
L0053  mov      x0, x23
L0054  ldr      x1, [x8, #0x40]
L0055  bl       ext_00019
L0056  cbz      x0, L0087
L0057  ldr      w8, [x22, #0x18]
L0058  cbz      w8, L0086
L0059  adrp     x8, ext_00023
L0060  ldr      x8, [x8, #0x498]
L0061  str      x23, [x22, #0x20]
L0062  adrp     x23, ext_00202
L0063  ldr      x0, [x8]
L0064  ldr      w8, [x0, #0xe0]
L0065  ldr      x23, [x23, #0xbe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  ldr      x1, [x23]
L0069  mov      w0, w21
L0070  mov      x2, x22
L0071  mov      x3, xzr
L0072  bl       ext_00168
L0073  ldr      x0, [x20, #0x20]
L0074  cbz      x0, L0085
L0075  adrp     x8, ext_00202
L0076  ldr      x8, [x8, #0xbd8]
L0077  mov      w1, w19
L0078  ldr      x2, [x8]
L0079  bl       ext_00039
L0080  ldp      x19, x30, [sp, #0x30]
L0081  ldp      x21, x20, [sp, #0x20]
L0082  ldp      x23, x22, [sp, #0x10]
L0083  add      sp, sp, #0x40
L0084  ret
L0085  bl       ext_00011
L0086  bl       ext_00012
L0087  bl       ext_00020
L0088  mov      x1, xzr
L0089  bl       ext_00021

; 102138  PlayerManager::FixedUpdate()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xae5]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xbd0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xbd8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xae5]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0031
L0016  adrp     x21, ext_00202
L0017  ldr      x21, [x21, #0xbd8]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0032
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0031
L0026  mov      x1, xzr
L0027  bl       BattlePlayer::Update
L0028  ldr      x0, [x19, #0x20]
L0029  add      w20, w20, #1
L0030  cbnz     x0, L0019
L0031  bl       ext_00011
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret

; 102139  PlayerManager::IsSceneHaveWarSoul()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xae6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xbd0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xbd8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xae6]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0034
L0016  adrp     x21, ext_00202
L0017  ldr      x21, [x21, #0xbd8]
L0018  mov      w20, wzr
L0019  ldr      w8, [x0, #0x18]
L0020  cmp      w20, w8
L0021  b.ge     L0035
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0034
L0026  ldr      x0, [x0, #0x38]
L0027  cbz      x0, L0034
L0028  mov      x1, xzr
L0029  bl       BattleWarSoulMgr::CanCreateWarSoul
L0030  tbz      w0, #0, L0037
L0031  ldr      x0, [x19, #0x20]
L0032  add      w20, w20, #1
L0033  cbnz     x0, L0019
L0034  bl       ext_00011
L0035  mov      w0, wzr
L0036  b        L0038
L0037  mov      w0, #1
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldp      x21, x20, [sp], #0x20
L0040  ret

; 102140  PlayerManager::OnDestroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xae7]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xd58]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xd60]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xbd0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xbd8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xae7]
L0021  ldr      x0, [x19, #0x20]
L0022  cbz      x0, L0057
L0023  adrp     x22, ext_00202
L0024  adrp     x21, ext_00202
L0025  ldr      x22, [x22, #0xbd8]
L0026  ldr      x21, [x21, #0xd58]
L0027  mov      w20, wzr
L0028  ldr      w2, [x0, #0x18]
L0029  cmp      w20, w2
L0030  b.ge     L0041
L0031  ldr      x2, [x22]
L0032  mov      w1, w20
L0033  bl       ext_00039
L0034  cbz      x0, L0057
L0035  mov      x1, xzr
L0036  bl       BattlePlayer::Destroy
L0037  ldr      x0, [x19, #0x20]
L0038  add      w20, w20, #1
L0039  cbnz     x0, L0028
L0040  b        L0057
L0041  ldr      w8, [x0, #0x1c]
L0042  cmp      w2, #1
L0043  add      w8, w8, #1
L0044  stp      wzr, w8, [x0, #0x18]
L0045  b.lt     L0050
L0046  ldr      x0, [x0, #0x10]
L0047  mov      w1, wzr
L0048  mov      x3, xzr
L0049  bl       ext_00059
L0050  ldr      x0, [x19, #0x18]
L0051  cbz      x0, L0057
L0052  ldr      x1, [x21]
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldr      x22, [sp], #0x30
L0056  b        ext_00301
L0057  bl       ext_00011

; 102141  PlayerManager::GetPlayerID(roleId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xae8]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xbd0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xbd8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xae8]
L0016  adrp     x22, ext_00202
L0017  ldr      x22, [x22, #0xbd8]
L0018  mov      w21, wzr
L0019  ldr      x0, [x20, #0x20]
L0020  cbz      x0, L0039
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0033
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0039
L0028  ldr      x8, [x0, #0x18]
L0029  add      w21, w21, #1
L0030  cmp      x8, x19
L0031  b.ne     L0019
L0032  b        L0034
L0033  mov      w21, wzr
L0034  mov      w0, w21
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 102142  PlayerManager::GetPlayerBySide(side)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xae9]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xbd0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xbd8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xae9]
L0016  ldr      x0, [x20, #0x20]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0xbd8]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x24]
L0029  cmp      w8, w19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x20]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_00011
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 102143  PlayerManager::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  adrp     x20, ext_00202
L0007  adrp     x22, ext_00202
L0008  adrp     x21, ext_00202
L0009  ldrb     w8, [x23, #0xaea]
L0010  ldr      x24, [x24, #0xd68]
L0011  ldr      x20, [x20, #0xd70]
L0012  ldr      x22, [x22, #0xd78]
L0013  ldr      x21, [x21, #0xd80]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xd70]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xd68]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0xd80]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xd78]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xaea]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00302
L0035  str      x20, [x19, #0x18]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00055
L0041  str      x20, [x19, #0x20]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        BattleSystem::.ctor
