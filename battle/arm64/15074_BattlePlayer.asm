; 101487  BattlePlayer::get_PlayerID()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 101488  BattlePlayer::set_PlayerID(value)
L0000  str      x1, [x0, #0x18]
L0001  ret

; 101489  BattlePlayer::get_PlayerLv()
L0000  ldr      w0, [x0, #0x20]
L0001  ret

; 101490  BattlePlayer::set_PlayerLv(value)
L0000  str      w1, [x0, #0x20]
L0001  ret

; 101491  BattlePlayer::get_BattleSide()
L0000  ldr      w0, [x0, #0x24]
L0001  ret

; 101492  BattlePlayer::get_PlayerAttrData()
L0000  ldr      x0, [x0, #0x60]
L0001  ret

; 101493  BattlePlayer::get_PlayerBootyData()
L0000  ldr      x0, [x0, #0x68]
L0001  ret

; 101494  BattlePlayer::get_IsPVPSelf()
L0000  ldr      w8, [x0, #0x24]
L0001  cmp      w8, #1
L0002  cset     w0, eq
L0003  ret

; 101495  BattlePlayer::get_SmallGameCurrencyCount()
L0000  ldr      w0, [x0, #0x70]
L0001  ret

; 101496  BattlePlayer::set_SmallGameCurrencyCount(value)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x975]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00018
L0009  ldr      x0, [x0, #0xbf0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x975]
L0013  ldr      x8, [x20, #0x10]
L0014  str      w19, [x20, #0x70]
L0015  cbz      x8, L0035
L0016  ldr      x20, [x8, #0x20]
L0017  cbz      x20, L0031
L0018  adrp     x8, ext_00018
L0019  ldr      x8, [x8, #0xbf0]
L0020  add      x1, sp, #0xc
L0021  str      w19, [sp, #0xc]
L0022  ldr      x0, [x8]
L0023  bl       ext_00040
L0024  mov      x2, x0
L0025  mov      w1, #0x40b
L0026  mov      w3, #1
L0027  mov      x0, x20
L0028  mov      w4, wzr
L0029  mov      x5, xzr
L0030  bl       Entity::SendVisualEvent
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  add      sp, sp, #0x30
L0034  ret
L0035  bl       ext_00011

; 101497  BattlePlayer::get_MaxNormalChapterId()
L0000  ldr      w0, [x0, #0x74]
L0001  ret

; 101498  BattlePlayer::set_MaxNormalChapterId(value)
L0000  str      w1, [x0, #0x74]
L0001  ret

; 101499  BattlePlayer::set_MaxNormalChapterPassNum(value)
L0000  str      w1, [x0, #0x78]
L0001  ret

; 101500  BattlePlayer::GetTorchValue()
L0000  ldr      w0, [x0, #0x98]
L0001  ret

; 101501  BattlePlayer::get_CreateAddAttrList()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret

; 101502  BattlePlayer::AddCreateAttr(attrList)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x976]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x68]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xce0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x976]
L0015  cbz      x19, L0028
L0016  ldr      w8, [x19, #0x18]
L0017  cmp      w8, #1
L0018  b.lt     L0028
L0019  ldr      x0, [x20, #0xa0]
L0020  cbz      x0, L0031
L0021  adrp     x8, ext_00202
L0022  ldr      x8, [x8, #0x68]
L0023  mov      x1, x19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x2, [x8]
L0026  ldp      x21, x20, [sp], #0x20
L0027  b        ext_00155
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011

; 101503  BattlePlayer::get_AutoReliveNum()
L0000  ldr      w0, [x0, #0xa8]
L0001  ret

; 101504  BattlePlayer::set_AutoReliveNum(value)
L0000  str      w1, [x0, #0xa8]
L0001  ret

; 101505  BattlePlayer::get_ReliveNum()
L0000  ldr      w0, [x0, #0xac]
L0001  ret

; 101506  BattlePlayer::set_ReliveNum(value)
L0000  str      w1, [x0, #0xac]
L0001  ret

; 101507  BattlePlayer::get_MaxRerandSkillCnt()
L0000  ldr      w0, [x0, #0xb0]
L0001  ret

; 101508  BattlePlayer::set_MaxRerandSkillCnt(value)
L0000  str      w1, [x0, #0xb0]
L0001  ret

; 101509  BattlePlayer::get_MaxPrivilegeReRandSkilCnt()
L0000  ldr      w0, [x0, #0xb4]
L0001  ret

; 101510  BattlePlayer::set_MaxPrivilegeReRandSkilCnt(value)
L0000  str      w1, [x0, #0xb4]
L0001  ret

; 101511  BattlePlayer::GetMaxRerandSkillCnt()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x977]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xd60]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe68]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x977]
L0014  ldr      x8, [x19, #0x28]
L0015  cbz      x8, L0039
L0016  ldr      x0, [x8, #0x40]
L0017  cbz      x0, L0039
L0018  ldr      w8, [x0, #0x18]
L0019  ldr      w20, [x19, #0xb0]
L0020  cmp      w8, #1
L0021  b.lt     L0034
L0022  adrp     x8, ext_00191
L0023  ldr      x8, [x8, #0xe68]
L0024  mov      w1, wzr
L0025  ldr      x2, [x8]
L0026  bl       ext_00039
L0027  cbz      x0, L0039
L0028  ldr      x8, [x0, #0x188]
L0029  cbz      x8, L0039
L0030  ldr      x8, [x8, #0x28]
L0031  cbz      x8, L0039
L0032  ldr      w8, [x8, #0x1ec]
L0033  add      w20, w8, w20
L0034  ldr      w8, [x19, #0xb4]
L0035  ldp      x19, x30, [sp, #0x10]
L0036  add      w0, w8, w20
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 101512  BattlePlayer::GetPrivilegeSkillCnt()
L0000  ldr      w0, [x0, #0xb4]
L0001  ret

; 101513  BattlePlayer::get_RerandSkillCnt()
L0000  ldr      w0, [x0, #0xb8]
L0001  ret

; 101514  BattlePlayer::set_RerandSkillCnt(value)
L0000  str      w1, [x0, #0xb8]
L0001  ret

; 101515  BattlePlayer::get_AdRerandSkillCnt()
L0000  ldr      w0, [x0, #0xbc]
L0001  ret

; 101516  BattlePlayer::set_AdRerandSkillCnt(value)
L0000  str      w1, [x0, #0xbc]
L0001  ret

; 101517  BattlePlayer::set_MaxReliveNum(value)
L0000  str      w1, [x0, #0xc0]
L0001  ret

; 101518  BattlePlayer::get_TaskEventData()
L0000  ldr      x0, [x0, #0xc8]
L0001  ret

; 101519  BattlePlayer::.ctor(ownBattle)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x27, ext_00191
L0007  adrp     x26, ext_00202
L0008  adrp     x25, ext_00202
L0009  adrp     x24, ext_00202
L0010  adrp     x23, ext_00001
L0011  adrp     x22, ext_00001
L0012  ldr      x27, [x27, #0xee8]
L0013  ldrb     w8, [x21, #0x978]
L0014  ldr      x26, [x26, #0x58]
L0015  ldr      x25, [x25, #0x50]
L0016  ldr      x24, [x24, #0x250]
L0017  ldr      x23, [x23, #0xa70]
L0018  ldr      x22, [x22, #0xe28]
L0019  mov      x20, x1
L0020  mov      x19, x0
L0021  tbnz     w8, #0, L0042
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xee8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xe28]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0x50]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0x58]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xa70]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00202
L0038  ldr      x0, [x0, #0x250]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x21, #0x978]
L0042  ldr      x0, [x27]
L0043  bl       ext_00004
L0044  mov      x1, xzr
L0045  mov      x21, x0
L0046  bl       BattleGlobalEvent::.ctor
L0047  str      x21, [x19, #0x90]
L0048  ldr      x0, [x26]
L0049  bl       ext_00004
L0050  ldr      x1, [x25]
L0051  mov      x21, x0
L0052  bl       ext_00055
L0053  str      x21, [x19, #0xa0]
L0054  ldr      x0, [x24]
L0055  bl       ext_00004
L0056  mov      x1, xzr
L0057  mov      x21, x0
L0058  bl       ext_00015
L0059  mov      w8, #2
L0060  str      x21, [x19, #0xc8]
L0061  str      w8, [x19, #0xe0]
L0062  ldr      x0, [x23]
L0063  bl       ext_00004
L0064  ldr      x1, [x22]
L0065  mov      x21, x0
L0066  bl       ext_00107
L0067  mov      x0, x19
L0068  mov      x1, xzr
L0069  str      x21, [x19, #0xe8]
L0070  bl       ext_00015
L0071  str      x20, [x19, #0x10]
L0072  str      wzr, [x19, #0x7c]
L0073  ldp      x19, x30, [sp, #0x40]
L0074  ldp      x21, x20, [sp, #0x30]
L0075  ldp      x23, x22, [sp, #0x20]
L0076  ldp      x25, x24, [sp, #0x10]
L0077  ldp      x27, x26, [sp], #0x50
L0078  ret

; 101520  BattlePlayer::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101521  BattlePlayer::get_HeroMgr()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 101522  BattlePlayer::get_WarPartnerMgr()
L0000  ldr      x0, [x0, #0x30]
L0001  ret

; 101523  BattlePlayer::get_WarSoulMgr()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 101524  BattlePlayer::get_DoorMgr()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101525  BattlePlayer::Init(param, side)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x979]
L0006  mov      w21, w2
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0048
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x258]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x260]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x268]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x270]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x278]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x280]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0x288]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xf00]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00202
L0035  ldr      x0, [x0, #0x290]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00202
L0038  ldr      x0, [x0, #0x298]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00202
L0041  ldr      x0, [x0, #0x2a0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00202
L0044  ldr      x0, [x0, #0x2a8]
L0045  bl       ext_00002
L0046  mov      w8, #1
L0047  strb     w8, [x22, #0x979]
L0048  str      x20, [x19, #0xd8]
L0049  cbz      x20, L0224
L0050  ldr      x8, [x20, #0x10]
L0051  adrp     x9, ext_00202
L0052  str      x8, [x19, #0x18]
L0053  ldr      w8, [x20, #0x18]
L0054  str      w8, [x19, #0x20]
L0055  ldr      w8, [x20, #0x2c]
L0056  ldr      x9, [x9, #0x268]
L0057  str      w21, [x19, #0x24]
L0058  str      w8, [x19, #0x98]
L0059  ldr      x0, [x9]
L0060  bl       ext_00004
L0061  mov      x1, x19
L0062  mov      x2, xzr
L0063  mov      x21, x0
L0064  bl       BattleHeroMgr::.ctor
L0065  str      x21, [x19, #0x28]
L0066  cbz      x21, L0224
L0067  adrp     x22, ext_00202
L0068  ldr      x22, [x22, #0x280]
L0069  mov      x0, x21
L0070  mov      x1, x20
L0071  mov      x2, xzr
L0072  bl       BattleHeroMgr::Init
L0073  ldr      x0, [x22]
L0074  bl       ext_00004
L0075  mov      x1, x19
L0076  mov      x2, xzr
L0077  mov      x21, x0
L0078  bl       BattleWarPartnerMgr::.ctor
L0079  str      x21, [x19, #0x30]
L0080  cbz      x21, L0224
L0081  adrp     x22, ext_00202
L0082  ldr      x22, [x22, #0x288]
L0083  mov      x0, x21
L0084  mov      x1, x20
L0085  mov      x2, xzr
L0086  bl       BattleWarPartnerMgr::Init
L0087  ldr      x0, [x22]
L0088  bl       ext_00004
L0089  mov      x1, x19
L0090  mov      x2, xzr
L0091  mov      x21, x0
L0092  bl       BattleWarSoulMgr::.ctor
L0093  str      x21, [x19, #0x38]
L0094  cbz      x21, L0224
L0095  adrp     x22, ext_00202
L0096  ldr      x22, [x22, #0x258]
L0097  mov      x0, x21
L0098  mov      x1, x20
L0099  mov      x2, xzr
L0100  bl       BattleWarSoulMgr::Init
L0101  ldr      x0, [x22]
L0102  bl       ext_00004
L0103  mov      x1, x19
L0104  mov      x2, xzr
L0105  mov      x21, x0
L0106  bl       BattleDoorMgr::.ctor
L0107  str      x21, [x19, #0x40]
L0108  cbz      x21, L0224
L0109  adrp     x22, ext_00202
L0110  ldr      x22, [x22, #0x260]
L0111  mov      x0, x21
L0112  mov      x1, x20
L0113  mov      x2, xzr
L0114  bl       BattleDoorMgr::Init
L0115  ldr      x0, [x22]
L0116  bl       ext_00004
L0117  mov      x1, x19
L0118  mov      x2, xzr
L0119  mov      x21, x0
L0120  bl       BattleDropItemMgr::.ctor
L0121  str      x21, [x19, #0x48]
L0122  cbz      x21, L0224
L0123  adrp     x22, ext_00202
L0124  adrp     x23, ext_00202
L0125  adrp     x24, ext_00202
L0126  ldr      x22, [x22, #0x2a8]
L0127  ldr      x23, [x23, #0x290]
L0128  ldr      x24, [x24, #0x270]
L0129  mov      x0, x21
L0130  mov      x1, x20
L0131  mov      x2, xzr
L0132  bl       BattleDropItemMgr::Init
L0133  ldr      x0, [x22]
L0134  bl       ext_00004
L0135  mov      x1, x19
L0136  mov      x2, xzr
L0137  mov      x21, x0
L0138  bl       RandomSkillCtrl::.ctor
L0139  str      x21, [x19, #0x50]
L0140  ldr      x0, [x23]
L0141  bl       ext_00004
L0142  mov      x1, x19
L0143  mov      x21, x0
L0144  bl       GamePlaySkillCtrl::.ctor
L0145  str      x21, [x19, #0x58]
L0146  ldr      x0, [x24]
L0147  bl       ext_00004
L0148  mov      x1, xzr
L0149  mov      x21, x0
L0150  bl       ext_00015
L0151  str      x21, [x19, #0x60]
L0152  cbz      x21, L0224
L0153  adrp     x22, ext_00202
L0154  ldr      x22, [x22, #0x278]
L0155  mov      x0, x21
L0156  mov      x1, x20
L0157  mov      x2, x19
L0158  bl       BattlePlayerAttrData::Init
L0159  ldr      x0, [x22]
L0160  bl       ext_00004
L0161  mov      x21, x0
L0162  bl       BattlePlayerBootyData::.ctor
L0163  ldr      x8, [x19, #0x10]
L0164  str      x21, [x19, #0x68]
L0165  cbz      x8, L0224
L0166  cbz      x21, L0224
L0167  ldr      x2, [x8, #0x10]
L0168  mov      x0, x21
L0169  bl       BattlePlayerBootyData::Init
L0170  ldr      x8, [x19, #0x10]
L0171  cbz      x8, L0224
L0172  ldr      x8, [x8, #0x10]
L0173  cbz      x8, L0224
L0174  ldr      x8, [x8, #0x78]
L0175  cbz      x8, L0224
L0176  ldr      w9, [x20, #0xb0]
L0177  adrp     x10, ext_00191
L0178  ldr      x10, [x10, #0xf00]
L0179  ldr      x21, [x8, #0x60]
L0180  str      w9, [x19, #0x74]
L0181  ldr      x0, [x10]
L0182  bl       ext_00030
L0183  cbz      x0, L0224
L0184  ldr      w1, [x19, #0x74]
L0185  mov      x2, xzr
L0186  bl       LevelCfgMgr::GetChapterNum
L0187  str      w0, [x19, #0x78]
L0188  str      wzr, [x19, #0xac]
L0189  add      x8, x20, #0x104
L0190  ldr      x8, [x8]
L0191  str      x8, [x19, #0xb0]
L0192  cbz      x21, L0195
L0193  ldr      w8, [x21, #0x68]
L0194  str      w8, [x19, #0xc0]
L0195  ldr      x0, [x20, #0x78]
L0196  cbz      x0, L0224
L0197  adrp     x23, ext_00202
L0198  ldr      x23, [x23, #0x2a0]
L0199  mov      w21, wzr
L0200  ldr      w8, [x0, #0x18]
L0201  cmp      w21, w8
L0202  b.ge     L0215
L0203  ldr      x2, [x23]
L0204  ldr      x22, [x19, #0x58]
L0205  mov      w1, w21
L0206  bl       ext_00039
L0207  cbz      x22, L0224
L0208  mov      x1, x0
L0209  mov      x0, x22
L0210  bl       GamePlaySkillCtrl::SelectSkill
L0211  ldr      x0, [x20, #0x78]
L0212  add      w21, w21, #1
L0213  cbnz     x0, L0200
L0214  b        L0224
L0215  ldr      x8, [x20, #0x110]
L0216  cbz      x8, L0224
L0217  ldrb     w8, [x8, #0x10]
L0218  strb     w8, [x19, #0x9c]
L0219  ldp      x19, x30, [sp, #0x30]
L0220  ldp      x21, x20, [sp, #0x20]
L0221  ldp      x23, x22, [sp, #0x10]
L0222  ldr      x24, [sp], #0x40
L0223  ret
L0224  bl       ext_00011

; 101526  BattlePlayer::Destroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w1, wzr
L0003  mov      x19, x0
L0004  str      wzr, [x0, #0x20]
L0005  str      xzr, [x0, #0xa8]
L0006  str      wzr, [x0, #0xb0]
L0007  bl       BattlePlayer::set_SmallGameCurrencyCount
L0008  ldr      x0, [x19, #0x58]
L0009  cbz      x0, L0049
L0010  bl       GamePlaySkillCtrl::Destroy
L0011  ldr      x0, [x19, #0x28]
L0012  cbz      x0, L0049
L0013  mov      x1, xzr
L0014  bl       BattleHeroMgr::Destroy
L0015  ldr      x0, [x19, #0x30]
L0016  cbz      x0, L0049
L0017  mov      x1, xzr
L0018  bl       BattleWarPartnerMgr::Destroy
L0019  ldr      x0, [x19, #0x38]
L0020  cbz      x0, L0049
L0021  mov      x1, xzr
L0022  bl       BattleWarSoulMgr::Destroy
L0023  ldr      x0, [x19, #0x40]
L0024  cbz      x0, L0049
L0025  mov      x1, xzr
L0026  bl       BattleDoorMgr::Destroy
L0027  ldr      x0, [x19, #0x48]
L0028  cbz      x0, L0049
L0029  mov      x1, xzr
L0030  bl       BattleDropItemMgr::DestroyAll
L0031  mov      x20, x19
L0032  ldr      x0, [x20, #0x88]!
L0033  mov      x1, xzr
L0034  bl       FTimer::IsNull
L0035  tbnz     w0, #0, L0046
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0049
L0038  ldr      x8, [x8, #0x10]
L0039  cbz      x8, L0049
L0040  ldr      x0, [x8, #0x58]
L0041  cbz      x0, L0049
L0042  mov      x1, x20
L0043  mov      x2, xzr
L0044  bl       FTimerMgr::DestroyTimer
L0045  str      xzr, [x20]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x20, [sp], #0x20
L0048  ret
L0049  bl       ext_00011

; 101527  BattlePlayer::Update()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x28]
L0003  cbz      x0, L0015
L0004  mov      x1, xzr
L0005  bl       BattleHeroMgr::Update
L0006  ldr      x0, [x19, #0x50]
L0007  cbz      x0, L0015
L0008  mov      x1, xzr
L0009  bl       RandomSkillCtrl::Update
L0010  ldr      x0, [x19, #0x48]
L0011  cbz      x0, L0015
L0012  mov      x1, xzr
L0013  ldp      x19, x30, [sp], #0x10
L0014  b        BattleDropItemMgr::OnUpdate
L0015  bl       ext_00011

; 101528  BattlePlayer::GetHeroList()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101529  BattlePlayer::GetAllSelectSkillId(result)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x58]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        GamePlaySkillCtrl::GetAllSelectSkillId
L0005  bl       ext_00011

; 101530  BattlePlayer::GetCurSelectSkillId()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x58]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x48]
L0004  cbz      x8, L0007
L0005  ldr      w0, [x8, #0x10]
L0006  b        L0008
L0007  mov      w0, wzr
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011

; 101531  BattlePlayer::CheckAndSelectSkill(gid, skillIdx, skillIdx2)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x97a]
L0005  mov      w21, w3
L0006  mov      w22, w2
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x388]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x97a]
L0015  mov      x0, x19
L0016  mov      w1, w20
L0017  mov      w2, w22
L0018  bl       BattlePlayer::CheckAndSelectSkill
L0019  mov      x0, x19
L0020  mov      w1, w20
L0021  mov      w2, w21
L0022  bl       BattlePlayer::CheckAndSelectSkill
L0023  ldr      x0, [x19, #0x50]
L0024  cbz      x0, L0048
L0025  mov      w1, w20
L0026  mov      x2, xzr
L0027  bl       RandomSkillCtrl::RemoveSkillGid
L0028  ldr      x8, [x19, #0x50]
L0029  cbz      x8, L0048
L0030  mov      w9, #1
L0031  strb     w9, [x8, #0x98]
L0032  ldr      x0, [x19, #0x48]
L0033  cbz      x0, L0048
L0034  ldr      x8, [x0, #0x20]
L0035  cbz      x8, L0048
L0036  ldr      w8, [x8, #0x18]
L0037  cmp      w8, #1
L0038  b.lt     L0044
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      x1, xzr
L0042  ldp      x23, x22, [sp], #0x30
L0043  b        BattleDropItemMgr::ClearAllScrollWhenMax
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldp      x23, x22, [sp], #0x30
L0047  ret
L0048  bl       ext_00011

; 101532  BattlePlayer::CheckAndSelectSkill(gid, skillIdx)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x97b]
L0005  mov      w20, w2
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xb0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xa58]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x2a0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x390]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xb58]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x22, #0x97b]
L0026  tbnz     w20, #0x1f, L0241
L0027  ldr      x0, [x19, #0x50]
L0028  cbz      x0, L0240
L0029  mov      w1, w21
L0030  mov      w2, w20
L0031  mov      x3, xzr
L0032  bl       RandomSkillCtrl::CheckAndRmvSkill
L0033  cbz      x0, L0241
L0034  ldrb     w8, [x0, #0x14]
L0035  adrp     x23, ext_00202
L0036  ldr      x23, [x23, #0x2a0]
L0037  mov      x21, x0
L0038  sub      w9, w8, #1
L0039  cmp      w9, #1
L0040  b.hi     L0048
L0041  ldr      x0, [x21, #0x18]
L0042  cbz      x0, L0240
L0043  ldr      x2, [x23]
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  cbz      x0, L0240
L0047  ldrb     w8, [x0, #0x10]
L0048  sub      w8, w8, #1
L0049  cmp      w8, #3
L0050  b.hi     L0241
L0051  adrp     x9, ext_00114
L0052  add      x9, x9, #0x7d5
L0053  adr      x10, L0057
L0054  ldrb     w11, [x9, x8]
L0055  add      x10, x10, x11, lsl #2
L0056  br       x10
L0057  ldr      x0, [x21, #0x18]
L0058  cbz      x0, L0240
L0059  ldr      x2, [x23]
L0060  ldr      x22, [x19, #0x28]
L0061  mov      w1, w20
L0062  bl       ext_00039
L0063  cbz      x0, L0240
L0064  cbz      x22, L0240
L0065  ldr      w1, [x0, #0x14]
L0066  mov      x0, x22
L0067  mov      x2, xzr
L0068  bl       BattleHeroMgr::GetHeroEntityByHeroID
L0069  mov      x1, xzr
L0070  mov      x2, xzr
L0071  bl       ActorEntity::op_Equality
L0072  ldr      x8, [x21, #0x18]
L0073  cbz      x8, L0240
L0074  ldr      x2, [x23]
L0075  ldr      x21, [x19, #0x28]
L0076  mov      w22, w0
L0077  mov      x0, x8
L0078  mov      w1, w20
L0079  bl       ext_00039
L0080  cbz      x0, L0240
L0081  cbz      x21, L0240
L0082  ldr      w1, [x0, #0x14]
L0083  mov      x0, x21
L0084  mov      x2, xzr
L0085  tbz      w22, #0, L0185
L0086  ldp      x19, x30, [sp, #0x20]
L0087  ldp      x21, x20, [sp, #0x10]
L0088  ldp      x23, x22, [sp], #0x30
L0089  b        BattleHeroMgr::OnSelectHero
L0090  ldr      x0, [x19, #0x28]
L0091  cbz      x0, L0240
L0092  ldr      w1, [x21, #0x28]
L0093  ldp      x19, x30, [sp, #0x20]
L0094  ldp      x21, x20, [sp, #0x10]
L0095  mov      x2, xzr
L0096  ldp      x23, x22, [sp], #0x30
L0097  b        BattleHeroMgr::ChangeHero
L0098  ldr      x0, [x21, #0x18]
L0099  cbz      x0, L0240
L0100  ldr      x2, [x23]
L0101  ldr      x22, [x19, #0x58]
L0102  mov      w1, w20
L0103  bl       ext_00039
L0104  cbz      x22, L0240
L0105  mov      x1, x0
L0106  mov      x0, x22
L0107  bl       GamePlaySkillCtrl::SelectSkill
L0108  ldr      x8, [x19, #0x10]
L0109  cbz      x8, L0240
L0110  ldr      x8, [x8, #0x10]
L0111  cbz      x8, L0240
L0112  ldr      x8, [x8, #0x78]
L0113  cbz      x8, L0240
L0114  ldr      x9, [x8, #0x60]
L0115  cbz      x9, L0186
L0116  ldrb     w9, [x9, #0x20]
L0117  cmp      w9, #0x1a
L0118  b.ne     L0186
L0119  adrp     x9, ext_00191
L0120  ldr      x9, [x9, #0xb58]
L0121  ldr      x10, [x8]
L0122  ldr      x9, [x9]
L0123  ldrb     w12, [x10, #0x130]
L0124  ldrb     w11, [x9, #0x130]
L0125  cmp      w12, w11
L0126  b.lo     L0186
L0127  ldr      x10, [x10, #0xc8]
L0128  add      x10, x10, x11, lsl #3
L0129  ldur     x10, [x10, #-8]
L0130  cmp      x10, x9
L0131  b.ne     L0186
L0132  ldr      x0, [x21, #0x18]
L0133  cbz      x0, L0240
L0134  ldr      x2, [x23]
L0135  ldr      x21, [x8, #0xa8]
L0136  mov      w1, w20
L0137  bl       ext_00039
L0138  cbz      x0, L0240
L0139  cbz      x21, L0240
L0140  ldr      w1, [x0, #0x14]
L0141  mov      x0, x21
L0142  mov      x2, xzr
L0143  bl       TeachLevelHelper::CheckGetSkillTeachTask
L0144  b        L0186
L0145  ldr      x0, [x21, #0x20]
L0146  cbz      x0, L0240
L0147  adrp     x8, ext_00202
L0148  ldr      x8, [x8, #0x390]
L0149  adrp     x21, ext_00202
L0150  mov      w1, w20
L0151  ldr      x2, [x8]
L0152  ldr      x21, [x21, #0xb0]
L0153  bl       ext_00039
L0154  ldr      x8, [x21]
L0155  mov      x21, x0
L0156  mov      x0, x8
L0157  bl       ext_00030
L0158  cbz      x21, L0240
L0159  cbz      x0, L0240
L0160  ldp      w1, w2, [x21, #0x10]
L0161  mov      x3, xzr
L0162  bl       DropItemConfigMgr::GetBattleRougeConfig
L0163  cbz      x0, L0241
L0164  mov      x20, x0
L0165  ldr      x0, [x19, #0xe8]
L0166  cbz      x0, L0240
L0167  adrp     x22, ext_00001
L0168  ldr      x22, [x22, #0xa58]
L0169  ldr      w10, [x0, #0x1c]
L0170  ldr      w1, [x21, #0x10]
L0171  ldr      x8, [x0, #0x10]
L0172  ldr      x9, [x22]
L0173  add      w10, w10, #1
L0174  str      w10, [x0, #0x1c]
L0175  cbz      x8, L0240
L0176  ldrsw    x10, [x0, #0x18]
L0177  ldr      w11, [x8, #0x18]
L0178  cmp      w10, w11
L0179  b.hs     L0193
L0180  add      w9, w10, #1
L0181  add      x8, x8, x10, lsl #2
L0182  str      w9, [x0, #0x18]
L0183  str      w1, [x8, #0x20]
L0184  b        L0199
L0185  bl       BattleHeroMgr::OnUpgradeHero
L0186  ldr      x0, [x19, #0x30]
L0187  cbz      x0, L0240
L0188  ldp      x19, x30, [sp, #0x20]
L0189  ldp      x21, x20, [sp, #0x10]
L0190  mov      x1, xzr
L0191  ldp      x23, x22, [sp], #0x30
L0192  b        BattleWarPartnerMgr::OnUpgradeWarPartner
L0193  ldr      x8, [x9, #0x20]
L0194  ldr      x8, [x8, #0xc0]
L0195  ldr      x2, [x8, #0x70]
L0196  bl       ext_00037
L0197  ldr      x0, [x19, #0xe8]
L0198  cbz      x0, L0240
L0199  ldr      w10, [x0, #0x1c]
L0200  ldr      w1, [x21, #0x14]
L0201  ldr      x8, [x0, #0x10]
L0202  ldr      x9, [x22]
L0203  add      w10, w10, #1
L0204  str      w10, [x0, #0x1c]
L0205  cbz      x8, L0240
L0206  ldrsw    x10, [x0, #0x18]
L0207  ldr      w11, [x8, #0x18]
L0208  cmp      w10, w11
L0209  b.hs     L0215
L0210  add      w9, w10, #1
L0211  add      x8, x8, x10, lsl #2
L0212  str      w9, [x0, #0x18]
L0213  str      w1, [x8, #0x20]
L0214  b        L0219
L0215  ldr      x8, [x9, #0x20]
L0216  ldr      x8, [x8, #0xc0]
L0217  ldr      x2, [x8, #0x70]
L0218  bl       ext_00037
L0219  ldr      x8, [x20, #0x18]
L0220  cbz      x8, L0240
L0221  mov      x21, xzr
L0222  ldr      w9, [x8, #0x18]
L0223  cmp      x21, w9, sxtw
L0224  b.ge     L0241
L0225  cmp      x21, x9
L0226  b.hs     L0245
L0227  ldr      x9, [x19, #0x10]
L0228  cbz      x9, L0240
L0229  ldr      x9, [x9, #0x10]
L0230  cbz      x9, L0240
L0231  ldr      x9, [x9, #0x78]
L0232  cbz      x9, L0240
L0233  add      x8, x8, x21, lsl #2
L0234  ldr      w1, [x8, #0x20]
L0235  mov      x2, x19
L0236  bl       BattleLevelLogic::AddPlaySkillCfg
L0237  ldr      x8, [x20, #0x18]
L0238  add      x21, x21, #1
L0239  cbnz     x8, L0222
L0240  bl       ext_00011
L0241  ldp      x19, x30, [sp, #0x20]
L0242  ldp      x21, x20, [sp, #0x10]
L0243  ldp      x23, x22, [sp], #0x30
L0244  ret
L0245  bl       ext_00012

; 101533  BattlePlayer::CheckAndLearnAllSkill(gid)
L0000  ret

; 101534  BattlePlayer::GetAllSelectSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x58]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        GamePlaySkillCtrl::GetAllSelectedSkillCnt
L0005  bl       ext_00011

; 101535  BattlePlayer::GetAllSelectJueSkill()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x58]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        GamePlaySkillCtrl::GetAllSelectedJueSkillCnt
L0005  bl       ext_00011

; 101536  BattlePlayer::GetSFETorchCountDownTime(remainTime, totalTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x97c]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x30]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x97c]
L0017  ldr      x0, [x21, #0x58]
L0018  cbz      x0, L0062
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0x698]
L0021  mov      w1, #0x14
L0022  bl       GamePlaySkillCtrl::GetGamePlayGongFa
L0023  cbz      x0, L0038
L0024  adrp     x8, ext_00202
L0025  ldr      x8, [x8, #0x30]
L0026  ldr      x9, [x0]
L0027  mov      x21, x0
L0028  ldr      x8, [x8]
L0029  ldrb     w11, [x9, #0x130]
L0030  ldrb     w10, [x8, #0x130]
L0031  cmp      w11, w10
L0032  b.lo     L0038
L0033  ldr      x9, [x9, #0xc8]
L0034  add      x9, x9, x10, lsl #3
L0035  ldur     x9, [x9, #-8]
L0036  cmp      x9, x8
L0037  b.eq     L0054
L0038  ldr      x0, [x22]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x22]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x8, [x8, #0x30]
L0045  str      x8, [x20]
L0046  ldr      x8, [x22]
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x0, [x8, #0x18]
L0049  str      x0, [x19]
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldr      x22, [sp], #0x30
L0053  ret
L0054  mov      x0, x21
L0055  mov      x1, xzr
L0056  bl       SFECountDownReduceTorch::get_CountDownTime
L0057  str      x0, [x20]
L0058  mov      x0, x21
L0059  mov      x1, xzr
L0060  bl       SFECountDownReduceTorch::get_TotalCountDownTime
L0061  b        L0049
L0062  bl       ext_00011

; 101537  BattlePlayer::GetExtraGongFaId(parentId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x58]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        GamePlaySkillCtrl::GetExtraGongFaId
L0005  bl       ext_00011

; 101538  BattlePlayer::GetAllSelectBuff()
L0000  ldr      x0, [x0, #0xe8]
L0001  ret

; 101539  BattlePlayer::GMSeeGPSkill(sb)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x97d]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x368]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x370]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x97d]
L0016  ldr      x8, [x20, #0x58]
L0017  cbz      x8, L0052
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0x370]
L0020  mov      w21, wzr
L0021  ldr      x0, [x8, #0x40]
L0022  cbz      x0, L0052
L0023  ldr      w8, [x0, #0x18]
L0024  cmp      w21, w8
L0025  b.ge     L0044
L0026  ldr      x2, [x22]
L0027  mov      w1, w21
L0028  bl       ext_00039
L0029  cbz      x0, L0052
L0030  ldr      x8, [x0, #0x18]
L0031  cbz      x8, L0052
L0032  add      x0, x8, #0x10
L0033  mov      x1, xzr
L0034  bl       ext_00066
L0035  cbz      x19, L0052
L0036  mov      x1, x0
L0037  mov      x0, x19
L0038  mov      x2, xzr
L0039  bl       ext_00273
L0040  ldr      x8, [x20, #0x58]
L0041  add      w21, w21, #1
L0042  cbnz     x8, L0021
L0043  b        L0052
L0044  cbz      x19, L0052
L0045  ldr      x8, [x19]
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldp      x2, x1, [x8, #0x168]
L0050  ldr      x22, [sp], #0x30
L0051  br       x2
L0052  bl       ext_00011

; 101540  BattlePlayer::UseAdRedRandSkill()
L0000  ldr      w8, [x0, #0xbc]
L0001  add      w8, w8, #1
L0002  str      w8, [x0, #0xbc]
L0003  ret

; 101541  BattlePlayer::GetAdReRandSkillCnt()
L0000  ldr      w0, [x0, #0xbc]
L0001  ret

; 101542  BattlePlayer::GetSkillRandomSelectType()
L0000  ldr      x8, [x0, #0x50]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x9c]
L0003  ret
L0004  mov      w0, #1
L0005  ret

; 101543  BattlePlayer::GetOneStateSkillId(preSkillGroupID, bindID)
L0000  ldr      x0, [x0, #0x50]
L0001  cbz      x0, L0004
L0002  mov      x3, xzr
L0003  b        RandomSkillCtrl::GetOneStateSkillId
L0004  ret

; 101544  BattlePlayer::GetTwoStateSkillId(preSkillGroupID, bindID)
L0000  ldr      x0, [x0, #0x50]
L0001  cbz      x0, L0004
L0002  mov      x3, xzr
L0003  b        RandomSkillCtrl::GetTwoStateSkillId
L0004  ret

; 101545  BattlePlayer::GetSkillGroupIDBySkillID(skillID)
L0000  ldr      x0, [x0, #0x50]
L0001  cbz      x0, L0004
L0002  mov      x2, xzr
L0003  b        RandomSkillCtrl::GetGroupIDBySkillID
L0004  ret

; 101546  BattlePlayer::GetStarReliveNum()
L0000  ldr      x8, [x0, #0xd8]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x24]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101547  BattlePlayer::GetCurHeroRunData(heroId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattleHeroMgr::GetHeroRunData
L0006  bl       ext_00011

; 101548  BattlePlayer::GetDamage(heroId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattleHeroMgr::GetDamage
L0006  bl       ext_00011

; 101549  BattlePlayer::GetRecoverHp(heroId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattleHeroMgr::GetRecoverHp
L0006  bl       ext_00011

; 101550  BattlePlayer::GetRecoverShield(heroId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattleHeroMgr::GetRecoverShield
L0006  bl       ext_00011

; 101551  BattlePlayer::GetDamageTaken(heroId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattleHeroMgr::GetDamageTaken
L0006  bl       ext_00011

; 101552  BattlePlayer::GetTotalDamage()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0x97e]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x97e]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0039
L0014  mov      x1, xzr
L0015  bl       BattleHeroMgr::GetTotalDamage
L0016  mov      x19, x0
L0017  ldr      x0, [x20, #0x30]
L0018  cbz      x0, L0039
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0xa50]
L0021  mov      x20, x1
L0022  mov      x1, xzr
L0023  bl       BattleWarPartnerMgr::GetTotalDamage
L0024  mov      x21, x0
L0025  ldr      x0, [x22]
L0026  mov      x22, x1
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x19
L0031  mov      x1, x20
L0032  mov      x2, x21
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  mov      x3, x22
L0036  mov      x4, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        Int128::op_Addition
L0039  bl       ext_00011

; 101553  BattlePlayer::GetTotalRecoverHp()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0x97f]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x97f]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0039
L0014  mov      x1, xzr
L0015  bl       BattleHeroMgr::GetTotalRecoverHp
L0016  mov      x19, x0
L0017  ldr      x0, [x20, #0x30]
L0018  cbz      x0, L0039
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0xa50]
L0021  mov      x20, x1
L0022  mov      x1, xzr
L0023  bl       BattleWarPartnerMgr::GetTotalRecoverHp
L0024  mov      x21, x0
L0025  ldr      x0, [x22]
L0026  mov      x22, x1
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x19
L0031  mov      x1, x20
L0032  mov      x2, x21
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  mov      x3, x22
L0036  mov      x4, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        Int128::op_Addition
L0039  bl       ext_00011

; 101554  BattlePlayer::GetTotalRecoverShield()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0x980]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x980]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0039
L0014  mov      x1, xzr
L0015  bl       BattleHeroMgr::GetTotalRecoverShield
L0016  mov      x19, x0
L0017  ldr      x0, [x20, #0x30]
L0018  cbz      x0, L0039
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0xa50]
L0021  mov      x20, x1
L0022  mov      x1, xzr
L0023  bl       BattleWarPartnerMgr::GetTotalRecoverShield
L0024  mov      x21, x0
L0025  ldr      x0, [x22]
L0026  mov      x22, x1
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x19
L0031  mov      x1, x20
L0032  mov      x2, x21
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  mov      x3, x22
L0036  mov      x4, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        Int128::op_Addition
L0039  bl       ext_00011

; 101555  BattlePlayer::GetTotalDamageTaken()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0x981]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x981]
L0012  ldr      x0, [x20, #0x28]
L0013  cbz      x0, L0039
L0014  mov      x1, xzr
L0015  bl       BattleHeroMgr::GetTotalDamageTaken
L0016  mov      x19, x0
L0017  ldr      x0, [x20, #0x30]
L0018  cbz      x0, L0039
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0xa50]
L0021  mov      x20, x1
L0022  mov      x1, xzr
L0023  bl       BattleWarPartnerMgr::GetTotalDamageTaken
L0024  mov      x21, x0
L0025  ldr      x0, [x22]
L0026  mov      x22, x1
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x19
L0031  mov      x1, x20
L0032  mov      x2, x21
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  mov      x3, x22
L0036  mov      x4, xzr
L0037  ldr      x22, [sp], #0x30
L0038  b        Int128::op_Addition
L0039  bl       ext_00011

; 101556  BattlePlayer::GetCacheRandomSkillDataDic()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x50]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x20]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101557  BattlePlayer::GetPlayerRandomSkillLib()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0x982]
L0007  ldr      x22, [x22, #0xa70]
L0008  ldr      x20, [x20, #0xe28]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa58]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xe28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xb8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xc0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xa70]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0x982]
L0028  ldr      x0, [x22]
L0029  bl       ext_00004
L0030  ldr      x1, [x20]
L0031  mov      x20, x0
L0032  bl       ext_00107
L0033  ldr      x8, [x19, #0x50]
L0034  cbz      x8, L0074
L0035  adrp     x22, ext_00202
L0036  adrp     x23, ext_00001
L0037  ldr      x22, [x22, #0xc0]
L0038  ldr      x23, [x23, #0xa58]
L0039  mov      w21, wzr
L0040  ldr      x0, [x8, #0x40]
L0041  cbz      x0, L0074
L0042  ldr      w8, [x0, #0x18]
L0043  cmp      w21, w8
L0044  b.ge     L0075
L0045  ldr      x2, [x22]
L0046  mov      w1, w21
L0047  bl       ext_00039
L0048  cbz      x0, L0074
L0049  cbz      x20, L0074
L0050  ldr      w10, [x20, #0x1c]
L0051  ldr      w1, [x0, #0x28]
L0052  ldr      x8, [x20, #0x10]
L0053  ldr      x9, [x23]
L0054  add      w10, w10, #1
L0055  str      w10, [x20, #0x1c]
L0056  cbz      x8, L0074
L0057  ldrsw    x10, [x20, #0x18]
L0058  ldr      w11, [x8, #0x18]
L0059  cmp      w10, w11
L0060  b.hs     L0066
L0061  add      w9, w10, #1
L0062  add      x8, x8, x10, lsl #2
L0063  str      w9, [x20, #0x18]
L0064  str      w1, [x8, #0x20]
L0065  b        L0071
L0066  ldr      x8, [x9, #0x20]
L0067  mov      x0, x20
L0068  ldr      x8, [x8, #0xc0]
L0069  ldr      x2, [x8, #0x70]
L0070  bl       ext_00037
L0071  ldr      x8, [x19, #0x50]
L0072  add      w21, w21, #1
L0073  cbnz     x8, L0040
L0074  bl       ext_00011
L0075  mov      x0, x20
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldp      x23, x22, [sp], #0x30
L0079  ret

; 101558  BattlePlayer::GetPlayerRandomJueSkillLib()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00001
L0006  ldrb     w8, [x21, #0x983]
L0007  ldr      x22, [x22, #0xa70]
L0008  ldr      x20, [x20, #0xe28]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xd78]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xe28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa70]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x983]
L0022  ldr      x0, [x22]
L0023  bl       ext_00004
L0024  ldr      x1, [x20]
L0025  mov      x20, x0
L0026  bl       ext_00107
L0027  ldr      x8, [x19, #0xd8]
L0028  cbz      x8, L0041
L0029  cbz      x20, L0041
L0030  adrp     x9, ext_00191
L0031  ldr      x9, [x9, #0xd78]
L0032  ldr      x1, [x8, #0x98]
L0033  mov      x0, x20
L0034  ldr      x2, [x9]
L0035  bl       ext_00445
L0036  mov      x0, x20
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret
L0041  bl       ext_00011

; 101559  BattlePlayer::TeamSendEmoji(emojiID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00191
L0005  ldrb     w8, [x22, #0x984]
L0006  ldr      x21, [x21, #0x9b8]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x3d0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0x9b8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x984]
L0018  ldr      x0, [x21]
L0019  adrp     x21, ext_00202
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x21, [x21, #0x3d0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldr      x1, [x21]
L0025  mov      w0, #0x420
L0026  bl       ext_00258
L0027  cbz      x0, L0044
L0028  str      w20, [x0, #0x18]
L0029  ldr      x8, [x19, #0x18]
L0030  mov      x2, x0
L0031  str      x8, [x0, #0x10]
L0032  ldr      x8, [x19, #0x10]
L0033  cbz      x8, L0044
L0034  ldr      x0, [x8, #0x20]
L0035  cbz      x0, L0044
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  mov      w1, #0x420
L0039  mov      w3, #1
L0040  mov      w4, wzr
L0041  mov      x5, xzr
L0042  ldr      x22, [sp], #0x30
L0043  b        Entity::SendVisualEvent
L0044  bl       ext_00011
