; 101931  BattleDropItemMgr::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x10]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattlePlayer::get_Context
L0006  bl       ext_00011

; 101932  BattleDropItemMgr::.ctor(ownPlayer)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00202
L0005  adrp     x22, ext_00202
L0006  ldrb     w8, [x21, #0xa73]
L0007  ldr      x23, [x23, #0xa90]
L0008  ldr      x22, [x22, #0xa98]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xa98]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xa90]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0xa73]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x22]
L0023  mov      x21, x0
L0024  bl       ext_00055
L0025  str      x21, [x20, #0x18]
L0026  ldr      x0, [x23]
L0027  bl       ext_00004
L0028  ldr      x1, [x22]
L0029  mov      x21, x0
L0030  bl       ext_00055
L0031  mov      x0, x20
L0032  mov      x1, xzr
L0033  str      x21, [x20, #0x20]
L0034  bl       ext_00015
L0035  str      x19, [x20, #0x10]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret

; 101933  BattleDropItemMgr::get_ClickItemList()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 101934  BattleDropItemMgr::get_CollectScrollNum()
L0000  ldr      w0, [x0, #0x4c]
L0001  ret

; 101935  BattleDropItemMgr::Init(param)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa74]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xaa0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x8e8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xa74]
L0021  ldr      x0, [x19, #0x10]
L0022  cbz      x0, L0091
L0023  mov      x1, xzr
L0024  bl       BattlePlayer::get_Context
L0025  cbz      x0, L0091
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0x980]
L0028  ldr      x20, [x0, #0x40]
L0029  adrp     x21, ext_00202
L0030  ldr      x0, [x8]
L0031  ldr      x21, [x21, #0xaa0]
L0032  bl       ext_00004
L0033  ldr      x2, [x21]
L0034  mov      x1, x19
L0035  mov      x3, xzr
L0036  mov      x21, x0
L0037  bl       ext_00028
L0038  cbz      x20, L0091
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  mov      x2, xzr
L0042  bl       ActorEntityMgr::add_OnActorDieAction
L0043  ldr      x0, [x19, #0x10]
L0044  mov      w8, #0x20
L0045  str      w8, [x19, #0x2c]
L0046  cbz      x0, L0091
L0047  mov      x1, xzr
L0048  bl       BattlePlayer::get_Context
L0049  cbz      x0, L0091
L0050  ldr      x8, [x0, #0x78]
L0051  cbz      x8, L0091
L0052  ldr      x8, [x8, #0x60]
L0053  cbz      x8, L0060
L0054  ldrb     w8, [x8, #0x20]
L0055  cmp      w8, #4
L0056  b.ne     L0060
L0057  mov      w9, #0xc
L0058  str      w8, [x19, #0x50]
L0059  str      w9, [x19, #0x2c]
L0060  ldr      x0, [x19, #0x10]
L0061  cbz      x0, L0091
L0062  mov      x1, xzr
L0063  bl       BattlePlayer::get_Context
L0064  cbz      x0, L0091
L0065  adrp     x8, ext_00202
L0066  ldr      x8, [x8, #0x8e8]
L0067  ldr      x20, [x0, #0x78]
L0068  adrp     x22, ext_00001
L0069  ldr      x0, [x8]
L0070  ldr      x22, [x22, #0x698]
L0071  bl       ext_00004
L0072  mov      x1, x20
L0073  mov      x2, xzr
L0074  mov      x21, x0
L0075  bl       LevelBronHelp::.ctor
L0076  str      x21, [x19, #0x30]
L0077  ldr      x0, [x22]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  mov      w0, #0x2710
L0082  mov      x1, xzr
L0083  bl       FP::op_Implicit
L0084  stp      x0, x0, [x19, #0x38]
L0085  str      wzr, [x19, #0x4c]
L0086  strh     wzr, [x19, #0x48]
L0087  ldp      x19, x30, [sp, #0x20]
L0088  ldp      x21, x20, [sp, #0x10]
L0089  ldr      x22, [sp], #0x30
L0090  ret
L0091  bl       ext_00011

; 101936  BattleDropItemMgr::OnUpdate()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x10]
L0003  cbz      x0, L0010
L0004  mov      x1, xzr
L0005  bl       BattlePlayer::get_Context
L0006  cbz      x0, L0010
L0007  mov      x0, x19
L0008  ldp      x19, x30, [sp], #0x10
L0009  b        BattleDropItemMgr::UpdateItemList
L0010  bl       ext_00011

; 101937  BattleDropItemMgr::UpdateItemList(curTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa75]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x388]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x760]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xa75]
L0015  ldr      x0, [x19, #0x18]
L0016  cbz      x0, L0050
L0017  ldr      w8, [x0, #0x18]
L0018  subs     w20, w8, #1
L0019  b.mi     L0051
L0020  adrp     x22, ext_00202
L0021  ldr      x22, [x22, #0x760]
L0022  mov      w23, #1
L0023  ldr      x2, [x22]
L0024  mov      w1, w20
L0025  bl       ext_00039
L0026  cbz      x0, L0050
L0027  mov      x1, xzr
L0028  mov      x21, x0
L0029  bl       Entity::FlushVisualEvent
L0030  ldr      x8, [x21]
L0031  mov      x0, x21
L0032  ldp      x9, x1, [x8, #0x1b8]
L0033  blr      x9
L0034  tbnz     w0, #0, L0046
L0035  ldr      x8, [x21]
L0036  mov      x0, x21
L0037  ldp      x9, x1, [x8, #0x1e8]
L0038  blr      x9
L0039  mov      x0, x21
L0040  mov      x1, xzr
L0041  bl       Entity::DestoryVisual
L0042  strb     w23, [x21, #0x64]
L0043  ldr      x1, [x19, #0x18]
L0044  mov      w2, w20
L0045  bl       BattleDropItemMgr::SwapRemoveListItem
L0046  subs     w20, w20, #1
L0047  b.mi     L0051
L0048  ldr      x0, [x19, #0x18]
L0049  cbnz     x0, L0023
L0050  bl       ext_00011
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldp      x23, x22, [sp], #0x30
L0054  ret

; 101938  BattleDropItemMgr::SwapRemoveListItem(itemList, removeIndex)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa76]
L0005  mov      w20, w2
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xaa8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x388]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x760]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xab0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xa76]
L0022  cbz      x19, L0053
L0023  ldr      w8, [x19, #0x18]
L0024  adrp     x22, ext_00202
L0025  ldr      x22, [x22, #0xaa8]
L0026  sub      w21, w8, #1
L0027  cmp      w21, w20
L0028  b.ne     L0033
L0029  ldr      x2, [x22]
L0030  mov      x0, x19
L0031  mov      w1, w20
L0032  b        L0049
L0033  adrp     x8, ext_00202
L0034  ldr      x8, [x8, #0x760]
L0035  adrp     x23, ext_00202
L0036  mov      x0, x19
L0037  mov      w1, w21
L0038  ldr      x2, [x8]
L0039  ldr      x23, [x23, #0xab0]
L0040  bl       ext_00039
L0041  ldr      x3, [x23]
L0042  mov      x2, x0
L0043  mov      x0, x19
L0044  mov      w1, w20
L0045  bl       ext_00085
L0046  ldr      x2, [x22]
L0047  mov      x0, x19
L0048  mov      w1, w21
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldp      x23, x22, [sp], #0x30
L0052  b        ext_00086
L0053  bl       ext_00011

; 101939  BattleDropItemMgr::AddFeatherRadio(radio)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xa77]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xa77]
L0015  ldr      x0, [x21]
L0016  ldr      x21, [x19, #0x40]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      x0, x21
L0021  mov      x1, x20
L0022  mov      x2, xzr
L0023  bl       FP::op_Addition
L0024  str      x0, [x19, #0x40]
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldr      x22, [sp], #0x30
L0028  ret

; 101940  BattleDropItemMgr::ClickDropItem()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa78]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x750]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x758]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x388]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x760]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xa78]
L0022  ldr      x0, [x19, #0x20]
L0023  cbz      x0, L0106
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w8, #1
L0026  b.lt     L0088
L0027  adrp     x22, ext_00202
L0028  adrp     x23, ext_00202
L0029  ldr      x22, [x22, #0x760]
L0030  ldr      x23, [x23, #0x750]
L0031  mov      w20, wzr
L0032  mov      w24, #1
L0033  ldr      x2, [x22]
L0034  mov      w1, w20
L0035  bl       ext_00039
L0036  cbz      x0, L0106
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0106
L0039  ldr      x9, [x0, #0x98]
L0040  ldr      x8, [x8, #0x18]
L0041  cmp      x9, x8
L0042  b.ne     L0068
L0043  ldr      x0, [x19, #0x20]
L0044  cbz      x0, L0106
L0045  ldr      x2, [x22]
L0046  mov      w1, w20
L0047  bl       ext_00039
L0048  cbz      x0, L0068
L0049  ldr      x9, [x0]
L0050  ldr      x8, [x23]
L0051  ldrb     w11, [x9, #0x130]
L0052  ldrb     w10, [x8, #0x130]
L0053  cmp      w11, w10
L0054  b.lo     L0068
L0055  ldr      x9, [x9, #0xc8]
L0056  add      x9, x9, x10, lsl #3
L0057  ldur     x9, [x9, #-8]
L0058  cmp      x9, x8
L0059  b.ne     L0068
L0060  ldr      x9, [x19, #0x10]
L0061  cbz      x9, L0106
L0062  ldr      x8, [x0, #0x48]
L0063  cbz      x8, L0106
L0064  ldr      x0, [x9, #0x50]
L0065  cbz      x0, L0106
L0066  ldr      w1, [x8, #0x10]
L0067  bl       RandomSkillCtrl::AddRequestRandomSkillQueue
L0068  ldr      x0, [x19, #0x20]
L0069  cbz      x0, L0106
L0070  ldr      x2, [x22]
L0071  mov      w1, w20
L0072  bl       ext_00039
L0073  cbz      x0, L0106
L0074  ldr      x8, [x0]
L0075  mov      x21, x0
L0076  ldp      x9, x1, [x8, #0x1e8]
L0077  blr      x9
L0078  mov      x0, x21
L0079  mov      x1, xzr
L0080  bl       Entity::DestoryVisual
L0081  strb     w24, [x21, #0x64]
L0082  ldr      x0, [x19, #0x20]
L0083  cbz      x0, L0106
L0084  ldr      w8, [x0, #0x18]
L0085  add      w20, w20, #1
L0086  cmp      w20, w8
L0087  b.lt     L0033
L0088  ldp      w2, w8, [x0, #0x18]
L0089  add      w8, w8, #1
L0090  cmp      w2, #1
L0091  stp      wzr, w8, [x0, #0x18]
L0092  b.lt     L0101
L0093  ldr      x0, [x0, #0x10]
L0094  ldp      x19, x30, [sp, #0x30]
L0095  ldp      x21, x20, [sp, #0x20]
L0096  ldp      x23, x22, [sp, #0x10]
L0097  mov      w1, wzr
L0098  mov      x3, xzr
L0099  ldr      x24, [sp], #0x40
L0100  b        ext_00059
L0101  ldp      x19, x30, [sp, #0x30]
L0102  ldp      x21, x20, [sp, #0x20]
L0103  ldp      x23, x22, [sp, #0x10]
L0104  ldr      x24, [sp], #0x40
L0105  ret
L0106  bl       ext_00011

; 101941  BattleDropItemMgr::ClearAllScrollWhenMax()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xa79]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xaa8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x388]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x760]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xa79]
L0019  mov      x0, x19
L0020  bl       BattleDropItemMgr::IsCanDropScroll
L0021  tbnz     w0, #0, L0065
L0022  ldr      x0, [x19, #0x20]
L0023  cbz      x0, L0065
L0024  ldr      w8, [x0, #0x18]
L0025  subs     w20, w8, #1
L0026  b.lt     L0065
L0027  adrp     x22, ext_00202
L0028  adrp     x23, ext_00202
L0029  ldr      x22, [x22, #0x760]
L0030  ldr      x23, [x23, #0xaa8]
L0031  mov      w24, #1
L0032  ldr      x2, [x22]
L0033  mov      w1, w20
L0034  bl       ext_00039
L0035  cbz      x0, L0064
L0036  ldr      x8, [x0]
L0037  ldp      x9, x1, [x8, #0x1a8]
L0038  blr      x9
L0039  cmp      w0, #2
L0040  b.ne     L0060
L0041  ldr      x0, [x19, #0x20]
L0042  cbz      x0, L0064
L0043  ldr      x2, [x22]
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x0, L0064
L0047  ldr      x8, [x0]
L0048  mov      x21, x0
L0049  ldp      x9, x1, [x8, #0x1e8]
L0050  blr      x9
L0051  mov      x0, x21
L0052  mov      x1, xzr
L0053  bl       Entity::DestoryVisual
L0054  strb     w24, [x21, #0x64]
L0055  ldr      x0, [x19, #0x20]
L0056  cbz      x0, L0064
L0057  ldr      x2, [x23]
L0058  mov      w1, w20
L0059  bl       ext_00086
L0060  subs     w20, w20, #1
L0061  b.mi     L0065
L0062  ldr      x0, [x19, #0x20]
L0063  cbnz     x0, L0032
L0064  bl       ext_00011
L0065  ldp      x19, x30, [sp, #0x30]
L0066  ldp      x21, x20, [sp, #0x20]
L0067  ldp      x23, x22, [sp, #0x10]
L0068  ldr      x24, [sp], #0x40
L0069  ret

; 101942  BattleDropItemMgr::AddCollectScrollNum()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa7a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x388]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x760]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xa7a]
L0014  ldr      x0, [x19, #0x20]
L0015  cbz      x0, L0054
L0016  ldr      w8, [x0, #0x18]
L0017  cmp      w8, #1
L0018  b.lt     L0054
L0019  adrp     x21, ext_00202
L0020  ldr      x21, [x21, #0x760]
L0021  mov      w20, wzr
L0022  ldr      x2, [x21]
L0023  mov      w1, w20
L0024  bl       ext_00039
L0025  cbz      x0, L0057
L0026  ldr      x8, [x0]
L0027  ldp      x9, x1, [x8, #0x1a8]
L0028  blr      x9
L0029  cmp      w0, #2
L0030  b.ne     L0048
L0031  ldr      x0, [x19, #0x20]
L0032  cbz      x0, L0057
L0033  ldr      x2, [x21]
L0034  mov      w1, w20
L0035  bl       ext_00039
L0036  cbz      x0, L0057
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0057
L0039  ldr      x9, [x0, #0x98]
L0040  ldr      x8, [x8, #0x18]
L0041  cmp      x9, x8
L0042  b.ne     L0048
L0043  ldr      w8, [x19, #0x4c]
L0044  mov      x0, x19
L0045  add      w8, w8, #1
L0046  str      w8, [x19, #0x4c]
L0047  bl       BattleDropItemMgr::OnPickUpScroll
L0048  ldr      x0, [x19, #0x20]
L0049  cbz      x0, L0057
L0050  ldr      w8, [x0, #0x18]
L0051  add      w20, w20, #1
L0052  cmp      w20, w8
L0053  b.lt     L0022
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldp      x21, x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011

; 101943  BattleDropItemMgr::OnPickUpScroll()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa7b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xd60]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe68]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xa7b]
L0014  ldr      x8, [x19, #0x10]
L0015  cbz      x8, L0043
L0016  ldr      x8, [x8, #0x28]
L0017  cbz      x8, L0043
L0018  ldr      x19, [x8, #0x40]
L0019  cbz      x19, L0043
L0020  ldr      w8, [x19, #0x18]
L0021  cmp      w8, #1
L0022  b.lt     L0040
L0023  adrp     x21, ext_00191
L0024  ldr      x21, [x21, #0xe68]
L0025  mov      w20, wzr
L0026  ldr      x2, [x21]
L0027  mov      x0, x19
L0028  mov      w1, w20
L0029  bl       ext_00039
L0030  cbz      x0, L0043
L0031  ldr      x0, [x0, #0x200]
L0032  cbz      x0, L0043
L0033  mov      w1, #0x2d
L0034  mov      x2, xzr
L0035  bl       ActorEntityEventDispatcher::SendEvent
L0036  ldr      w8, [x19, #0x18]
L0037  add      w20, w20, #1
L0038  cmp      w20, w8
L0039  b.lt     L0026
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011

; 101944  BattleDropItemMgr::DestroyAll()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa7c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xaa0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x758]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x388]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x760]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xa7c]
L0024  ldr      x0, [x19, #0x10]
L0025  cbz      x0, L0123
L0026  mov      x1, xzr
L0027  bl       BattlePlayer::get_Context
L0028  cbz      x0, L0123
L0029  adrp     x8, ext_00001
L0030  ldr      x8, [x8, #0x980]
L0031  ldr      x20, [x0, #0x40]
L0032  adrp     x21, ext_00202
L0033  ldr      x0, [x8]
L0034  ldr      x21, [x21, #0xaa0]
L0035  bl       ext_00004
L0036  ldr      x2, [x21]
L0037  mov      x1, x19
L0038  mov      x3, xzr
L0039  mov      x21, x0
L0040  bl       ext_00028
L0041  cbz      x20, L0123
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  mov      x2, xzr
L0045  bl       ActorEntityMgr::remove_OnActorDieAction
L0046  ldr      x0, [x19, #0x18]
L0047  cbz      x0, L0123
L0048  adrp     x22, ext_00202
L0049  ldr      x22, [x22, #0x760]
L0050  mov      w20, wzr
L0051  mov      w23, #1
L0052  ldr      w2, [x0, #0x18]
L0053  cmp      w20, w2
L0054  b.ge     L0071
L0055  ldr      x2, [x22]
L0056  mov      w1, w20
L0057  bl       ext_00039
L0058  cbz      x0, L0123
L0059  ldr      x8, [x0]
L0060  mov      x21, x0
L0061  ldp      x9, x1, [x8, #0x1e8]
L0062  blr      x9
L0063  mov      x0, x21
L0064  mov      x1, xzr
L0065  bl       Entity::DestoryVisual
L0066  strb     w23, [x21, #0x64]
L0067  ldr      x0, [x19, #0x18]
L0068  add      w20, w20, #1
L0069  cbnz     x0, L0052
L0070  b        L0123
L0071  ldr      w8, [x0, #0x1c]
L0072  cmp      w2, #1
L0073  add      w8, w8, #1
L0074  stp      wzr, w8, [x0, #0x18]
L0075  b.lt     L0080
L0076  ldr      x0, [x0, #0x10]
L0077  mov      w1, wzr
L0078  mov      x3, xzr
L0079  bl       ext_00059
L0080  ldr      x0, [x19, #0x20]
L0081  cbz      x0, L0123
L0082  mov      w20, wzr
L0083  mov      w23, #1
L0084  ldr      w2, [x0, #0x18]
L0085  cmp      w20, w2
L0086  b.ge     L0103
L0087  ldr      x2, [x22]
L0088  mov      w1, w20
L0089  bl       ext_00039
L0090  cbz      x0, L0123
L0091  ldr      x8, [x0]
L0092  mov      x21, x0
L0093  ldp      x9, x1, [x8, #0x1e8]
L0094  blr      x9
L0095  mov      x0, x21
L0096  mov      x1, xzr
L0097  bl       Entity::DestoryVisual
L0098  strb     w23, [x21, #0x64]
L0099  ldr      x0, [x19, #0x20]
L0100  add      w20, w20, #1
L0101  cbnz     x0, L0084
L0102  b        L0123
L0103  ldr      w8, [x0, #0x1c]
L0104  cmp      w2, #1
L0105  add      w8, w8, #1
L0106  stp      wzr, w8, [x0, #0x18]
L0107  b.lt     L0112
L0108  ldr      x0, [x0, #0x10]
L0109  mov      w1, wzr
L0110  mov      x3, xzr
L0111  bl       ext_00059
L0112  ldr      x0, [x19, #0x30]
L0113  cbz      x0, L0123
L0114  mov      x1, xzr
L0115  bl       LevelBronHelp::Destroy
L0116  str      xzr, [x19, #0x30]
L0117  strh     wzr, [x19, #0x48]
L0118  str      wzr, [x19, #0x4c]
L0119  ldp      x19, x30, [sp, #0x20]
L0120  ldp      x21, x20, [sp, #0x10]
L0121  ldp      x23, x22, [sp], #0x30
L0122  ret
L0123  bl       ext_00011

; 101945  BattleDropItemMgr::RequestUpdate(entity)
L0000  ret

; 101946  BattleDropItemMgr::CreateDropItemByMonsterDie(fromTag, itemId, offset, playerID)
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x24, ext_00000
L0006  adrp     x25, ext_00202
L0007  ldrb     w8, [x24, #0xa7d]
L0008  ldr      x25, [x25, #0xb0]
L0009  mov      x19, x4
L0010  mov      x22, x3
L0011  mov      w23, w2
L0012  mov      x20, x1
L0013  mov      x21, x0
L0014  tbnz     w8, #0, L0020
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xb0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x24, #0xa7d]
L0020  ldr      x0, [x25]
L0021  bl       ext_00030
L0022  cbz      x0, L0043
L0023  mov      w1, w23
L0024  mov      x2, xzr
L0025  bl       DropItemConfigMgr::GetDropItemCfg
L0026  cbz      x0, L0037
L0027  ldr      x8, [x22, #0x10]
L0028  ldr      q0, [x22]
L0029  mov      x1, x0
L0030  mov      x3, sp
L0031  mov      x0, x21
L0032  mov      x2, x20
L0033  mov      x4, x19
L0034  str      x8, [sp, #0x10]
L0035  str      q0, [sp]
L0036  bl       BattleDropItemMgr::CreateDropItemEntity
L0037  ldp      x19, x30, [sp, #0x50]
L0038  ldp      x21, x20, [sp, #0x40]
L0039  ldp      x23, x22, [sp, #0x30]
L0040  ldp      x25, x24, [sp, #0x20]
L0041  add      sp, sp, #0x60
L0042  ret
L0043  bl       ext_00011

; 101947  BattleDropItemMgr::CreateDropItemEntity(itemCfg, fromTag, offset, playerID)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x280
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xa7e]
L0009  mov      x21, x4
L0010  mov      x23, x3
L0011  mov      x24, x2
L0012  mov      x19, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0035
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xab8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x9b8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x418]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00202
L0028  ldr      x0, [x0, #0x7a0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x688]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x22, #0xa7e]
L0035  str      xzr, [sp, #0x278]
L0036  str      xzr, [sp, #0x270]
L0037  str      xzr, [sp, #0x268]
L0038  str      xzr, [sp, #0x260]
L0039  str      xzr, [sp, #0x258]
L0040  str      xzr, [sp, #0x250]
L0041  str      xzr, [sp, #0x248]
L0042  str      xzr, [sp, #0x240]
L0043  cbz      x19, L0476
L0044  cbz      x24, L0484
L0045  ldr      x8, [x24]
L0046  adrp     x28, ext_00001
L0047  mov      x0, x24
L0048  ldr      x9, [x8, #0x248]
L0049  ldr      x1, [x8, #0x250]
L0050  ldr      x28, [x28, #0x698]
L0051  blr      x9
L0052  tbz      w0, #0, L0063
L0053  adrp     x8, ext_00001
L0054  ldr      x8, [x8, #0x9b8]
L0055  ldr      x0, [x8]
L0056  bl       ext_00030
L0057  cbz      x0, L0484
L0058  mov      w1, #0xf1
L0059  mov      x2, xzr
L0060  bl       ParamConfigMgr::GetFloatParam
L0061  mov      x22, x0
L0062  b        L0070
L0063  ldr      x0, [x28]
L0064  ldr      w8, [x0, #0xe0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x28]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x22, [x8, #0x30]
L0070  ldrb     w8, [x19, #0x14]
L0071  sub      w8, w8, #1
L0072  cmp      w8, #3
L0073  b.hi     L0476
L0074  adrp     x9, ext_00114
L0075  add      x9, x9, #0x829
L0076  adrp     x27, ext_00001
L0077  adr      x10, L0082
L0078  ldrb     w11, [x9, x8]
L0079  add      x10, x10, x11, lsl #2
L0080  ldr      x27, [x27, #0x688]
L0081  br       x10
L0082  ldr      x8, [x24, #0x30]
L0083  cbz      x8, L0484
L0084  ldr      x9, [x8, #0x48]
L0085  ldur     q0, [x8, #0x38]
L0086  add      x2, sp, #0x220
L0087  mov      x0, x20
L0088  str      x9, [sp, #0x230]
L0089  str      q0, [sp, #0x220]
L0090  mov      x1, x19
L0091  mov      x3, x22
L0092  mov      x4, x21
L0093  b        L0243
L0094  ldr      x8, [x19, #0x18]
L0095  cbz      x8, L0484
L0096  ldr      w9, [x8, #0x18]
L0097  cbz      w9, L0485
L0098  ldr      x0, [x28]
L0099  ldr      x25, [x8, #0x20]
L0100  ldr      w9, [x0, #0xe0]
L0101  cbnz     w9, L0103
L0102  bl       ext_00016
L0103  mov      x0, x25
L0104  mov      x1, xzr
L0105  add      x29, sp, #0x148
L0106  bl       FP::op_Explicit
L0107  cmp      w0, #2
L0108  b.ne     L0321
L0109  ldr      x0, [x28]
L0110  ldp      x25, x26, [x20, #0x38]
L0111  ldr      w8, [x0, #0xe0]
L0112  cbnz     w8, L0114
L0113  bl       ext_00016
L0114  mov      x0, x26
L0115  mov      x1, x25
L0116  mov      x2, xzr
L0117  bl       FP::op_Division
L0118  mov      x25, x0
L0119  str      x0, [sp, #0x258]
L0120  mov      w0, #1
L0121  mov      x1, xzr
L0122  bl       FP::op_Implicit
L0123  mov      x1, x0
L0124  mov      x0, x25
L0125  mov      x2, xzr
L0126  bl       FP::op_GreaterThan
L0127  ldr      x8, [x28]
L0128  ldr      w9, [x8, #0xe0]
L0129  tbz      w0, #0, L0424
L0130  cbnz     w9, L0133
L0131  mov      x0, x8
L0132  bl       ext_00016
L0133  add      x0, sp, #0x258
L0134  mov      x1, xzr
L0135  bl       FP::AsInt
L0136  mov      x1, xzr
L0137  bl       FP::op_Implicit
L0138  str      x0, [sp, #0x258]
L0139  ldr      x8, [x24, #0x30]
L0140  cbz      x8, L0484
L0141  mov      x2, x0
L0142  ldr      x0, [x20, #0x30]
L0143  ldr      x9, [x8, #0x48]
L0144  ldur     q0, [x8, #0x38]
L0145  str      x9, [sp, #0x210]
L0146  str      q0, [sp, #0x200]
L0147  cbz      x0, L0484
L0148  ldr      x8, [x28]
L0149  ldr      q0, [sp, #0x200]
L0150  ldr      x9, [sp, #0x210]
L0151  add      x1, sp, #0x180
L0152  ldr      x8, [x8, #0xb8]
L0153  mov      w3, #2
L0154  mov      x6, xzr
L0155  ldr      x4, [x8, #0x18]
L0156  str      q0, [sp, #0x180]
L0157  str      x9, [sp, #0x190]
L0158  mov      x5, x4
L0159  bl       LevelBronHelp::Init
L0160  ldr      x0, [x27]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0165
L0163  bl       ext_00016
L0164  ldr      x0, [x27]
L0165  ldr      x8, [x0, #0xb8]
L0166  mov      w24, wzr
L0167  ldr      x9, [x8, #0x48]
L0168  ldur     q0, [x8, #0x38]
L0169  str      x9, [sp, #0x250]
L0170  str      q0, [sp, #0x240]
L0171  ldr      x0, [x28]
L0172  ldr      w8, [x0, #0xe0]
L0173  cbnz     w8, L0175
L0174  bl       ext_00016
L0175  mov      w0, w24
L0176  mov      x1, xzr
L0177  bl       FP::op_Implicit
L0178  ldr      x1, [sp, #0x258]
L0179  mov      x2, xzr
L0180  bl       FP::op_LessThan
L0181  tbz      w0, #0, L0476
L0182  ldr      x0, [x20, #0x30]
L0183  cbz      x0, L0484
L0184  add      x1, sp, #0x240
L0185  mov      w2, #1
L0186  mov      x3, xzr
L0187  bl       LevelBronHelp::GetBronVector
L0188  tbz      w0, #0, L0224
L0189  ldr      q0, [sp, #0x240]
L0190  ldr      x8, [sp, #0x250]
L0191  ldr      x0, [x27]
L0192  str      q0, [sp, #0x200]
L0193  str      x8, [sp, #0x210]
L0194  ldr      x8, [x23, #0x10]
L0195  ldr      q0, [x23]
L0196  str      x8, [sp, #0x170]
L0197  str      q0, [sp, #0x160]
L0198  ldr      w8, [x0, #0xe0]
L0199  cbnz     w8, L0201
L0200  bl       ext_00016
L0201  ldr      x8, [sp, #0x210]
L0202  ldr      q0, [sp, #0x200]
L0203  ldr      q1, [sp, #0x160]
L0204  ldr      x9, [sp, #0x170]
L0205  str      x8, [sp, #0x140]
L0206  add      x8, sp, #0x148
L0207  add      x0, sp, #0x130
L0208  add      x1, sp, #0x110
L0209  mov      x2, xzr
L0210  str      q0, [sp, #0x130]
L0211  str      q1, [sp, #0x110]
L0212  str      x9, [sp, #0x120]
L0213  bl       TSVector::op_Addition
L0214  ldr      q0, [x29]
L0215  ldr      x8, [sp, #0x158]
L0216  add      x2, sp, #0xf0
L0217  mov      x0, x20
L0218  mov      x1, x19
L0219  mov      x3, x22
L0220  mov      x4, x21
L0221  str      q0, [sp, #0xf0]
L0222  str      x8, [sp, #0x100]
L0223  bl       BattleDropItemMgr::InstanceDropClickItemEntity
L0224  add      w24, w24, #1
L0225  b        L0171
L0226  ldr      x8, [x24, #0x30]
L0227  cbz      x8, L0484
L0228  ldr      x9, [x8, #0x48]
L0229  ldur     q0, [x8, #0x38]
L0230  str      x9, [sp, #0x210]
L0231  str      q0, [sp, #0x200]
L0232  ldr      x8, [x20, #0x10]
L0233  cbz      x8, L0484
L0234  ldr      q0, [sp, #0x200]
L0235  ldr      x9, [sp, #0x210]
L0236  ldr      x4, [x8, #0x18]
L0237  add      x2, sp, #0x10
L0238  mov      x0, x20
L0239  mov      x1, x19
L0240  mov      x3, x22
L0241  str      q0, [sp, #0x10]
L0242  str      x9, [sp, #0x20]
L0243  mov      x5, xzr
L0244  bl       BattleDropItemMgr::InstanceDropItemEntity
L0245  b        L0476
L0246  ldr      x8, [x20, #0x10]
L0247  cbz      x8, L0476
L0248  adrp     x29, ext_00202
L0249  ldr      x29, [x29, #0xab8]
L0250  ldr      w25, [x8, #0x20]
L0251  ldr      x0, [x29]
L0252  bl       ext_00030
L0253  ldr      x8, [x20, #0x10]
L0254  cbz      x8, L0484
L0255  mov      x23, x0
L0256  mov      x0, x8
L0257  mov      x1, xzr
L0258  bl       BattlePlayer::get_Context
L0259  ldr      x27, [x19, #0x18]
L0260  cbz      x27, L0484
L0261  mov      x26, x0
L0262  ldr      x0, [x28]
L0263  ldr      w8, [x0, #0xe0]
L0264  cbnz     w8, L0266
L0265  bl       ext_00016
L0266  ldr      w8, [x27, #0x18]
L0267  cbz      w8, L0485
L0268  add      x0, x27, #0x20
L0269  mov      x1, xzr
L0270  bl       FP::AsInt
L0271  cbz      x23, L0484
L0272  mov      w3, w0
L0273  mov      x0, x23
L0274  mov      x1, x26
L0275  mov      w2, w25
L0276  bl       BattleDropItemHelper::RandomBooty
L0277  ldr      x8, [x29]
L0278  mov      x23, x0
L0279  str      x0, [sp, #0x278]
L0280  mov      x0, x8
L0281  bl       ext_00030
L0282  adrp     x27, ext_00001
L0283  ldr      x8, [x20, #0x10]
L0284  ldr      x27, [x27, #0x688]
L0285  cbz      x8, L0484
L0286  mov      x26, x0
L0287  mov      x0, x8
L0288  mov      x1, xzr
L0289  bl       BattlePlayer::get_Context
L0290  cbz      x26, L0484
L0291  mov      x1, x0
L0292  add      x3, sp, #0x278
L0293  mov      x0, x26
L0294  mov      w2, w25
L0295  bl       BattleDropItemHelper::CheckBootyItem
L0296  cbz      x23, L0484
L0297  ldr      w25, [x23, #0x18]
L0298  adrp     x26, ext_00202
L0299  ldr      x26, [x26, #0x7a0]
L0300  cmp      w25, #2
L0301  b.ge     L0354
L0302  cmp      w25, #1
L0303  b.ne     L0476
L0304  ldr      x8, [x24, #0x30]
L0305  cbz      x8, L0484
L0306  ldr      x9, [x8, #0x48]
L0307  ldur     q0, [x8, #0x38]
L0308  ldr      x2, [x26]
L0309  mov      x0, x23
L0310  mov      w1, wzr
L0311  str      x9, [sp, #0x1b0]
L0312  str      q0, [sp, #0x1a0]
L0313  bl       ext_00039
L0314  mov      x5, x0
L0315  add      x2, sp, #0x1a0
L0316  mov      x0, x20
L0317  mov      x1, x19
L0318  mov      x3, x22
L0319  mov      x4, x21
L0320  b        L0244
L0321  ldr      x8, [x24, #0x30]
L0322  cbz      x8, L0484
L0323  ldr      x9, [x8, #0x48]
L0324  ldur     q0, [x8, #0x38]
L0325  ldr      x0, [x27]
L0326  str      x9, [sp, #0x210]
L0327  str      q0, [sp, #0x200]
L0328  ldr      x8, [x23, #0x10]
L0329  ldr      q0, [x23]
L0330  str      x8, [sp, #0x170]
L0331  str      q0, [sp, #0x160]
L0332  ldr      w8, [x0, #0xe0]
L0333  cbnz     w8, L0335
L0334  bl       ext_00016
L0335  ldr      x8, [sp, #0x210]
L0336  ldr      q0, [sp, #0x200]
L0337  ldr      q1, [sp, #0x160]
L0338  ldr      x9, [sp, #0x170]
L0339  str      x8, [sp, #0x80]
L0340  add      x8, sp, #0x148
L0341  add      x0, sp, #0x70
L0342  add      x1, sp, #0x50
L0343  mov      x2, xzr
L0344  str      q0, [sp, #0x70]
L0345  str      q1, [sp, #0x50]
L0346  str      x9, [sp, #0x60]
L0347  bl       TSVector::op_Addition
L0348  ldr      q0, [x29]
L0349  ldr      x8, [sp, #0x158]
L0350  add      x2, sp, #0x30
L0351  str      q0, [sp, #0x30]
L0352  str      x8, [sp, #0x40]
L0353  b        L0471
L0354  ldr      x8, [x24, #0x30]
L0355  cbz      x8, L0484
L0356  ldr      x9, [x8, #0x48]
L0357  ldur     q0, [x8, #0x38]
L0358  ldr      x0, [x28]
L0359  ldr      x24, [x20, #0x30]
L0360  str      x9, [sp, #0x210]
L0361  str      q0, [sp, #0x200]
L0362  ldr      w8, [x0, #0xe0]
L0363  cbnz     w8, L0365
L0364  bl       ext_00016
L0365  mov      w0, w25
L0366  mov      x1, xzr
L0367  bl       FP::op_Implicit
L0368  cbz      x24, L0484
L0369  ldr      x8, [x28]
L0370  ldr      q0, [sp, #0x200]
L0371  ldr      x9, [sp, #0x210]
L0372  mov      x2, x0
L0373  ldr      x8, [x8, #0xb8]
L0374  add      x1, sp, #0x1e0
L0375  mov      w3, #2
L0376  mov      x0, x24
L0377  ldr      x4, [x8, #0x18]
L0378  mov      x6, xzr
L0379  str      q0, [sp, #0x1e0]
L0380  str      x9, [sp, #0x1f0]
L0381  mov      x5, x4
L0382  bl       LevelBronHelp::Init
L0383  ldr      x0, [x27]
L0384  ldr      w8, [x0, #0xe0]
L0385  cbnz     w8, L0388
L0386  bl       ext_00016
L0387  ldr      x0, [x27]
L0388  ldr      x8, [x0, #0xb8]
L0389  ldr      x9, [x8, #0x48]
L0390  ldur     q0, [x8, #0x38]
L0391  str      x9, [sp, #0x270]
L0392  str      q0, [sp, #0x260]
L0393  ldr      w8, [x23, #0x18]
L0394  cmp      w8, #1
L0395  b.lt     L0476
L0396  mov      w24, wzr
L0397  ldr      x0, [x20, #0x30]
L0398  cbz      x0, L0484
L0399  add      x1, sp, #0x260
L0400  mov      w2, #1
L0401  mov      x3, xzr
L0402  bl       LevelBronHelp::GetBronVector
L0403  tbz      w0, #0, L0419
L0404  ldr      q0, [sp, #0x260]
L0405  ldr      x8, [sp, #0x270]
L0406  ldr      x2, [x26]
L0407  mov      x0, x23
L0408  mov      w1, w24
L0409  str      q0, [sp, #0x1c0]
L0410  str      x8, [sp, #0x1d0]
L0411  bl       ext_00039
L0412  mov      x5, x0
L0413  add      x2, sp, #0x1c0
L0414  mov      x0, x20
L0415  mov      x1, x19
L0416  mov      x3, x22
L0417  mov      x4, x21
L0418  bl       BattleDropItemMgr::InstanceDropItemEntity
L0419  ldr      w8, [x23, #0x18]
L0420  add      w24, w24, #1
L0421  cmp      w24, w8
L0422  b.lt     L0397
L0423  b        L0476
L0424  cbnz     w9, L0427
L0425  mov      x0, x8
L0426  bl       ext_00016
L0427  mov      w0, #1
L0428  mov      x1, xzr
L0429  bl       FP::op_Implicit
L0430  mov      x1, x0
L0431  mov      x0, x25
L0432  mov      x2, xzr
L0433  bl       FP::op_Equality
L0434  tbnz     w0, #0, L0439
L0435  mov      x0, x20
L0436  mov      x1, x25
L0437  bl       BattleDropItemMgr::CheckRatio
L0438  tbz      w0, #0, L0476
L0439  ldr      x8, [x24, #0x30]
L0440  cbz      x8, L0484
L0441  ldr      x9, [x8, #0x48]
L0442  ldur     q0, [x8, #0x38]
L0443  ldr      x0, [x27]
L0444  str      x9, [sp, #0x210]
L0445  str      q0, [sp, #0x200]
L0446  ldr      x8, [x23, #0x10]
L0447  ldr      q0, [x23]
L0448  str      x8, [sp, #0x170]
L0449  str      q0, [sp, #0x160]
L0450  ldr      w8, [x0, #0xe0]
L0451  cbnz     w8, L0453
L0452  bl       ext_00016
L0453  ldr      x8, [sp, #0x210]
L0454  ldr      q0, [sp, #0x200]
L0455  ldr      q1, [sp, #0x160]
L0456  ldr      x9, [sp, #0x170]
L0457  str      x8, [sp, #0xe0]
L0458  add      x8, sp, #0x148
L0459  add      x0, sp, #0xd0
L0460  add      x1, sp, #0xb0
L0461  mov      x2, xzr
L0462  str      q0, [sp, #0xd0]
L0463  str      q1, [sp, #0xb0]
L0464  str      x9, [sp, #0xc0]
L0465  bl       TSVector::op_Addition
L0466  ldr      q0, [x29]
L0467  ldr      x8, [sp, #0x158]
L0468  add      x2, sp, #0x90
L0469  str      q0, [sp, #0x90]
L0470  str      x8, [sp, #0xa0]
L0471  mov      x0, x20
L0472  mov      x1, x19
L0473  mov      x3, x22
L0474  mov      x4, x21
L0475  bl       BattleDropItemMgr::InstanceDropClickItemEntity
L0476  add      sp, sp, #0x280
L0477  ldp      x29, x30, [sp, #0x50]
L0478  ldp      x20, x19, [sp, #0x40]
L0479  ldp      x22, x21, [sp, #0x30]
L0480  ldp      x24, x23, [sp, #0x20]
L0481  ldp      x26, x25, [sp, #0x10]
L0482  ldp      x28, x27, [sp], #0x60
L0483  ret
L0484  bl       ext_00011
L0485  bl       ext_00012

; 101948  BattleDropItemMgr::InstanceDropItemEntity(itemCfg, fromTagPos, delayShowTime, playerID, bootyCfg)
L0000  sub      sp, sp, #0xa0
L0001  str      x26, [sp, #0x50]
L0002  stp      x25, x24, [sp, #0x60]
L0003  stp      x23, x22, [sp, #0x70]
L0004  stp      x21, x20, [sp, #0x80]
L0005  stp      x19, x30, [sp, #0x90]
L0006  adrp     x24, ext_00000
L0007  adrp     x26, ext_00202
L0008  ldrb     w8, [x24, #0xa7f]
L0009  ldr      x26, [x26, #0xab8]
L0010  mov      x19, x5
L0011  mov      x20, x4
L0012  mov      x22, x3
L0013  mov      x25, x2
L0014  mov      x23, x1
L0015  mov      x21, x0
L0016  tbnz     w8, #0, L0025
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xab8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xac0]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x24, #0xa7f]
L0025  ldr      x0, [x26]
L0026  bl       ext_00030
L0027  ldr      x8, [x21, #0x10]
L0028  cbz      x8, L0087
L0029  mov      x24, x0
L0030  mov      x0, x8
L0031  mov      x1, xzr
L0032  bl       BattlePlayer::get_Context
L0033  cbz      x23, L0087
L0034  cbz      x24, L0087
L0035  ldrb     w2, [x23, #0x14]
L0036  mov      x1, x0
L0037  bl       BattleDropItemHelper::CreateDropItemEntityByType
L0038  ldr      x8, [x25, #0x10]
L0039  ldr      q0, [x25]
L0040  ldr      x3, [x21, #0x10]
L0041  str      x8, [sp, #0x40]
L0042  str      q0, [sp, #0x30]
L0043  cbz      x0, L0087
L0044  ldr      q0, [sp, #0x30]
L0045  ldr      x8, [sp, #0x40]
L0046  add      x4, sp, #0x10
L0047  mov      x1, x21
L0048  mov      x2, x23
L0049  mov      x5, x22
L0050  mov      x6, x20
L0051  mov      x7, x19
L0052  mov      x24, x0
L0053  str      q0, [sp, #0x10]
L0054  str      x8, [sp, #0x20]
L0055  bl       DropItemEntity::Init
L0056  ldr      x0, [x21, #0x18]
L0057  cbz      x0, L0087
L0058  adrp     x9, ext_00202
L0059  ldr      x9, [x9, #0xac0]
L0060  ldr      w10, [x0, #0x1c]
L0061  ldr      x8, [x0, #0x10]
L0062  ldr      x9, [x9]
L0063  add      w10, w10, #1
L0064  str      w10, [x0, #0x1c]
L0065  cbz      x8, L0087
L0066  ldrsw    x10, [x0, #0x18]
L0067  ldr      w11, [x8, #0x18]
L0068  cmp      w10, w11
L0069  b.hs     L0075
L0070  add      w9, w10, #1
L0071  add      x8, x8, x10, lsl #3
L0072  str      w9, [x0, #0x18]
L0073  str      x24, [x8, #0x20]
L0074  b        L0080
L0075  ldr      x8, [x9, #0x20]
L0076  mov      x1, x24
L0077  ldr      x8, [x8, #0xc0]
L0078  ldr      x2, [x8, #0x70]
L0079  bl       ext_00075
L0080  ldp      x19, x30, [sp, #0x90]
L0081  ldp      x21, x20, [sp, #0x80]
L0082  ldp      x23, x22, [sp, #0x70]
L0083  ldp      x25, x24, [sp, #0x60]
L0084  ldr      x26, [sp, #0x50]
L0085  add      sp, sp, #0xa0
L0086  ret
L0087  bl       ext_00011

; 101949  BattleDropItemMgr::IsCanDropScroll()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa80]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xd60]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xe68]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xa80]
L0015  ldp      w8, w9, [x19, #0x28]
L0016  cmp      w9, w8
L0017  b.gt     L0056
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0061
L0020  ldr      x9, [x8, #0x28]
L0021  cbz      x9, L0061
L0022  ldr      w10, [x19, #0x50]
L0023  cmp      w10, #4
L0024  b.eq     L0049
L0025  ldr      x20, [x9, #0x40]
L0026  cbz      x20, L0061
L0027  ldr      w9, [x20, #0x18]
L0028  cmp      w9, #5
L0029  b.lt     L0049
L0030  adrp     x22, ext_00191
L0031  ldr      x22, [x22, #0xe68]
L0032  mov      w21, wzr
L0033  ldr      x2, [x22]
L0034  mov      x0, x20
L0035  mov      w1, w21
L0036  bl       ext_00039
L0037  cbz      x0, L0061
L0038  ldr      x8, [x0]
L0039  ldr      x9, [x8, #0x3b8]
L0040  ldr      x1, [x8, #0x3c0]
L0041  blr      x9
L0042  tbz      w0, #0, L0056
L0043  ldr      w8, [x20, #0x18]
L0044  add      w21, w21, #1
L0045  cmp      w21, w8
L0046  b.lt     L0033
L0047  ldr      x8, [x19, #0x10]
L0048  cbz      x8, L0056
L0049  ldr      x0, [x8, #0x58]
L0050  cbz      x0, L0056
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  mov      x1, xzr
L0054  ldr      x22, [sp], #0x30
L0055  b        GamePlaySkillCtrl::IsCanLearnSkill
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      w0, #1
L0059  ldr      x22, [sp], #0x30
L0060  ret
L0061  bl       ext_00011

; 101950  BattleDropItemMgr::InstanceDropClickItemEntity(itemCfg, fromTagPos, delayShowTime, playerID)
L0000  sub      sp, sp, #0xa0
L0001  stp      x27, x26, [sp, #0x50]
L0002  stp      x25, x24, [sp, #0x60]
L0003  stp      x23, x22, [sp, #0x70]
L0004  stp      x21, x20, [sp, #0x80]
L0005  stp      x19, x30, [sp, #0x90]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0xa81]
L0008  mov      x19, x4
L0009  mov      x21, x3
L0010  mov      x23, x2
L0011  mov      x22, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0040
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xac8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xab8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xac0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0xad0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x388]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0xad8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0xae0]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x24, #0xa81]
L0040  adrp     x25, ext_00001
L0041  ldrb     w8, [x20, #0x48]
L0042  ldr      x25, [x25, #0x698]
L0043  cbz      w8, L0059
L0044  cbz      x22, L0213
L0045  ldr      x8, [x22, #0x18]
L0046  cbz      x8, L0213
L0047  ldr      w9, [x8, #0x18]
L0048  cbz      w9, L0214
L0049  ldr      x0, [x25]
L0050  ldr      x24, [x8, #0x20]
L0051  ldr      w9, [x0, #0xe0]
L0052  cbnz     w9, L0054
L0053  bl       ext_00016
L0054  mov      x0, x24
L0055  mov      x1, xzr
L0056  bl       FP::op_Explicit
L0057  cmp      w0, #1
L0058  b.eq     L0206
L0059  ldrb     w8, [x20, #0x49]
L0060  cbz      w8, L0077
L0061  cbz      x22, L0213
L0062  ldr      x8, [x22, #0x18]
L0063  cbz      x8, L0213
L0064  ldr      w9, [x8, #0x18]
L0065  cbz      w9, L0214
L0066  ldr      x0, [x25]
L0067  ldr      x24, [x8, #0x20]
L0068  ldr      w9, [x0, #0xe0]
L0069  cbnz     w9, L0071
L0070  bl       ext_00016
L0071  mov      x0, x24
L0072  mov      x1, xzr
L0073  bl       FP::op_Explicit
L0074  cmp      w0, #2
L0075  b.ne     L0078
L0076  b        L0206
L0077  cbz      x22, L0213
L0078  ldr      x8, [x22, #0x18]
L0079  cbz      x8, L0213
L0080  ldr      w9, [x8, #0x18]
L0081  cbz      w9, L0214
L0082  ldr      x0, [x25]
L0083  ldr      x24, [x8, #0x20]
L0084  ldr      w9, [x0, #0xe0]
L0085  cbnz     w9, L0087
L0086  bl       ext_00016
L0087  mov      x0, x24
L0088  mov      x1, xzr
L0089  bl       FP::op_Explicit
L0090  cmp      w0, #2
L0091  b.ne     L0095
L0092  mov      x0, x20
L0093  bl       BattleDropItemMgr::IsCanDropScroll
L0094  tbz      w0, #0, L0206
L0095  adrp     x8, ext_00202
L0096  ldr      x8, [x8, #0xab8]
L0097  ldr      x0, [x8]
L0098  bl       ext_00030
L0099  ldr      x8, [x20, #0x10]
L0100  cbz      x8, L0213
L0101  mov      x24, x0
L0102  mov      x0, x8
L0103  mov      x1, xzr
L0104  bl       BattlePlayer::get_Context
L0105  cbz      x24, L0213
L0106  ldrb     w2, [x22, #0x14]
L0107  mov      x1, x0
L0108  bl       BattleDropItemHelper::CreateDropItemEntityByType
L0109  ldr      x8, [x23, #0x10]
L0110  ldr      q0, [x23]
L0111  ldr      x3, [x20, #0x10]
L0112  str      x8, [sp, #0x40]
L0113  str      q0, [sp, #0x30]
L0114  cbz      x0, L0213
L0115  ldr      q0, [sp, #0x30]
L0116  ldr      x8, [sp, #0x40]
L0117  add      x4, sp, #0x10
L0118  mov      x1, x20
L0119  mov      x2, x22
L0120  mov      x5, x21
L0121  mov      x6, x19
L0122  mov      x7, xzr
L0123  mov      x24, x0
L0124  str      q0, [sp, #0x10]
L0125  str      x8, [sp, #0x20]
L0126  bl       DropItemEntity::Init
L0127  ldr      x0, [x20, #0x20]
L0128  cbz      x0, L0213
L0129  adrp     x9, ext_00202
L0130  ldr      x9, [x9, #0xac0]
L0131  ldr      w10, [x0, #0x1c]
L0132  ldr      x8, [x0, #0x10]
L0133  ldr      x9, [x9]
L0134  add      w10, w10, #1
L0135  str      w10, [x0, #0x1c]
L0136  cbz      x8, L0213
L0137  ldrsw    x10, [x0, #0x18]
L0138  ldr      w11, [x8, #0x18]
L0139  cmp      w10, w11
L0140  b.hs     L0146
L0141  add      w9, w10, #1
L0142  add      x8, x8, x10, lsl #3
L0143  str      w9, [x0, #0x18]
L0144  str      x24, [x8, #0x20]
L0145  b        L0151
L0146  ldr      x8, [x9, #0x20]
L0147  mov      x1, x24
L0148  ldr      x8, [x8, #0xc0]
L0149  ldr      x2, [x8, #0x70]
L0150  bl       ext_00075
L0151  ldr      x21, [x20, #0x20]
L0152  cbz      x21, L0213
L0153  ldr      w8, [x21, #0x18]
L0154  cmp      w8, #2
L0155  b.lt     L0192
L0156  adrp     x25, ext_00202
L0157  ldr      x25, [x25, #0xae0]
L0158  ldr      x0, [x25]
L0159  ldr      w8, [x0, #0xe0]
L0160  cbnz     w8, L0163
L0161  bl       ext_00016
L0162  ldr      x0, [x25]
L0163  ldr      x8, [x0, #0xb8]
L0164  adrp     x26, ext_00202
L0165  ldr      x22, [x8, #8]
L0166  ldr      x26, [x26, #0xad0]
L0167  cbnz     x22, L0188
L0168  adrp     x27, ext_00202
L0169  adrp     x22, ext_00202
L0170  ldr      w8, [x0, #0xe0]
L0171  ldr      x27, [x27, #0xac8]
L0172  ldr      x22, [x22, #0xad8]
L0173  cbnz     w8, L0176
L0174  bl       ext_00016
L0175  ldr      x0, [x25]
L0176  ldr      x8, [x0, #0xb8]
L0177  ldr      x0, [x27]
L0178  ldr      x23, [x8]
L0179  bl       ext_00004
L0180  ldr      x2, [x22]
L0181  mov      x1, x23
L0182  mov      x3, xzr
L0183  mov      x22, x0
L0184  bl       ext_00123
L0185  ldr      x8, [x25]
L0186  ldr      x8, [x8, #0xb8]
L0187  str      x22, [x8, #8]
L0188  ldr      x2, [x26]
L0189  mov      x0, x21
L0190  mov      x1, x22
L0191  bl       ext_00124
L0192  ldr      x8, [x24]
L0193  mov      x0, x24
L0194  ldp      x9, x1, [x8, #0x1a8]
L0195  blr      x9
L0196  cmp      w0, #2
L0197  b.ne     L0206
L0198  ldr      x8, [x20, #0x10]
L0199  cbz      x8, L0213
L0200  ldr      x8, [x8, #0x18]
L0201  cmp      x8, x19
L0202  b.ne     L0206
L0203  ldr      w8, [x20, #0x28]
L0204  add      w8, w8, #1
L0205  str      w8, [x20, #0x28]
L0206  ldp      x19, x30, [sp, #0x90]
L0207  ldp      x21, x20, [sp, #0x80]
L0208  ldp      x23, x22, [sp, #0x70]
L0209  ldp      x25, x24, [sp, #0x60]
L0210  ldp      x27, x26, [sp, #0x50]
L0211  add      sp, sp, #0xa0
L0212  ret
L0213  bl       ext_00011
L0214  bl       ext_00012

; 101951  BattleDropItemMgr::OnActorDie(actor)
L0000  sub      sp, sp, #0xf0
L0001  stp      x28, x27, [sp, #0x90]
L0002  stp      x26, x25, [sp, #0xa0]
L0003  stp      x24, x23, [sp, #0xb0]
L0004  stp      x22, x21, [sp, #0xc0]
L0005  stp      x20, x19, [sp, #0xd0]
L0006  stp      x29, x30, [sp, #0xe0]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xa82]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0038
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xab8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xae8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x9f0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xe50]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x9f8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x688]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00202
L0031  ldr      x0, [x0, #0xaf0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00202
L0034  ldr      x0, [x0, #0xae0]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x21, #0xa82]
L0038  cbz      x19, L0230
L0039  ldr      x8, [x19, #0x50]
L0040  cbz      x8, L0230
L0041  ldr      x28, [x8, #0x80]
L0042  cbz      x28, L0222
L0043  ldr      w27, [x28, #0x24]
L0044  cbz      w27, L0160
L0045  ldr      w22, [x28, #0x28]
L0046  cbz      w22, L0160
L0047  ldr      x8, [x28, #0x30]
L0048  adrp     x21, ext_00202
L0049  adrp     x23, ext_00001
L0050  mov      w29, wzr
L0051  str      x8, [sp, #0x18]
L0052  ldr      x21, [x21, #0x9f8]
L0053  ldr      x23, [x23, #0x688]
L0054  str      w27, [sp, #0x14]
L0055  str      x22, [sp, #8]
L0056  ldr      x1, [sp, #0x18]
L0057  mov      x0, x20
L0058  bl       BattleDropItemMgr::CheckRatio
L0059  tbz      w0, #0, L0156
L0060  adrp     x8, ext_00202
L0061  ldr      x8, [x8, #0xab8]
L0062  ldr      x0, [x8]
L0063  bl       ext_00030
L0064  ldr      x8, [x20, #0x10]
L0065  cbz      x8, L0230
L0066  mov      x24, x0
L0067  mov      x0, x8
L0068  mov      x1, xzr
L0069  bl       BattlePlayer::get_Context
L0070  cbz      x0, L0230
L0071  adrp     x10, ext_00202
L0072  ldr      x10, [x10, #0xae0]
L0073  mov      x8, x0
L0074  ldr      x25, [x8, #0x78]
L0075  ldr      x0, [x10]
L0076  ldr      w9, [x0, #0xe0]
L0077  cbnz     w9, L0082
L0078  bl       ext_00016
L0079  adrp     x10, ext_00202
L0080  ldr      x10, [x10, #0xae0]
L0081  ldr      x0, [x10]
L0082  ldr      x8, [x0, #0xb8]
L0083  ldr      x26, [x8, #0x10]
L0084  cbnz     x26, L0110
L0085  ldr      w8, [x0, #0xe0]
L0086  cbz      w8, L0089
L0087  mov      x22, x10
L0088  b        L0092
L0089  mov      x22, x10
L0090  bl       ext_00016
L0091  ldr      x0, [x22]
L0092  ldr      x8, [x0, #0xb8]
L0093  ldr      x27, [x8]
L0094  adrp     x8, ext_00202
L0095  ldr      x8, [x8, #0xae8]
L0096  ldr      x0, [x8]
L0097  bl       ext_00004
L0098  adrp     x8, ext_00202
L0099  ldr      x8, [x8, #0xaf0]
L0100  mov      x1, x27
L0101  mov      x3, xzr
L0102  mov      x26, x0
L0103  ldr      x2, [x8]
L0104  bl       ext_00490
L0105  ldr      x8, [x22]
L0106  ldr      w27, [sp, #0x14]
L0107  ldr      x22, [sp, #8]
L0108  ldr      x8, [x8, #0xb8]
L0109  str      x26, [x8, #0x10]
L0110  cbz      x24, L0230
L0111  mov      x0, x24
L0112  mov      x1, x25
L0113  mov      w2, w27
L0114  mov      w3, w22
L0115  mov      x4, x26
L0116  bl       BattleDropItemHelper::GetRandomDropItemParam
L0117  cbz      x0, L0230
L0118  ldr      w8, [x0, #0x18]
L0119  mov      x24, x0
L0120  cmp      w8, #1
L0121  b.lt     L0156
L0122  mov      w25, wzr
L0123  ldr      x2, [x21]
L0124  mov      x0, x24
L0125  mov      w1, w25
L0126  bl       ext_00039
L0127  cbz      x0, L0152
L0128  mov      x8, x0
L0129  ldr      x0, [x23]
L0130  ldr      w26, [x8, #0x14]
L0131  ldr      w9, [x0, #0xe0]
L0132  cbnz     w9, L0135
L0133  bl       ext_00016
L0134  ldr      x0, [x23]
L0135  ldr      x8, [x0, #0xb8]
L0136  ldr      x9, [x8, #0x48]
L0137  ldur     q0, [x8, #0x38]
L0138  str      x9, [sp, #0x80]
L0139  str      q0, [sp, #0x70]
L0140  ldr      x8, [x20, #0x10]
L0141  cbz      x8, L0230
L0142  ldr      q0, [sp, #0x70]
L0143  ldr      x9, [sp, #0x80]
L0144  ldr      x4, [x8, #0x18]
L0145  add      x3, sp, #0x50
L0146  mov      x0, x20
L0147  mov      x1, x19
L0148  mov      w2, w26
L0149  str      q0, [sp, #0x50]
L0150  str      x9, [sp, #0x60]
L0151  bl       BattleDropItemMgr::CreateDropItemByMonsterDie
L0152  ldr      w8, [x24, #0x18]
L0153  add      w25, w25, #1
L0154  cmp      w25, w8
L0155  b.lt     L0123
L0156  add      w29, w29, #1
L0157  sxtw     x8, w29
L0158  cmp      x8, x22
L0159  b.lt     L0056
L0160  ldr      w8, [x28, #0x40]
L0161  cmp      w8, #1
L0162  b.lt     L0222
L0163  adrp     x23, ext_00001
L0164  ldr      x23, [x23, #0xe50]
L0165  mov      w21, wzr
L0166  ldr      x0, [x28, #0x38]
L0167  cbz      x0, L0230
L0168  ldr      x2, [x23]
L0169  mov      w1, w21
L0170  bl       ext_00039
L0171  cbz      x0, L0230
L0172  ldr      w8, [x0, #0x1c]
L0173  tbnz     w8, #0x1f, L0218
L0174  ldr      x0, [x28, #0x38]
L0175  cbz      x0, L0230
L0176  mov      w24, #-1
L0177  ldr      x2, [x23]
L0178  mov      w1, w21
L0179  bl       ext_00039
L0180  cbz      x0, L0230
L0181  ldr      w8, [x0, #0x1c]
L0182  add      w24, w24, #1
L0183  cmp      w24, w8
L0184  b.ge     L0218
L0185  ldr      x0, [x28, #0x38]
L0186  cbz      x0, L0230
L0187  ldr      x2, [x23]
L0188  mov      w1, w21
L0189  bl       ext_00039
L0190  cbz      x0, L0230
L0191  ldr      w22, [x0, #0x18]
L0192  add      x8, sp, #0x38
L0193  mov      x0, x20
L0194  bl       BattleDropItemMgr::GetRandomOffset
L0195  ldur     q0, [sp, #0x38]
L0196  ldr      x8, [sp, #0x48]
L0197  str      q0, [sp, #0x70]
L0198  str      x8, [sp, #0x80]
L0199  ldr      x0, [x28, #0x38]
L0200  cbz      x0, L0230
L0201  ldr      x2, [x23]
L0202  mov      w1, w21
L0203  bl       ext_00039
L0204  cbz      x0, L0230
L0205  ldr      q0, [sp, #0x70]
L0206  ldr      x8, [sp, #0x80]
L0207  ldr      x4, [x0, #0x10]
L0208  add      x3, sp, #0x20
L0209  mov      x0, x20
L0210  mov      x1, x19
L0211  mov      w2, w22
L0212  str      q0, [sp, #0x20]
L0213  str      x8, [sp, #0x30]
L0214  bl       BattleDropItemMgr::CreateDropItemByMonsterDie
L0215  ldr      x0, [x28, #0x38]
L0216  cbnz     x0, L0177
L0217  b        L0230
L0218  ldr      w8, [x28, #0x40]
L0219  add      w21, w21, #1
L0220  cmp      w21, w8
L0221  b.lt     L0166
L0222  ldp      x29, x30, [sp, #0xe0]
L0223  ldp      x20, x19, [sp, #0xd0]
L0224  ldp      x22, x21, [sp, #0xc0]
L0225  ldp      x24, x23, [sp, #0xb0]
L0226  ldp      x26, x25, [sp, #0xa0]
L0227  ldp      x28, x27, [sp, #0x90]
L0228  add      sp, sp, #0xf0
L0229  ret
L0230  bl       ext_00011

; 101952  BattleDropItemMgr::GetRandomOffset()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w9, [x21, #0xa83]
L0005  mov      x20, x0
L0006  mov      x19, x8
L0007  tbnz     w9, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa83]
L0013  ldr      x0, [x20, #0x10]
L0014  cbz      x0, L0075
L0015  mov      x1, xzr
L0016  bl       BattlePlayer::get_Context
L0017  cbz      x0, L0075
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x698]
L0020  mov      x8, x0
L0021  ldr      x21, [x8, #0x30]
L0022  ldr      x0, [x22]
L0023  ldr      w9, [x0, #0xe0]
L0024  cbnz     w9, L0027
L0025  bl       ext_00016
L0026  ldr      x0, [x22]
L0027  ldr      x8, [x0, #0xb8]
L0028  mov      x1, xzr
L0029  ldr      x0, [x8, #0x18]
L0030  bl       FP::op_UnaryNegation
L0031  cbz      x21, L0075
L0032  ldr      x8, [x22]
L0033  mov      x1, x0
L0034  mov      x0, x21
L0035  mov      x3, xzr
L0036  ldr      x8, [x8, #0xb8]
L0037  ldr      x2, [x8, #0x18]
L0038  bl       TSRandom::Next
L0039  ldr      x8, [x20, #0x10]
L0040  cbz      x8, L0075
L0041  mov      x20, x0
L0042  mov      x0, x8
L0043  mov      x1, xzr
L0044  bl       BattlePlayer::get_Context
L0045  cbz      x0, L0075
L0046  ldr      x8, [x22]
L0047  ldr      x21, [x0, #0x30]
L0048  mov      x1, xzr
L0049  ldr      x8, [x8, #0xb8]
L0050  ldr      x0, [x8, #0x18]
L0051  bl       FP::op_UnaryNegation
L0052  cbz      x21, L0075
L0053  ldr      x8, [x22]
L0054  mov      x1, x0
L0055  mov      x0, x21
L0056  mov      x3, xzr
L0057  ldr      x8, [x8, #0xb8]
L0058  ldr      x2, [x8, #0x18]
L0059  bl       TSRandom::Next
L0060  mov      x21, x0
L0061  mov      w0, wzr
L0062  mov      x1, xzr
L0063  bl       FP::op_Implicit
L0064  stp      xzr, xzr, [x19, #8]
L0065  str      xzr, [x19]
L0066  mov      x2, x0
L0067  mov      x0, x19
L0068  mov      x1, x20
L0069  mov      x3, x21
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  mov      x4, xzr
L0073  ldr      x22, [sp], #0x30
L0074  b        TSVector::.ctor
L0075  bl       ext_00011

; 101953  BattleDropItemMgr::CheckRatio(val)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa84]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xa84]
L0012  ldr      x0, [x20, #0x10]
L0013  cbz      x0, L0038
L0014  mov      x1, xzr
L0015  bl       BattlePlayer::get_Context
L0016  cbz      x0, L0038
L0017  adrp     x21, ext_00001
L0018  ldr      x21, [x21, #0x698]
L0019  mov      x8, x0
L0020  ldr      x20, [x8, #0x30]
L0021  ldr      x0, [x21]
L0022  ldr      w9, [x0, #0xe0]
L0023  cbnz     w9, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x21]
L0026  cbz      x20, L0038
L0027  ldr      x8, [x0, #0xb8]
L0028  mov      x0, x20
L0029  mov      x3, xzr
L0030  ldr      x2, [x8, #0x18]
L0031  ldr      x1, [x8, #0x30]
L0032  bl       TSRandom::Next
L0033  mov      x1, x19
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x2, xzr
L0036  ldp      x21, x20, [sp], #0x20
L0037  b        FP::op_LessThan
L0038  bl       ext_00011
