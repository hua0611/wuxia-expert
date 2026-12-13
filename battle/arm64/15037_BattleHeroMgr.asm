; 101168  BattleHeroMgr::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x10]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        BattlePlayer::get_Context
L0006  bl       ext_00011

; 101169  BattleHeroMgr::get_HeroBaseDatas()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 101170  BattleHeroMgr::get_AllHeroBaseDatas()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x8ed]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xd08]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xd10]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xd18]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x8ed]
L0021  ldr      x8, [x19, #0x28]
L0022  cbz      x8, L0057
L0023  ldr      x9, [x19, #0x48]
L0024  cbz      x9, L0057
L0025  adrp     x10, ext_00191
L0026  ldr      x10, [x10, #0xd18]
L0027  adrp     x23, ext_00191
L0028  ldr      w21, [x8, #0x18]
L0029  ldr      w22, [x9, #0x18]
L0030  ldr      x0, [x10]
L0031  ldr      x23, [x23, #0xd10]
L0032  bl       ext_00004
L0033  ldr      x2, [x23]
L0034  add      w1, w22, w21
L0035  mov      x20, x0
L0036  bl       ext_00073
L0037  cbz      x20, L0057
L0038  adrp     x21, ext_00191
L0039  ldr      x21, [x21, #0xd08]
L0040  ldr      x1, [x19, #0x28]
L0041  mov      x0, x20
L0042  ldr      x2, [x21]
L0043  bl       ext_00155
L0044  ldr      x1, [x19, #0x48]
L0045  ldr      x2, [x21]
L0046  mov      x0, x20
L0047  bl       ext_00155
L0048  ldr      x1, [x19, #0x88]
L0049  ldr      x2, [x21]
L0050  mov      x0, x20
L0051  bl       ext_00155
L0052  mov      x0, x20
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldp      x23, x22, [sp], #0x30
L0056  ret
L0057  bl       ext_00011

; 101171  BattleHeroMgr::get_HeroList()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101172  BattleHeroMgr::get_SlaveTeamHeroDataList()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 101173  BattleHeroMgr::get_HaveSlaveTeam()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8ee]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9d8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8ee]
L0011  ldr      x8, [x19, #0x48]
L0012  cbz      x8, L0019
L0013  ldr      w8, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  cmp      w8, #0
L0016  cset     w0, gt
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 101174  BattleHeroMgr::get_SlaveTeamHeroList()
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 101175  BattleHeroMgr::get_OriginalHeroEntityList()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 101176  BattleHeroMgr::get_OriginalSlaveTeamHeroEntityList()
L0000  ldr      x0, [x0, #0x78]
L0001  ret

; 101177  BattleHeroMgr::get_AllTeamHeroList()
L0000  ldr      x0, [x0, #0x80]
L0001  ret

; 101178  BattleHeroMgr::GetThirdTeamHeroBaseData(heroId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8ef]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x8ef]
L0016  ldr      x0, [x20, #0x88]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x9e0]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x14]
L0029  cmp      w8, w19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x88]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_00011
L0035  mov      x0, xzr
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 101179  BattleHeroMgr::.ctor(ownPlayer)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  str      x1, [sp]
L0008  adrp     x21, ext_00000
L0009  adrp     x25, ext_00191
L0010  adrp     x19, ext_00191
L0011  adrp     x26, ext_00191
L0012  adrp     x28, ext_00191
L0013  adrp     x29, ext_00191
L0014  adrp     x22, ext_00001
L0015  adrp     x27, ext_00191
L0016  adrp     x24, ext_00191
L0017  adrp     x23, ext_00191
L0018  ldr      x25, [x25, #0xd18]
L0019  ldr      x19, [x19, #0xd20]
L0020  ldr      x26, [x26, #0xd10]
L0021  ldr      x28, [x28, #0xd28]
L0022  ldr      x29, [x29, #0xd30]
L0023  ldr      x22, [x22, #0xa60]
L0024  ldr      x27, [x27, #0xd38]
L0025  ldr      x24, [x24, #0xd40]
L0026  ldr      x23, [x23, #0xd48]
L0027  ldrb     w8, [x21, #0x8f0]
L0028  mov      x20, x0
L0029  tbnz     w8, #0, L0074
L0030  adrp     x0, ext_00191
L0031  ldr      x0, [x0, #0xd38]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00191
L0034  ldr      x0, [x0, #0xd50]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00191
L0037  ldr      x0, [x0, #0xd30]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00191
L0040  ldr      x0, [x0, #0xd58]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00191
L0043  ldr      x0, [x0, #0xd28]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xa60]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00001
L0049  ldr      x0, [x0, #0x698]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00001
L0052  ldr      x0, [x0, #0xe28]
L0053  bl       ext_00002
L0054  adrp     x0, ext_00191
L0055  ldr      x0, [x0, #0xd20]
L0056  bl       ext_00002
L0057  adrp     x0, ext_00191
L0058  ldr      x0, [x0, #0xd48]
L0059  bl       ext_00002
L0060  adrp     x0, ext_00191
L0061  ldr      x0, [x0, #0xd10]
L0062  bl       ext_00002
L0063  adrp     x0, ext_00191
L0064  ldr      x0, [x0, #0xd40]
L0065  bl       ext_00002
L0066  adrp     x0, ext_00191
L0067  ldr      x0, [x0, #0xd18]
L0068  bl       ext_00002
L0069  adrp     x0, ext_00001
L0070  ldr      x0, [x0, #0xa70]
L0071  bl       ext_00002
L0072  mov      w8, #1
L0073  strb     w8, [x21, #0x8f0]
L0074  ldr      x0, [x25]
L0075  bl       ext_00004
L0076  ldr      x1, [x19]
L0077  mov      x21, x0
L0078  bl       ext_00055
L0079  str      x21, [x20, #0x20]
L0080  ldr      x0, [x25]
L0081  bl       ext_00004
L0082  ldr      x2, [x26]
L0083  mov      w1, #5
L0084  mov      x21, x0
L0085  bl       ext_00073
L0086  str      x21, [x20, #0x28]
L0087  ldr      x0, [x28]
L0088  bl       ext_00004
L0089  ldr      x1, [x29]
L0090  mov      x21, x0
L0091  bl       ext_00027
L0092  str      x21, [x20, #0x30]
L0093  ldr      x0, [x22]
L0094  bl       ext_00004
L0095  ldr      x1, [x27]
L0096  mov      x21, x0
L0097  bl       ext_00444
L0098  str      x21, [x20, #0x38]
L0099  ldr      x0, [x24]
L0100  bl       ext_00004
L0101  ldr      x1, [x23]
L0102  mov      x21, x0
L0103  bl       ext_00055
L0104  str      x21, [x20, #0x40]
L0105  ldr      x0, [x25]
L0106  bl       ext_00004
L0107  ldr      x2, [x26]
L0108  mov      w1, #5
L0109  mov      x21, x0
L0110  bl       ext_00073
L0111  str      x21, [x20, #0x48]
L0112  ldr      x0, [x24]
L0113  bl       ext_00004
L0114  ldr      x1, [x23]
L0115  mov      x21, x0
L0116  bl       ext_00055
L0117  add      x0, sp, #8
L0118  mov      w1, #0xc8
L0119  mov      w2, wzr
L0120  mov      w3, wzr
L0121  mov      x4, xzr
L0122  str      x21, [x20, #0x50]
L0123  stp      xzr, xzr, [sp, #0x10]
L0124  str      xzr, [sp, #8]
L0125  bl       TSVector::.ctor
L0126  ldr      x8, [sp, #0x18]
L0127  ldur     q0, [sp, #8]
L0128  str      x8, [x20, #0x68]
L0129  stur     q0, [x20, #0x58]
L0130  ldr      x0, [x24]
L0131  bl       ext_00004
L0132  ldr      x1, [x23]
L0133  mov      x21, x0
L0134  bl       ext_00055
L0135  str      x21, [x20, #0x70]
L0136  ldr      x0, [x24]
L0137  bl       ext_00004
L0138  ldr      x1, [x23]
L0139  mov      x21, x0
L0140  bl       ext_00055
L0141  str      x21, [x20, #0x78]
L0142  ldr      x0, [x24]
L0143  bl       ext_00004
L0144  ldr      x1, [x23]
L0145  mov      x21, x0
L0146  bl       ext_00055
L0147  str      x21, [x20, #0x80]
L0148  ldr      x0, [x25]
L0149  bl       ext_00004
L0150  ldr      x2, [x26]
L0151  mov      w1, #5
L0152  mov      x21, x0
L0153  bl       ext_00073
L0154  str      x21, [x20, #0x88]
L0155  ldr      x0, [x25]
L0156  bl       ext_00004
L0157  ldr      x1, [x19]
L0158  mov      x21, x0
L0159  bl       ext_00055
L0160  str      x21, [x20, #0x90]
L0161  adrp     x8, ext_00001
L0162  ldr      x8, [x8, #0xa70]
L0163  ldr      x0, [x8]
L0164  bl       ext_00004
L0165  adrp     x8, ext_00001
L0166  ldr      x8, [x8, #0xe28]
L0167  mov      x21, x0
L0168  ldr      x1, [x8]
L0169  bl       ext_00107
L0170  str      x21, [x20, #0xa8]
L0171  adrp     x8, ext_00191
L0172  ldr      x8, [x8, #0xd58]
L0173  ldr      x0, [x8]
L0174  bl       ext_00004
L0175  adrp     x8, ext_00191
L0176  ldr      x8, [x8, #0xd50]
L0177  mov      x21, x0
L0178  ldr      x1, [x8]
L0179  bl       ext_00027
L0180  str      x21, [x20, #0xb0]
L0181  ldr      x0, [x24]
L0182  bl       ext_00004
L0183  ldr      x1, [x23]
L0184  mov      x21, x0
L0185  bl       ext_00055
L0186  str      x21, [x20, #0xc0]
L0187  ldr      x0, [x24]
L0188  bl       ext_00004
L0189  ldr      x1, [x23]
L0190  mov      x21, x0
L0191  bl       ext_00055
L0192  str      x21, [x20, #0xc8]
L0193  adrp     x21, ext_00001
L0194  ldr      x21, [x21, #0x698]
L0195  ldr      x0, [x21]
L0196  ldr      w8, [x0, #0xe0]
L0197  cbnz     w8, L0200
L0198  bl       ext_00016
L0199  ldr      x0, [x21]
L0200  ldr      x8, [x0, #0xb8]
L0201  mov      x0, x20
L0202  mov      x1, xzr
L0203  ldr      x8, [x8, #0x30]
L0204  str      x8, [x20, #0xd0]
L0205  bl       ext_00015
L0206  ldr      x8, [sp]
L0207  str      x8, [x20, #0x10]
L0208  ldp      x29, x30, [sp, #0x70]
L0209  ldp      x20, x19, [sp, #0x60]
L0210  ldp      x22, x21, [sp, #0x50]
L0211  ldp      x24, x23, [sp, #0x40]
L0212  ldp      x26, x25, [sp, #0x30]
L0213  ldp      x28, x27, [sp, #0x20]
L0214  add      sp, sp, #0x80
L0215  ret

; 101180  BattleHeroMgr::get_CaptainHero()
L0000  ldr      x0, [x0, #0x98]
L0001  ret

; 101181  BattleHeroMgr::get_HeroCount()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8f1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xd60]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8f1]
L0011  ldr      x8, [x19, #0x40]
L0012  cbz      x8, L0017
L0013  ldr      w0, [x8, #0x18]
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldr      x20, [sp], #0x20
L0016  ret
L0017  bl       ext_00011

; 101182  BattleHeroMgr::get_AutoAtk()
L0000  ldrb     w0, [x0, #0xa0]
L0001  ret

; 101183  BattleHeroMgr::set_AutoAtk(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0xa0]
L0002  ret

; 101184  BattleHeroMgr::SetAutoAtkState(value)
L0000  and      w8, w1, #1
L0001  strb     w8, [x0, #0xa0]
L0002  ret

; 101185  BattleHeroMgr::CopyDataToList(heroBaseData, targetHeroBaseDatas, heroTeamType)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0x8f2]
L0009  mov      x27, x2
L0010  mov      x21, x1
L0011  str      w3, [sp, #0x1c]
L0012  str      x0, [sp, #8]
L0013  tbnz     w8, #0, L0082
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd68]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xd70]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xd78]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x558]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xd80]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xd88]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00191
L0033  ldr      x0, [x0, #0xd90]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00191
L0036  ldr      x0, [x0, #0xd98]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0xda0]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00191
L0042  ldr      x0, [x0, #0xda8]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00017
L0045  ldr      x0, [x0, #0x508]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00191
L0048  ldr      x0, [x0, #0xdb0]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00191
L0051  ldr      x0, [x0, #0xdb8]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00001
L0054  ldr      x0, [x0, #0x9d8]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00023
L0057  ldr      x0, [x0, #0x538]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00191
L0060  ldr      x0, [x0, #0xdc0]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00191
L0063  ldr      x0, [x0, #0xdc8]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00191
L0066  ldr      x0, [x0, #0xdd0]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00191
L0069  ldr      x0, [x0, #0xdd8]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00001
L0072  ldr      x0, [x0, #0x9e0]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00023
L0075  ldr      x0, [x0, #0x548]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00191
L0078  ldr      x0, [x0, #0xde0]
L0079  bl       ext_00002
L0080  mov      w8, #1
L0081  strb     w8, [x19, #0x8f2]
L0082  cbz      x21, L0652
L0083  ldr      w9, [sp, #0x1c]
L0084  ldr      w8, [x21, #0x18]
L0085  cmp      w9, #1
L0086  cset     w9, eq
L0087  cmp      w8, #1
L0088  str      w9, [sp, #0x18]
L0089  b.lt     L0644
L0090  adrp     x22, ext_00001
L0091  adrp     x19, ext_00191
L0092  adrp     x20, ext_00023
L0093  adrp     x29, ext_00023
L0094  adrp     x28, ext_00191
L0095  ldr      x22, [x22, #0x9e0]
L0096  ldr      x19, [x19, #0xdd0]
L0097  ldr      x20, [x20, #0x548]
L0098  ldr      x29, [x29, #0x558]
L0099  ldr      x28, [x28, #0xd88]
L0100  mov      w23, wzr
L0101  str      x27, [sp, #0x10]
L0102  adrp     x8, ext_00191
L0103  ldr      x8, [x8, #0xd70]
L0104  ldr      x0, [x8]
L0105  bl       ext_00004
L0106  mov      x1, xzr
L0107  mov      x24, x0
L0108  bl       HeroBaseData::.ctor
L0109  ldr      x2, [x22]
L0110  mov      x0, x21
L0111  mov      w1, w23
L0112  bl       ext_00039
L0113  cbz      x0, L0652
L0114  cbz      x24, L0652
L0115  ldr      w8, [x0, #0x10]
L0116  mov      x0, x21
L0117  mov      w1, w23
L0118  str      w8, [x24, #0x10]
L0119  ldr      x2, [x22]
L0120  bl       ext_00039
L0121  cbz      x0, L0652
L0122  ldr      w8, [x0, #0x14]
L0123  mov      x0, x21
L0124  mov      w1, w23
L0125  str      w8, [x24, #0x14]
L0126  ldr      x2, [x22]
L0127  bl       ext_00039
L0128  cbz      x0, L0652
L0129  ldr      w8, [x0, #0x20]
L0130  mov      x0, x21
L0131  mov      w1, w23
L0132  str      w8, [x24, #0x20]
L0133  ldr      x2, [x22]
L0134  bl       ext_00039
L0135  cbz      x0, L0652
L0136  ldr      w8, [x0, #0x24]
L0137  mov      x0, x21
L0138  mov      w1, w23
L0139  str      w8, [x24, #0x24]
L0140  ldr      x2, [x22]
L0141  bl       ext_00039
L0142  cbz      x0, L0652
L0143  ldr      w8, [x0, #0x18]
L0144  mov      x0, x21
L0145  mov      w1, w23
L0146  str      w8, [x24, #0x18]
L0147  ldr      x2, [x22]
L0148  bl       ext_00039
L0149  cbz      x0, L0652
L0150  ldr      w8, [x0, #0x1c]
L0151  mov      x0, x21
L0152  mov      w1, w23
L0153  str      w8, [x24, #0x1c]
L0154  ldr      x2, [x22]
L0155  bl       ext_00039
L0156  cbz      x0, L0652
L0157  ldr      w8, [x0, #0x28]
L0158  mov      x0, x21
L0159  mov      w1, w23
L0160  str      w8, [x24, #0x28]
L0161  ldr      x2, [x22]
L0162  bl       ext_00039
L0163  cbz      x0, L0652
L0164  ldr      w8, [x0, #0x40]
L0165  mov      x0, x21
L0166  mov      w1, w23
L0167  str      w8, [x24, #0x40]
L0168  ldr      x2, [x22]
L0169  bl       ext_00039
L0170  cbz      x0, L0652
L0171  ldr      w8, [x0, #0x44]
L0172  ldr      x25, [x24, #0x48]
L0173  mov      x0, x21
L0174  mov      w1, w23
L0175  str      w8, [x24, #0x44]
L0176  ldr      x2, [x22]
L0177  bl       ext_00039
L0178  cbz      x0, L0652
L0179  cbz      x25, L0652
L0180  adrp     x8, ext_00191
L0181  ldr      x1, [x0, #0x48]
L0182  ldr      x8, [x8, #0xd78]
L0183  mov      x0, x25
L0184  ldr      x2, [x8]
L0185  bl       ext_00445
L0186  adrp     x8, ext_00191
L0187  ldr      x8, [x8, #0xde0]
L0188  ldr      x0, [x8]
L0189  bl       ext_00004
L0190  adrp     x8, ext_00191
L0191  ldr      x8, [x8, #0xdb0]
L0192  mov      x25, x0
L0193  ldr      x1, [x8]
L0194  bl       ext_00055
L0195  ldr      w8, [x24, #0x28]
L0196  str      x25, [x24, #0x30]
L0197  cmp      w8, #1
L0198  b.lt     L0275
L0199  mov      w25, wzr
L0200  adrp     x8, ext_00191
L0201  ldr      x8, [x8, #0xd68]
L0202  ldr      x0, [x8]
L0203  bl       ext_00004
L0204  mov      x1, xzr
L0205  mov      x26, x0
L0206  bl       AttrData::.ctor
L0207  ldr      x2, [x22]
L0208  mov      x0, x21
L0209  mov      w1, w23
L0210  bl       ext_00039
L0211  cbz      x0, L0652
L0212  ldr      x0, [x0, #0x30]
L0213  cbz      x0, L0652
L0214  ldr      x2, [x19]
L0215  mov      w1, w25
L0216  bl       ext_00039
L0217  cbz      x0, L0652
L0218  cbz      x26, L0652
L0219  ldr      x8, [x0, #0x18]
L0220  mov      x0, x21
L0221  mov      w1, w23
L0222  str      x8, [x26, #0x18]
L0223  ldr      x2, [x22]
L0224  bl       ext_00039
L0225  cbz      x0, L0652
L0226  ldr      x0, [x0, #0x30]
L0227  cbz      x0, L0652
L0228  ldr      x2, [x19]
L0229  mov      w1, w25
L0230  bl       ext_00039
L0231  cbz      x0, L0652
L0232  ldrh     w8, [x0, #0x10]
L0233  mov      x0, x21
L0234  mov      w1, w23
L0235  strh     w8, [x26, #0x10]
L0236  ldr      x2, [x22]
L0237  bl       ext_00039
L0238  cbz      x0, L0652
L0239  ldr      x0, [x0, #0x30]
L0240  cbz      x0, L0652
L0241  ldr      x2, [x19]
L0242  mov      w1, w25
L0243  bl       ext_00039
L0244  cbz      x0, L0652
L0245  ldrb     w8, [x0, #0x12]
L0246  strb     w8, [x26, #0x12]
L0247  ldr      x0, [x24, #0x30]
L0248  cbz      x0, L0652
L0249  adrp     x9, ext_00191
L0250  ldr      w10, [x0, #0x1c]
L0251  ldr      x8, [x0, #0x10]
L0252  ldr      x9, [x9, #0xd90]
L0253  add      w10, w10, #1
L0254  ldr      x9, [x9]
L0255  str      w10, [x0, #0x1c]
L0256  cbz      x8, L0652
L0257  ldrsw    x10, [x0, #0x18]
L0258  ldr      w11, [x8, #0x18]
L0259  cmp      w10, w11
L0260  b.hs     L0266
L0261  add      w9, w10, #1
L0262  add      x8, x8, x10, lsl #3
L0263  str      w9, [x0, #0x18]
L0264  str      x26, [x8, #0x20]
L0265  b        L0271
L0266  ldr      x8, [x9, #0x20]
L0267  mov      x1, x26
L0268  ldr      x8, [x8, #0xc0]
L0269  ldr      x2, [x8, #0x70]
L0270  bl       ext_00075
L0271  ldr      w8, [x24, #0x28]
L0272  add      w25, w25, #1
L0273  cmp      w25, w8
L0274  b.lt     L0200
L0275  ldr      x8, [x24, #0x38]
L0276  cbz      x8, L0652
L0277  ldr      w9, [x8, #0x1c]
L0278  mov      x0, x21
L0279  mov      w1, w23
L0280  add      w9, w9, #1
L0281  stp      wzr, w9, [x8, #0x18]
L0282  ldr      x2, [x22]
L0283  bl       ext_00039
L0284  cbz      x0, L0652
L0285  mov      w25, wzr
L0286  ldr      x8, [x0, #0x38]
L0287  cbz      x8, L0652
L0288  ldr      w8, [x8, #0x18]
L0289  cmp      w25, w8
L0290  b.ge     L0331
L0291  ldr      x2, [x22]
L0292  ldr      x26, [x24, #0x38]
L0293  mov      x0, x21
L0294  mov      w1, w23
L0295  bl       ext_00039
L0296  cbz      x0, L0652
L0297  ldr      x0, [x0, #0x38]
L0298  cbz      x0, L0652
L0299  ldr      x2, [x20]
L0300  mov      w1, w25
L0301  bl       ext_00193
L0302  cbz      x26, L0652
L0303  ldr      w10, [x26, #0x1c]
L0304  ldr      x8, [x26, #0x10]
L0305  ldr      x9, [x29]
L0306  add      w10, w10, #1
L0307  str      w10, [x26, #0x1c]
L0308  cbz      x8, L0652
L0309  ldrsw    x10, [x26, #0x18]
L0310  ldr      w11, [x8, #0x18]
L0311  mov      w1, w0
L0312  cmp      w10, w11
L0313  b.hs     L0319
L0314  add      w9, w10, #1
L0315  add      x8, x8, x10, lsl #2
L0316  str      w9, [x26, #0x18]
L0317  str      w1, [x8, #0x20]
L0318  b        L0324
L0319  ldr      x8, [x9, #0x20]
L0320  mov      x0, x26
L0321  ldr      x8, [x8, #0xc0]
L0322  ldr      x2, [x8, #0x70]
L0323  bl       ext_00088
L0324  ldr      x2, [x22]
L0325  mov      x0, x21
L0326  mov      w1, w23
L0327  add      w25, w25, #1
L0328  bl       ext_00039
L0329  cbnz     x0, L0286
L0330  b        L0652
L0331  ldr      x8, [x24, #0x58]
L0332  cbz      x8, L0652
L0333  ldr      w9, [x8, #0x1c]
L0334  mov      x0, x21
L0335  mov      w1, w23
L0336  add      w9, w9, #1
L0337  stp      wzr, w9, [x8, #0x18]
L0338  ldr      x2, [x22]
L0339  bl       ext_00039
L0340  cbz      x0, L0652
L0341  ldr      x25, [x0, #0x58]
L0342  cbz      x25, L0652
L0343  ldr      w8, [x25, #0x18]
L0344  cmp      w8, #1
L0345  b.lt     L0378
L0346  mov      w26, wzr
L0347  ldr      x2, [x20]
L0348  ldr      x27, [x24, #0x58]
L0349  mov      x0, x25
L0350  mov      w1, w26
L0351  bl       ext_00193
L0352  cbz      x27, L0652
L0353  ldr      w10, [x27, #0x1c]
L0354  ldr      x8, [x27, #0x10]
L0355  ldr      x9, [x29]
L0356  add      w10, w10, #1
L0357  str      w10, [x27, #0x1c]
L0358  cbz      x8, L0652
L0359  ldrsw    x10, [x27, #0x18]
L0360  ldr      w11, [x8, #0x18]
L0361  mov      w1, w0
L0362  cmp      w10, w11
L0363  b.hs     L0369
L0364  add      w9, w10, #1
L0365  add      x8, x8, x10, lsl #2
L0366  str      w9, [x27, #0x18]
L0367  str      w1, [x8, #0x20]
L0368  b        L0374
L0369  ldr      x8, [x9, #0x20]
L0370  mov      x0, x27
L0371  ldr      x8, [x8, #0xc0]
L0372  ldr      x2, [x8, #0x70]
L0373  bl       ext_00088
L0374  ldr      w8, [x25, #0x18]
L0375  add      w26, w26, #1
L0376  cmp      w26, w8
L0377  b.lt     L0347
L0378  ldr      x8, [x24, #0x78]
L0379  cbz      x8, L0652
L0380  ldr      w9, [x8, #0x1c]
L0381  mov      x0, x21
L0382  mov      w1, w23
L0383  add      w9, w9, #1
L0384  stp      wzr, w9, [x8, #0x18]
L0385  ldr      x2, [x22]
L0386  bl       ext_00039
L0387  cbz      x0, L0652
L0388  ldr      x25, [x0, #0x78]
L0389  cbz      x25, L0652
L0390  ldr      w8, [x25, #0x18]
L0391  cmp      w8, #1
L0392  b.lt     L0425
L0393  mov      w26, wzr
L0394  ldr      x2, [x20]
L0395  ldr      x27, [x24, #0x78]
L0396  mov      x0, x25
L0397  mov      w1, w26
L0398  bl       ext_00193
L0399  cbz      x27, L0652
L0400  ldr      w10, [x27, #0x1c]
L0401  ldr      x8, [x27, #0x10]
L0402  ldr      x9, [x29]
L0403  add      w10, w10, #1
L0404  str      w10, [x27, #0x1c]
L0405  cbz      x8, L0652
L0406  ldrsw    x10, [x27, #0x18]
L0407  ldr      w11, [x8, #0x18]
L0408  mov      w1, w0
L0409  cmp      w10, w11
L0410  b.hs     L0416
L0411  add      w9, w10, #1
L0412  add      x8, x8, x10, lsl #2
L0413  str      w9, [x27, #0x18]
L0414  str      w1, [x8, #0x20]
L0415  b        L0421
L0416  ldr      x8, [x9, #0x20]
L0417  mov      x0, x27
L0418  ldr      x8, [x8, #0xc0]
L0419  ldr      x2, [x8, #0x70]
L0420  bl       ext_00088
L0421  ldr      w8, [x25, #0x18]
L0422  add      w26, w26, #1
L0423  cmp      w26, w8
L0424  b.lt     L0394
L0425  ldr      x8, [x24, #0x80]
L0426  cbz      x8, L0652
L0427  ldr      w9, [x8, #0x1c]
L0428  mov      x0, x21
L0429  mov      w1, w23
L0430  add      w9, w9, #1
L0431  stp      wzr, w9, [x8, #0x18]
L0432  ldr      x2, [x22]
L0433  bl       ext_00039
L0434  cbz      x0, L0652
L0435  ldr      x25, [x0, #0x80]
L0436  cbz      x25, L0652
L0437  ldr      w8, [x25, #0x18]
L0438  cmp      w8, #1
L0439  b.lt     L0472
L0440  mov      w26, wzr
L0441  ldr      x2, [x20]
L0442  ldr      x27, [x24, #0x80]
L0443  mov      x0, x25
L0444  mov      w1, w26
L0445  bl       ext_00193
L0446  cbz      x27, L0652
L0447  ldr      w10, [x27, #0x1c]
L0448  ldr      x8, [x27, #0x10]
L0449  ldr      x9, [x29]
L0450  add      w10, w10, #1
L0451  str      w10, [x27, #0x1c]
L0452  cbz      x8, L0652
L0453  ldrsw    x10, [x27, #0x18]
L0454  ldr      w11, [x8, #0x18]
L0455  mov      w1, w0
L0456  cmp      w10, w11
L0457  b.hs     L0463
L0458  add      w9, w10, #1
L0459  add      x8, x8, x10, lsl #2
L0460  str      w9, [x27, #0x18]
L0461  str      w1, [x8, #0x20]
L0462  b        L0468
L0463  ldr      x8, [x9, #0x20]
L0464  mov      x0, x27
L0465  ldr      x8, [x8, #0xc0]
L0466  ldr      x2, [x8, #0x70]
L0467  bl       ext_00088
L0468  ldr      w8, [x25, #0x18]
L0469  add      w26, w26, #1
L0470  cmp      w26, w8
L0471  b.lt     L0441
L0472  ldr      x8, [x24, #0x60]
L0473  cbz      x8, L0652
L0474  ldp      w2, w9, [x8, #0x18]
L0475  add      w9, w9, #1
L0476  cmp      w2, #1
L0477  stp      wzr, w9, [x8, #0x18]
L0478  b.lt     L0483
L0479  ldr      x0, [x8, #0x10]
L0480  mov      w1, wzr
L0481  mov      x3, xzr
L0482  bl       ext_00059
L0483  ldr      x2, [x22]
L0484  mov      x0, x21
L0485  mov      w1, w23
L0486  bl       ext_00039
L0487  cbz      x0, L0652
L0488  ldr      x25, [x0, #0x60]
L0489  cbz      x25, L0652
L0490  ldr      w8, [x25, #0x18]
L0491  cmp      w8, #1
L0492  b.lt     L0529
L0493  mov      w26, wzr
L0494  adrp     x8, ext_00191
L0495  ldr      x27, [x24, #0x60]
L0496  ldr      x8, [x8, #0xdc8]
L0497  mov      x0, x25
L0498  mov      w1, w26
L0499  ldr      x2, [x8]
L0500  bl       ext_00039
L0501  cbz      x27, L0652
L0502  adrp     x9, ext_00191
L0503  ldr      w10, [x27, #0x1c]
L0504  ldr      x8, [x27, #0x10]
L0505  ldr      x9, [x9, #0xd80]
L0506  add      w10, w10, #1
L0507  ldr      x9, [x9]
L0508  str      w10, [x27, #0x1c]
L0509  cbz      x8, L0652
L0510  ldrsw    x10, [x27, #0x18]
L0511  ldr      w11, [x8, #0x18]
L0512  mov      x1, x0
L0513  cmp      w10, w11
L0514  b.hs     L0520
L0515  add      w9, w10, #1
L0516  add      x8, x8, x10, lsl #3
L0517  str      w9, [x27, #0x18]
L0518  str      x1, [x8, #0x20]
L0519  b        L0525
L0520  ldr      x8, [x9, #0x20]
L0521  mov      x0, x27
L0522  ldr      x8, [x8, #0xc0]
L0523  ldr      x2, [x8, #0x70]
L0524  bl       ext_00075
L0525  ldr      w8, [x25, #0x18]
L0526  add      w26, w26, #1
L0527  cmp      w26, w8
L0528  b.lt     L0494
L0529  ldr      x8, [x24, #0x68]
L0530  cbz      x8, L0652
L0531  ldp      w2, w9, [x8, #0x18]
L0532  add      w9, w9, #1
L0533  cmp      w2, #1
L0534  stp      wzr, w9, [x8, #0x18]
L0535  b.lt     L0540
L0536  ldr      x0, [x8, #0x10]
L0537  mov      w1, wzr
L0538  mov      x3, xzr
L0539  bl       ext_00059
L0540  ldr      x2, [x22]
L0541  mov      x0, x21
L0542  mov      w1, w23
L0543  bl       ext_00039
L0544  cbz      x0, L0652
L0545  ldr      x25, [x0, #0x68]
L0546  cbz      x25, L0652
L0547  ldr      w8, [x25, #0x18]
L0548  cmp      w8, #1
L0549  b.lt     L0584
L0550  mov      w26, wzr
L0551  adrp     x8, ext_00191
L0552  ldr      x27, [x24, #0x68]
L0553  ldr      x8, [x8, #0xdd8]
L0554  mov      x0, x25
L0555  mov      w1, w26
L0556  ldr      x2, [x8]
L0557  bl       ext_00039
L0558  cbz      x27, L0652
L0559  ldr      w10, [x27, #0x1c]
L0560  ldr      x8, [x27, #0x10]
L0561  ldr      x9, [x28]
L0562  add      w10, w10, #1
L0563  str      w10, [x27, #0x1c]
L0564  cbz      x8, L0652
L0565  ldrsw    x10, [x27, #0x18]
L0566  ldr      w11, [x8, #0x18]
L0567  mov      x1, x0
L0568  cmp      w10, w11
L0569  b.hs     L0575
L0570  add      w9, w10, #1
L0571  add      x8, x8, x10, lsl #3
L0572  str      w9, [x27, #0x18]
L0573  str      x1, [x8, #0x20]
L0574  b        L0580
L0575  ldr      x8, [x9, #0x20]
L0576  mov      x0, x27
L0577  ldr      x8, [x8, #0xc0]
L0578  ldr      x2, [x8, #0x70]
L0579  bl       ext_00075
L0580  ldr      w8, [x25, #0x18]
L0581  add      w26, w26, #1
L0582  cmp      w26, w8
L0583  b.lt     L0551
L0584  ldr      w8, [sp, #0x18]
L0585  ldr      x27, [sp, #0x10]
L0586  strb     w8, [x24, #0x70]
L0587  ldr      w8, [sp, #0x1c]
L0588  cbnz     w8, L0614
L0589  ldr      x8, [sp, #8]
L0590  ldr      x0, [x8, #0x20]
L0591  cbz      x0, L0652
L0592  adrp     x9, ext_00191
L0593  ldr      w10, [x0, #0x1c]
L0594  ldr      x8, [x0, #0x10]
L0595  ldr      x9, [x9, #0xd98]
L0596  add      w10, w10, #1
L0597  ldr      x9, [x9]
L0598  str      w10, [x0, #0x1c]
L0599  cbz      x8, L0652
L0600  ldrsw    x10, [x0, #0x18]
L0601  ldr      w11, [x8, #0x18]
L0602  cmp      w10, w11
L0603  b.hs     L0609
L0604  add      w9, w10, #1
L0605  add      x8, x8, x10, lsl #3
L0606  str      w9, [x0, #0x18]
L0607  str      x24, [x8, #0x20]
L0608  b        L0614
L0609  ldr      x8, [x9, #0x20]
L0610  mov      x1, x24
L0611  ldr      x8, [x8, #0xc0]
L0612  ldr      x2, [x8, #0x70]
L0613  bl       ext_00075
L0614  cmp      w23, #4
L0615  b.hi     L0640
L0616  cbz      x27, L0652
L0617  adrp     x9, ext_00191
L0618  ldr      w10, [x27, #0x1c]
L0619  ldr      x8, [x27, #0x10]
L0620  ldr      x9, [x9, #0xd98]
L0621  add      w10, w10, #1
L0622  ldr      x9, [x9]
L0623  str      w10, [x27, #0x1c]
L0624  cbz      x8, L0652
L0625  ldrsw    x10, [x27, #0x18]
L0626  ldr      w11, [x8, #0x18]
L0627  cmp      w10, w11
L0628  b.hs     L0634
L0629  add      w9, w10, #1
L0630  add      x8, x8, x10, lsl #3
L0631  str      w9, [x27, #0x18]
L0632  str      x24, [x8, #0x20]
L0633  b        L0640
L0634  ldr      x8, [x9, #0x20]
L0635  mov      x0, x27
L0636  mov      x1, x24
L0637  ldr      x8, [x8, #0xc0]
L0638  ldr      x2, [x8, #0x70]
L0639  bl       ext_00075
L0640  ldr      w8, [x21, #0x18]
L0641  add      w23, w23, #1
L0642  cmp      w23, w8
L0643  b.lt     L0102
L0644  ldp      x29, x30, [sp, #0x70]
L0645  ldp      x20, x19, [sp, #0x60]
L0646  ldp      x22, x21, [sp, #0x50]
L0647  ldp      x24, x23, [sp, #0x40]
L0648  ldp      x26, x25, [sp, #0x30]
L0649  ldp      x28, x27, [sp, #0x20]
L0650  add      sp, sp, #0x80
L0651  ret
L0652  bl       ext_00011

; 101186  BattleHeroMgr::Init(createParam)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x8f3]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x980]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xde8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xdf0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xdf8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xe00]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xe08]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0x8f3]
L0030  ldr      x8, [x19, #0x10]
L0031  cbz      x8, L0289
L0032  ldr      w8, [x8, #0x24]
L0033  str      w8, [x19, #0x18]
L0034  cbz      x20, L0289
L0035  ldr      x1, [x20, #0x30]
L0036  ldr      x2, [x19, #0x28]
L0037  mov      x0, x19
L0038  mov      w3, wzr
L0039  bl       BattleHeroMgr::CopyDataToList
L0040  ldr      x1, [x20, #0x38]
L0041  ldr      x2, [x19, #0x48]
L0042  mov      w3, #1
L0043  mov      x0, x19
L0044  bl       BattleHeroMgr::CopyDataToList
L0045  ldr      x0, [x19, #0x10]
L0046  cbz      x0, L0289
L0047  mov      x1, xzr
L0048  bl       BattlePlayer::get_Context
L0049  cbz      x0, L0289
L0050  ldr      x0, [x0, #0x78]
L0051  cbz      x0, L0066
L0052  mov      x1, xzr
L0053  bl       BattleLevelLogic::GetChapterType
L0054  cmp      w0, #0x12
L0055  b.ne     L0066
L0056  ldr      x1, [x20, #0x40]
L0057  ldr      x2, [x19, #0x88]
L0058  mov      w3, #2
L0059  mov      x0, x19
L0060  bl       BattleHeroMgr::CopyDataToList
L0061  ldr      x1, [x20, #0x40]
L0062  ldr      x2, [x19, #0x90]
L0063  mov      w3, #2
L0064  mov      x0, x19
L0065  bl       BattleHeroMgr::CopyDataToList
L0066  ldr      x0, [x20, #0x48]
L0067  cbz      x0, L0289
L0068  adrp     x27, ext_00191
L0069  adrp     x24, ext_00001
L0070  adrp     x26, ext_00191
L0071  adrp     x25, ext_00191
L0072  adrp     x23, ext_00191
L0073  ldr      x27, [x27, #0xe08]
L0074  ldr      x24, [x24, #0x980]
L0075  ldr      x26, [x26, #0xde8]
L0076  ldr      x25, [x25, #0xdf8]
L0077  ldr      x23, [x23, #0xdf0]
L0078  mov      w21, wzr
L0079  ldr      w8, [x0, #0x18]
L0080  cmp      w21, w8
L0081  b.ge     L0228
L0082  ldr      x2, [x27]
L0083  mov      w1, w21
L0084  bl       ext_00039
L0085  cbz      x0, L0289
L0086  ldr      x8, [x20, #0x48]
L0087  cbz      x8, L0289
L0088  ldr      x2, [x27]
L0089  ldr      w22, [x0, #0x10]
L0090  mov      x0, x8
L0091  mov      w1, w21
L0092  bl       ext_00039
L0093  cbz      x0, L0289
L0094  ldp      x2, x3, [x0, #0x18]
L0095  mov      x0, x19
L0096  mov      w1, w22
L0097  bl       BattleHeroMgr::RecordHeroDamage
L0098  ldr      x0, [x20, #0x48]
L0099  cbz      x0, L0289
L0100  ldr      x2, [x27]
L0101  mov      w1, w21
L0102  bl       ext_00039
L0103  cbz      x0, L0289
L0104  ldr      x8, [x20, #0x48]
L0105  cbz      x8, L0289
L0106  ldr      x2, [x27]
L0107  ldr      w22, [x0, #0x10]
L0108  mov      x0, x8
L0109  mov      w1, w21
L0110  bl       ext_00039
L0111  cbz      x0, L0289
L0112  ldp      x2, x3, [x0, #0x30]
L0113  mov      x0, x19
L0114  mov      w1, w22
L0115  bl       BattleHeroMgr::RecordHeroHp
L0116  ldr      x0, [x20, #0x48]
L0117  cbz      x0, L0289
L0118  ldr      x2, [x27]
L0119  mov      w1, w21
L0120  bl       ext_00039
L0121  cbz      x0, L0289
L0122  ldr      x8, [x20, #0x48]
L0123  cbz      x8, L0289
L0124  ldr      x2, [x27]
L0125  ldr      w22, [x0, #0x10]
L0126  mov      x0, x8
L0127  mov      w1, w21
L0128  bl       ext_00039
L0129  cbz      x0, L0289
L0130  ldr      w2, [x0, #0x14]
L0131  mov      x0, x19
L0132  mov      w1, w22
L0133  bl       BattleHeroMgr::RecordHeroNo
L0134  ldr      x0, [x20, #0x48]
L0135  cbz      x0, L0289
L0136  ldr      x2, [x27]
L0137  mov      w1, w21
L0138  bl       ext_00039
L0139  cbz      x0, L0289
L0140  ldr      x8, [x20, #0x48]
L0141  cbz      x8, L0289
L0142  ldr      x2, [x27]
L0143  ldr      w22, [x0, #0x10]
L0144  mov      x0, x8
L0145  mov      w1, w21
L0146  bl       ext_00039
L0147  cbz      x0, L0289
L0148  ldp      x2, x3, [x0, #0x90]
L0149  mov      x0, x19
L0150  mov      w1, w22
L0151  bl       BattleHeroMgr::RecordHeroTotalHp
L0152  ldr      x0, [x20, #0x48]
L0153  cbz      x0, L0289
L0154  ldr      x2, [x27]
L0155  mov      w1, w21
L0156  bl       ext_00039
L0157  cbz      x0, L0289
L0158  ldr      x8, [x20, #0x48]
L0159  cbz      x8, L0289
L0160  ldr      x2, [x27]
L0161  ldr      w22, [x0, #0x10]
L0162  mov      x0, x8
L0163  mov      w1, w21
L0164  bl       ext_00039
L0165  cbz      x0, L0289
L0166  ldp      x2, x3, [x0, #0x68]
L0167  mov      x0, x19
L0168  mov      w1, w22
L0169  bl       BattleHeroMgr::RecordHeroHealingValue
L0170  ldr      x0, [x20, #0x48]
L0171  cbz      x0, L0289
L0172  ldr      x2, [x27]
L0173  mov      w1, w21
L0174  bl       ext_00039
L0175  cbz      x0, L0289
L0176  ldr      x8, [x20, #0x48]
L0177  cbz      x8, L0289
L0178  ldr      x2, [x27]
L0179  ldr      w22, [x0, #0x10]
L0180  mov      x0, x8
L0181  mov      w1, w21
L0182  bl       ext_00039
L0183  cbz      x0, L0289
L0184  ldp      x2, x3, [x0, #0x58]
L0185  mov      x0, x19
L0186  mov      w1, w22
L0187  bl       BattleHeroMgr::RecordHeroDamageTaken
L0188  ldr      x0, [x20, #0x48]
L0189  cbz      x0, L0289
L0190  ldr      x2, [x27]
L0191  mov      w1, w21
L0192  bl       ext_00039
L0193  cbz      x0, L0289
L0194  ldr      x8, [x20, #0x48]
L0195  cbz      x8, L0289
L0196  ldr      x2, [x27]
L0197  ldr      w22, [x0, #0x10]
L0198  mov      x0, x8
L0199  mov      w1, w21
L0200  bl       ext_00039
L0201  cbz      x0, L0289
L0202  ldp      x2, x3, [x0, #0x78]
L0203  mov      x0, x19
L0204  mov      w1, w22
L0205  bl       BattleHeroMgr::RecordHeroShieldValue
L0206  ldr      x0, [x20, #0x48]
L0207  cbz      x0, L0289
L0208  ldr      x2, [x27]
L0209  mov      w1, w21
L0210  bl       ext_00039
L0211  cbz      x0, L0289
L0212  ldr      x8, [x20, #0x48]
L0213  cbz      x8, L0289
L0214  ldr      x2, [x27]
L0215  ldr      w22, [x0, #0x10]
L0216  mov      x0, x8
L0217  mov      w1, w21
L0218  bl       ext_00039
L0219  cbz      x0, L0289
L0220  ldp      x2, x3, [x0, #0x18]
L0221  mov      x0, x19
L0222  mov      w1, w22
L0223  bl       BattleHeroMgr::RecordLastDayHeroDamage
L0224  ldr      x0, [x20, #0x48]
L0225  add      w21, w21, #1
L0226  cbnz     x0, L0079
L0227  b        L0289
L0228  ldr      x0, [x19, #0x10]
L0229  cbz      x0, L0289
L0230  mov      x1, xzr
L0231  bl       BattlePlayer::get_Context
L0232  cbz      x0, L0289
L0233  ldr      x20, [x0, #0x40]
L0234  ldr      x0, [x24]
L0235  bl       ext_00004
L0236  ldr      x2, [x26]
L0237  mov      x1, x19
L0238  mov      x3, xzr
L0239  mov      x21, x0
L0240  bl       ext_00028
L0241  cbz      x20, L0289
L0242  mov      x0, x20
L0243  mov      x1, x21
L0244  mov      x2, xzr
L0245  bl       ActorEntityMgr::add_OnActorCreate
L0246  ldr      x0, [x19, #0x10]
L0247  cbz      x0, L0289
L0248  mov      x1, xzr
L0249  bl       BattlePlayer::get_Context
L0250  cbz      x0, L0289
L0251  ldr      x20, [x0, #0x40]
L0252  ldr      x0, [x24]
L0253  bl       ext_00004
L0254  ldr      x2, [x25]
L0255  mov      x1, x19
L0256  mov      x3, xzr
L0257  mov      x21, x0
L0258  bl       ext_00028
L0259  cbz      x20, L0289
L0260  mov      x0, x20
L0261  mov      x1, x21
L0262  mov      x2, xzr
L0263  bl       ActorEntityMgr::add_OnActorDieAction
L0264  ldr      x0, [x19, #0x10]
L0265  cbz      x0, L0289
L0266  mov      x1, xzr
L0267  bl       BattlePlayer::get_Context
L0268  cbz      x0, L0289
L0269  ldr      x20, [x0, #0x40]
L0270  ldr      x0, [x24]
L0271  bl       ext_00004
L0272  ldr      x2, [x23]
L0273  mov      x1, x19
L0274  mov      x3, xzr
L0275  mov      x21, x0
L0276  bl       ext_00028
L0277  cbz      x20, L0289
L0278  mov      x0, x20
L0279  mov      x1, x21
L0280  mov      x2, xzr
L0281  bl       ActorEntityMgr::add_OnActorDestroy
L0282  ldp      x19, x30, [sp, #0x40]
L0283  ldp      x21, x20, [sp, #0x30]
L0284  ldp      x23, x22, [sp, #0x20]
L0285  ldp      x25, x24, [sp, #0x10]
L0286  mov      w0, #1
L0287  ldp      x27, x26, [sp], #0x50
L0288  ret
L0289  bl       ext_00011

; 101187  BattleHeroMgr::StopCreatePrevHero()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x8, [x19, #0xb8]!
L0003  cbz      x8, L0015
L0004  ldr      x0, [x0, #0x10]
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

; 101188  BattleHeroMgr::Destroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x8f4]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0033
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xde8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xdf0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xdf8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xe38]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xe40]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xe48]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xe50]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x20, #0x8f4]
L0033  mov      x0, x19
L0034  bl       BattleHeroMgr::StopCreatePrevHero
L0035  ldr      x0, [x19, #0x10]
L0036  cbz      x0, L0191
L0037  mov      x1, xzr
L0038  bl       BattlePlayer::get_Context
L0039  cbz      x0, L0191
L0040  adrp     x22, ext_00001
L0041  ldr      x22, [x22, #0x980]
L0042  ldr      x20, [x0, #0x40]
L0043  adrp     x21, ext_00191
L0044  ldr      x0, [x22]
L0045  ldr      x21, [x21, #0xde8]
L0046  bl       ext_00004
L0047  ldr      x2, [x21]
L0048  mov      x1, x19
L0049  mov      x3, xzr
L0050  mov      x21, x0
L0051  bl       ext_00028
L0052  cbz      x20, L0191
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, xzr
L0056  bl       ActorEntityMgr::remove_OnActorCreate
L0057  ldr      x0, [x19, #0x10]
L0058  cbz      x0, L0191
L0059  mov      x1, xzr
L0060  bl       BattlePlayer::get_Context
L0061  cbz      x0, L0191
L0062  ldr      x20, [x0, #0x40]
L0063  ldr      x0, [x22]
L0064  adrp     x21, ext_00191
L0065  ldr      x21, [x21, #0xdf8]
L0066  bl       ext_00004
L0067  ldr      x2, [x21]
L0068  mov      x1, x19
L0069  mov      x3, xzr
L0070  mov      x21, x0
L0071  bl       ext_00028
L0072  cbz      x20, L0191
L0073  mov      x0, x20
L0074  mov      x1, x21
L0075  mov      x2, xzr
L0076  bl       ActorEntityMgr::remove_OnActorDieAction
L0077  ldr      x0, [x19, #0x10]
L0078  cbz      x0, L0191
L0079  mov      x1, xzr
L0080  bl       BattlePlayer::get_Context
L0081  cbz      x0, L0191
L0082  ldr      x20, [x0, #0x40]
L0083  ldr      x0, [x22]
L0084  adrp     x21, ext_00191
L0085  ldr      x21, [x21, #0xdf0]
L0086  bl       ext_00004
L0087  ldr      x2, [x21]
L0088  mov      x1, x19
L0089  mov      x3, xzr
L0090  mov      x21, x0
L0091  bl       ext_00028
L0092  cbz      x20, L0191
L0093  mov      x0, x20
L0094  mov      x1, x21
L0095  mov      x2, xzr
L0096  bl       ActorEntityMgr::remove_OnActorDestroy
L0097  ldr      x8, [x19, #0xc0]
L0098  cbz      x8, L0191
L0099  ldp      w2, w9, [x8, #0x18]
L0100  add      w9, w9, #1
L0101  cmp      w2, #1
L0102  stp      wzr, w9, [x8, #0x18]
L0103  b.lt     L0108
L0104  ldr      x0, [x8, #0x10]
L0105  mov      w1, wzr
L0106  mov      x3, xzr
L0107  bl       ext_00059
L0108  ldr      x8, [x19, #0x20]
L0109  cbz      x8, L0191
L0110  ldp      w2, w9, [x8, #0x18]
L0111  add      w9, w9, #1
L0112  cmp      w2, #1
L0113  stp      wzr, w9, [x8, #0x18]
L0114  b.lt     L0119
L0115  ldr      x0, [x8, #0x10]
L0116  mov      w1, wzr
L0117  mov      x3, xzr
L0118  bl       ext_00059
L0119  ldr      x8, [x19, #0x28]
L0120  cbz      x8, L0191
L0121  ldp      w2, w9, [x8, #0x18]
L0122  add      w9, w9, #1
L0123  cmp      w2, #1
L0124  stp      wzr, w9, [x8, #0x18]
L0125  b.lt     L0130
L0126  ldr      x0, [x8, #0x10]
L0127  mov      w1, wzr
L0128  mov      x3, xzr
L0129  bl       ext_00059
L0130  ldr      x0, [x19, #0x30]
L0131  cbz      x0, L0191
L0132  adrp     x8, ext_00191
L0133  ldr      x8, [x8, #0xe40]
L0134  ldr      x1, [x8]
L0135  bl       ext_00031
L0136  ldr      x0, [x19, #0x38]
L0137  cbz      x0, L0191
L0138  adrp     x8, ext_00191
L0139  ldr      x8, [x8, #0xe38]
L0140  ldr      x1, [x8]
L0141  bl       ext_00446
L0142  ldr      x8, [x19, #0x40]
L0143  cbz      x8, L0191
L0144  ldp      w2, w9, [x8, #0x18]
L0145  add      w9, w9, #1
L0146  cmp      w2, #1
L0147  stp      wzr, w9, [x8, #0x18]
L0148  b.lt     L0153
L0149  ldr      x0, [x8, #0x10]
L0150  mov      w1, wzr
L0151  mov      x3, xzr
L0152  bl       ext_00059
L0153  ldr      x8, [x19, #0x50]
L0154  cbz      x8, L0191
L0155  ldp      w2, w9, [x8, #0x18]
L0156  add      w9, w9, #1
L0157  cmp      w2, #1
L0158  stp      wzr, w9, [x8, #0x18]
L0159  b.lt     L0164
L0160  ldr      x0, [x8, #0x10]
L0161  mov      w1, wzr
L0162  mov      x3, xzr
L0163  bl       ext_00059
L0164  ldr      x8, [x19, #0x80]
L0165  cbz      x8, L0191
L0166  ldp      w2, w9, [x8, #0x18]
L0167  add      w9, w9, #1
L0168  cmp      w2, #1
L0169  stp      wzr, w9, [x8, #0x18]
L0170  b.lt     L0175
L0171  ldr      x0, [x8, #0x10]
L0172  mov      w1, wzr
L0173  mov      x3, xzr
L0174  bl       ext_00059
L0175  ldr      x8, [x19, #0x90]
L0176  cbz      x8, L0191
L0177  ldp      w2, w9, [x8, #0x18]
L0178  add      w9, w9, #1
L0179  cmp      w2, #1
L0180  stp      wzr, w9, [x8, #0x18]
L0181  b.lt     L0186
L0182  ldr      x0, [x8, #0x10]
L0183  mov      w1, wzr
L0184  mov      x3, xzr
L0185  bl       ext_00059
L0186  str      xzr, [x19, #0x10]
L0187  ldp      x19, x30, [sp, #0x20]
L0188  ldp      x21, x20, [sp, #0x10]
L0189  ldr      x22, [sp], #0x30
L0190  ret
L0191  bl       ext_00011

; 101189  BattleHeroMgr::Update()
L0000  ret

; 101190  BattleHeroMgr::SelectHero()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x19, #0x8f5]
L0005  ldr      x21, [x21, #0xe58]
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xe58]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x19, #0x8f5]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x19, x0
L0017  bl       SelectHeroInfo::.ctor
L0018  ldr      x8, [x20, #0x10]
L0019  cbz      x8, L0061
L0020  cbz      x19, L0061
L0021  ldr      x8, [x8, #0x18]
L0022  mov      x1, xzr
L0023  mov      x2, xzr
L0024  str      x8, [x19, #0x10]
L0025  ldr      x0, [x20, #0x98]
L0026  bl       ActorEntity::op_Equality
L0027  and      w8, w0, #1
L0028  strb     w8, [x19, #0x20]
L0029  ldr      x0, [x20, #0x10]
L0030  cbz      x0, L0061
L0031  mov      x1, xzr
L0032  bl       BattlePlayer::get_Context
L0033  cbz      x0, L0061
L0034  ldr      x0, [x0, #0x78]
L0035  cbz      x0, L0044
L0036  mov      x1, xzr
L0037  bl       BattleLevelLogic::GetChapterType
L0038  cmp      w0, #0x12
L0039  b.ne     L0044
L0040  ldrb     w8, [x19, #0x20]
L0041  cbz      w8, L0044
L0042  add      x8, x20, #0x88
L0043  b        L0045
L0044  add      x8, x20, #0x20
L0045  ldr      x8, [x8]
L0046  str      x8, [x19, #0x18]
L0047  ldr      x0, [x20, #0x10]
L0048  cbz      x0, L0061
L0049  mov      x1, xzr
L0050  bl       BattlePlayer::get_Context
L0051  cbz      x0, L0061
L0052  ldr      x0, [x0, #0x78]
L0053  cbz      x0, L0061
L0054  mov      x2, x19
L0055  ldp      x19, x30, [sp, #0x10]
L0056  mov      w1, #0x40e
L0057  mov      w3, wzr
L0058  mov      w4, wzr
L0059  ldp      x21, x20, [sp], #0x20
L0060  b        Entity::SendVisualEvent
L0061  bl       ext_00011

; 101191  BattleHeroMgr::OnActorCreate(entity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x8f6]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x9c8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xe60]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x8f6]
L0015  cbz      x20, L0186
L0016  ldr      x8, [x20]
L0017  mov      x0, x20
L0018  ldp      x9, x1, [x8, #0x1e8]
L0019  blr      x9
L0020  cmp      w0, #1
L0021  b.ne     L0062
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0x9c8]
L0024  ldr      x9, [x20]
L0025  ldr      x8, [x8]
L0026  ldrb     w11, [x9, #0x130]
L0027  ldrb     w10, [x8, #0x130]
L0028  cmp      w11, w10
L0029  b.lo     L0186
L0030  ldr      x9, [x9, #0xc8]
L0031  add      x9, x9, x10, lsl #3
L0032  ldur     x9, [x9, #-8]
L0033  cmp      x9, x8
L0034  b.ne     L0186
L0035  ldr      x8, [x20, #0x90]
L0036  cbz      x8, L0186
L0037  ldr      x9, [x19, #0x10]
L0038  cbz      x9, L0186
L0039  ldr      x8, [x8, #0x18]
L0040  ldr      x9, [x9, #0x18]
L0041  cmp      x8, x9
L0042  b.ne     L0062
L0043  ldr      x0, [x19, #0x80]
L0044  cbz      x0, L0186
L0045  adrp     x21, ext_00191
L0046  ldr      x21, [x21, #0xe60]
L0047  ldr      w10, [x0, #0x1c]
L0048  ldr      x8, [x0, #0x10]
L0049  ldr      x9, [x21]
L0050  add      w10, w10, #1
L0051  str      w10, [x0, #0x1c]
L0052  cbz      x8, L0186
L0053  ldrsw    x10, [x0, #0x18]
L0054  ldr      w11, [x8, #0x18]
L0055  cmp      w10, w11
L0056  b.hs     L0065
L0057  add      w9, w10, #1
L0058  add      x8, x8, x10, lsl #3
L0059  str      w9, [x0, #0x18]
L0060  str      x20, [x8, #0x20]
L0061  b        L0070
L0062  ldp      x19, x30, [sp, #0x10]
L0063  ldp      x21, x20, [sp], #0x20
L0064  ret
L0065  ldr      x8, [x9, #0x20]
L0066  mov      x1, x20
L0067  ldr      x8, [x8, #0xc0]
L0068  ldr      x2, [x8, #0x70]
L0069  bl       ext_00075
L0070  ldrb     w8, [x20, #0x88]
L0071  cbz      w8, L0089
L0072  ldr      x0, [x19, #0x50]
L0073  cbz      x0, L0186
L0074  ldr      w10, [x0, #0x1c]
L0075  ldr      x8, [x0, #0x10]
L0076  ldr      x9, [x21]
L0077  add      w10, w10, #1
L0078  str      w10, [x0, #0x1c]
L0079  cbz      x8, L0186
L0080  ldrsw    x10, [x0, #0x18]
L0081  ldr      w11, [x8, #0x18]
L0082  cmp      w10, w11
L0083  b.hs     L0106
L0084  add      w9, w10, #1
L0085  add      x8, x8, x10, lsl #3
L0086  str      w9, [x0, #0x18]
L0087  str      x20, [x8, #0x20]
L0088  b        L0111
L0089  ldr      x0, [x19, #0x40]
L0090  cbz      x0, L0186
L0091  ldr      w10, [x0, #0x1c]
L0092  ldr      x8, [x0, #0x10]
L0093  ldr      x9, [x21]
L0094  add      w10, w10, #1
L0095  str      w10, [x0, #0x1c]
L0096  cbz      x8, L0186
L0097  ldrsw    x10, [x0, #0x18]
L0098  ldr      w11, [x8, #0x18]
L0099  cmp      w10, w11
L0100  b.hs     L0134
L0101  add      w9, w10, #1
L0102  add      x8, x8, x10, lsl #3
L0103  str      w9, [x0, #0x18]
L0104  str      x20, [x8, #0x20]
L0105  b        L0139
L0106  ldr      x8, [x9, #0x20]
L0107  mov      x1, x20
L0108  ldr      x8, [x8, #0xc0]
L0109  ldr      x2, [x8, #0x70]
L0110  bl       ext_00075
L0111  ldr      x0, [x19, #0x78]
L0112  cbz      x0, L0186
L0113  ldr      w10, [x0, #0x1c]
L0114  ldr      x8, [x0, #0x10]
L0115  ldr      x9, [x21]
L0116  add      w10, w10, #1
L0117  str      w10, [x0, #0x1c]
L0118  cbz      x8, L0186
L0119  ldrsw    x10, [x0, #0x18]
L0120  ldr      w11, [x8, #0x18]
L0121  cmp      w10, w11
L0122  b.hs     L0128
L0123  add      w9, w10, #1
L0124  add      x8, x8, x10, lsl #3
L0125  str      w9, [x0, #0x18]
L0126  str      x20, [x8, #0x20]
L0127  b        L0172
L0128  ldr      x8, [x9, #0x20]
L0129  mov      x1, x20
L0130  ldr      x8, [x8, #0xc0]
L0131  ldr      x2, [x8, #0x70]
L0132  bl       ext_00075
L0133  b        L0172
L0134  ldr      x8, [x9, #0x20]
L0135  mov      x1, x20
L0136  ldr      x8, [x8, #0xc0]
L0137  ldr      x2, [x8, #0x70]
L0138  bl       ext_00075
L0139  ldr      x0, [x19, #0x70]
L0140  cbz      x0, L0186
L0141  ldr      w10, [x0, #0x1c]
L0142  ldr      x8, [x0, #0x10]
L0143  ldr      x9, [x21]
L0144  add      w10, w10, #1
L0145  str      w10, [x0, #0x1c]
L0146  cbz      x8, L0186
L0147  ldrsw    x10, [x0, #0x18]
L0148  ldr      w11, [x8, #0x18]
L0149  cmp      w10, w11
L0150  b.hs     L0156
L0151  add      w9, w10, #1
L0152  add      x8, x8, x10, lsl #3
L0153  str      w9, [x0, #0x18]
L0154  str      x20, [x8, #0x20]
L0155  b        L0161
L0156  ldr      x8, [x9, #0x20]
L0157  mov      x1, x20
L0158  ldr      x8, [x8, #0xc0]
L0159  ldr      x2, [x8, #0x70]
L0160  bl       ext_00075
L0161  ldr      x8, [x20, #0x90]
L0162  cbz      x8, L0186
L0163  ldr      x8, [x8, #0x90]
L0164  cbz      x8, L0186
L0165  ldr      x8, [x8, #0x20]
L0166  cbz      x8, L0172
L0167  ldr      x9, [x8, #0x18]
L0168  ldr      x0, [x8, #0x40]
L0169  ldr      x2, [x8, #0x28]
L0170  mov      x1, x20
L0171  blr      x9
L0172  ldr      x0, [x19, #0x10]
L0173  cbz      x0, L0186
L0174  mov      x1, xzr
L0175  bl       BattlePlayer::get_Context
L0176  cbz      x0, L0186
L0177  ldr      x0, [x0, #0x78]
L0178  cbz      x0, L0186
L0179  ldp      x19, x30, [sp, #0x10]
L0180  mov      w1, #0x427
L0181  mov      w3, #1
L0182  mov      x2, xzr
L0183  mov      w4, wzr
L0184  ldp      x21, x20, [sp], #0x20
L0185  b        Entity::SendVisualEvent
L0186  bl       ext_00011

; 101192  BattleHeroMgr::OnActorDied(entity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8f7]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8f7]
L0011  cbz      x19, L0018
L0012  ldr      x8, [x19]
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldp      x2, x1, [x8, #0x1e8]
L0016  ldr      x20, [sp], #0x20
L0017  br       x2
L0018  bl       ext_00011

; 101193  BattleHeroMgr::OnActorDestroy(entity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8f8]
L0004  mov      x19, x1
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8f8]
L0011  cbz      x19, L0018
L0012  ldr      x8, [x19]
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  ldp      x2, x1, [x8, #0x1e8]
L0016  ldr      x20, [sp], #0x20
L0017  br       x2
L0018  bl       ext_00011

; 101194  BattleHeroMgr::GetHeroList()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 101195  BattleHeroMgr::GetAllPickHeroBaseDatas()
L0000  ldr      x0, [x0, #0x28]
L0001  ret

; 101196  BattleHeroMgr::GetAllHeroBaseData(heroCfgId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8f9]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x8f9]
L0016  mov      x0, x20
L0017  bl       BattleHeroMgr::get_AllHeroBaseDatas
L0018  cbz      w19, L0039
L0019  mov      x20, x0
L0020  cbz      x0, L0039
L0021  ldr      w8, [x20, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0039
L0024  adrp     x22, ext_00001
L0025  ldr      x22, [x22, #0x9e0]
L0026  mov      w21, wzr
L0027  ldr      x2, [x22]
L0028  mov      x0, x20
L0029  mov      w1, w21
L0030  bl       ext_00039
L0031  cbz      x0, L0051
L0032  ldr      w8, [x0, #0x14]
L0033  cmp      w8, w19
L0034  b.eq     L0044
L0035  ldr      w8, [x20, #0x18]
L0036  add      w21, w21, #1
L0037  cmp      w21, w8
L0038  b.lt     L0027
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      x0, xzr
L0042  ldr      x22, [sp], #0x30
L0043  ret
L0044  ldr      x2, [x22]
L0045  mov      x0, x20
L0046  mov      w1, w21
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  b        ext_00039
L0051  bl       ext_00011

; 101197  BattleHeroMgr::GetHeroBaseData(heroCfgId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8fa]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x8fa]
L0016  ldr      x0, [x20, #0x10]
L0017  cbz      x0, L0084
L0018  mov      x1, xzr
L0019  bl       BattlePlayer::get_Context
L0020  cbz      x0, L0084
L0021  adrp     x22, ext_00001
L0022  ldr      x0, [x0, #0x78]
L0023  ldr      x22, [x22, #0x9e0]
L0024  cbz      x0, L0051
L0025  mov      x1, xzr
L0026  bl       BattleLevelLogic::GetChapterType
L0027  cmp      w0, #0x12
L0028  b.ne     L0051
L0029  ldr      x0, [x20, #0x98]
L0030  mov      x1, xzr
L0031  mov      x2, xzr
L0032  bl       ActorEntity::op_Equality
L0033  tbz      w0, #0, L0051
L0034  ldr      x0, [x20, #0x88]
L0035  cbz      x0, L0084
L0036  mov      w21, wzr
L0037  ldr      w8, [x0, #0x18]
L0038  cmp      w21, w8
L0039  b.ge     L0051
L0040  ldr      x2, [x22]
L0041  mov      w1, w21
L0042  bl       ext_00039
L0043  cbz      x0, L0084
L0044  ldr      w8, [x0, #0x14]
L0045  cmp      w8, w19
L0046  b.eq     L0082
L0047  ldr      x0, [x20, #0x88]
L0048  add      w21, w21, #1
L0049  cbnz     x0, L0037
L0050  b        L0084
L0051  cbz      w19, L0069
L0052  ldr      x0, [x20, #0x28]
L0053  cbz      x0, L0069
L0054  mov      w21, wzr
L0055  ldr      w8, [x0, #0x18]
L0056  cmp      w21, w8
L0057  b.ge     L0069
L0058  ldr      x2, [x22]
L0059  mov      w1, w21
L0060  bl       ext_00039
L0061  cbz      x0, L0084
L0062  ldr      w8, [x0, #0x14]
L0063  cmp      w8, w19
L0064  b.eq     L0074
L0065  ldr      x0, [x20, #0x28]
L0066  add      w21, w21, #1
L0067  cbnz     x0, L0055
L0068  b        L0084
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  mov      x0, xzr
L0072  ldr      x22, [sp], #0x30
L0073  ret
L0074  ldr      x0, [x20, #0x28]
L0075  cbz      x0, L0084
L0076  ldr      x2, [x22]
L0077  mov      w1, w21
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldr      x22, [sp], #0x30
L0081  b        ext_00039
L0082  ldr      x0, [x20, #0x88]
L0083  cbnz     x0, L0076
L0084  bl       ext_00011

; 101198  BattleHeroMgr::HaveHeroEntity(heroId)
L0000  str      x30, [sp, #-0x10]!
L0001  bl       BattleHeroMgr::GetHeroEntityByHeroID
L0002  mov      x1, xzr
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        ActorEntity::op_Inequality

; 101199  BattleHeroMgr::GetHeroEntityByHeroID(heroID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8fb]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd60]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe68]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x8fb]
L0016  ldr      x0, [x20, #0x40]
L0017  cbz      x0, L0050
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xe68]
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
L0033  ldr      x0, [x20, #0x40]
L0034  add      w21, w21, #1
L0035  cbnz     x0, L0021
L0036  b        L0050
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  mov      x0, xzr
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  ldr      x0, [x20, #0x40]
L0043  cbz      x0, L0050
L0044  ldr      x2, [x22]
L0045  mov      w1, w21
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldr      x22, [sp], #0x30
L0049  b        ext_00039
L0050  bl       ext_00011

; 101200  BattleHeroMgr::GetHeroEntityByProfession(professionId)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x8fc]
L0005  mov      w21, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd60]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe68]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0x8fc]
L0016  ldr      x0, [x19, #0x40]
L0017  cbz      x0, L0052
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xe68]
L0020  mov      w20, wzr
L0021  mov      w21, w21
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w20, w8
L0024  b.ge     L0039
L0025  ldr      x2, [x22]
L0026  mov      w1, w20
L0027  bl       ext_00039
L0028  cbz      x0, L0052
L0029  ldr      x8, [x0]
L0030  ldp      x9, x1, [x8, #0x1b8]
L0031  blr      x9
L0032  sxtw     x8, w0
L0033  cmp      x8, x21
L0034  b.eq     L0044
L0035  ldr      x0, [x19, #0x40]
L0036  add      w20, w20, #1
L0037  cbnz     x0, L0022
L0038  b        L0052
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      x0, xzr
L0042  ldr      x22, [sp], #0x30
L0043  ret
L0044  ldr      x0, [x19, #0x40]
L0045  cbz      x0, L0052
L0046  ldr      x2, [x22]
L0047  mov      w1, w20
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  ldr      x22, [sp], #0x30
L0051  b        ext_00039
L0052  bl       ext_00011

; 101201  BattleHeroMgr::GetSpecialAttrValue(attrType)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x8fd]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xdd0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x9e0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x21, #0x8fd]
L0024  adrp     x25, ext_00001
L0025  ldr      x0, [x20, #0x28]
L0026  ldr      x25, [x25, #0x698]
L0027  cbz      x0, L0116
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w8, #0
L0030  b.le     L0116
L0031  ldr      x8, [x25]
L0032  ldr      w9, [x8, #0xe0]
L0033  cbnz     w9, L0039
L0034  mov      x0, x8
L0035  bl       ext_00016
L0036  ldr      x0, [x20, #0x28]
L0037  cbz      x0, L0115
L0038  ldr      x8, [x25]
L0039  ldr      x8, [x8, #0xb8]
L0040  adrp     x26, ext_00001
L0041  adrp     x27, ext_00191
L0042  mov      w21, wzr
L0043  ldr      x22, [x8, #0x30]
L0044  ldr      x26, [x26, #0x9e0]
L0045  ldr      x27, [x27, #0xdd0]
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w21, w8
L0048  b.ge     L0123
L0049  mov      w23, wzr
L0050  ldr      x2, [x26]
L0051  mov      w1, w21
L0052  bl       ext_00039
L0053  cbz      x0, L0115
L0054  ldr      w8, [x0, #0x28]
L0055  cmp      w23, w8
L0056  b.ge     L0112
L0057  ldr      x0, [x20, #0x28]
L0058  cbz      x0, L0115
L0059  ldr      x2, [x26]
L0060  mov      w1, w21
L0061  bl       ext_00039
L0062  cbz      x0, L0115
L0063  ldr      x0, [x0, #0x30]
L0064  cbz      x0, L0115
L0065  ldr      x2, [x27]
L0066  mov      w1, w23
L0067  bl       ext_00039
L0068  cbz      x0, L0115
L0069  ldrh     w8, [x0, #0x10]
L0070  cmp      w8, w19, uxth
L0071  b.ne     L0108
L0072  ldr      x0, [x20, #0x28]
L0073  cbz      x0, L0115
L0074  ldr      x2, [x26]
L0075  mov      w1, w21
L0076  bl       ext_00039
L0077  cbz      x0, L0115
L0078  ldr      x0, [x0, #0x30]
L0079  cbz      x0, L0115
L0080  ldr      x2, [x27]
L0081  mov      w1, w23
L0082  bl       ext_00039
L0083  cbz      x0, L0115
L0084  ldr      x8, [x25]
L0085  ldr      x24, [x0, #0x18]
L0086  ldr      w9, [x8, #0xe0]
L0087  cbnz     w9, L0090
L0088  mov      x0, x8
L0089  bl       ext_00016
L0090  mov      x0, x24
L0091  mov      x1, x22
L0092  mov      x2, xzr
L0093  bl       FP::op_GreaterThan
L0094  tbz      w0, #0, L0108
L0095  ldr      x0, [x20, #0x28]
L0096  cbz      x0, L0115
L0097  ldr      x2, [x26]
L0098  mov      w1, w21
L0099  bl       ext_00039
L0100  cbz      x0, L0115
L0101  ldr      x0, [x0, #0x30]
L0102  cbz      x0, L0115
L0103  ldr      x2, [x27]
L0104  mov      w1, w23
L0105  bl       ext_00039
L0106  cbz      x0, L0115
L0107  ldr      x22, [x0, #0x18]
L0108  ldr      x0, [x20, #0x28]
L0109  add      w23, w23, #1
L0110  cbnz     x0, L0050
L0111  b        L0115
L0112  ldr      x0, [x20, #0x28]
L0113  add      w21, w21, #1
L0114  cbnz     x0, L0046
L0115  bl       ext_00011
L0116  ldr      x0, [x25]
L0117  ldr      w8, [x0, #0xe0]
L0118  cbnz     w8, L0121
L0119  bl       ext_00016
L0120  ldr      x0, [x25]
L0121  ldr      x8, [x0, #0xb8]
L0122  ldr      x22, [x8, #0x30]
L0123  mov      x0, x22
L0124  ldp      x19, x30, [sp, #0x40]
L0125  ldp      x21, x20, [sp, #0x30]
L0126  ldp      x23, x22, [sp, #0x20]
L0127  ldp      x25, x24, [sp, #0x10]
L0128  ldp      x27, x26, [sp], #0x50
L0129  ret

; 101202  BattleHeroMgr::ThirdTeamHeroCopyDataList()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8fe]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9d8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8fe]
L0011  ldr      x8, [x19, #0x90]
L0012  cbz      x8, L0034
L0013  ldr      w8, [x8, #0x18]
L0014  cmp      w8, #1
L0015  b.lt     L0030
L0016  ldr      x0, [x19, #0x10]
L0017  cbz      x0, L0034
L0018  mov      x1, xzr
L0019  bl       BattlePlayer::get_Context
L0020  cbz      x0, L0034
L0021  ldr      x0, [x0, #0x78]
L0022  cbz      x0, L0031
L0023  mov      x1, xzr
L0024  bl       BattleLevelLogic::GetChapterType
L0025  cmp      w0, #0x12
L0026  mov      x0, xzr
L0027  b.ne     L0031
L0028  ldr      x0, [x19, #0x90]
L0029  b        L0031
L0030  mov      x0, xzr
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  ret
L0034  bl       ext_00011

; 101203  BattleHeroMgr::CheckCanCreateHero(heroId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x23, ext_00191
L0006  ldrb     w8, [x21, #0x8ff]
L0007  ldr      x23, [x23, #0xe70]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe68]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x8ff]
L0022  ldr      x0, [x23]
L0023  bl       ext_00030
L0024  cbz      x0, L0082
L0025  mov      w1, w20
L0026  bl       HeroConfigMgr::GetHeroConfig
L0027  cbz      x0, L0077
L0028  mov      x20, x0
L0029  ldr      x0, [x19, #0x40]
L0030  cbz      x0, L0082
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w8, #9
L0033  b.gt     L0076
L0034  cmp      w8, #1
L0035  b.lt     L0074
L0036  adrp     x24, ext_00191
L0037  ldr      x24, [x24, #0xe68]
L0038  mov      w21, wzr
L0039  ldr      x2, [x24]
L0040  mov      w1, w21
L0041  bl       ext_00039
L0042  mov      x1, xzr
L0043  mov      x2, xzr
L0044  bl       ActorEntity::op_Equality
L0045  tbnz     w0, #0, L0068
L0046  ldr      x0, [x23]
L0047  bl       ext_00030
L0048  ldr      x8, [x19, #0x40]
L0049  cbz      x8, L0082
L0050  ldr      x2, [x24]
L0051  mov      x22, x0
L0052  mov      x0, x8
L0053  mov      w1, w21
L0054  bl       ext_00039
L0055  cbz      x0, L0082
L0056  ldr      x8, [x0]
L0057  ldp      x9, x1, [x8, #0x1a8]
L0058  blr      x9
L0059  cbz      x22, L0082
L0060  mov      w1, w0
L0061  mov      x0, x22
L0062  bl       HeroConfigMgr::GetHeroConfig
L0063  cbz      x0, L0068
L0064  ldr      w8, [x0, #0x20]
L0065  ldr      w9, [x20, #0x20]
L0066  cmp      w8, w9
L0067  b.eq     L0076
L0068  ldr      x0, [x19, #0x40]
L0069  cbz      x0, L0082
L0070  ldr      w8, [x0, #0x18]
L0071  add      w21, w21, #1
L0072  cmp      w21, w8
L0073  b.lt     L0039
L0074  mov      w0, #1
L0075  b        L0077
L0076  mov      w0, wzr
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x23, x22, [sp, #0x10]
L0080  ldr      x24, [sp], #0x40
L0081  ret
L0082  bl       ext_00011

; 101204  BattleHeroMgr::CheckCanCreateSlaveTeamHero(heroId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x23, ext_00191
L0006  ldrb     w8, [x21, #0x900]
L0007  ldr      x23, [x23, #0xe70]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe68]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x900]
L0022  ldr      x0, [x23]
L0023  bl       ext_00030
L0024  cbz      x0, L0082
L0025  mov      w1, w20
L0026  bl       HeroConfigMgr::GetHeroConfig
L0027  cbz      x0, L0077
L0028  mov      x20, x0
L0029  ldr      x0, [x19, #0x50]
L0030  cbz      x0, L0082
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w8, #9
L0033  b.gt     L0076
L0034  cmp      w8, #1
L0035  b.lt     L0074
L0036  adrp     x24, ext_00191
L0037  ldr      x24, [x24, #0xe68]
L0038  mov      w21, wzr
L0039  ldr      x2, [x24]
L0040  mov      w1, w21
L0041  bl       ext_00039
L0042  mov      x1, xzr
L0043  mov      x2, xzr
L0044  bl       ActorEntity::op_Equality
L0045  tbnz     w0, #0, L0068
L0046  ldr      x0, [x23]
L0047  bl       ext_00030
L0048  ldr      x8, [x19, #0x50]
L0049  cbz      x8, L0082
L0050  ldr      x2, [x24]
L0051  mov      x22, x0
L0052  mov      x0, x8
L0053  mov      w1, w21
L0054  bl       ext_00039
L0055  cbz      x0, L0082
L0056  ldr      x8, [x0]
L0057  ldp      x9, x1, [x8, #0x1a8]
L0058  blr      x9
L0059  cbz      x22, L0082
L0060  mov      w1, w0
L0061  mov      x0, x22
L0062  bl       HeroConfigMgr::GetHeroConfig
L0063  cbz      x0, L0068
L0064  ldr      w8, [x0, #0x20]
L0065  ldr      w9, [x20, #0x20]
L0066  cmp      w8, w9
L0067  b.eq     L0076
L0068  ldr      x0, [x19, #0x50]
L0069  cbz      x0, L0082
L0070  ldr      w8, [x0, #0x18]
L0071  add      w21, w21, #1
L0072  cmp      w21, w8
L0073  b.lt     L0039
L0074  mov      w0, #1
L0075  b        L0077
L0076  mov      w0, wzr
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x23, x22, [sp, #0x10]
L0080  ldr      x24, [sp], #0x40
L0081  ret
L0082  bl       ext_00011

; 101205  BattleHeroMgr::CalcHeroBornIdx(heroId)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x23, ext_00191
L0006  ldrb     w8, [x21, #0x901]
L0007  ldr      x23, [x23, #0xe70]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe68]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x901]
L0022  ldr      x0, [x23]
L0023  bl       ext_00030
L0024  cbz      x0, L0095
L0025  mov      w1, w20
L0026  bl       HeroConfigMgr::GetHeroConfig
L0027  ldr      x8, [x19, #0x10]
L0028  cbz      x8, L0095
L0029  mov      x21, x0
L0030  mov      x0, x8
L0031  mov      x1, xzr
L0032  bl       BattlePlayer::get_Context
L0033  cbz      x0, L0095
L0034  ldr      x8, [x19, #0x10]
L0035  cbz      x8, L0095
L0036  ldr      x0, [x0, #0x38]
L0037  cbz      x0, L0095
L0038  ldr      x1, [x8, #0x18]
L0039  mov      x2, xzr
L0040  bl       PlayerManager::GetPlayerIndex
L0041  cbz      x21, L0048
L0042  ldr      w8, [x21, #0x20]
L0043  mov      w20, w0
L0044  cmp      w8, #1
L0045  b.ne     L0050
L0046  mov      w8, wzr
L0047  b        L0088
L0048  mov      w0, #-1
L0049  b        L0090
L0050  ldr      x8, [x19, #0x40]
L0051  cbz      x8, L0095
L0052  adrp     x24, ext_00191
L0053  ldr      x24, [x24, #0xe68]
L0054  mov      w21, wzr
L0055  ldr      w8, [x8, #0x18]
L0056  cmp      w21, w8
L0057  b.ge     L0083
L0058  ldr      x0, [x23]
L0059  bl       ext_00030
L0060  ldr      x8, [x19, #0x40]
L0061  cbz      x8, L0095
L0062  ldr      x2, [x24]
L0063  mov      x22, x0
L0064  mov      x0, x8
L0065  mov      w1, w21
L0066  bl       ext_00039
L0067  cbz      x0, L0095
L0068  ldr      x8, [x0]
L0069  ldp      x9, x1, [x8, #0x1a8]
L0070  blr      x9
L0071  cbz      x22, L0095
L0072  mov      w1, w0
L0073  mov      x0, x22
L0074  bl       HeroConfigMgr::GetHeroConfig
L0075  cbz      x0, L0079
L0076  ldr      w8, [x0, #0x20]
L0077  cmp      w8, #1
L0078  b.eq     L0085
L0079  ldr      x8, [x19, #0x40]
L0080  add      w21, w21, #1
L0081  cbnz     x8, L0055
L0082  b        L0095
L0083  add      w8, w8, #1
L0084  b        L0088
L0085  ldr      x8, [x19, #0x40]
L0086  cbz      x8, L0095
L0087  ldr      w8, [x8, #0x18]
L0088  add      w9, w20, w20, lsl #2
L0089  add      w0, w8, w9
L0090  ldp      x19, x30, [sp, #0x30]
L0091  ldp      x21, x20, [sp, #0x20]
L0092  ldp      x23, x22, [sp, #0x10]
L0093  ldr      x24, [sp], #0x40
L0094  ret
L0095  bl       ext_00011

; 101206  BattleHeroMgr::CreateHero(heroId, mergeLv, side, bornType, isFrozen, bornIdx, heroData)
L0000  sub      sp, sp, #0x90
L0001  stp      x27, x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x26, ext_00000
L0007  ldrb     w8, [x26, #0x902]
L0008  mov      x19, x7
L0009  mov      w23, w6
L0010  mov      w24, w5
L0011  mov      w21, w4
L0012  mov      w22, w3
L0013  mov      w25, w1
L0014  mov      x20, x0
L0015  tbnz     w8, #0, L0039
L0016  adrp     x0, ext_00018
L0017  ldr      x0, [x0, #0xb50]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x498]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xe78]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00018
L0026  ldr      x0, [x0, #0xb58]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00137
L0029  ldr      x0, [x0, #0x148]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xe80]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0xc78]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x26, #0x902]
L0039  mov      x0, x20
L0040  mov      w1, w25
L0041  stp      xzr, xzr, [sp, #0x28]
L0042  str      xzr, [sp, #0x20]
L0043  bl       BattleHeroMgr::CheckCanCreateHero
L0044  mov      w8, w0
L0045  mov      x0, xzr
L0046  tbz      w8, #0, L0167
L0047  adrp     x27, ext_00023
L0048  ldr      x27, [x27, #0x498]
L0049  cbnz     x19, L0055
L0050  mov      x0, x20
L0051  mov      w1, w25
L0052  bl       BattleHeroMgr::GetHeroBaseData
L0053  mov      x19, x0
L0054  cbz      x0, L0133
L0055  ldr      x0, [x20, #0x10]
L0056  cbz      x0, L0174
L0057  mov      x1, xzr
L0058  bl       BattlePlayer::get_Context
L0059  cbz      x0, L0174
L0060  ldr      x8, [x0, #0x78]
L0061  cbz      x8, L0174
L0062  ldr      x26, [x8, #0x50]
L0063  cbz      x26, L0104
L0064  tbz      w23, #0x1f, L0070
L0065  mov      x0, x20
L0066  mov      w1, w25
L0067  bl       BattleHeroMgr::CalcHeroBornIdx
L0068  mov      w23, w0
L0069  tbnz     w0, #0x1f, L0166
L0070  adrp     x25, ext_00191
L0071  ldr      x25, [x25, #0xe78]
L0072  add      x8, sp, #8
L0073  mov      x0, x26
L0074  mov      w1, w23
L0075  mov      x2, xzr
L0076  bl       MapInfo::GridIdxToWorldPos
L0077  ldur     q0, [sp, #8]
L0078  ldr      x8, [sp, #0x18]
L0079  ldr      x0, [x25]
L0080  str      q0, [sp, #0x20]
L0081  str      x8, [sp, #0x30]
L0082  bl       ext_00004
L0083  mov      w8, #1
L0084  mov      w9, #-1
L0085  mov      x1, xzr
L0086  mov      x25, x0
L0087  str      w8, [x0, #0x10]
L0088  str      w9, [x0, #0x1c]
L0089  bl       ext_00015
L0090  cbz      x25, L0174
L0091  and      w8, w24, #1
L0092  stp      w22, w21, [x25, #0x10]
L0093  str      w23, [x25, #0x1c]
L0094  strb     w8, [x25, #0x18]
L0095  ldr      x8, [sp, #0x30]
L0096  ldr      q0, [sp, #0x20]
L0097  mov      x0, x20
L0098  mov      x1, x19
L0099  mov      x2, x25
L0100  str      x8, [x25, #0x30]
L0101  str      q0, [x25, #0x20]
L0102  bl       BattleHeroMgr::CreateHero
L0103  b        L0167
L0104  adrp     x8, ext_00018
L0105  ldr      x8, [x8, #0xb50]
L0106  ldr      x19, [x8]
L0107  ldr      x8, [x19, #0x38]
L0108  cbnz     x8, L0112
L0109  mov      x0, x19
L0110  bl       ext_00068
L0111  ldr      x8, [x19, #0x38]
L0112  ldr      x0, [x8, #0x10]
L0113  ldrb     w8, [x0, #0x135]
L0114  tbnz     w8, #0, L0116
L0115  bl       ext_00069
L0116  ldr      w8, [x0, #0xe0]
L0117  cbnz     w8, L0119
L0118  bl       ext_00016
L0119  ldr      x8, [x19, #0x38]
L0120  ldr      x0, [x8, #0x10]
L0121  ldrb     w8, [x0, #0x135]
L0122  tbnz     w8, #0, L0124
L0123  bl       ext_00069
L0124  ldr      x8, [x27]
L0125  ldr      x9, [x0, #0xb8]
L0126  adrp     x20, ext_00191
L0127  ldr      w10, [x8, #0xe0]
L0128  ldr      x19, [x9]
L0129  ldr      x20, [x20, #0xc78]
L0130  cbnz     w10, L0162
L0131  mov      x0, x8
L0132  b        L0161
L0133  adrp     x8, ext_00018
L0134  ldr      x8, [x8, #0xb58]
L0135  adrp     x20, ext_00137
L0136  mov      w1, #1
L0137  ldr      x0, [x8]
L0138  ldr      x20, [x20, #0x148]
L0139  bl       ext_00007
L0140  mov      x19, x0
L0141  ldr      x0, [x20]
L0142  add      x1, sp, #8
L0143  str      w25, [sp, #8]
L0144  bl       ext_00040
L0145  cbz      x19, L0174
L0146  mov      x20, x0
L0147  cbz      x0, L0153
L0148  ldr      x8, [x19]
L0149  mov      x0, x20
L0150  ldr      x1, [x8, #0x40]
L0151  bl       ext_00019
L0152  cbz      x0, L0176
L0153  ldr      w8, [x19, #0x18]
L0154  cbz      w8, L0175
L0155  str      x20, [x19, #0x20]
L0156  ldr      x0, [x27]
L0157  adrp     x20, ext_00191
L0158  ldr      w8, [x0, #0xe0]
L0159  ldr      x20, [x20, #0xe80]
L0160  cbnz     w8, L0162
L0161  bl       ext_00016
L0162  ldr      x0, [x20]
L0163  mov      x1, x19
L0164  mov      x2, xzr
L0165  bl       ext_00262
L0166  mov      x0, xzr
L0167  ldp      x19, x30, [sp, #0x80]
L0168  ldp      x21, x20, [sp, #0x70]
L0169  ldp      x23, x22, [sp, #0x60]
L0170  ldp      x25, x24, [sp, #0x50]
L0171  ldp      x27, x26, [sp, #0x40]
L0172  add      sp, sp, #0x90
L0173  ret
L0174  bl       ext_00011
L0175  bl       ext_00012
L0176  bl       ext_00020
L0177  mov      x1, xzr
L0178  bl       ext_00021

; 101207  BattleHeroMgr::CreateSlaveTeamHero(heroData, side)
L0000  sub      sp, sp, #0xd0
L0001  str      x22, [sp, #0xa0]
L0002  stp      x21, x20, [sp, #0xb0]
L0003  stp      x19, x30, [sp, #0xc0]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x903]
L0006  mov      w22, w2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xe78]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xd60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0x903]
L0021  cbz      x19, L0093
L0022  ldr      w1, [x19, #0x14]
L0023  mov      x0, x20
L0024  bl       BattleHeroMgr::CheckCanCreateSlaveTeamHero
L0025  tbz      w0, #0, L0087
L0026  adrp     x8, ext_00191
L0027  ldr      x8, [x8, #0xe78]
L0028  ldr      x0, [x8]
L0029  bl       ext_00004
L0030  mov      w8, #1
L0031  mov      w9, #-1
L0032  mov      x1, xzr
L0033  mov      x21, x0
L0034  str      w8, [x0, #0x10]
L0035  str      w9, [x0, #0x1c]
L0036  bl       ext_00015
L0037  cbz      x21, L0093
L0038  str      w22, [x21, #0x10]
L0039  ldr      x8, [x20, #0x50]
L0040  cbz      x8, L0093
L0041  ldr      w8, [x8, #0x18]
L0042  adrp     x22, ext_00001
L0043  ldr      x22, [x22, #0x688]
L0044  add      x0, sp, #0x68
L0045  add      w9, w8, #0x3e8
L0046  str      w9, [x21, #0x1c]
L0047  ldur     q0, [x20, #0x58]
L0048  ldr      x9, [x20, #0x68]
L0049  add      w8, w8, w8, lsl #2
L0050  lsl      w1, w8, #1
L0051  mov      w2, wzr
L0052  mov      w3, wzr
L0053  mov      x4, xzr
L0054  stp      xzr, xzr, [sp, #0x70]
L0055  str      xzr, [sp, #0x68]
L0056  str      x9, [sp, #0x90]
L0057  str      q0, [sp, #0x80]
L0058  bl       TSVector::.ctor
L0059  ldr      x0, [x22]
L0060  ldr      w8, [x0, #0xe0]
L0061  cbnz     w8, L0063
L0062  bl       ext_00016
L0063  ldr      x8, [sp, #0x90]
L0064  ldr      q0, [sp, #0x80]
L0065  ldur     q1, [sp, #0x68]
L0066  ldr      x9, [sp, #0x78]
L0067  str      x8, [sp, #0x30]
L0068  add      x8, sp, #0x38
L0069  add      x0, sp, #0x20
L0070  mov      x1, sp
L0071  mov      x2, xzr
L0072  str      q0, [sp, #0x20]
L0073  str      q1, [sp]
L0074  str      x9, [sp, #0x10]
L0075  bl       TSVector::op_Addition
L0076  ldr      x8, [sp, #0x48]
L0077  ldur     q0, [sp, #0x38]
L0078  mov      x0, x20
L0079  mov      x1, x19
L0080  mov      x2, x21
L0081  str      x8, [sp, #0x60]
L0082  str      q0, [sp, #0x50]
L0083  str      x8, [x21, #0x30]
L0084  str      q0, [x21, #0x20]
L0085  bl       BattleHeroMgr::CreateHero
L0086  b        L0088
L0087  mov      x0, xzr
L0088  ldp      x19, x30, [sp, #0xc0]
L0089  ldp      x21, x20, [sp, #0xb0]
L0090  ldr      x22, [sp, #0xa0]
L0091  add      sp, sp, #0xd0
L0092  ret
L0093  bl       ext_00011

; 101208  BattleHeroMgr::CreateHero(heroData, heroParam)
L0000  sub      sp, sp, #0xf0
L0001  stp      x28, x27, [sp, #0x90]
L0002  stp      x26, x25, [sp, #0xa0]
L0003  stp      x24, x23, [sp, #0xb0]
L0004  stp      x22, x21, [sp, #0xc0]
L0005  stp      x20, x19, [sp, #0xd0]
L0006  stp      x29, x30, [sp, #0xe0]
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0x904]
L0009  mov      x20, x2
L0010  mov      x21, x1
L0011  mov      x26, x0
L0012  tbnz     w8, #0, L0072
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0xe90]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xe70]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xe88]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xd78]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0x558]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xd80]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xd88]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0xda0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0xda8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00017
L0041  ldr      x0, [x0, #0x508]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00191
L0044  ldr      x0, [x0, #0xdb8]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00023
L0047  ldr      x0, [x0, #0x538]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00191
L0050  ldr      x0, [x0, #0xdc0]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00191
L0053  ldr      x0, [x0, #0xdc8]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00191
L0056  ldr      x0, [x0, #0xdd8]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00023
L0059  ldr      x0, [x0, #0x548]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00023
L0062  ldr      x0, [x0, #0x40]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00001
L0065  ldr      x0, [x0, #0x688]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00001
L0068  ldr      x0, [x0, #0x9e8]
L0069  bl       ext_00002
L0070  mov      w8, #1
L0071  strb     w8, [x19, #0x904]
L0072  cbz      x20, L0092
L0073  cbz      x21, L0529
L0074  adrp     x22, ext_00137
L0075  ldr      x22, [x22, #0xe90]
L0076  ldr      w27, [x21, #0x14]
L0077  ldr      x0, [x22]
L0078  bl       ext_00030
L0079  cbz      x0, L0529
L0080  ldr      w2, [x21, #0x18]
L0081  adrp     x19, ext_00191
L0082  ldr      x19, [x19, #0xe70]
L0083  mov      w1, w27
L0084  bl       SkinConfigMgr::GetSkinBaseConfig
L0085  cbz      x0, L0094
L0086  ldr      x0, [x22]
L0087  bl       ext_00030
L0088  cbz      x0, L0529
L0089  ldp      w1, w2, [x21, #0x18]
L0090  bl       SkinConfigMgr::GetUpStarConfig
L0091  b        L0099
L0092  mov      x0, xzr
L0093  b        L0521
L0094  ldr      x0, [x19]
L0095  bl       ext_00030
L0096  cbz      x0, L0529
L0097  mov      w1, w27
L0098  bl       HeroConfigMgr::GetHeroConfig
L0099  ldr      x0, [x19]
L0100  bl       ext_00030
L0101  cbz      x0, L0529
L0102  ldr      w2, [x21, #0x24]
L0103  adrp     x19, ext_00191
L0104  ldr      x19, [x19, #0xe88]
L0105  mov      w1, w27
L0106  mov      w3, wzr
L0107  bl       HeroConfigMgr::GetHeroStarGrowUpConfig
L0108  cbz      x0, L0111
L0109  ldr      w24, [x0, #0x1c]
L0110  b        L0112
L0111  mov      w24, #1
L0112  ldr      x0, [x19]
L0113  bl       ext_00004
L0114  mov      x1, xzr
L0115  mov      x23, x0
L0116  bl       HeroCreateParam::.ctor
L0117  cbz      x23, L0529
L0118  adrp     x8, ext_00023
L0119  ldr      x8, [x8, #0x40]
L0120  str      w27, [x23, #0x10]
L0121  ldr      w25, [x21, #0x20]
L0122  ldr      x0, [x8]
L0123  ldr      w8, [x0, #0xe0]
L0124  cbnz     w8, L0126
L0125  bl       ext_00016
L0126  mov      w0, w24
L0127  mov      w1, w25
L0128  mov      x2, xzr
L0129  bl       ext_00447
L0130  str      w0, [x23, #0x18]
L0131  ldr      w8, [x21, #0x24]
L0132  str      w8, [x23, #0x30]
L0133  ldr      x8, [x21, #0x18]
L0134  str      x8, [x23, #0x20]
L0135  ldr      w8, [x21, #0x10]
L0136  str      w0, [x23, #0x1c]
L0137  ldr      x0, [x23, #0x40]
L0138  str      w8, [x23, #0x14]
L0139  ldr      w8, [x20, #0x14]
L0140  str      w8, [x23, #0x28]
L0141  ldr      w8, [x20, #0x1c]
L0142  str      w8, [x23, #0x2c]
L0143  ldrb     w8, [x20, #0x18]
L0144  strb     w8, [x23, #0x34]
L0145  ldr      x8, [x21, #0x40]
L0146  str      x8, [x23, #0x38]
L0147  cbz      x0, L0529
L0148  str      w27, [sp, #4]
L0149  str      x26, [sp, #8]
L0150  adrp     x8, ext_00191
L0151  ldr      x8, [x8, #0xd78]
L0152  ldr      x1, [x21, #0x48]
L0153  ldr      x2, [x8]
L0154  bl       ext_00445
L0155  ldr      x8, [x23, #0x48]
L0156  cbz      x8, L0529
L0157  ldr      w9, [x8, #0x1c]
L0158  add      w9, w9, #1
L0159  stp      wzr, w9, [x8, #0x18]
L0160  ldrb     w8, [x21, #0x50]
L0161  strb     w8, [x23, #0x50]
L0162  ldrb     w8, [x21, #0x70]
L0163  strb     w8, [x23, #0x70]
L0164  ldr      x0, [x21, #0x38]
L0165  cbz      x0, L0529
L0166  adrp     x19, ext_00023
L0167  adrp     x22, ext_00023
L0168  adrp     x26, ext_00191
L0169  adrp     x27, ext_00191
L0170  adrp     x28, ext_00191
L0171  adrp     x29, ext_00191
L0172  ldr      x19, [x19, #0x548]
L0173  ldr      x22, [x22, #0x558]
L0174  ldr      x26, [x26, #0xdc8]
L0175  ldr      x27, [x27, #0xd80]
L0176  ldr      x28, [x28, #0xdd8]
L0177  ldr      x29, [x29, #0xd88]
L0178  mov      w24, wzr
L0179  ldr      w8, [x0, #0x18]
L0180  cmp      w24, w8
L0181  b.ge     L0212
L0182  ldr      x2, [x19]
L0183  ldr      x25, [x23, #0x48]
L0184  mov      w1, w24
L0185  bl       ext_00193
L0186  cbz      x25, L0529
L0187  ldr      w10, [x25, #0x1c]
L0188  ldr      x8, [x25, #0x10]
L0189  ldr      x9, [x22]
L0190  add      w10, w10, #1
L0191  str      w10, [x25, #0x1c]
L0192  cbz      x8, L0529
L0193  ldrsw    x10, [x25, #0x18]
L0194  ldr      w11, [x8, #0x18]
L0195  mov      w1, w0
L0196  cmp      w10, w11
L0197  b.hs     L0203
L0198  add      w9, w10, #1
L0199  add      x8, x8, x10, lsl #2
L0200  str      w9, [x25, #0x18]
L0201  str      w1, [x8, #0x20]
L0202  b        L0208
L0203  ldr      x8, [x9, #0x20]
L0204  mov      x0, x25
L0205  ldr      x8, [x8, #0xc0]
L0206  ldr      x2, [x8, #0x70]
L0207  bl       ext_00088
L0208  ldr      x0, [x21, #0x38]
L0209  add      w24, w24, #1
L0210  cbnz     x0, L0179
L0211  b        L0529
L0212  ldr      x8, [x23, #0x58]
L0213  cbz      x8, L0529
L0214  ldr      w9, [x8, #0x1c]
L0215  add      w9, w9, #1
L0216  stp      wzr, w9, [x8, #0x18]
L0217  ldr      x0, [x21, #0x58]
L0218  cbz      x0, L0529
L0219  mov      w24, wzr
L0220  ldr      w8, [x0, #0x18]
L0221  cmp      w24, w8
L0222  b.ge     L0253
L0223  ldr      x2, [x19]
L0224  ldr      x25, [x23, #0x58]
L0225  mov      w1, w24
L0226  bl       ext_00193
L0227  cbz      x25, L0529
L0228  ldr      w10, [x25, #0x1c]
L0229  ldr      x8, [x25, #0x10]
L0230  ldr      x9, [x22]
L0231  add      w10, w10, #1
L0232  str      w10, [x25, #0x1c]
L0233  cbz      x8, L0529
L0234  ldrsw    x10, [x25, #0x18]
L0235  ldr      w11, [x8, #0x18]
L0236  mov      w1, w0
L0237  cmp      w10, w11
L0238  b.hs     L0244
L0239  add      w9, w10, #1
L0240  add      x8, x8, x10, lsl #2
L0241  str      w9, [x25, #0x18]
L0242  str      w1, [x8, #0x20]
L0243  b        L0249
L0244  ldr      x8, [x9, #0x20]
L0245  mov      x0, x25
L0246  ldr      x8, [x8, #0xc0]
L0247  ldr      x2, [x8, #0x70]
L0248  bl       ext_00088
L0249  ldr      x0, [x21, #0x58]
L0250  add      w24, w24, #1
L0251  cbnz     x0, L0220
L0252  b        L0529
L0253  ldr      x8, [x23, #0x78]
L0254  cbz      x8, L0529
L0255  ldr      w9, [x8, #0x1c]
L0256  add      w9, w9, #1
L0257  stp      wzr, w9, [x8, #0x18]
L0258  ldr      x0, [x21, #0x78]
L0259  cbz      x0, L0529
L0260  mov      w24, wzr
L0261  ldr      w8, [x0, #0x18]
L0262  cmp      w24, w8
L0263  b.ge     L0294
L0264  ldr      x2, [x19]
L0265  ldr      x25, [x23, #0x78]
L0266  mov      w1, w24
L0267  bl       ext_00193
L0268  cbz      x25, L0529
L0269  ldr      w10, [x25, #0x1c]
L0270  ldr      x8, [x25, #0x10]
L0271  ldr      x9, [x22]
L0272  add      w10, w10, #1
L0273  str      w10, [x25, #0x1c]
L0274  cbz      x8, L0529
L0275  ldrsw    x10, [x25, #0x18]
L0276  ldr      w11, [x8, #0x18]
L0277  mov      w1, w0
L0278  cmp      w10, w11
L0279  b.hs     L0285
L0280  add      w9, w10, #1
L0281  add      x8, x8, x10, lsl #2
L0282  str      w9, [x25, #0x18]
L0283  str      w1, [x8, #0x20]
L0284  b        L0290
L0285  ldr      x8, [x9, #0x20]
L0286  mov      x0, x25
L0287  ldr      x8, [x8, #0xc0]
L0288  ldr      x2, [x8, #0x70]
L0289  bl       ext_00088
L0290  ldr      x0, [x21, #0x78]
L0291  add      w24, w24, #1
L0292  cbnz     x0, L0261
L0293  b        L0529
L0294  ldr      x8, [x23, #0x80]
L0295  cbz      x8, L0529
L0296  ldr      w9, [x8, #0x1c]
L0297  add      w9, w9, #1
L0298  stp      wzr, w9, [x8, #0x18]
L0299  ldr      x0, [x21, #0x80]
L0300  cbz      x0, L0529
L0301  mov      w24, wzr
L0302  ldr      w8, [x0, #0x18]
L0303  cmp      w24, w8
L0304  b.ge     L0335
L0305  ldr      x2, [x19]
L0306  ldr      x25, [x23, #0x80]
L0307  mov      w1, w24
L0308  bl       ext_00193
L0309  cbz      x25, L0529
L0310  ldr      w10, [x25, #0x1c]
L0311  ldr      x8, [x25, #0x10]
L0312  ldr      x9, [x22]
L0313  add      w10, w10, #1
L0314  str      w10, [x25, #0x1c]
L0315  cbz      x8, L0529
L0316  ldrsw    x10, [x25, #0x18]
L0317  ldr      w11, [x8, #0x18]
L0318  mov      w1, w0
L0319  cmp      w10, w11
L0320  b.hs     L0326
L0321  add      w9, w10, #1
L0322  add      x8, x8, x10, lsl #2
L0323  str      w9, [x25, #0x18]
L0324  str      w1, [x8, #0x20]
L0325  b        L0331
L0326  ldr      x8, [x9, #0x20]
L0327  mov      x0, x25
L0328  ldr      x8, [x8, #0xc0]
L0329  ldr      x2, [x8, #0x70]
L0330  bl       ext_00088
L0331  ldr      x0, [x21, #0x80]
L0332  add      w24, w24, #1
L0333  cbnz     x0, L0302
L0334  b        L0529
L0335  ldr      x8, [x23, #0x60]
L0336  cbz      x8, L0529
L0337  ldp      w2, w9, [x8, #0x18]
L0338  add      w9, w9, #1
L0339  cmp      w2, #1
L0340  stp      wzr, w9, [x8, #0x18]
L0341  b.lt     L0346
L0342  ldr      x0, [x8, #0x10]
L0343  mov      w1, wzr
L0344  mov      x3, xzr
L0345  bl       ext_00059
L0346  ldr      x0, [x21, #0x60]
L0347  cbz      x0, L0529
L0348  mov      w24, wzr
L0349  ldr      w8, [x0, #0x18]
L0350  cmp      w24, w8
L0351  b.ge     L0382
L0352  ldr      x2, [x26]
L0353  ldr      x25, [x23, #0x60]
L0354  mov      w1, w24
L0355  bl       ext_00039
L0356  cbz      x25, L0529
L0357  ldr      w10, [x25, #0x1c]
L0358  ldr      x8, [x25, #0x10]
L0359  ldr      x9, [x27]
L0360  add      w10, w10, #1
L0361  str      w10, [x25, #0x1c]
L0362  cbz      x8, L0529
L0363  ldrsw    x10, [x25, #0x18]
L0364  ldr      w11, [x8, #0x18]
L0365  mov      x1, x0
L0366  cmp      w10, w11
L0367  b.hs     L0373
L0368  add      w9, w10, #1
L0369  add      x8, x8, x10, lsl #3
L0370  str      w9, [x25, #0x18]
L0371  str      x1, [x8, #0x20]
L0372  b        L0378
L0373  ldr      x8, [x9, #0x20]
L0374  mov      x0, x25
L0375  ldr      x8, [x8, #0xc0]
L0376  ldr      x2, [x8, #0x70]
L0377  bl       ext_00075
L0378  ldr      x0, [x21, #0x60]
L0379  add      w24, w24, #1
L0380  cbnz     x0, L0349
L0381  b        L0529
L0382  ldr      x8, [x23, #0x68]
L0383  cbz      x8, L0529
L0384  ldp      w2, w9, [x8, #0x18]
L0385  add      w9, w9, #1
L0386  cmp      w2, #1
L0387  stp      wzr, w9, [x8, #0x18]
L0388  b.lt     L0393
L0389  ldr      x0, [x8, #0x10]
L0390  mov      w1, wzr
L0391  mov      x3, xzr
L0392  bl       ext_00059
L0393  ldr      x0, [x21, #0x68]
L0394  cbz      x0, L0529
L0395  mov      w24, wzr
L0396  ldr      w8, [x0, #0x18]
L0397  cmp      w24, w8
L0398  b.ge     L0429
L0399  ldr      x2, [x28]
L0400  ldr      x25, [x23, #0x68]
L0401  mov      w1, w24
L0402  bl       ext_00039
L0403  cbz      x25, L0529
L0404  ldr      w10, [x25, #0x1c]
L0405  ldr      x8, [x25, #0x10]
L0406  ldr      x9, [x29]
L0407  add      w10, w10, #1
L0408  str      w10, [x25, #0x1c]
L0409  cbz      x8, L0529
L0410  ldrsw    x10, [x25, #0x18]
L0411  ldr      w11, [x8, #0x18]
L0412  mov      x1, x0
L0413  cmp      w10, w11
L0414  b.hs     L0420
L0415  add      w9, w10, #1
L0416  add      x8, x8, x10, lsl #3
L0417  str      w9, [x25, #0x18]
L0418  str      x1, [x8, #0x20]
L0419  b        L0425
L0420  ldr      x8, [x9, #0x20]
L0421  mov      x0, x25
L0422  ldr      x8, [x8, #0xc0]
L0423  ldr      x2, [x8, #0x70]
L0424  bl       ext_00075
L0425  ldr      x0, [x21, #0x68]
L0426  add      w24, w24, #1
L0427  cbnz     x0, L0396
L0428  b        L0529
L0429  ldr      x19, [sp, #8]
L0430  ldr      w2, [x20, #0x10]
L0431  mov      x0, x23
L0432  mov      x3, xzr
L0433  ldr      x1, [x19, #0x10]
L0434  bl       ActorEntityCreateData::CreateHeroCreateData
L0435  adrp     x21, ext_00001
L0436  ldr      x9, [x20, #0x30]
L0437  ldr      q0, [x20, #0x20]
L0438  ldr      x21, [x21, #0x688]
L0439  mov      x20, x0
L0440  str      x9, [sp, #0x80]
L0441  str      q0, [sp, #0x70]
L0442  ldr      x8, [x21]
L0443  ldr      w9, [x8, #0xe0]
L0444  cbnz     w9, L0448
L0445  mov      x0, x8
L0446  bl       ext_00016
L0447  ldr      x8, [x21]
L0448  ldr      x8, [x8, #0xb8]
L0449  ldr      w21, [sp, #4]
L0450  ldr      x9, [x8, #0xd8]
L0451  ldur     q0, [x8, #0xc8]
L0452  str      x9, [sp, #0x60]
L0453  str      q0, [sp, #0x50]
L0454  cbz      x20, L0529
L0455  ldr      q0, [sp, #0x70]
L0456  ldr      x8, [sp, #0x80]
L0457  ldr      q1, [sp, #0x50]
L0458  ldr      x9, [sp, #0x60]
L0459  add      x1, sp, #0x30
L0460  add      x2, sp, #0x10
L0461  mov      x0, x20
L0462  mov      x3, xzr
L0463  str      q0, [sp, #0x30]
L0464  str      x8, [sp, #0x40]
L0465  str      q1, [sp, #0x10]
L0466  str      x9, [sp, #0x20]
L0467  bl       ActorEntityCreateData::SetBornPos
L0468  ldr      w2, [x23, #0x18]
L0469  mov      x0, x19
L0470  mov      w1, w21
L0471  bl       BattleHeroMgr::CreateRunData
L0472  ldr      x0, [x19, #0x10]
L0473  cbz      x0, L0529
L0474  mov      x1, xzr
L0475  bl       BattlePlayer::get_Context
L0476  cbz      x0, L0529
L0477  ldr      x0, [x0, #0x40]
L0478  cbz      x0, L0529
L0479  mov      x1, x20
L0480  mov      x2, xzr
L0481  bl       ActorEntityMgr::CreateActorEntity
L0482  mov      x1, xzr
L0483  mov      x2, xzr
L0484  mov      x20, x0
L0485  bl       ActorEntity::op_Inequality
L0486  mov      w8, w0
L0487  mov      x0, xzr
L0488  tbz      w8, #0, L0521
L0489  mov      w1, #0xb
L0490  mov      x0, x20
L0491  mov      x2, xzr
L0492  mov      x3, xzr
L0493  bl       ActorEntityEventHelper::SendStateEvent
L0494  cbz      x20, L0529
L0495  ldr      x0, [x20, #0x28]
L0496  cbz      x0, L0529
L0497  bl       EntityVisualEventCache::Flush
L0498  ldr      x0, [x19, #0x10]
L0499  cbz      x0, L0529
L0500  mov      x1, xzr
L0501  bl       BattlePlayer::get_Context
L0502  cbz      x0, L0529
L0503  ldr      x8, [x19, #0x10]
L0504  cbz      x8, L0529
L0505  adrp     x9, ext_00001
L0506  ldr      x19, [x0, #0x78]
L0507  ldr      x8, [x8, #0x18]
L0508  ldr      x9, [x9, #0x9e8]
L0509  add      x1, sp, #0x70
L0510  str      x8, [sp, #0x70]
L0511  ldr      x0, [x9]
L0512  bl       ext_00040
L0513  cbz      x19, L0529
L0514  mov      x2, x0
L0515  mov      w1, #0x410
L0516  mov      w3, #1
L0517  mov      x0, x19
L0518  mov      w4, wzr
L0519  bl       Entity::SendVisualEvent
L0520  mov      x0, x20
L0521  ldp      x29, x30, [sp, #0xe0]
L0522  ldp      x20, x19, [sp, #0xd0]
L0523  ldp      x22, x21, [sp, #0xc0]
L0524  ldp      x24, x23, [sp, #0xb0]
L0525  ldp      x26, x25, [sp, #0xa0]
L0526  ldp      x28, x27, [sp, #0x90]
L0527  add      sp, sp, #0xf0
L0528  ret
L0529  bl       ext_00011

; 101209  BattleHeroMgr::CreateRunData(heroId, mergeLv)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x905]
L0005  mov      w20, w2
L0006  mov      w19, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe10]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xe18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe20]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x905]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x30]
L0022  cbz      x0, L0053
L0023  adrp     x8, ext_00191
L0024  ldr      x8, [x8, #0xe18]
L0025  add      x2, sp, #8
L0026  mov      w1, w19
L0027  ldr      x3, [x8]
L0028  bl       ext_00032
L0029  tbnz     w0, #0, L0049
L0030  adrp     x8, ext_00191
L0031  ldr      x8, [x8, #0xe20]
L0032  ldr      x0, [x8]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x22, x0
L0036  bl       HeroRunData::.ctor
L0037  cbz      x22, L0053
L0038  str      w19, [x22, #0x10]
L0039  str      w20, [x22, #0x28]
L0040  str      x22, [sp, #8]
L0041  ldr      x0, [x21, #0x30]
L0042  cbz      x0, L0053
L0043  adrp     x8, ext_00191
L0044  ldr      x8, [x8, #0xe10]
L0045  mov      w1, w19
L0046  mov      x2, x22
L0047  ldr      x3, [x8]
L0048  bl       ext_00033
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  ldr      x22, [sp], #0x30
L0052  ret
L0053  bl       ext_00011

; 101210  BattleHeroMgr::RecordHeroDamage(heroCfgID, damage)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x906]
L0006  mov      x20, x3
L0007  mov      x21, x2
L0008  mov      w22, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe18]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x906]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x19, #0x30]
L0027  cbz      x0, L0086
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xe18]
L0030  add      x2, sp, #8
L0031  mov      w1, w22
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xe20]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       HeroRunData::.ctor
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0086
L0044  str      w22, [x23, #0x10]
L0045  ldr      x0, [x19, #0x30]
L0046  cbz      x0, L0086
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xe10]
L0049  mov      w1, w22
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
L0053  ldr      x24, [sp, #8]
L0054  cbz      x24, L0086
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x23, x22, [x24, #0x18]
L0058  ldr      x0, [x8]
L0059  ldr      w8, [x0, #0xe0]
L0060  cbnz     w8, L0062
L0061  bl       ext_00016
L0062  mov      x0, x23
L0063  mov      x1, x22
L0064  mov      x2, x21
L0065  mov      x3, x20
L0066  mov      x4, xzr
L0067  bl       Int128::op_Addition
L0068  stp      x0, x1, [x24, #0x18]
L0069  ldr      x0, [x19, #0x10]
L0070  cbz      x0, L0086
L0071  mov      x1, xzr
L0072  bl       BattlePlayer::get_Context
L0073  cbz      x0, L0086
L0074  ldr      x0, [x0, #0x78]
L0075  cbz      x0, L0086
L0076  mov      w1, #0x401
L0077  mov      w3, #1
L0078  mov      x2, xzr
L0079  mov      w4, wzr
L0080  bl       Entity::SendVisualEvent
L0081  ldp      x19, x30, [sp, #0x30]
L0082  ldp      x21, x20, [sp, #0x20]
L0083  ldp      x23, x22, [sp, #0x10]
L0084  ldr      x24, [sp], #0x40
L0085  ret
L0086  bl       ext_00011

; 101211  BattleHeroMgr::RecordHeroHp(heroCfgID, hp)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x907]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe18]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0x907]
L0022  str      xzr, [sp, #8]
L0023  ldr      x0, [x22, #0x30]
L0024  cbz      x0, L0058
L0025  adrp     x8, ext_00191
L0026  ldr      x8, [x8, #0xe18]
L0027  add      x2, sp, #8
L0028  mov      w1, w21
L0029  ldr      x3, [x8]
L0030  bl       ext_00032
L0031  tbnz     w0, #0, L0050
L0032  adrp     x8, ext_00191
L0033  ldr      x8, [x8, #0xe20]
L0034  ldr      x0, [x8]
L0035  bl       ext_00004
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       HeroRunData::.ctor
L0039  str      x23, [sp, #8]
L0040  cbz      x23, L0058
L0041  str      w21, [x23, #0x10]
L0042  ldr      x0, [x22, #0x30]
L0043  cbz      x0, L0058
L0044  adrp     x8, ext_00191
L0045  ldr      x8, [x8, #0xe10]
L0046  mov      w1, w21
L0047  mov      x2, x23
L0048  ldr      x3, [x8]
L0049  bl       ext_00033
L0050  ldr      x8, [sp, #8]
L0051  cbz      x8, L0058
L0052  stp      x20, x19, [x8, #0x30]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  add      sp, sp, #0x40
L0057  ret
L0058  bl       ext_00011

; 101212  BattleHeroMgr::RecordHeroNo(heroCfgID, heroNo)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x908]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe10]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xe18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe20]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0x908]
L0020  str      xzr, [sp, #8]
L0021  ldr      x0, [x21, #0x30]
L0022  cbz      x0, L0055
L0023  adrp     x8, ext_00191
L0024  ldr      x8, [x8, #0xe18]
L0025  add      x2, sp, #8
L0026  mov      w1, w20
L0027  ldr      x3, [x8]
L0028  bl       ext_00032
L0029  tbnz     w0, #0, L0048
L0030  adrp     x8, ext_00191
L0031  ldr      x8, [x8, #0xe20]
L0032  ldr      x0, [x8]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x22, x0
L0036  bl       HeroRunData::.ctor
L0037  str      x22, [sp, #8]
L0038  cbz      x22, L0055
L0039  str      w20, [x22, #0x10]
L0040  ldr      x0, [x21, #0x30]
L0041  cbz      x0, L0055
L0042  adrp     x8, ext_00191
L0043  ldr      x8, [x8, #0xe10]
L0044  mov      w1, w20
L0045  mov      x2, x22
L0046  ldr      x3, [x8]
L0047  bl       ext_00033
L0048  ldr      x8, [sp, #8]
L0049  cbz      x8, L0055
L0050  str      w19, [x8, #0x14]
L0051  ldp      x19, x30, [sp, #0x20]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  ldr      x22, [sp], #0x30
L0054  ret
L0055  bl       ext_00011

; 101213  BattleHeroMgr::RecordHeroTotalHp(heroCfgID, totalHp)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x909]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe18]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0x909]
L0022  str      xzr, [sp, #8]
L0023  ldr      x0, [x22, #0x30]
L0024  cbz      x0, L0058
L0025  adrp     x8, ext_00191
L0026  ldr      x8, [x8, #0xe18]
L0027  add      x2, sp, #8
L0028  mov      w1, w21
L0029  ldr      x3, [x8]
L0030  bl       ext_00032
L0031  tbnz     w0, #0, L0050
L0032  adrp     x8, ext_00191
L0033  ldr      x8, [x8, #0xe20]
L0034  ldr      x0, [x8]
L0035  bl       ext_00004
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       HeroRunData::.ctor
L0039  str      x23, [sp, #8]
L0040  cbz      x23, L0058
L0041  str      w21, [x23, #0x10]
L0042  ldr      x0, [x22, #0x30]
L0043  cbz      x0, L0058
L0044  adrp     x8, ext_00191
L0045  ldr      x8, [x8, #0xe10]
L0046  mov      w1, w21
L0047  mov      x2, x23
L0048  ldr      x3, [x8]
L0049  bl       ext_00033
L0050  ldr      x8, [sp, #8]
L0051  cbz      x8, L0058
L0052  stp      x20, x19, [x8, #0x90]
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x23, x22, [sp, #0x10]
L0056  add      sp, sp, #0x40
L0057  ret
L0058  bl       ext_00011

; 101214  BattleHeroMgr::RecordHeroHealingValue(heroCfgID, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x90a]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe18]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x90a]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x30]
L0027  cbz      x0, L0078
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xe18]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xe20]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       HeroRunData::.ctor
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0078
L0044  str      w21, [x23, #0x10]
L0045  ldr      x0, [x22, #0x30]
L0046  cbz      x0, L0078
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xe10]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0078
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x68]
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
L0072  stp      x0, x1, [x23, #0x68]
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  add      sp, sp, #0x40
L0077  ret
L0078  bl       ext_00011

; 101215  BattleHeroMgr::RecordHeroShieldValue(heroCfgID, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x90b]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe18]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x90b]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x30]
L0027  cbz      x0, L0078
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xe18]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xe20]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       HeroRunData::.ctor
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0078
L0044  str      w21, [x23, #0x10]
L0045  ldr      x0, [x22, #0x30]
L0046  cbz      x0, L0078
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xe10]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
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

; 101216  BattleHeroMgr::RecordHeroDamageTaken(heroCfgID, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x90c]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe18]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xe20]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa50]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x90c]
L0025  str      xzr, [sp, #8]
L0026  ldr      x0, [x22, #0x30]
L0027  cbz      x0, L0074
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xe18]
L0030  add      x2, sp, #8
L0031  mov      w1, w21
L0032  ldr      x3, [x8]
L0033  bl       ext_00032
L0034  tbnz     w0, #0, L0053
L0035  adrp     x8, ext_00191
L0036  ldr      x8, [x8, #0xe20]
L0037  ldr      x0, [x8]
L0038  bl       ext_00004
L0039  mov      x1, xzr
L0040  mov      x23, x0
L0041  bl       HeroRunData::.ctor
L0042  str      x23, [sp, #8]
L0043  cbz      x23, L0074
L0044  str      w21, [x23, #0x10]
L0045  ldr      x0, [x22, #0x30]
L0046  cbz      x0, L0074
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xe10]
L0049  mov      w1, w21
L0050  mov      x2, x23
L0051  ldr      x3, [x8]
L0052  bl       ext_00033
L0053  ldr      x23, [sp, #8]
L0054  cbz      x23, L0074
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xa50]
L0057  ldp      x22, x21, [x23, #0x58]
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
L0068  stp      x0, x1, [x23, #0x58]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  add      sp, sp, #0x40
L0073  ret
L0074  bl       ext_00011

; 101217  BattleHeroMgr::GetAllHeroTotalDamage()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x90d]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe90]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xe98]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0xe00]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xe08]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0x90d]
L0026  ldr      x0, [x19, #0x30]
L0027  cbz      x0, L0087
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xe90]
L0030  adrp     x19, ext_00191
L0031  adrp     x25, ext_00001
L0032  ldr      x1, [x8]
L0033  ldr      x19, [x19, #0xe98]
L0034  ldr      x25, [x25, #0xa50]
L0035  bl       ext_00414
L0036  ldr      x1, [x19]
L0037  bl       ext_00248
L0038  ldr      x8, [x25]
L0039  mov      x19, x0
L0040  ldr      w9, [x8, #0xe0]
L0041  cbnz     w9, L0044
L0042  mov      x0, x8
L0043  bl       ext_00016
L0044  mov      w0, wzr
L0045  mov      x1, xzr
L0046  bl       Int128::op_Implicit
L0047  cbz      x19, L0087
L0048  ldr      w8, [x19, #0x18]
L0049  mov      x20, x0
L0050  mov      x21, x1
L0051  cmp      w8, #1
L0052  b.lt     L0079
L0053  adrp     x26, ext_00191
L0054  ldr      x26, [x26, #0xe08]
L0055  mov      w22, wzr
L0056  ldr      x2, [x26]
L0057  mov      x0, x19
L0058  mov      w1, w22
L0059  bl       ext_00039
L0060  cbz      x0, L0087
L0061  ldr      x8, [x25]
L0062  ldp      x24, x23, [x0, #0x18]
L0063  ldr      w9, [x8, #0xe0]
L0064  cbnz     w9, L0067
L0065  mov      x0, x8
L0066  bl       ext_00016
L0067  mov      x0, x20
L0068  mov      x1, x21
L0069  mov      x2, x24
L0070  mov      x3, x23
L0071  mov      x4, xzr
L0072  bl       Int128::op_Addition
L0073  ldr      w8, [x19, #0x18]
L0074  add      w22, w22, #1
L0075  mov      x20, x0
L0076  mov      x21, x1
L0077  cmp      w22, w8
L0078  b.lt     L0056
L0079  mov      x0, x20
L0080  mov      x1, x21
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  ldp      x25, x24, [sp, #0x10]
L0085  ldr      x26, [sp], #0x50
L0086  ret
L0087  bl       ext_00011

; 101218  BattleHeroMgr::RecordLastDayHeroDamage(heroCfgID, damage)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x90e]
L0005  mov      x19, x3
L0006  mov      x20, x2
L0007  mov      w21, w1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xa20]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xe28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xe30]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x23, #0x90e]
L0021  ldr      x0, [x22, #0x38]
L0022  cbz      x0, L0048
L0023  adrp     x8, ext_00191
L0024  ldr      x8, [x8, #0xe28]
L0025  mov      w1, w21
L0026  ldr      x2, [x8]
L0027  bl       ext_00448
L0028  tbz      w0, #0, L0036
L0029  ldr      x0, [x22, #0x38]
L0030  cbz      x0, L0048
L0031  adrp     x8, ext_00191
L0032  ldr      x8, [x8, #0xe30]
L0033  mov      w1, w21
L0034  ldr      x2, [x8]
L0035  bl       ext_00449
L0036  ldr      x0, [x22, #0x38]
L0037  cbz      x0, L0048
L0038  adrp     x8, ext_00001
L0039  ldr      x8, [x8, #0xa20]
L0040  mov      w1, w21
L0041  mov      x2, x20
L0042  mov      x3, x19
L0043  ldr      x4, [x8]
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  ldp      x23, x22, [sp], #0x30
L0047  b        ext_00036
L0048  bl       ext_00011

; 101219  BattleHeroMgr::GetHeroRunData(heroCfgID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x90f]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xe18]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x90f]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x30]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00191
L0017  ldr      x8, [x8, #0xe18]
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

; 101220  BattleHeroMgr::GetDamage(heroId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_00000
L0005  adrp     x25, ext_00001
L0006  ldrb     w8, [x19, #0x910]
L0007  ldr      x25, [x25, #0xa50]
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0x910]
L0019  ldr      x0, [x25]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       Int128::op_Implicit
L0026  mov      x20, x0
L0027  mov      x19, x1
L0028  mov      x0, x21
L0029  mov      w1, w22
L0030  bl       BattleHeroMgr::GetHeroRunData
L0031  cbz      x0, L0046
L0032  ldr      x8, [x25]
L0033  ldp      x24, x23, [x0, #0x18]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x20
L0039  mov      x1, x19
L0040  mov      x2, x24
L0041  mov      x3, x23
L0042  mov      x4, xzr
L0043  bl       Int128::op_Addition
L0044  mov      x20, x0
L0045  mov      x19, x1
L0046  ldr      x0, [x21, #0x10]
L0047  cbz      x0, L0105
L0048  mov      x1, xzr
L0049  bl       BattlePlayer::get_Context
L0050  cbz      x0, L0105
L0051  ldr      x0, [x0, #0x78]
L0052  cbz      x0, L0098
L0053  mov      x1, xzr
L0054  bl       BattleLevelLogic::GetChapterType
L0055  cmp      w0, #0x12
L0056  b.ne     L0098
L0057  adrp     x8, ext_00191
L0058  ldr      x8, [x8, #0xe70]
L0059  ldr      x0, [x8]
L0060  bl       ext_00030
L0061  cbz      x0, L0105
L0062  mov      w1, w22
L0063  bl       HeroConfigMgr::GetHeroConfig
L0064  cbz      x0, L0067
L0065  ldr      w1, [x0, #0x20]
L0066  b        L0068
L0067  mov      w1, wzr
L0068  mov      x0, x21
L0069  bl       BattleHeroMgr::GetSlaveTeamHero
L0070  mov      x1, xzr
L0071  mov      x2, xzr
L0072  mov      x22, x0
L0073  bl       ActorEntity::op_Inequality
L0074  tbz      w0, #0, L0098
L0075  cbz      x22, L0105
L0076  ldr      x8, [x22]
L0077  mov      x0, x22
L0078  ldp      x9, x1, [x8, #0x1a8]
L0079  blr      x9
L0080  mov      w1, w0
L0081  mov      x0, x21
L0082  bl       BattleHeroMgr::GetHeroRunData
L0083  cbz      x0, L0098
L0084  ldr      x8, [x25]
L0085  ldp      x22, x21, [x0, #0x18]
L0086  ldr      w9, [x8, #0xe0]
L0087  cbnz     w9, L0090
L0088  mov      x0, x8
L0089  bl       ext_00016
L0090  mov      x0, x20
L0091  mov      x1, x19
L0092  mov      x2, x22
L0093  mov      x3, x21
L0094  mov      x4, xzr
L0095  bl       Int128::op_Addition
L0096  mov      x20, x0
L0097  mov      x19, x1
L0098  mov      x0, x20
L0099  mov      x1, x19
L0100  ldp      x19, x30, [sp, #0x30]
L0101  ldp      x21, x20, [sp, #0x20]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldp      x25, x24, [sp], #0x40
L0104  ret
L0105  bl       ext_00011

; 101221  BattleHeroMgr::GetRecoverHp(heroId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_00000
L0005  adrp     x25, ext_00001
L0006  ldrb     w8, [x19, #0x911]
L0007  ldr      x25, [x25, #0xa50]
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0x911]
L0019  ldr      x0, [x25]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       Int128::op_Implicit
L0026  mov      x20, x0
L0027  mov      x19, x1
L0028  mov      x0, x21
L0029  mov      w1, w22
L0030  bl       BattleHeroMgr::GetHeroRunData
L0031  cbz      x0, L0046
L0032  ldr      x8, [x25]
L0033  ldp      x24, x23, [x0, #0x68]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x20
L0039  mov      x1, x19
L0040  mov      x2, x24
L0041  mov      x3, x23
L0042  mov      x4, xzr
L0043  bl       Int128::op_Addition
L0044  mov      x20, x0
L0045  mov      x19, x1
L0046  ldr      x0, [x21, #0x10]
L0047  cbz      x0, L0105
L0048  mov      x1, xzr
L0049  bl       BattlePlayer::get_Context
L0050  cbz      x0, L0105
L0051  ldr      x0, [x0, #0x78]
L0052  cbz      x0, L0098
L0053  mov      x1, xzr
L0054  bl       BattleLevelLogic::GetChapterType
L0055  cmp      w0, #0x12
L0056  b.ne     L0098
L0057  adrp     x8, ext_00191
L0058  ldr      x8, [x8, #0xe70]
L0059  ldr      x0, [x8]
L0060  bl       ext_00030
L0061  cbz      x0, L0105
L0062  mov      w1, w22
L0063  bl       HeroConfigMgr::GetHeroConfig
L0064  cbz      x0, L0067
L0065  ldr      w1, [x0, #0x20]
L0066  b        L0068
L0067  mov      w1, wzr
L0068  mov      x0, x21
L0069  bl       BattleHeroMgr::GetSlaveTeamHero
L0070  mov      x1, xzr
L0071  mov      x2, xzr
L0072  mov      x22, x0
L0073  bl       ActorEntity::op_Inequality
L0074  tbz      w0, #0, L0098
L0075  cbz      x22, L0105
L0076  ldr      x8, [x22]
L0077  mov      x0, x22
L0078  ldp      x9, x1, [x8, #0x1a8]
L0079  blr      x9
L0080  mov      w1, w0
L0081  mov      x0, x21
L0082  bl       BattleHeroMgr::GetHeroRunData
L0083  cbz      x0, L0098
L0084  ldr      x8, [x25]
L0085  ldp      x22, x21, [x0, #0x68]
L0086  ldr      w9, [x8, #0xe0]
L0087  cbnz     w9, L0090
L0088  mov      x0, x8
L0089  bl       ext_00016
L0090  mov      x0, x20
L0091  mov      x1, x19
L0092  mov      x2, x22
L0093  mov      x3, x21
L0094  mov      x4, xzr
L0095  bl       Int128::op_Addition
L0096  mov      x20, x0
L0097  mov      x19, x1
L0098  mov      x0, x20
L0099  mov      x1, x19
L0100  ldp      x19, x30, [sp, #0x30]
L0101  ldp      x21, x20, [sp, #0x20]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldp      x25, x24, [sp], #0x40
L0104  ret
L0105  bl       ext_00011

; 101222  BattleHeroMgr::GetRecoverShield(heroId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_00000
L0005  adrp     x25, ext_00001
L0006  ldrb     w8, [x19, #0x912]
L0007  ldr      x25, [x25, #0xa50]
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0x912]
L0019  ldr      x0, [x25]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       Int128::op_Implicit
L0026  mov      x20, x0
L0027  mov      x19, x1
L0028  mov      x0, x21
L0029  mov      w1, w22
L0030  bl       BattleHeroMgr::GetHeroRunData
L0031  cbz      x0, L0046
L0032  ldr      x8, [x25]
L0033  ldp      x24, x23, [x0, #0x78]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x20
L0039  mov      x1, x19
L0040  mov      x2, x24
L0041  mov      x3, x23
L0042  mov      x4, xzr
L0043  bl       Int128::op_Addition
L0044  mov      x20, x0
L0045  mov      x19, x1
L0046  ldr      x0, [x21, #0x10]
L0047  cbz      x0, L0105
L0048  mov      x1, xzr
L0049  bl       BattlePlayer::get_Context
L0050  cbz      x0, L0105
L0051  ldr      x0, [x0, #0x78]
L0052  cbz      x0, L0098
L0053  mov      x1, xzr
L0054  bl       BattleLevelLogic::GetChapterType
L0055  cmp      w0, #0x12
L0056  b.ne     L0098
L0057  adrp     x8, ext_00191
L0058  ldr      x8, [x8, #0xe70]
L0059  ldr      x0, [x8]
L0060  bl       ext_00030
L0061  cbz      x0, L0105
L0062  mov      w1, w22
L0063  bl       HeroConfigMgr::GetHeroConfig
L0064  cbz      x0, L0067
L0065  ldr      w1, [x0, #0x20]
L0066  b        L0068
L0067  mov      w1, wzr
L0068  mov      x0, x21
L0069  bl       BattleHeroMgr::GetSlaveTeamHero
L0070  mov      x1, xzr
L0071  mov      x2, xzr
L0072  mov      x22, x0
L0073  bl       ActorEntity::op_Inequality
L0074  tbz      w0, #0, L0098
L0075  cbz      x22, L0105
L0076  ldr      x8, [x22]
L0077  mov      x0, x22
L0078  ldp      x9, x1, [x8, #0x1a8]
L0079  blr      x9
L0080  mov      w1, w0
L0081  mov      x0, x21
L0082  bl       BattleHeroMgr::GetHeroRunData
L0083  cbz      x0, L0098
L0084  ldr      x8, [x25]
L0085  ldp      x22, x21, [x0, #0x78]
L0086  ldr      w9, [x8, #0xe0]
L0087  cbnz     w9, L0090
L0088  mov      x0, x8
L0089  bl       ext_00016
L0090  mov      x0, x20
L0091  mov      x1, x19
L0092  mov      x2, x22
L0093  mov      x3, x21
L0094  mov      x4, xzr
L0095  bl       Int128::op_Addition
L0096  mov      x20, x0
L0097  mov      x19, x1
L0098  mov      x0, x20
L0099  mov      x1, x19
L0100  ldp      x19, x30, [sp, #0x30]
L0101  ldp      x21, x20, [sp, #0x20]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldp      x25, x24, [sp], #0x40
L0104  ret
L0105  bl       ext_00011

; 101223  BattleHeroMgr::GetDamageTaken(heroId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_00000
L0005  adrp     x25, ext_00001
L0006  ldrb     w8, [x19, #0x913]
L0007  ldr      x25, [x25, #0xa50]
L0008  mov      w22, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe70]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0x913]
L0019  ldr      x0, [x25]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       Int128::op_Implicit
L0026  mov      x20, x0
L0027  mov      x19, x1
L0028  mov      x0, x21
L0029  mov      w1, w22
L0030  bl       BattleHeroMgr::GetHeroRunData
L0031  cbz      x0, L0046
L0032  ldr      x8, [x25]
L0033  ldp      x24, x23, [x0, #0x58]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  mov      x0, x20
L0039  mov      x1, x19
L0040  mov      x2, x24
L0041  mov      x3, x23
L0042  mov      x4, xzr
L0043  bl       Int128::op_Addition
L0044  mov      x20, x0
L0045  mov      x19, x1
L0046  ldr      x0, [x21, #0x10]
L0047  cbz      x0, L0105
L0048  mov      x1, xzr
L0049  bl       BattlePlayer::get_Context
L0050  cbz      x0, L0105
L0051  ldr      x0, [x0, #0x78]
L0052  cbz      x0, L0098
L0053  mov      x1, xzr
L0054  bl       BattleLevelLogic::GetChapterType
L0055  cmp      w0, #0x12
L0056  b.ne     L0098
L0057  adrp     x8, ext_00191
L0058  ldr      x8, [x8, #0xe70]
L0059  ldr      x0, [x8]
L0060  bl       ext_00030
L0061  cbz      x0, L0105
L0062  mov      w1, w22
L0063  bl       HeroConfigMgr::GetHeroConfig
L0064  cbz      x0, L0067
L0065  ldr      w1, [x0, #0x20]
L0066  b        L0068
L0067  mov      w1, wzr
L0068  mov      x0, x21
L0069  bl       BattleHeroMgr::GetSlaveTeamHero
L0070  mov      x1, xzr
L0071  mov      x2, xzr
L0072  mov      x22, x0
L0073  bl       ActorEntity::op_Inequality
L0074  tbz      w0, #0, L0098
L0075  cbz      x22, L0105
L0076  ldr      x8, [x22]
L0077  mov      x0, x22
L0078  ldp      x9, x1, [x8, #0x1a8]
L0079  blr      x9
L0080  mov      w1, w0
L0081  mov      x0, x21
L0082  bl       BattleHeroMgr::GetHeroRunData
L0083  cbz      x0, L0098
L0084  ldr      x8, [x25]
L0085  ldp      x22, x21, [x0, #0x58]
L0086  ldr      w9, [x8, #0xe0]
L0087  cbnz     w9, L0090
L0088  mov      x0, x8
L0089  bl       ext_00016
L0090  mov      x0, x20
L0091  mov      x1, x19
L0092  mov      x2, x22
L0093  mov      x3, x21
L0094  mov      x4, xzr
L0095  bl       Int128::op_Addition
L0096  mov      x20, x0
L0097  mov      x19, x1
L0098  mov      x0, x20
L0099  mov      x1, x19
L0100  ldp      x19, x30, [sp, #0x30]
L0101  ldp      x21, x20, [sp, #0x20]
L0102  ldp      x23, x22, [sp, #0x10]
L0103  ldp      x25, x24, [sp], #0x40
L0104  ret
L0105  bl       ext_00011

; 101224  BattleHeroMgr::GetTotalDamage()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0x914]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x914]
L0022  ldr      x0, [x25]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       Int128::op_Implicit
L0029  mov      x20, x0
L0030  ldr      x0, [x19, #0x28]
L0031  cbz      x0, L0096
L0032  adrp     x26, ext_00001
L0033  ldr      x26, [x26, #0x9e0]
L0034  mov      x21, x1
L0035  mov      w22, wzr
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w22, w8
L0038  b.ge     L0065
L0039  ldr      x2, [x26]
L0040  mov      w1, w22
L0041  bl       ext_00039
L0042  cbz      x0, L0096
L0043  ldr      w1, [x0, #0x14]
L0044  mov      x0, x19
L0045  bl       BattleHeroMgr::GetHeroRunData
L0046  cbz      x0, L0061
L0047  ldr      x8, [x25]
L0048  ldp      x24, x23, [x0, #0x18]
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, x24
L0056  mov      x3, x23
L0057  mov      x4, xzr
L0058  bl       Int128::op_Addition
L0059  mov      x20, x0
L0060  mov      x21, x1
L0061  ldr      x0, [x19, #0x28]
L0062  add      w22, w22, #1
L0063  cbnz     x0, L0036
L0064  b        L0096
L0065  ldr      x0, [x19, #0x48]
L0066  cbz      x0, L0096
L0067  mov      w22, wzr
L0068  ldr      w8, [x0, #0x18]
L0069  cmp      w22, w8
L0070  b.ge     L0097
L0071  ldr      x2, [x26]
L0072  mov      w1, w22
L0073  bl       ext_00039
L0074  cbz      x0, L0096
L0075  ldr      w1, [x0, #0x14]
L0076  mov      x0, x19
L0077  bl       BattleHeroMgr::GetHeroRunData
L0078  cbz      x0, L0093
L0079  ldr      x8, [x25]
L0080  ldp      x24, x23, [x0, #0x18]
L0081  ldr      w9, [x8, #0xe0]
L0082  cbnz     w9, L0085
L0083  mov      x0, x8
L0084  bl       ext_00016
L0085  mov      x0, x20
L0086  mov      x1, x21
L0087  mov      x2, x24
L0088  mov      x3, x23
L0089  mov      x4, xzr
L0090  bl       Int128::op_Addition
L0091  mov      x20, x0
L0092  mov      x21, x1
L0093  ldr      x0, [x19, #0x48]
L0094  add      w22, w22, #1
L0095  cbnz     x0, L0068
L0096  bl       ext_00011
L0097  mov      x0, x20
L0098  mov      x1, x21
L0099  ldp      x19, x30, [sp, #0x40]
L0100  ldp      x21, x20, [sp, #0x30]
L0101  ldp      x23, x22, [sp, #0x20]
L0102  ldp      x25, x24, [sp, #0x10]
L0103  ldr      x26, [sp], #0x50
L0104  ret

; 101225  BattleHeroMgr::GetTotalRecoverHp()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0x915]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x915]
L0022  ldr      x0, [x25]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       Int128::op_Implicit
L0029  mov      x20, x0
L0030  ldr      x0, [x19, #0x28]
L0031  cbz      x0, L0096
L0032  adrp     x26, ext_00001
L0033  ldr      x26, [x26, #0x9e0]
L0034  mov      x21, x1
L0035  mov      w22, wzr
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w22, w8
L0038  b.ge     L0065
L0039  ldr      x2, [x26]
L0040  mov      w1, w22
L0041  bl       ext_00039
L0042  cbz      x0, L0096
L0043  ldr      w1, [x0, #0x14]
L0044  mov      x0, x19
L0045  bl       BattleHeroMgr::GetHeroRunData
L0046  cbz      x0, L0061
L0047  ldr      x8, [x25]
L0048  ldp      x24, x23, [x0, #0x68]
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, x24
L0056  mov      x3, x23
L0057  mov      x4, xzr
L0058  bl       Int128::op_Addition
L0059  mov      x20, x0
L0060  mov      x21, x1
L0061  ldr      x0, [x19, #0x28]
L0062  add      w22, w22, #1
L0063  cbnz     x0, L0036
L0064  b        L0096
L0065  ldr      x0, [x19, #0x48]
L0066  cbz      x0, L0096
L0067  mov      w22, wzr
L0068  ldr      w8, [x0, #0x18]
L0069  cmp      w22, w8
L0070  b.ge     L0097
L0071  ldr      x2, [x26]
L0072  mov      w1, w22
L0073  bl       ext_00039
L0074  cbz      x0, L0096
L0075  ldr      w1, [x0, #0x14]
L0076  mov      x0, x19
L0077  bl       BattleHeroMgr::GetHeroRunData
L0078  cbz      x0, L0093
L0079  ldr      x8, [x25]
L0080  ldp      x24, x23, [x0, #0x68]
L0081  ldr      w9, [x8, #0xe0]
L0082  cbnz     w9, L0085
L0083  mov      x0, x8
L0084  bl       ext_00016
L0085  mov      x0, x20
L0086  mov      x1, x21
L0087  mov      x2, x24
L0088  mov      x3, x23
L0089  mov      x4, xzr
L0090  bl       Int128::op_Addition
L0091  mov      x20, x0
L0092  mov      x21, x1
L0093  ldr      x0, [x19, #0x48]
L0094  add      w22, w22, #1
L0095  cbnz     x0, L0068
L0096  bl       ext_00011
L0097  mov      x0, x20
L0098  mov      x1, x21
L0099  ldp      x19, x30, [sp, #0x40]
L0100  ldp      x21, x20, [sp, #0x30]
L0101  ldp      x23, x22, [sp, #0x20]
L0102  ldp      x25, x24, [sp, #0x10]
L0103  ldr      x26, [sp], #0x50
L0104  ret

; 101226  BattleHeroMgr::GetTotalRecoverShield()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0x916]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x916]
L0022  ldr      x0, [x25]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       Int128::op_Implicit
L0029  mov      x20, x0
L0030  ldr      x0, [x19, #0x28]
L0031  cbz      x0, L0096
L0032  adrp     x26, ext_00001
L0033  ldr      x26, [x26, #0x9e0]
L0034  mov      x21, x1
L0035  mov      w22, wzr
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w22, w8
L0038  b.ge     L0065
L0039  ldr      x2, [x26]
L0040  mov      w1, w22
L0041  bl       ext_00039
L0042  cbz      x0, L0096
L0043  ldr      w1, [x0, #0x14]
L0044  mov      x0, x19
L0045  bl       BattleHeroMgr::GetHeroRunData
L0046  cbz      x0, L0061
L0047  ldr      x8, [x25]
L0048  ldp      x24, x23, [x0, #0x78]
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, x24
L0056  mov      x3, x23
L0057  mov      x4, xzr
L0058  bl       Int128::op_Addition
L0059  mov      x20, x0
L0060  mov      x21, x1
L0061  ldr      x0, [x19, #0x28]
L0062  add      w22, w22, #1
L0063  cbnz     x0, L0036
L0064  b        L0096
L0065  ldr      x0, [x19, #0x48]
L0066  cbz      x0, L0096
L0067  mov      w22, wzr
L0068  ldr      w8, [x0, #0x18]
L0069  cmp      w22, w8
L0070  b.ge     L0097
L0071  ldr      x2, [x26]
L0072  mov      w1, w22
L0073  bl       ext_00039
L0074  cbz      x0, L0096
L0075  ldr      w1, [x0, #0x14]
L0076  mov      x0, x19
L0077  bl       BattleHeroMgr::GetHeroRunData
L0078  cbz      x0, L0093
L0079  ldr      x8, [x25]
L0080  ldp      x24, x23, [x0, #0x78]
L0081  ldr      w9, [x8, #0xe0]
L0082  cbnz     w9, L0085
L0083  mov      x0, x8
L0084  bl       ext_00016
L0085  mov      x0, x20
L0086  mov      x1, x21
L0087  mov      x2, x24
L0088  mov      x3, x23
L0089  mov      x4, xzr
L0090  bl       Int128::op_Addition
L0091  mov      x20, x0
L0092  mov      x21, x1
L0093  ldr      x0, [x19, #0x48]
L0094  add      w22, w22, #1
L0095  cbnz     x0, L0068
L0096  bl       ext_00011
L0097  mov      x0, x20
L0098  mov      x1, x21
L0099  ldp      x19, x30, [sp, #0x40]
L0100  ldp      x21, x20, [sp, #0x30]
L0101  ldp      x23, x22, [sp, #0x20]
L0102  ldp      x25, x24, [sp, #0x10]
L0103  ldr      x26, [sp], #0x50
L0104  ret

; 101227  BattleHeroMgr::GetTotalDamageTaken()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x20, #0x917]
L0008  ldr      x25, [x25, #0xa50]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xa50]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x917]
L0022  ldr      x0, [x25]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  mov      w0, wzr
L0027  mov      x1, xzr
L0028  bl       Int128::op_Implicit
L0029  mov      x20, x0
L0030  ldr      x0, [x19, #0x28]
L0031  cbz      x0, L0096
L0032  adrp     x26, ext_00001
L0033  ldr      x26, [x26, #0x9e0]
L0034  mov      x21, x1
L0035  mov      w22, wzr
L0036  ldr      w8, [x0, #0x18]
L0037  cmp      w22, w8
L0038  b.ge     L0065
L0039  ldr      x2, [x26]
L0040  mov      w1, w22
L0041  bl       ext_00039
L0042  cbz      x0, L0096
L0043  ldr      w1, [x0, #0x14]
L0044  mov      x0, x19
L0045  bl       BattleHeroMgr::GetHeroRunData
L0046  cbz      x0, L0061
L0047  ldr      x8, [x25]
L0048  ldp      x24, x23, [x0, #0x58]
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x20
L0054  mov      x1, x21
L0055  mov      x2, x24
L0056  mov      x3, x23
L0057  mov      x4, xzr
L0058  bl       Int128::op_Addition
L0059  mov      x20, x0
L0060  mov      x21, x1
L0061  ldr      x0, [x19, #0x28]
L0062  add      w22, w22, #1
L0063  cbnz     x0, L0036
L0064  b        L0096
L0065  ldr      x0, [x19, #0x48]
L0066  cbz      x0, L0096
L0067  mov      w22, wzr
L0068  ldr      w8, [x0, #0x18]
L0069  cmp      w22, w8
L0070  b.ge     L0097
L0071  ldr      x2, [x26]
L0072  mov      w1, w22
L0073  bl       ext_00039
L0074  cbz      x0, L0096
L0075  ldr      w1, [x0, #0x14]
L0076  mov      x0, x19
L0077  bl       BattleHeroMgr::GetHeroRunData
L0078  cbz      x0, L0093
L0079  ldr      x8, [x25]
L0080  ldp      x24, x23, [x0, #0x58]
L0081  ldr      w9, [x8, #0xe0]
L0082  cbnz     w9, L0085
L0083  mov      x0, x8
L0084  bl       ext_00016
L0085  mov      x0, x20
L0086  mov      x1, x21
L0087  mov      x2, x24
L0088  mov      x3, x23
L0089  mov      x4, xzr
L0090  bl       Int128::op_Addition
L0091  mov      x20, x0
L0092  mov      x21, x1
L0093  ldr      x0, [x19, #0x48]
L0094  add      w22, w22, #1
L0095  cbnz     x0, L0068
L0096  bl       ext_00011
L0097  mov      x0, x20
L0098  mov      x1, x21
L0099  ldp      x19, x30, [sp, #0x40]
L0100  ldp      x21, x20, [sp, #0x30]
L0101  ldp      x23, x22, [sp, #0x20]
L0102  ldp      x25, x24, [sp, #0x10]
L0103  ldr      x26, [sp], #0x50
L0104  ret

; 101228  BattleHeroMgr::OnSelectHero(heroId)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x918]
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe70]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9c8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xd98]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xea0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x9d8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x9e0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0x9e8]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x21, #0x918]
L0037  mov      w3, #1
L0038  mov      w6, #-1
L0039  mov      x0, x19
L0040  mov      w1, w20
L0041  mov      w4, wzr
L0042  mov      w5, wzr
L0043  mov      x7, xzr
L0044  bl       BattleHeroMgr::CreateHero
L0045  mov      x1, xzr
L0046  mov      x2, xzr
L0047  mov      x20, x0
L0048  bl       ActorEntity::op_Equality
L0049  tbnz     w0, #0, L0319
L0050  ldr      x0, [x19, #0x98]
L0051  adrp     x23, ext_00191
L0052  ldr      x23, [x23, #0xe70]
L0053  mov      x1, xzr
L0054  mov      x2, xzr
L0055  bl       ActorEntity::op_Equality
L0056  tbz      w0, #0, L0276
L0057  cbz      x20, L0066
L0058  adrp     x8, ext_00001
L0059  ldr      x8, [x8, #0x9c8]
L0060  ldr      x9, [x20]
L0061  ldr      x8, [x8]
L0062  ldrb     w11, [x9, #0x130]
L0063  ldrb     w10, [x8, #0x130]
L0064  cmp      w11, w10
L0065  b.hs     L0068
L0066  mov      x8, xzr
L0067  b        L0073
L0068  ldr      x9, [x9, #0xc8]
L0069  add      x9, x9, x10, lsl #3
L0070  ldur     x9, [x9, #-8]
L0071  cmp      x9, x8
L0072  csel     x8, x20, xzr, eq
L0073  ldr      x0, [x19, #0x10]
L0074  str      x8, [x19, #0x98]
L0075  cbz      x0, L0318
L0076  mov      x1, xzr
L0077  bl       BattlePlayer::get_Context
L0078  cbz      x0, L0318
L0079  ldr      x0, [x0, #0x78]
L0080  cbz      x0, L0318
L0081  mov      x1, xzr
L0082  bl       BattleLevelLogic::StartSpawn
L0083  ldr      x0, [x19, #0x98]
L0084  mov      x1, xzr
L0085  mov      x2, xzr
L0086  bl       ActorEntity::op_Inequality
L0087  tbz      w0, #0, L0276
L0088  ldr      x8, [x19, #0x10]
L0089  cbz      x8, L0318
L0090  ldr      x0, [x8, #0x58]
L0091  cbz      x0, L0318
L0092  ldr      x1, [x19, #0x98]
L0093  adrp     x21, ext_00001
L0094  ldr      x21, [x21, #0x9b8]
L0095  mov      x2, xzr
L0096  bl       GamePlaySkillCtrl::SetCaptionInitLv
L0097  ldr      x0, [x21]
L0098  bl       ext_00030
L0099  cbz      x0, L0318
L0100  mov      w1, #0x21d
L0101  bl       ParamConfigMgr::GetIntParam
L0102  ldr      x2, [x19, #0x98]
L0103  cbz      x2, L0318
L0104  mov      w1, w0
L0105  ldr      x0, [x2, #0xa0]
L0106  cbz      x0, L0318
L0107  mov      w3, wzr
L0108  mov      w4, wzr
L0109  mov      w5, wzr
L0110  mov      w6, wzr
L0111  mov      x7, xzr
L0112  bl       BuffManger::AddBuff
L0113  ldr      x0, [x19, #0x10]
L0114  cbz      x0, L0318
L0115  mov      x1, xzr
L0116  bl       BattlePlayer::get_Context
L0117  cbz      x0, L0318
L0118  ldr      x0, [x0, #0x78]
L0119  cbz      x0, L0254
L0120  mov      x1, xzr
L0121  bl       BattleLevelLogic::GetChapterType
L0122  cmp      w0, #0x12
L0123  b.ne     L0254
L0124  ldr      x0, [x23]
L0125  bl       ext_00030
L0126  ldr      x8, [x19, #0x98]
L0127  cbz      x8, L0318
L0128  ldr      x9, [x8]
L0129  mov      x21, x0
L0130  mov      x0, x8
L0131  ldp      x10, x1, [x9, #0x1a8]
L0132  blr      x10
L0133  ldr      x8, [x19, #0x98]
L0134  cbz      x8, L0318
L0135  cbz      x21, L0318
L0136  ldr      w2, [x8, #0x28c]
L0137  mov      w1, w0
L0138  mov      x0, x21
L0139  mov      w3, wzr
L0140  bl       HeroConfigMgr::GetHeroStarGrowUpConfig
L0141  cbz      x0, L0156
L0142  ldr      w8, [x0, #0x20]
L0143  mov      x21, x0
L0144  cbz      w8, L0156
L0145  ldr      x0, [x19, #0x10]
L0146  cbz      x0, L0318
L0147  mov      x1, xzr
L0148  bl       BattlePlayer::get_Context
L0149  cbz      x0, L0318
L0150  ldr      x0, [x0, #0x78]
L0151  cbz      x0, L0318
L0152  ldr      x2, [x19, #0x10]
L0153  ldr      w1, [x21, #0x20]
L0154  mov      x3, xzr
L0155  bl       BattleLevelLogic::AddPlaySkillCfg
L0156  ldr      x0, [x19, #0x28]
L0157  cbz      x0, L0318
L0158  ldr      w8, [x0, #0x18]
L0159  subs     w21, w8, #1
L0160  b.mi     L0254
L0161  adrp     x24, ext_00001
L0162  adrp     x25, ext_00191
L0163  adrp     x26, ext_00191
L0164  ldr      x24, [x24, #0x9e0]
L0165  ldr      x25, [x25, #0xea0]
L0166  ldr      x26, [x26, #0xd98]
L0167  ldr      x2, [x24]
L0168  mov      w1, w21
L0169  bl       ext_00039
L0170  ldr      x8, [x23]
L0171  mov      x22, x0
L0172  mov      x0, x8
L0173  bl       ext_00030
L0174  cbz      x22, L0318
L0175  cbz      x0, L0318
L0176  ldr      w1, [x22, #0x14]
L0177  bl       HeroConfigMgr::GetHeroConfig
L0178  cbz      x0, L0181
L0179  ldr      w27, [x0, #0x20]
L0180  b        L0182
L0181  mov      w27, wzr
L0182  ldr      x0, [x19, #0x98]
L0183  cbz      x0, L0318
L0184  ldr      x8, [x0]
L0185  ldp      x9, x1, [x8, #0x1b8]
L0186  blr      x9
L0187  mov      w8, w27
L0188  cmp      x8, w0, sxtw
L0189  b.ne     L0222
L0190  ldr      x0, [x19, #0x28]
L0191  cbz      x0, L0318
L0192  ldr      x2, [x25]
L0193  mov      w1, w21
L0194  bl       ext_00086
L0195  ldr      x0, [x19, #0x98]
L0196  cbz      x0, L0318
L0197  ldr      x8, [x0]
L0198  ldp      x9, x1, [x8, #0x1a8]
L0199  blr      x9
L0200  mov      w1, w0
L0201  mov      x0, x19
L0202  bl       BattleHeroMgr::GetThirdTeamHeroBaseData
L0203  cbz      x0, L0249
L0204  mov      x1, x0
L0205  ldr      x0, [x19, #0x28]
L0206  cbz      x0, L0318
L0207  ldr      w10, [x0, #0x1c]
L0208  ldr      x8, [x0, #0x10]
L0209  ldr      x9, [x26]
L0210  add      w10, w10, #1
L0211  str      w10, [x0, #0x1c]
L0212  cbz      x8, L0318
L0213  ldrsw    x10, [x0, #0x18]
L0214  ldr      w11, [x8, #0x18]
L0215  cmp      w10, w11
L0216  b.hs     L0245
L0217  add      w9, w10, #1
L0218  add      x8, x8, x10, lsl #3
L0219  str      w9, [x0, #0x18]
L0220  str      x1, [x8, #0x20]
L0221  b        L0249
L0222  ldr      x0, [x23]
L0223  bl       ext_00030
L0224  cbz      x0, L0318
L0225  ldr      w2, [x22, #0x24]
L0226  ldr      w1, [x22, #0x14]
L0227  mov      w3, wzr
L0228  bl       HeroConfigMgr::GetHeroStarGrowUpConfig
L0229  cbz      x0, L0249
L0230  ldr      w8, [x0, #0x20]
L0231  mov      x22, x0
L0232  cbz      w8, L0249
L0233  ldr      x0, [x19, #0x10]
L0234  cbz      x0, L0318
L0235  mov      x1, xzr
L0236  bl       BattlePlayer::get_Context
L0237  cbz      x0, L0318
L0238  ldr      x0, [x0, #0x78]
L0239  cbz      x0, L0318
L0240  ldr      x2, [x19, #0x10]
L0241  ldr      w1, [x22, #0x20]
L0242  mov      x3, xzr
L0243  bl       BattleLevelLogic::AddPlaySkillCfg
L0244  b        L0249
L0245  ldr      x8, [x9, #0x20]
L0246  ldr      x8, [x8, #0xc0]
L0247  ldr      x2, [x8, #0x70]
L0248  bl       ext_00075
L0249  subs     w21, w21, #1
L0250  b.mi     L0254
L0251  ldr      x0, [x19, #0x28]
L0252  cbnz     x0, L0167
L0253  b        L0318
L0254  ldr      x0, [x19, #0x10]
L0255  cbz      x0, L0318
L0256  mov      x1, xzr
L0257  bl       BattlePlayer::get_Context
L0258  cbz      x0, L0318
L0259  ldr      x8, [x19, #0x10]
L0260  cbz      x8, L0318
L0261  adrp     x9, ext_00001
L0262  ldr      x9, [x9, #0x9e8]
L0263  ldr      x21, [x0, #0x78]
L0264  ldr      x8, [x8, #0x18]
L0265  add      x1, sp, #8
L0266  ldr      x0, [x9]
L0267  str      x8, [sp, #8]
L0268  bl       ext_00040
L0269  cbz      x21, L0318
L0270  mov      x2, x0
L0271  mov      w1, #0x40f
L0272  mov      w3, #1
L0273  mov      x0, x21
L0274  mov      w4, wzr
L0275  bl       Entity::SendVisualEvent
L0276  ldr      x0, [x19, #0x20]
L0277  cbz      x0, L0318
L0278  ldr      w8, [x0, #0x18]
L0279  subs     w21, w8, #1
L0280  b.mi     L0319
L0281  adrp     x24, ext_00001
L0282  adrp     x25, ext_00191
L0283  ldr      x24, [x24, #0x9e0]
L0284  ldr      x25, [x25, #0xea0]
L0285  ldr      x2, [x24]
L0286  mov      w1, w21
L0287  bl       ext_00039
L0288  ldr      x8, [x23]
L0289  mov      x22, x0
L0290  mov      x0, x8
L0291  bl       ext_00030
L0292  cbz      x22, L0318
L0293  cbz      x0, L0318
L0294  ldr      w1, [x22, #0x14]
L0295  bl       HeroConfigMgr::GetHeroConfig
L0296  cbz      x0, L0300
L0297  ldr      w22, [x0, #0x20]
L0298  cbnz     x20, L0302
L0299  b        L0318
L0300  mov      w22, wzr
L0301  cbz      x20, L0318
L0302  ldr      x8, [x20]
L0303  mov      x0, x20
L0304  ldp      x9, x1, [x8, #0x1b8]
L0305  blr      x9
L0306  mov      w8, w22
L0307  cmp      x8, w0, sxtw
L0308  b.ne     L0314
L0309  ldr      x0, [x19, #0x20]
L0310  cbz      x0, L0318
L0311  ldr      x2, [x25]
L0312  mov      w1, w21
L0313  bl       ext_00086
L0314  subs     w21, w21, #1
L0315  b.mi     L0319
L0316  ldr      x0, [x19, #0x20]
L0317  cbnz     x0, L0285
L0318  bl       ext_00011
L0319  ldp      x19, x30, [sp, #0x50]
L0320  ldp      x21, x20, [sp, #0x40]
L0321  ldp      x23, x22, [sp, #0x30]
L0322  ldp      x25, x24, [sp, #0x20]
L0323  ldp      x27, x26, [sp, #0x10]
L0324  add      sp, sp, #0x60
L0325  ret

; 101229  BattleHeroMgr::SmallGameAddHero(heroBaseData)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x919]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9c8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe48]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x919]
L0016  cbz      x20, L0067
L0017  ldr      w1, [x20, #0x14]
L0018  mov      w3, #1
L0019  mov      x0, x19
L0020  mov      w4, wzr
L0021  mov      w5, wzr
L0022  mov      w6, wzr
L0023  mov      x7, x20
L0024  bl       BattleHeroMgr::CreateHero
L0025  ldr      x8, [x19, #0x98]
L0026  mov      x20, x0
L0027  mov      x1, xzr
L0028  mov      x2, xzr
L0029  mov      x0, x8
L0030  bl       ActorEntity::op_Equality
L0031  tbz      w0, #0, L0049
L0032  cbz      x20, L0041
L0033  adrp     x8, ext_00001
L0034  ldr      x8, [x8, #0x9c8]
L0035  ldr      x9, [x20]
L0036  ldr      x8, [x8]
L0037  ldrb     w11, [x9, #0x130]
L0038  ldrb     w10, [x8, #0x130]
L0039  cmp      w11, w10
L0040  b.hs     L0043
L0041  mov      x8, xzr
L0042  b        L0048
L0043  ldr      x9, [x9, #0xc8]
L0044  add      x9, x9, x10, lsl #3
L0045  ldur     x9, [x9, #-8]
L0046  cmp      x9, x8
L0047  csel     x8, x20, xzr, eq
L0048  str      x8, [x19, #0x98]
L0049  ldr      x8, [x19, #0x20]
L0050  cbz      x8, L0067
L0051  ldp      w2, w9, [x8, #0x18]
L0052  add      w9, w9, #1
L0053  cmp      w2, #1
L0054  stp      wzr, w9, [x8, #0x18]
L0055  b.lt     L0063
L0056  ldr      x0, [x8, #0x10]
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  mov      w1, wzr
L0060  mov      x3, xzr
L0061  add      sp, sp, #0x30
L0062  b        ext_00059
L0063  ldp      x19, x30, [sp, #0x20]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  add      sp, sp, #0x30
L0066  ret
L0067  bl       ext_00011

; 101230  BattleHeroMgr::GetOneHeroId()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x91a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9d8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x9e0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x91a]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0047
L0016  mov      x1, xzr
L0017  bl       BattlePlayer::get_Context
L0018  cbz      x0, L0047
L0019  adrp     x20, ext_00001
L0020  ldr      x0, [x0, #0x78]
L0021  ldr      x20, [x20, #0x9e0]
L0022  cbz      x0, L0032
L0023  mov      x1, xzr
L0024  bl       BattleLevelLogic::GetChapterType
L0025  cmp      w0, #0x12
L0026  b.ne     L0032
L0027  ldr      x0, [x19, #0x88]
L0028  cbz      x0, L0047
L0029  ldr      w8, [x0, #0x18]
L0030  cmp      w8, #1
L0031  b.ge     L0037
L0032  ldr      x0, [x19, #0x20]
L0033  cbz      x0, L0047
L0034  ldr      w8, [x0, #0x18]
L0035  cmp      w8, #1
L0036  b.lt     L0043
L0037  ldr      x2, [x20]
L0038  mov      w1, wzr
L0039  bl       ext_00039
L0040  cbz      x0, L0047
L0041  ldr      w0, [x0, #0x14]
L0042  b        L0044
L0043  mov      w0, wzr
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldr      x20, [sp], #0x20
L0046  ret
L0047  bl       ext_00011

; 101231  BattleHeroMgr::CreateOtherHeros()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x91b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xe48]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x9d8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9e0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x91b]
L0018  ldr      x0, [x19, #0x20]
L0019  cbz      x0, L0041
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x9e0]
L0022  mov      w20, wzr
L0023  ldr      w2, [x0, #0x18]
L0024  cmp      w20, w2
L0025  b.ge     L0042
L0026  ldr      x2, [x21]
L0027  mov      w1, w20
L0028  bl       ext_00039
L0029  cbz      x0, L0041
L0030  ldr      w1, [x0, #0x14]
L0031  mov      w3, #1
L0032  mov      w6, #-1
L0033  mov      x0, x19
L0034  mov      w4, wzr
L0035  mov      w5, wzr
L0036  mov      x7, xzr
L0037  bl       BattleHeroMgr::CreateHero
L0038  ldr      x0, [x19, #0x20]
L0039  add      w20, w20, #1
L0040  cbnz     x0, L0023
L0041  bl       ext_00011
L0042  ldr      w8, [x0, #0x1c]
L0043  cmp      w2, #1
L0044  add      w8, w8, #1
L0045  stp      wzr, w8, [x0, #0x18]
L0046  b.lt     L0054
L0047  ldr      x0, [x0, #0x10]
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      w1, wzr
L0051  mov      x3, xzr
L0052  add      sp, sp, #0x30
L0053  b        ext_00059
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  add      sp, sp, #0x30
L0057  ret

; 101232  BattleHeroMgr::CreateSlaveTeamHeros()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x91c]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x9b8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x9d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x91c]
L0022  ldr      x0, [x19, #0x48]
L0023  cbz      x0, L0109
L0024  adrp     x23, ext_00001
L0025  adrp     x24, ext_00001
L0026  adrp     x25, ext_00001
L0027  ldr      x23, [x23, #0x9e0]
L0028  ldr      x24, [x24, #0x9c8]
L0029  ldr      x25, [x25, #0x9b8]
L0030  mov      w20, wzr
L0031  ldr      w8, [x0, #0x18]
L0032  cmp      w20, w8
L0033  b.ge     L0110
L0034  ldr      x2, [x23]
L0035  mov      w1, w20
L0036  bl       ext_00039
L0037  mov      x1, x0
L0038  mov      w2, #1
L0039  mov      x0, x19
L0040  bl       BattleHeroMgr::CreateSlaveTeamHero
L0041  cbz      x0, L0048
L0042  ldr      x9, [x0]
L0043  ldr      x8, [x24]
L0044  ldrb     w11, [x9, #0x130]
L0045  ldrb     w10, [x8, #0x130]
L0046  cmp      w11, w10
L0047  b.hs     L0050
L0048  mov      x21, xzr
L0049  b        L0055
L0050  ldr      x9, [x9, #0xc8]
L0051  add      x9, x9, x10, lsl #3
L0052  ldur     x9, [x9, #-8]
L0053  cmp      x9, x8
L0054  csel     x21, x0, xzr, eq
L0055  mov      x0, x21
L0056  mov      x1, xzr
L0057  mov      x2, xzr
L0058  bl       ActorEntity::op_Equality
L0059  tbnz     w0, #0, L0106
L0060  ldr      x0, [x19, #0x98]
L0061  mov      x1, xzr
L0062  mov      x2, xzr
L0063  bl       ActorEntity::op_Inequality
L0064  tbz      w0, #0, L0106
L0065  ldr      x0, [x19, #0x98]
L0066  cbz      x0, L0109
L0067  ldr      x8, [x0]
L0068  ldp      x9, x1, [x8, #0x1b8]
L0069  blr      x9
L0070  cbz      x21, L0109
L0071  ldr      x8, [x21]
L0072  mov      w22, w0
L0073  mov      x0, x21
L0074  ldp      x9, x1, [x8, #0x1b8]
L0075  blr      x9
L0076  cmp      w22, w0
L0077  b.ne     L0106
L0078  ldr      x0, [x19, #0x98]
L0079  mov      x1, xzr
L0080  mov      x2, xzr
L0081  bl       ActorEntity::op_Inequality
L0082  tbz      w0, #0, L0106
L0083  ldr      x8, [x19, #0x10]
L0084  cbz      x8, L0109
L0085  ldr      x0, [x8, #0x58]
L0086  cbz      x0, L0109
L0087  mov      x1, x21
L0088  mov      x2, xzr
L0089  bl       GamePlaySkillCtrl::SetCaptionInitLv
L0090  ldr      x0, [x25]
L0091  bl       ext_00030
L0092  cbz      x0, L0109
L0093  mov      w1, #0x21d
L0094  bl       ParamConfigMgr::GetIntParam
L0095  ldr      x8, [x21, #0xa0]
L0096  cbz      x8, L0109
L0097  mov      w1, w0
L0098  mov      x0, x8
L0099  mov      x2, x21
L0100  mov      w3, wzr
L0101  mov      w4, wzr
L0102  mov      w5, wzr
L0103  mov      w6, wzr
L0104  mov      x7, xzr
L0105  bl       BuffManger::AddBuff
L0106  ldr      x0, [x19, #0x48]
L0107  add      w20, w20, #1
L0108  cbnz     x0, L0031
L0109  bl       ext_00011
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  ldp      x25, x24, [sp], #0x40
L0114  ret

; 101233  BattleHeroMgr::OnTouchScreen(touchPos)
L0000  sub      sp, sp, #0x150
L0001  stp      x28, x22, [sp, #0x120]
L0002  stp      x21, x20, [sp, #0x130]
L0003  stp      x19, x30, [sp, #0x140]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x91d]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x688]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x91d]
L0014  ldr      x0, [x20, #0x98]
L0015  mov      x1, xzr
L0016  mov      x2, xzr
L0017  bl       ActorEntity::op_Inequality
L0018  tbz      w0, #0, L0123
L0019  adrp     x22, ext_00001
L0020  ldr      x22, [x22, #0x688]
L0021  ldr      x8, [x19, #0x10]
L0022  ldr      q0, [x19]
L0023  ldr      x0, [x22]
L0024  str      x8, [sp, #0x110]
L0025  str      q0, [sp, #0x100]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0030
L0028  bl       ext_00016
L0029  ldr      x0, [x22]
L0030  ldr      x8, [x0, #0xb8]
L0031  ldr      q0, [sp, #0x100]
L0032  add      x0, sp, #0xe0
L0033  add      x1, sp, #0xc0
L0034  ldr      x9, [x8, #0x48]
L0035  ldur     q1, [x8, #0x38]
L0036  ldr      x8, [sp, #0x110]
L0037  mov      x2, xzr
L0038  str      q0, [sp, #0xe0]
L0039  str      x9, [sp, #0xd0]
L0040  str      q1, [sp, #0xc0]
L0041  str      x8, [sp, #0xf0]
L0042  bl       TSVector::op_Equality
L0043  ldr      x21, [x20, #0x98]
L0044  tbz      w0, #0, L0066
L0045  ldr      x0, [x22]
L0046  ldr      w8, [x0, #0xe0]
L0047  cbnz     w8, L0050
L0048  bl       ext_00016
L0049  ldr      x0, [x22]
L0050  ldr      x8, [x0, #0xb8]
L0051  ldr      x9, [x8, #0x48]
L0052  ldur     q0, [x8, #0x38]
L0053  str      x9, [sp, #0xb0]
L0054  str      q0, [sp, #0xa0]
L0055  cbz      x21, L0128
L0056  ldr      x8, [x21]
L0057  ldr      q0, [sp, #0xa0]
L0058  ldr      x9, [sp, #0xb0]
L0059  add      x1, sp, #0x100
L0060  ldr      x10, [x8, #0x278]
L0061  str      q0, [sp, #0x100]
L0062  str      x9, [sp, #0x110]
L0063  ldr      x2, [x8, #0x280]
L0064  mov      x0, x21
L0065  b        L0122
L0066  ldr      x8, [x19, #0x10]
L0067  ldr      q0, [x19]
L0068  str      x8, [sp, #0xb0]
L0069  str      q0, [sp, #0xa0]
L0070  cbz      x21, L0128
L0071  add      x8, sp, #0x100
L0072  mov      x0, x21
L0073  mov      x1, xzr
L0074  bl       ActorEntity::get_Position
L0075  ldr      q0, [sp, #0x100]
L0076  ldr      x8, [sp, #0x110]
L0077  ldr      x0, [x22]
L0078  str      q0, [sp, #0x80]
L0079  str      x8, [sp, #0x90]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  ldr      x8, [sp, #0xb0]
L0084  ldr      q0, [sp, #0xa0]
L0085  ldr      q1, [sp, #0x80]
L0086  ldr      x9, [sp, #0x90]
L0087  str      x8, [sp, #0x70]
L0088  add      x8, sp, #0x100
L0089  add      x0, sp, #0x60
L0090  add      x1, sp, #0x40
L0091  mov      x2, xzr
L0092  str      q0, [sp, #0x60]
L0093  str      q1, [sp, #0x40]
L0094  str      x9, [sp, #0x50]
L0095  bl       TSVector::op_Subtraction
L0096  ldr      x8, [sp, #0x110]
L0097  ldr      q0, [sp, #0x100]
L0098  add      x1, sp, #0x100
L0099  mov      x0, x21
L0100  str      x8, [sp, #0x30]
L0101  str      q0, [sp, #0x20]
L0102  ldr      x9, [x21]
L0103  ldr      x10, [x9, #0x278]
L0104  str      q0, [sp, #0x100]
L0105  str      x8, [sp, #0x110]
L0106  ldr      x2, [x9, #0x280]
L0107  blr      x10
L0108  ldr      x0, [x20, #0x98]
L0109  ldr      x8, [x19, #0x10]
L0110  ldr      q0, [x19]
L0111  str      x8, [sp, #0x10]
L0112  str      q0, [sp]
L0113  cbz      x0, L0128
L0114  ldr      x8, [x0]
L0115  ldr      q0, [sp]
L0116  ldr      x9, [sp, #0x10]
L0117  add      x1, sp, #0x100
L0118  ldr      x10, [x8, #0x298]
L0119  str      q0, [sp, #0x100]
L0120  str      x9, [sp, #0x110]
L0121  ldr      x2, [x8, #0x2a0]
L0122  blr      x10
L0123  ldp      x19, x30, [sp, #0x140]
L0124  ldp      x21, x20, [sp, #0x130]
L0125  ldp      x28, x22, [sp, #0x120]
L0126  add      sp, sp, #0x150
L0127  ret
L0128  bl       ext_00011

; 101234  BattleHeroMgr::AllHeroIsDead()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x91e]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xa50]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xd60]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xe68]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x91e]
L0019  ldr      x0, [x19, #0x40]
L0020  cbz      x0, L0112
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w8, #1
L0023  b.lt     L0071
L0024  adrp     x24, ext_00191
L0025  adrp     x25, ext_00001
L0026  ldr      x24, [x24, #0xe68]
L0027  ldr      x25, [x25, #0xa50]
L0028  mov      w20, wzr
L0029  ldr      x2, [x24]
L0030  mov      w1, w20
L0031  bl       ext_00039
L0032  cbz      x0, L0112
L0033  mov      x1, xzr
L0034  mov      x21, x0
L0035  bl       ActorEntity::get_IsDied
L0036  tbnz     w0, #0, L0059
L0037  ldrb     w8, [x21, #0x1a0]
L0038  cbnz     w8, L0059
L0039  ldr      x0, [x21, #0x188]
L0040  cbz      x0, L0112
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
L0058  tbnz     w0, #0, L0106
L0059  mov      x0, x21
L0060  mov      x1, xzr
L0061  bl       ActorEntity::get_CanRelive
L0062  tbnz     w0, #0, L0106
L0063  ldr      x0, [x19, #0x40]
L0064  cbz      x0, L0112
L0065  ldr      w8, [x0, #0x18]
L0066  add      w20, w20, #1
L0067  cmp      w20, w8
L0068  b.lt     L0029
L0069  mov      w0, #1
L0070  b        L0107
L0071  ldr      x0, [x19, #0x10]
L0072  cbz      x0, L0112
L0073  mov      x1, xzr
L0074  bl       BattlePlayer::get_Context
L0075  cbz      x0, L0112
L0076  ldr      x8, [x0, #0x78]
L0077  cbz      x8, L0093
L0078  ldr      w8, [x8, #0x68]
L0079  cmp      w8, #4
L0080  b.ne     L0093
L0081  ldr      x0, [x19, #0x10]
L0082  cbz      x0, L0112
L0083  mov      x1, xzr
L0084  bl       BattlePlayer::get_Context
L0085  cbz      x0, L0112
L0086  ldr      x8, [x0, #0x28]
L0087  cbz      x8, L0112
L0088  ldr      x8, [x8, #0x18]
L0089  cbz      x8, L0112
L0090  ldr      w8, [x8, #0x1c]
L0091  cmp      w8, #0x2c
L0092  b.hi     L0069
L0093  ldr      x0, [x19, #0x10]
L0094  cbz      x0, L0112
L0095  mov      x1, xzr
L0096  bl       BattlePlayer::get_Context
L0097  cbz      x0, L0112
L0098  ldr      x8, [x0, #0x28]
L0099  cbz      x8, L0112
L0100  ldr      x8, [x8, #0x18]
L0101  cbz      x8, L0112
L0102  ldr      w8, [x8, #0x1c]
L0103  cmp      w8, #0x3e7
L0104  cset     w0, hi
L0105  b        L0107
L0106  mov      w0, wzr
L0107  ldp      x19, x30, [sp, #0x30]
L0108  ldp      x21, x20, [sp, #0x20]
L0109  ldp      x23, x22, [sp, #0x10]
L0110  ldp      x25, x24, [sp], #0x40
L0111  ret
L0112  bl       ext_00011

; 101235  BattleHeroMgr::OnUpgradeHero(heroId)
L0000  sub      sp, sp, #0xb0
L0001  stp      x27, x26, [sp, #0x60]
L0002  stp      x25, x24, [sp, #0x70]
L0003  stp      x23, x22, [sp, #0x80]
L0004  stp      x21, x20, [sp, #0x90]
L0005  stp      x19, x30, [sp, #0xa0]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0x91f]
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x420]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00137
L0015  ldr      x0, [x0, #0x428]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x430]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x438]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xb58]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00137
L0027  ldr      x0, [x0, #0x148]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0x91f]
L0031  stp      xzr, xzr, [sp, #0x48]
L0032  str      xzr, [sp, #0x40]
L0033  stp      xzr, xzr, [sp, #0x28]
L0034  str      xzr, [sp, #0x20]
L0035  ldr      x0, [x19, #0x40]
L0036  cbz      x0, L0284
L0037  adrp     x27, ext_00137
L0038  ldr      x27, [x27, #0x438]
L0039  adrp     x26, ext_00137
L0040  ldr      x26, [x26, #0x428]
L0041  adrp     x23, ext_00137
L0042  ldr      x1, [x27]
L0043  adrp     x25, ext_00137
L0044  adrp     x24, ext_00191
L0045  ldr      x23, [x23, #0x420]
L0046  ldr      x25, [x25, #0x148]
L0047  ldr      x24, [x24, #0xb58]
L0048  add      x8, sp, #8
L0049  bl       ext_00126
L0050  ldur     q0, [sp, #8]
L0051  ldr      x8, [sp, #0x18]
L0052  str      q0, [sp, #0x40]
L0053  str      x8, [sp, #0x50]
L0054  ldr      x1, [x26]
L0055  add      x0, sp, #0x40
L0056  bl       ext_00127
L0057  tbz      w0, #0, L0151
L0058  ldr      x20, [sp, #0x50]
L0059  cbz      x20, L0281
L0060  ldr      x8, [x20]
L0061  ldp      x9, x1, [x8, #0x1a8]
L0062  mov      x0, x20
L0063  blr      x9
L0064  cmp      w0, w21
L0065  b.ne     L0054
L0066  ldr      x8, [x20]
L0067  ldr      x1, [x8, #0x3c0]
L0068  ldr      x9, [x8, #0x3b8]
L0069  mov      x0, x20
L0070  blr      x9
L0071  tbnz     w0, #0, L0054
L0072  mov      w1, #1
L0073  mov      x0, x20
L0074  mov      x2, xzr
L0075  bl       HeroEntity::Upgrade
L0076  ldr      x8, [x20]
L0077  ldp      x9, x1, [x8, #0x1a8]
L0078  mov      x0, x20
L0079  blr      x9
L0080  mov      w1, w0
L0081  ldr      w2, [x20, #0x29c]
L0082  mov      x0, x19
L0083  bl       BattleHeroMgr::UpgradeRunData
L0084  ldr      w1, [x20, #0x29c]
L0085  mov      x0, x20
L0086  mov      x2, xzr
L0087  bl       ActorEntityEventHelper::SendHeroLevelChangeEvent
L0088  ldr      x0, [x19, #0x10]
L0089  cbz      x0, L0285
L0090  mov      x1, xzr
L0091  bl       BattlePlayer::get_Context
L0092  cbz      x0, L0286
L0093  ldr      x8, [x20]
L0094  ldr      x21, [x0, #0x78]
L0095  ldp      x9, x1, [x8, #0x1a8]
L0096  mov      x0, x20
L0097  blr      x9
L0098  ldr      x8, [x25]
L0099  str      w0, [sp, #8]
L0100  add      x1, sp, #8
L0101  mov      x0, x8
L0102  bl       ext_00040
L0103  cbz      x21, L0287
L0104  mov      x2, x0
L0105  mov      w1, #0x412
L0106  mov      x0, x21
L0107  mov      w3, wzr
L0108  mov      w4, wzr
L0109  bl       Entity::SendVisualEvent
L0110  ldr      x0, [x19, #0x10]
L0111  cbz      x0, L0288
L0112  mov      x1, xzr
L0113  bl       BattlePlayer::get_Context
L0114  cbz      x0, L0289
L0115  ldr      x0, [x0, #0x78]
L0116  cbz      x0, L0290
L0117  mov      x1, xzr
L0118  bl       BattleLevelLogic::GetChapterType
L0119  cmp      w0, #0x1a
L0120  b.ne     L0152
L0121  ldr      x0, [x19, #0x10]
L0122  cbz      x0, L0291
L0123  mov      x1, xzr
L0124  bl       BattlePlayer::get_Context
L0125  cbz      x0, L0292
L0126  ldr      x8, [x0, #0x78]
L0127  cbz      x8, L0152
L0128  ldr      x10, [x8]
L0129  ldr      x9, [x24]
L0130  ldrb     w12, [x10, #0x130]
L0131  ldrb     w11, [x9, #0x130]
L0132  cmp      w12, w11
L0133  b.lo     L0152
L0134  ldr      x10, [x10, #0xc8]
L0135  add      x10, x10, x11, lsl #3
L0136  ldur     x10, [x10, #-8]
L0137  cmp      x10, x9
L0138  b.ne     L0152
L0139  ldr      x9, [x20]
L0140  ldr      x21, [x8, #0xa8]
L0141  ldp      x8, x1, [x9, #0x1a8]
L0142  mov      x0, x20
L0143  blr      x8
L0144  mov      w1, w0
L0145  cbz      x21, L0301
L0146  ldr      w2, [x20, #0x29c]
L0147  mov      x0, x21
L0148  mov      x3, xzr
L0149  bl       TeachLevelHelper::CheckHeroUpLevelTeachTask
L0150  b        L0152
L0151  mov      x20, xzr
L0152  ldr      x1, [x23]
L0153  add      x0, sp, #0x40
L0154  bl       ext_00128
L0155  mov      x0, x20
L0156  mov      x1, xzr
L0157  mov      x2, xzr
L0158  bl       ActorEntity::op_Inequality
L0159  tbz      w0, #0, L0274
L0160  ldr      x0, [x19, #0x50]
L0161  cbz      x0, L0284
L0162  ldr      x1, [x27]
L0163  add      x8, sp, #8
L0164  bl       ext_00126
L0165  ldur     q0, [sp, #8]
L0166  ldr      x8, [sp, #0x18]
L0167  str      q0, [sp, #0x20]
L0168  str      x8, [sp, #0x30]
L0169  ldr      x1, [x26]
L0170  add      x0, sp, #0x20
L0171  bl       ext_00127
L0172  tbz      w0, #0, L0271
L0173  ldr      x21, [sp, #0x30]
L0174  cbz      x21, L0282
L0175  ldr      x8, [x21]
L0176  ldp      x9, x1, [x8, #0x1b8]
L0177  mov      x0, x21
L0178  blr      x9
L0179  cbz      x20, L0283
L0180  ldr      x8, [x20]
L0181  mov      w22, w0
L0182  ldp      x9, x1, [x8, #0x1b8]
L0183  mov      x0, x20
L0184  blr      x9
L0185  cmp      w22, w0
L0186  b.ne     L0169
L0187  ldr      x8, [x21]
L0188  ldr      x1, [x8, #0x3c0]
L0189  ldr      x9, [x8, #0x3b8]
L0190  mov      x0, x21
L0191  blr      x9
L0192  tbnz     w0, #0, L0169
L0193  mov      w1, #1
L0194  mov      x0, x21
L0195  mov      x2, xzr
L0196  bl       HeroEntity::Upgrade
L0197  ldr      x8, [x21]
L0198  ldp      x9, x1, [x8, #0x1a8]
L0199  mov      x0, x21
L0200  blr      x9
L0201  mov      w1, w0
L0202  ldr      w2, [x21, #0x29c]
L0203  mov      x0, x19
L0204  bl       BattleHeroMgr::UpgradeRunData
L0205  ldr      w1, [x21, #0x29c]
L0206  mov      x0, x21
L0207  mov      x2, xzr
L0208  bl       ActorEntityEventHelper::SendHeroLevelChangeEvent
L0209  ldr      x0, [x19, #0x10]
L0210  cbz      x0, L0293
L0211  mov      x1, xzr
L0212  bl       BattlePlayer::get_Context
L0213  cbz      x0, L0294
L0214  ldr      x8, [x21]
L0215  ldr      x20, [x0, #0x78]
L0216  ldp      x9, x1, [x8, #0x1a8]
L0217  mov      x0, x21
L0218  blr      x9
L0219  ldr      x8, [x25]
L0220  str      w0, [sp, #8]
L0221  add      x1, sp, #8
L0222  mov      x0, x8
L0223  bl       ext_00040
L0224  cbz      x20, L0295
L0225  mov      x2, x0
L0226  mov      w1, #0x412
L0227  mov      x0, x20
L0228  mov      w3, wzr
L0229  mov      w4, wzr
L0230  bl       Entity::SendVisualEvent
L0231  ldr      x0, [x19, #0x10]
L0232  cbz      x0, L0296
L0233  mov      x1, xzr
L0234  bl       BattlePlayer::get_Context
L0235  cbz      x0, L0297
L0236  ldr      x0, [x0, #0x78]
L0237  cbz      x0, L0298
L0238  mov      x1, xzr
L0239  bl       BattleLevelLogic::GetChapterType
L0240  cmp      w0, #0x1a
L0241  b.ne     L0271
L0242  ldr      x0, [x19, #0x10]
L0243  cbz      x0, L0299
L0244  mov      x1, xzr
L0245  bl       BattlePlayer::get_Context
L0246  cbz      x0, L0300
L0247  ldr      x8, [x0, #0x78]
L0248  cbz      x8, L0271
L0249  ldr      x10, [x8]
L0250  ldr      x9, [x24]
L0251  ldrb     w12, [x10, #0x130]
L0252  ldrb     w11, [x9, #0x130]
L0253  cmp      w12, w11
L0254  b.lo     L0271
L0255  ldr      x10, [x10, #0xc8]
L0256  add      x10, x10, x11, lsl #3
L0257  ldur     x10, [x10, #-8]
L0258  cmp      x10, x9
L0259  b.ne     L0271
L0260  ldr      x9, [x21]
L0261  ldr      x19, [x8, #0xa8]
L0262  ldp      x8, x1, [x9, #0x1a8]
L0263  mov      x0, x21
L0264  blr      x8
L0265  mov      w1, w0
L0266  cbz      x19, L0302
L0267  ldr      w2, [x21, #0x29c]
L0268  mov      x0, x19
L0269  mov      x3, xzr
L0270  bl       TeachLevelHelper::CheckHeroUpLevelTeachTask
L0271  ldr      x1, [x23]
L0272  add      x0, sp, #0x20
L0273  bl       ext_00128
L0274  ldp      x19, x30, [sp, #0xa0]
L0275  ldp      x21, x20, [sp, #0x90]
L0276  ldp      x23, x22, [sp, #0x80]
L0277  ldp      x25, x24, [sp, #0x70]
L0278  ldp      x27, x26, [sp, #0x60]
L0279  add      sp, sp, #0xb0
L0280  ret
L0281  bl       ext_00011
L0282  bl       ext_00011
L0283  bl       ext_00011
L0284  bl       ext_00011
L0285  bl       ext_00011
L0286  bl       ext_00011
L0287  bl       ext_00011
L0288  bl       ext_00011
L0289  bl       ext_00011
L0290  bl       ext_00011
L0291  bl       ext_00011
L0292  bl       ext_00011
L0293  bl       ext_00011
L0294  bl       ext_00011
L0295  bl       ext_00011
L0296  bl       ext_00011
L0297  bl       ext_00011
L0298  bl       ext_00011
L0299  bl       ext_00011
L0300  bl       ext_00011
L0301  bl       ext_00011
L0302  bl       ext_00011
L0303  b        L0337
L0304  b        L0331
L0305  b        L0337
L0306  b        L0337
L0307  b        L0360
L0308  b        L0337
L0309  b        L0337
L0310  b        L0331
L0311  b        L0331
L0312  b        L0337
L0313  b        L0337
L0314  b        L0337
L0315  b        L0337
L0316  b        L0337
L0317  b        L0337
L0318  b        L0337
L0319  b        L0337
L0320  b        L0337
L0321  b        L0331
L0322  b        L0337
L0323  b        L0331
L0324  b        L0331
L0325  b        L0331
L0326  b        L0331
L0327  b        L0331
L0328  b        L0331
L0329  b        L0331
L0330  b        L0331
L0331  mov      x21, x0
L0332  b        L0362
L0333  b        L0337
L0334  b        L0337
L0335  b        L0337
L0336  b        L0360
L0337  mov      x21, x0
L0338  cmp      w1, #1
L0339  b.ne     L0350
L0340  mov      x0, x21
L0341  bl       ext_00129
L0342  ldr      x19, [x0]
L0343  bl       ext_00130
L0344  ldr      x1, [x23]
L0345  add      x0, sp, #0x20
L0346  bl       ext_00128
L0347  cbz      x19, L0274
L0348  mov      x0, x19
L0349  bl       ext_00131
L0350  mov      x19, xzr
L0351  b        L0353
L0352  mov      x21, x0
L0353  ldr      x1, [x23]
L0354  add      x0, sp, #0x20
L0355  bl       ext_00128
L0356  cbz      x19, L0381
L0357  mov      x0, x19
L0358  bl       ext_00131
L0359  b        L0360
L0360  mov      x21, x0
L0361  mov      x20, xzr
L0362  cmp      w1, #1
L0363  b.ne     L0374
L0364  mov      x0, x21
L0365  bl       ext_00129
L0366  ldr      x22, [x0]
L0367  bl       ext_00130
L0368  ldr      x1, [x23]
L0369  add      x0, sp, #0x40
L0370  bl       ext_00128
L0371  cbz      x22, L0155
L0372  mov      x0, x22
L0373  bl       ext_00131
L0374  mov      x22, xzr
L0375  b        L0377
L0376  mov      x21, x0
L0377  ldr      x1, [x23]
L0378  add      x0, sp, #0x40
L0379  bl       ext_00128
L0380  cbnz     x22, L0383
L0381  mov      x0, x21
L0382  bl       ext_00132
L0383  mov      x0, x22
L0384  bl       ext_00131
L0385  bl       ext_00133

; 101236  BattleHeroMgr::UpgradeRunData(heroId, mergeLv)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0x920]
L0005  mov      w19, w2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe18]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0x920]
L0014  str      xzr, [sp, #8]
L0015  ldr      x0, [x21, #0x30]
L0016  cbz      x0, L0031
L0017  adrp     x8, ext_00191
L0018  ldr      x8, [x8, #0xe18]
L0019  add      x2, sp, #8
L0020  mov      w1, w20
L0021  ldr      x3, [x8]
L0022  bl       ext_00032
L0023  tbz      w0, #0, L0027
L0024  ldr      x8, [sp, #8]
L0025  cbz      x8, L0031
L0026  str      w19, [x8, #0x28]
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  ldr      x22, [sp], #0x30
L0030  ret
L0031  bl       ext_00011

; 101237  BattleHeroMgr::ReliveHero(heroId)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  bl       BattleHeroMgr::GetHeroEntityByHeroID
L0002  mov      x1, xzr
L0003  mov      x2, xzr
L0004  mov      x19, x0
L0005  bl       ActorEntity::op_Inequality
L0006  tbz      w0, #0, L0016
L0007  cbz      x19, L0018
L0008  mov      x0, x19
L0009  mov      x1, xzr
L0010  bl       ActorEntity::get_IsDied
L0011  tbz      w0, #0, L0016
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  ldp      x19, x30, [sp], #0x10
L0015  b        HeroEntity::Relive
L0016  ldp      x19, x30, [sp], #0x10
L0017  ret
L0018  bl       ext_00011

; 101238  BattleHeroMgr::GetLowestShieldHero()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x20, #0x921]
L0007  ldr      x24, [x24, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xd60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xe68]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x921]
L0021  ldr      x0, [x24]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0025
L0024  bl       ext_00016
L0025  mov      w0, #1
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  ldr      x8, [x19, #0x40]
L0029  cbz      x8, L0065
L0030  adrp     x25, ext_00191
L0031  ldr      x25, [x25, #0xe68]
L0032  mov      x22, x0
L0033  mov      x21, xzr
L0034  mov      w20, wzr
L0035  ldr      w9, [x8, #0x18]
L0036  cmp      w20, w9
L0037  b.ge     L0066
L0038  ldr      x2, [x25]
L0039  mov      x0, x8
L0040  mov      w1, w20
L0041  bl       ext_00039
L0042  cbz      x0, L0065
L0043  ldr      x8, [x0, #0x188]
L0044  cbz      x8, L0065
L0045  ldr      x0, [x24]
L0046  ldr      x23, [x8, #0x98]
L0047  ldr      w9, [x0, #0xe0]
L0048  cbnz     w9, L0050
L0049  bl       ext_00016
L0050  mov      x0, x23
L0051  mov      x1, x22
L0052  mov      x2, xzr
L0053  bl       FP::op_LessThanOrEqual
L0054  tbz      w0, #0, L0062
L0055  ldr      x0, [x19, #0x40]
L0056  cbz      x0, L0065
L0057  ldr      x2, [x25]
L0058  mov      w1, w20
L0059  bl       ext_00039
L0060  mov      x21, x0
L0061  mov      x22, x23
L0062  ldr      x8, [x19, #0x40]
L0063  add      w20, w20, #1
L0064  cbnz     x8, L0035
L0065  bl       ext_00011
L0066  mov      x0, x21
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldp      x23, x22, [sp, #0x10]
L0070  ldp      x25, x24, [sp], #0x40
L0071  ret

; 101239  BattleHeroMgr::TriggerPlaySuperSkill(heroId)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x922]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd60]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe68]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x922]
L0016  ldr      x0, [x20, #0x40]
L0017  cbz      x0, L0037
L0018  adrp     x23, ext_00191
L0019  ldr      x23, [x23, #0xe68]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0041
L0024  ldr      x2, [x23]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0037
L0028  ldr      x8, [x0]
L0029  mov      x22, x0
L0030  ldp      x9, x1, [x8, #0x1a8]
L0031  blr      x9
L0032  cmp      w0, w19
L0033  b.eq     L0038
L0034  ldr      x0, [x20, #0x40]
L0035  add      w21, w21, #1
L0036  cbnz     x0, L0021
L0037  bl       ext_00011
L0038  ldr      w8, [x22, #0x84]
L0039  cmp      w8, #4
L0040  b.ne     L0045
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldp      x23, x22, [sp], #0x30
L0044  ret
L0045  ldp      x19, x30, [sp, #0x20]
L0046  ldp      x21, x20, [sp, #0x10]
L0047  mov      x0, x22
L0048  mov      x1, xzr
L0049  ldp      x23, x22, [sp], #0x30
L0050  b        HeroEntity::TriggerPlaySuperSkill

; 101240  BattleHeroMgr::GetRemainChangeHeroNum()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       BattleHeroMgr::GetMaxChangeHeroNum
L0003  ldr      w8, [x19, #0xd8]
L0004  sub      w0, w0, w8
L0005  ldp      x19, x30, [sp], #0x10
L0006  ret

; 101241  BattleHeroMgr::GetMaxChangeHeroNum()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x923]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xea8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xdd0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x923]
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0061
L0020  ldr      x8, [x8, #0xd8]
L0021  cbz      x8, L0061
L0022  ldr      x19, [x8, #0xc8]
L0023  cbz      x19, L0061
L0024  ldr      w8, [x19, #0x18]
L0025  cmp      w8, #1
L0026  b.lt     L0044
L0027  adrp     x22, ext_00191
L0028  adrp     x21, ext_00001
L0029  ldr      x22, [x22, #0xdd0]
L0030  ldr      x21, [x21, #0x698]
L0031  mov      w20, wzr
L0032  ldr      x2, [x22]
L0033  mov      x0, x19
L0034  mov      w1, w20
L0035  bl       ext_00039
L0036  cbz      x0, L0061
L0037  ldrh     w8, [x0, #0x10]
L0038  cmp      w8, #0x5d
L0039  b.eq     L0049
L0040  ldr      w8, [x19, #0x18]
L0041  add      w20, w20, #1
L0042  cmp      w20, w8
L0043  b.lt     L0032
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  mov      w0, wzr
L0047  ldr      x22, [sp], #0x30
L0048  ret
L0049  ldr      x8, [x21]
L0050  add      x19, x0, #0x18
L0051  ldr      w9, [x8, #0xe0]
L0052  cbnz     w9, L0055
L0053  mov      x0, x8
L0054  bl       ext_00016
L0055  mov      x0, x19
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      x1, xzr
L0059  ldr      x22, [sp], #0x30
L0060  b        FP::AsInt
L0061  bl       ext_00011

; 101242  BattleHeroMgr::CheckIsChangeHeroNumOK()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       BattleHeroMgr::GetMaxChangeHeroNum
L0003  cmp      w0, #1
L0004  b.lt     L0010
L0005  ldr      w8, [x19, #0xd8]
L0006  cmp      w8, w0
L0007  cset     w0, lt
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret
L0010  mov      w0, wzr
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret

; 101243  BattleHeroMgr::GetChangeHeroCDPercent()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0x924]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x924]
L0014  mov      x0, x19
L0015  bl       BattleHeroMgr::GetChangeHeroCD
L0016  ldr      x8, [x22]
L0017  mov      x20, x0
L0018  ldr      w9, [x8, #0xe0]
L0019  cbnz     w9, L0022
L0020  mov      x0, x8
L0021  bl       ext_00016
L0022  mov      w0, wzr
L0023  mov      x1, xzr
L0024  bl       FP::op_Implicit
L0025  mov      x1, x0
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  bl       FP::op_LessThanOrEqual
L0029  tbnz     w0, #0, L0068
L0030  ldr      x0, [x22]
L0031  ldr      x21, [x19, #0xd0]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x22]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x0, x21
L0038  mov      x2, xzr
L0039  ldr      x1, [x8, #0x30]
L0040  bl       FP::op_Equality
L0041  tbnz     w0, #0, L0068
L0042  ldr      x0, [x19, #0x10]
L0043  cbz      x0, L0080
L0044  mov      x1, xzr
L0045  bl       BattlePlayer::get_Context
L0046  cbz      x0, L0080
L0047  ldr      x8, [x22]
L0048  ldr      x21, [x0, #0x20]
L0049  ldr      x19, [x19, #0xd0]
L0050  ldr      w9, [x8, #0xe0]
L0051  cbnz     w9, L0054
L0052  mov      x0, x8
L0053  bl       ext_00016
L0054  mov      x0, x21
L0055  mov      x1, x19
L0056  mov      x2, xzr
L0057  bl       FP::op_Subtraction
L0058  mov      x1, x20
L0059  mov      x2, xzr
L0060  bl       FP::op_Division
L0061  ldr      x8, [x22]
L0062  mov      x2, xzr
L0063  mov      x19, x0
L0064  ldr      x8, [x8, #0xb8]
L0065  ldr      x1, [x8, #0x18]
L0066  bl       FP::op_GreaterThan
L0067  tbz      w0, #0, L0075
L0068  ldr      x0, [x22]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0073
L0071  bl       ext_00016
L0072  ldr      x0, [x22]
L0073  ldr      x8, [x0, #0xb8]
L0074  ldr      x19, [x8, #0x18]
L0075  mov      x0, x19
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldp      x21, x20, [sp, #0x10]
L0078  ldr      x22, [sp], #0x30
L0079  ret
L0080  bl       ext_00011

; 101244  BattleHeroMgr::GetChangeHeroCD()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x20, #0x925]
L0007  ldr      x21, [x21, #0x9b8]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0024
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9b8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xea8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xdd0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0x925]
L0024  ldr      x0, [x21]
L0025  bl       ext_00030
L0026  cbz      x0, L0077
L0027  mov      w1, #0x22e
L0028  bl       ParamConfigMgr::GetFloatParam
L0029  ldr      x8, [x19, #0x10]
L0030  cbz      x8, L0077
L0031  ldr      x8, [x8, #0xd8]
L0032  cbz      x8, L0077
L0033  adrp     x23, ext_00001
L0034  ldr      x23, [x23, #0x698]
L0035  mov      x19, x0
L0036  ldr      x21, [x8, #0xc8]
L0037  ldr      x0, [x23]
L0038  ldr      w9, [x0, #0xe0]
L0039  cbnz     w9, L0042
L0040  bl       ext_00016
L0041  ldr      x0, [x23]
L0042  cbz      x21, L0077
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      w9, [x21, #0x18]
L0045  ldr      x20, [x8, #0x30]
L0046  cmp      w9, #1
L0047  b.lt     L0065
L0048  adrp     x24, ext_00191
L0049  ldr      x24, [x24, #0xdd0]
L0050  mov      w22, wzr
L0051  ldr      x2, [x24]
L0052  mov      x0, x21
L0053  mov      w1, w22
L0054  bl       ext_00039
L0055  cbz      x0, L0077
L0056  ldrh     w8, [x0, #0x10]
L0057  cmp      w8, #0x5c
L0058  b.eq     L0064
L0059  ldr      w8, [x21, #0x18]
L0060  add      w22, w22, #1
L0061  cmp      w22, w8
L0062  b.lt     L0051
L0063  b        L0065
L0064  ldr      x20, [x0, #0x18]
L0065  ldr      x0, [x23]
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      x0, x19
L0070  mov      x1, x20
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  mov      x2, xzr
L0075  ldr      x24, [sp], #0x40
L0076  b        FP::op_Subtraction
L0077  bl       ext_00011

; 101245  BattleHeroMgr::ChangeHero(heroProfession)
L0000  sub      sp, sp, #0xe0
L0001  stp      x27, x26, [sp, #0x90]
L0002  stp      x25, x24, [sp, #0xa0]
L0003  stp      x23, x22, [sp, #0xb0]
L0004  stp      x21, x20, [sp, #0xc0]
L0005  stp      x19, x30, [sp, #0xd0]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0x926]
L0008  mov      w22, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xeb0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xeb8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xec0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xd60]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xe68]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0x926]
L0028  stp      xzr, xzr, [sp, #0x78]
L0029  str      xzr, [sp, #0x70]
L0030  stp      xzr, xzr, [sp, #0x58]
L0031  str      xzr, [sp, #0x50]
L0032  ldr      x0, [x19, #0x40]
L0033  cbz      x0, L0268
L0034  adrp     x27, ext_00191
L0035  adrp     x26, ext_00191
L0036  adrp     x25, ext_00191
L0037  adrp     x24, ext_00191
L0038  ldr      x27, [x27, #0xe68]
L0039  ldr      x26, [x26, #0xeb0]
L0040  ldr      x25, [x25, #0xec0]
L0041  ldr      x24, [x24, #0xeb8]
L0042  mov      w21, wzr
L0043  ldr      w8, [x0, #0x18]
L0044  cmp      w21, w8
L0045  b.ge     L0060
L0046  ldr      x2, [x27]
L0047  mov      w1, w21
L0048  bl       ext_00039
L0049  cbz      x0, L0268
L0050  ldr      x8, [x0]
L0051  mov      x20, x0
L0052  ldp      x9, x1, [x8, #0x1b8]
L0053  blr      x9
L0054  cmp      w0, w22
L0055  b.eq     L0061
L0056  ldr      x0, [x19, #0x40]
L0057  add      w21, w21, #1
L0058  cbnz     x0, L0043
L0059  b        L0268
L0060  mov      x20, xzr
L0061  mov      x0, x20
L0062  mov      x1, xzr
L0063  mov      x2, xzr
L0064  bl       ActorEntity::op_Equality
L0065  tbnz     w0, #0, L0261
L0066  ldr      x0, [x19, #0x50]
L0067  cbz      x0, L0268
L0068  mov      w23, wzr
L0069  ldr      w8, [x0, #0x18]
L0070  cmp      w23, w8
L0071  b.ge     L0086
L0072  ldr      x2, [x27]
L0073  mov      w1, w23
L0074  bl       ext_00039
L0075  cbz      x0, L0268
L0076  ldr      x8, [x0]
L0077  mov      x21, x0
L0078  ldp      x9, x1, [x8, #0x1b8]
L0079  blr      x9
L0080  cmp      w0, w22
L0081  b.eq     L0087
L0082  ldr      x0, [x19, #0x50]
L0083  add      w23, w23, #1
L0084  cbnz     x0, L0069
L0085  b        L0268
L0086  mov      x21, xzr
L0087  mov      x0, x21
L0088  mov      x1, xzr
L0089  mov      x2, xzr
L0090  bl       ActorEntity::op_Equality
L0091  tbnz     w0, #0, L0261
L0092  ldr      x0, [x19, #0x40]
L0093  cbz      x0, L0268
L0094  ldr      x2, [x26]
L0095  mov      x1, x20
L0096  bl       ext_00306
L0097  tbnz     w0, #0x1f, L0261
L0098  mov      w23, w0
L0099  ldr      x0, [x19, #0x50]
L0100  cbz      x0, L0268
L0101  ldr      x2, [x26]
L0102  mov      x1, x21
L0103  bl       ext_00306
L0104  tbnz     w0, #0x1f, L0261
L0105  cbz      x20, L0268
L0106  mov      w22, w0
L0107  ldr      x0, [x20, #0x228]
L0108  cbz      x0, L0268
L0109  mov      x1, xzr
L0110  bl       SkillCaster::StopSkill
L0111  cbz      x21, L0268
L0112  add      x8, sp, #0x38
L0113  mov      x0, x21
L0114  mov      x1, xzr
L0115  bl       ActorEntity::get_Position
L0116  ldr      x8, [sp, #0x48]
L0117  ldur     q0, [sp, #0x38]
L0118  mov      x0, x20
L0119  mov      x1, xzr
L0120  str      x8, [sp, #0x80]
L0121  add      x8, sp, #0x38
L0122  str      q0, [sp, #0x70]
L0123  bl       ActorEntity::get_Position
L0124  ldur     q0, [sp, #0x38]
L0125  ldr      x8, [sp, #0x48]
L0126  ldr      q1, [sp, #0x70]
L0127  ldr      x9, [sp, #0x80]
L0128  add      x1, sp, #0x20
L0129  mov      x0, x20
L0130  mov      x2, xzr
L0131  str      q0, [sp, #0x50]
L0132  str      x8, [sp, #0x60]
L0133  str      q1, [sp, #0x20]
L0134  str      x9, [sp, #0x30]
L0135  bl       ActorEntity::set_Position
L0136  ldr      q0, [sp, #0x50]
L0137  ldr      x8, [sp, #0x60]
L0138  mov      x1, sp
L0139  mov      x0, x21
L0140  mov      x2, xzr
L0141  str      q0, [sp]
L0142  str      x8, [sp, #0x10]
L0143  bl       ActorEntity::set_Position
L0144  ldr      w8, [x21, #0x150]
L0145  ldr      w9, [x20, #0x150]
L0146  str      w8, [x20, #0x150]
L0147  str      w9, [x21, #0x150]
L0148  ldr      x0, [x20, #0xa0]
L0149  strb     wzr, [x20, #0x89]
L0150  cbz      x0, L0268
L0151  mov      w1, #1
L0152  mov      x2, xzr
L0153  mov      w26, #1
L0154  bl       BuffManger::PauseBuffTime
L0155  ldr      x0, [x21, #0xa0]
L0156  strb     w26, [x21, #0x89]
L0157  cbz      x0, L0268
L0158  mov      w1, wzr
L0159  mov      x2, xzr
L0160  bl       BuffManger::PauseBuffTime
L0161  ldr      x0, [x19, #0x40]
L0162  cbz      x0, L0268
L0163  ldr      x2, [x25]
L0164  mov      x1, x20
L0165  bl       ext_00115
L0166  ldr      x0, [x19, #0x40]
L0167  cbz      x0, L0268
L0168  ldr      x3, [x24]
L0169  mov      w1, w23
L0170  mov      x2, x21
L0171  bl       ext_00121
L0172  ldr      x0, [x19, #0x50]
L0173  cbz      x0, L0268
L0174  ldr      x2, [x25]
L0175  mov      x1, x21
L0176  bl       ext_00115
L0177  ldr      x0, [x19, #0x50]
L0178  cbz      x0, L0268
L0179  ldr      x3, [x24]
L0180  mov      w1, w22
L0181  mov      x2, x20
L0182  bl       ext_00121
L0183  ldr      x8, [x21]
L0184  mov      x0, x21
L0185  ldr      x9, [x8, #0x2a8]
L0186  ldr      x1, [x8, #0x2b0]
L0187  blr      x9
L0188  tbz      w0, #0, L0190
L0189  str      x21, [x19, #0x98]
L0190  ldr      w8, [x19, #0xd8]
L0191  ldr      x0, [x19, #0x10]
L0192  add      w8, w8, #1
L0193  str      w8, [x19, #0xd8]
L0194  cbz      x0, L0268
L0195  mov      x1, xzr
L0196  bl       BattlePlayer::get_Context
L0197  cbz      x0, L0268
L0198  ldr      x8, [x0, #0x20]
L0199  mov      x0, x20
L0200  mov      x1, xzr
L0201  str      x8, [x19, #0xd0]
L0202  bl       ActorEntity::get_IsDied
L0203  tbz      w0, #0, L0210
L0204  mov      w1, #2
L0205  mov      w3, #1
L0206  mov      x0, x20
L0207  mov      x2, xzr
L0208  mov      w4, wzr
L0209  bl       Entity::SendVisualEvent
L0210  mov      x0, x21
L0211  mov      x1, xzr
L0212  bl       ActorEntity::get_IsDied
L0213  tbz      w0, #0, L0220
L0214  mov      w1, #2
L0215  mov      w3, #1
L0216  mov      x0, x21
L0217  mov      x2, xzr
L0218  mov      w4, wzr
L0219  bl       Entity::SendVisualEvent
L0220  ldr      x0, [x19, #0x10]
L0221  cbz      x0, L0268
L0222  mov      x1, xzr
L0223  bl       BattlePlayer::get_Context
L0224  cbz      x0, L0268
L0225  ldr      x0, [x0, #0x78]
L0226  cbz      x0, L0268
L0227  mov      w1, #0x426
L0228  mov      w3, #1
L0229  mov      x2, xzr
L0230  mov      w4, wzr
L0231  bl       Entity::SendVisualEvent
L0232  mov      w1, #0x7b
L0233  mov      w3, #1
L0234  mov      x0, x20
L0235  mov      x2, xzr
L0236  mov      w4, wzr
L0237  bl       Entity::SendVisualEvent
L0238  mov      w1, #0x7b
L0239  mov      w3, #1
L0240  mov      x0, x21
L0241  mov      x2, xzr
L0242  mov      w4, wzr
L0243  bl       Entity::SendVisualEvent
L0244  ldr      x0, [x19, #0x10]
L0245  cbz      x0, L0268
L0246  mov      x1, xzr
L0247  bl       BattlePlayer::get_Context
L0248  cbz      x0, L0268
L0249  ldr      x8, [x0, #0x78]
L0250  cbz      x8, L0268
L0251  ldr      x8, [x8, #0x58]
L0252  cbz      x8, L0268
L0253  ldr      x8, [x8, #0x28]
L0254  cbz      x8, L0261
L0255  ldr      x9, [x8, #0x18]
L0256  ldr      x0, [x8, #0x40]
L0257  ldr      x3, [x8, #0x28]
L0258  mov      x1, x20
L0259  mov      x2, x21
L0260  blr      x9
L0261  ldp      x19, x30, [sp, #0xd0]
L0262  ldp      x21, x20, [sp, #0xc0]
L0263  ldp      x23, x22, [sp, #0xb0]
L0264  ldp      x25, x24, [sp, #0xa0]
L0265  ldp      x27, x26, [sp, #0x90]
L0266  add      sp, sp, #0xe0
L0267  ret
L0268  bl       ext_00011

; 101246  BattleHeroMgr::GetBattleHeroEntityListBySlaveTeamHero()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x22, ext_00191
L0007  adrp     x20, ext_00191
L0008  ldrb     w8, [x21, #0x927]
L0009  ldr      x22, [x22, #0xd40]
L0010  ldr      x20, [x20, #0xec8]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xe60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xec8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xd60]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xe68]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xd40]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0x927]
L0030  ldr      x0, [x22]
L0031  bl       ext_00004
L0032  ldr      x2, [x20]
L0033  mov      w1, #5
L0034  mov      x20, x0
L0035  bl       ext_00073
L0036  ldr      x0, [x19, #0x40]
L0037  cbz      x0, L0103
L0038  adrp     x26, ext_00191
L0039  adrp     x27, ext_00191
L0040  ldr      x26, [x26, #0xe68]
L0041  ldr      x27, [x27, #0xe60]
L0042  mov      w21, wzr
L0043  ldr      w8, [x0, #0x18]
L0044  cmp      w21, w8
L0045  b.ge     L0104
L0046  ldr      x2, [x26]
L0047  mov      w1, w21
L0048  bl       ext_00039
L0049  ldr      x8, [x19, #0x50]
L0050  cbz      x8, L0103
L0051  mov      x22, x0
L0052  mov      w23, wzr
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w23, w9
L0055  b.ge     L0100
L0056  ldr      x2, [x26]
L0057  mov      x0, x8
L0058  mov      w1, w23
L0059  bl       ext_00039
L0060  cbz      x22, L0103
L0061  ldr      x8, [x22]
L0062  mov      x24, x0
L0063  mov      x0, x22
L0064  ldp      x9, x1, [x8, #0x1b8]
L0065  blr      x9
L0066  cbz      x24, L0103
L0067  ldr      x8, [x24]
L0068  mov      w25, w0
L0069  mov      x0, x24
L0070  ldp      x9, x1, [x8, #0x1b8]
L0071  blr      x9
L0072  cmp      w25, w0
L0073  b.eq     L0078
L0074  ldr      x8, [x19, #0x50]
L0075  add      w23, w23, #1
L0076  cbnz     x8, L0053
L0077  b        L0103
L0078  cbz      x20, L0103
L0079  ldr      w10, [x20, #0x1c]
L0080  ldr      x8, [x20, #0x10]
L0081  ldr      x9, [x27]
L0082  add      w10, w10, #1
L0083  str      w10, [x20, #0x1c]
L0084  cbz      x8, L0103
L0085  ldrsw    x10, [x20, #0x18]
L0086  ldr      w11, [x8, #0x18]
L0087  cmp      w10, w11
L0088  b.hs     L0094
L0089  add      w9, w10, #1
L0090  add      x8, x8, x10, lsl #3
L0091  str      w9, [x20, #0x18]
L0092  str      x22, [x8, #0x20]
L0093  b        L0100
L0094  ldr      x8, [x9, #0x20]
L0095  mov      x0, x20
L0096  mov      x1, x22
L0097  ldr      x8, [x8, #0xc0]
L0098  ldr      x2, [x8, #0x70]
L0099  bl       ext_00075
L0100  ldr      x0, [x19, #0x40]
L0101  add      w21, w21, #1
L0102  cbnz     x0, L0043
L0103  bl       ext_00011
L0104  mov      x0, x20
L0105  ldp      x19, x30, [sp, #0x40]
L0106  ldp      x21, x20, [sp, #0x30]
L0107  ldp      x23, x22, [sp, #0x20]
L0108  ldp      x25, x24, [sp, #0x10]
L0109  ldp      x27, x26, [sp], #0x50
L0110  ret

; 101247  BattleHeroMgr::GetSlaveTeamHero(profession)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x928]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd60]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xe68]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x928]
L0016  ldr      x0, [x20, #0x50]
L0017  cbz      x0, L0037
L0018  adrp     x23, ext_00191
L0019  ldr      x23, [x23, #0xe68]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0038
L0024  ldr      x2, [x23]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0037
L0028  ldr      x8, [x0]
L0029  mov      x22, x0
L0030  ldp      x9, x1, [x8, #0x1b8]
L0031  blr      x9
L0032  cmp      w0, w19
L0033  b.eq     L0039
L0034  ldr      x0, [x20, #0x50]
L0035  add      w21, w21, #1
L0036  cbnz     x0, L0021
L0037  bl       ext_00011
L0038  mov      x22, xzr
L0039  ldp      x19, x30, [sp, #0x20]
L0040  ldp      x21, x20, [sp, #0x10]
L0041  mov      x0, x22
L0042  ldp      x23, x22, [sp], #0x30
L0043  ret
