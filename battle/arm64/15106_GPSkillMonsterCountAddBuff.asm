; 101707  GPSkillMonsterCountAddBuff::OnInit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9e9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x558]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00017
L0013  ldr      x0, [x0, #0x508]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x9e9]
L0017  ldr      x8, [x19, #0x18]
L0018  cbz      x8, L0128
L0019  ldr      x21, [x8, #0x18]
L0020  cbz      x21, L0128
L0021  adrp     x20, ext_00001
L0022  ldr      x20, [x20, #0x698]
L0023  ldr      x0, [x20]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  ldr      w8, [x21, #0x18]
L0028  cbz      w8, L0129
L0029  add      x0, x21, #0x20
L0030  mov      x1, xzr
L0031  bl       FP::AsInt
L0032  ldr      x8, [x19, #0x18]
L0033  str      w0, [x19, #0x20]
L0034  cbz      x8, L0128
L0035  ldr      x8, [x8, #0x18]
L0036  cbz      x8, L0128
L0037  ldr      w9, [x8, #0x18]
L0038  cmp      w9, #1
L0039  b.ls     L0129
L0040  add      x0, x8, #0x28
L0041  mov      x1, xzr
L0042  bl       FP::AsInt
L0043  ldr      x8, [x19, #0x28]
L0044  str      w0, [x19, #0x24]
L0045  cbz      x8, L0128
L0046  ldr      w9, [x8, #0x1c]
L0047  add      w9, w9, #1
L0048  stp      wzr, w9, [x8, #0x18]
L0049  ldr      x8, [x19, #0x18]
L0050  cbz      x8, L0128
L0051  ldr      x8, [x8, #0x18]
L0052  cbz      x8, L0128
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w9, #2
L0055  b.ls     L0129
L0056  ldr      x0, [x8, #0x30]
L0057  adrp     x21, ext_00023
L0058  ldr      x21, [x21, #0x558]
L0059  mov      x1, xzr
L0060  bl       FP::op_Explicit
L0061  mov      x1, x0
L0062  cmp      w1, #1
L0063  b.lt     L0085
L0064  ldr      x0, [x19, #0x28]
L0065  cbz      x0, L0128
L0066  ldr      w10, [x0, #0x1c]
L0067  ldr      x8, [x0, #0x10]
L0068  ldr      x9, [x21]
L0069  add      w10, w10, #1
L0070  str      w10, [x0, #0x1c]
L0071  cbz      x8, L0128
L0072  ldrsw    x10, [x0, #0x18]
L0073  ldr      w11, [x8, #0x18]
L0074  cmp      w10, w11
L0075  b.hs     L0081
L0076  add      w9, w10, #1
L0077  add      x8, x8, x10, lsl #2
L0078  str      w9, [x0, #0x18]
L0079  str      w1, [x8, #0x20]
L0080  b        L0085
L0081  ldr      x8, [x9, #0x20]
L0082  ldr      x8, [x8, #0xc0]
L0083  ldr      x2, [x8, #0x70]
L0084  bl       ext_00088
L0085  ldr      x8, [x19, #0x18]
L0086  cbz      x8, L0128
L0087  ldr      x8, [x8, #0x18]
L0088  cbz      x8, L0128
L0089  ldr      w9, [x8, #0x18]
L0090  cmp      w9, #3
L0091  b.ls     L0129
L0092  ldr      x0, [x20]
L0093  ldr      x20, [x8, #0x38]
L0094  ldr      w9, [x0, #0xe0]
L0095  cbnz     w9, L0097
L0096  bl       ext_00016
L0097  mov      x0, x20
L0098  mov      x1, xzr
L0099  bl       FP::op_Explicit
L0100  mov      x1, x0
L0101  cmp      w1, #1
L0102  b.lt     L0119
L0103  ldr      x0, [x19, #0x28]
L0104  cbz      x0, L0128
L0105  ldr      w10, [x0, #0x1c]
L0106  ldr      x8, [x0, #0x10]
L0107  ldr      x9, [x21]
L0108  add      w10, w10, #1
L0109  str      w10, [x0, #0x1c]
L0110  cbz      x8, L0128
L0111  ldrsw    x10, [x0, #0x18]
L0112  ldr      w11, [x8, #0x18]
L0113  cmp      w10, w11
L0114  b.hs     L0122
L0115  add      w9, w10, #1
L0116  add      x8, x8, x10, lsl #2
L0117  str      w9, [x0, #0x18]
L0118  str      w1, [x8, #0x20]
L0119  ldp      x19, x30, [sp, #0x10]
L0120  ldp      x21, x20, [sp], #0x20
L0121  ret
L0122  ldr      x8, [x9, #0x20]
L0123  ldp      x19, x30, [sp, #0x10]
L0124  ldr      x8, [x8, #0xc0]
L0125  ldr      x2, [x8, #0x70]
L0126  ldp      x21, x20, [sp], #0x20
L0127  b        ext_00088
L0128  bl       ext_00011
L0129  bl       ext_00012

; 101708  GPSkillMonsterCountAddBuff::TryAddBuff(actorEntity)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      w8, [x0, #0x24]
L0003  cmp      w8, #3
L0004  b.hi     L0025
L0005  adrp     x9, ext_00114
L0006  add      x9, x9, #0x802
L0007  adr      x10, L0013
L0008  ldrb     w11, [x9, x8]
L0009  add      x10, x10, x11, lsl #2
L0010  mov      x19, x0
L0011  mov      x20, x1
L0012  br       x10
L0013  cbz      x20, L0042
L0014  ldr      x8, [x20]
L0015  ldr      x9, [x8, #0x258]
L0016  ldr      x1, [x8, #0x260]
L0017  b        L0022
L0018  cbz      x20, L0042
L0019  ldr      x8, [x20]
L0020  ldr      x9, [x8, #0x248]
L0021  ldr      x1, [x8, #0x250]
L0022  mov      x0, x20
L0023  blr      x9
L0024  tbnz     w0, #0, L0037
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret
L0028  cbz      x20, L0042
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       ActorEntity::get_IsHero
L0032  tbnz     w0, #0, L0037
L0033  mov      x0, x20
L0034  mov      x1, xzr
L0035  bl       ActorEntity::get_IsWarPartner
L0036  tbz      w0, #0, L0025
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  mov      x1, x20
L0040  ldr      x20, [sp], #0x20
L0041  b        GPSkillMonsterCountAddBuff::AddBuff
L0042  bl       ext_00011

; 101709  GPSkillMonsterCountAddBuff::TryRemoveBuff(actorEntity)
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9ea]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x5c0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x528]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9ea]
L0016  ldr      w8, [x19, #0x24]
L0017  cmp      w8, #3
L0018  b.hi     L0095
L0019  adrp     x9, ext_00114
L0020  add      x9, x9, #0x806
L0021  adr      x10, L0025
L0022  ldrb     w11, [x9, x8]
L0023  add      x10, x10, x11, lsl #2
L0024  br       x10
L0025  cbz      x20, L0099
L0026  ldr      x8, [x20]
L0027  ldr      x9, [x8, #0x258]
L0028  ldr      x1, [x8, #0x260]
L0029  b        L0034
L0030  cbz      x20, L0099
L0031  ldr      x8, [x20]
L0032  ldr      x9, [x8, #0x248]
L0033  ldr      x1, [x8, #0x250]
L0034  mov      x0, x20
L0035  blr      x9
L0036  tbz      w0, #0, L0095
L0037  mov      x0, x19
L0038  mov      x1, x20
L0039  ldp      x19, x30, [sp, #0x50]
L0040  ldp      x21, x20, [sp, #0x40]
L0041  add      sp, sp, #0x60
L0042  b        GPSkillMonsterCountAddBuff::RemoveBuff
L0043  cbz      x20, L0099
L0044  mov      x0, x20
L0045  mov      x1, xzr
L0046  bl       ActorEntity::get_IsHero
L0047  tbnz     w0, #0, L0052
L0048  mov      x0, x20
L0049  mov      x1, xzr
L0050  bl       ActorEntity::get_IsWarPartner
L0051  tbz      w0, #0, L0055
L0052  mov      x0, x19
L0053  mov      x1, x20
L0054  bl       GPSkillMonsterCountAddBuff::RemoveBuff
L0055  ldr      x8, [x19, #0x10]
L0056  cbz      x8, L0099
L0057  ldr      x8, [x8, #0x58]
L0058  cbz      x8, L0099
L0059  ldr      x0, [x8, #0x58]
L0060  ldr      x8, [x19, #0x48]
L0061  ldur     q0, [x19, #0x38]
L0062  str      x8, [sp, #0x10]
L0063  str      q0, [sp]
L0064  cbz      x0, L0099
L0065  adrp     x8, ext_00202
L0066  ldr      x8, [x8, #0x5c0]
L0067  ldr      q0, [sp]
L0068  ldr      x9, [sp, #0x10]
L0069  add      x1, sp, #0x20
L0070  ldr      x2, [x8]
L0071  str      q0, [sp, #0x20]
L0072  str      x9, [sp, #0x30]
L0073  bl       ext_00482
L0074  tbz      w0, #0, L0095
L0075  ldr      x8, [x19, #0x10]
L0076  cbz      x8, L0099
L0077  ldr      x8, [x8, #0x58]
L0078  cbz      x8, L0099
L0079  add      x9, x19, #0x38
L0080  ldr      x0, [x8, #0x58]
L0081  ldr      x8, [x9, #0x10]
L0082  ldr      q0, [x9]
L0083  str      x8, [sp, #0x10]
L0084  str      q0, [sp]
L0085  cbz      x0, L0099
L0086  adrp     x8, ext_00202
L0087  ldr      x8, [x8, #0x528]
L0088  ldr      q0, [sp]
L0089  ldr      x9, [sp, #0x10]
L0090  add      x1, sp, #0x20
L0091  ldr      x2, [x8]
L0092  str      q0, [sp, #0x20]
L0093  str      x9, [sp, #0x30]
L0094  bl       ext_00475
L0095  ldp      x19, x30, [sp, #0x50]
L0096  ldp      x21, x20, [sp, #0x40]
L0097  add      sp, sp, #0x60
L0098  ret
L0099  bl       ext_00011

; 101710  GPSkillMonsterCountAddBuff::AddBuff(actorEntity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9eb]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9eb]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0042
L0018  adrp     x23, ext_00023
L0019  ldr      x23, [x23, #0x548]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0043
L0024  cbz      x19, L0042
L0025  ldr      x2, [x23]
L0026  ldr      x22, [x19, #0xa0]
L0027  mov      w1, w21
L0028  bl       ext_00193
L0029  cbz      x22, L0042
L0030  mov      w1, w0
L0031  mov      x0, x22
L0032  mov      x2, x19
L0033  mov      w3, wzr
L0034  mov      w4, wzr
L0035  mov      w5, wzr
L0036  mov      w6, wzr
L0037  mov      x7, xzr
L0038  bl       BuffManger::AddBuff
L0039  ldr      x0, [x20, #0x28]
L0040  add      w21, w21, #1
L0041  cbnz     x0, L0021
L0042  bl       ext_00011
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  ldp      x23, x22, [sp], #0x30
L0046  ret

; 101711  GPSkillMonsterCountAddBuff::RemoveBuff(actorEntity)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x9ec]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x9ec]
L0016  ldr      x0, [x20, #0x28]
L0017  cbz      x0, L0037
L0018  adrp     x23, ext_00023
L0019  ldr      x23, [x23, #0x548]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0038
L0024  cbz      x19, L0037
L0025  ldr      x2, [x23]
L0026  ldr      x22, [x19, #0xa0]
L0027  mov      w1, w21
L0028  bl       ext_00193
L0029  cbz      x22, L0037
L0030  mov      w1, w0
L0031  mov      x0, x22
L0032  mov      x2, xzr
L0033  bl       BuffManger::RmvBuff
L0034  ldr      x0, [x20, #0x28]
L0035  add      w21, w21, #1
L0036  cbnz     x0, L0021
L0037  bl       ext_00011
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldp      x23, x22, [sp], #0x30
L0041  ret

; 101712  GPSkillMonsterCountAddBuff::OnStart()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9ed]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xcf0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x5c8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x9ed]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0040
L0016  mov      x1, xzr
L0017  bl       BattlePlayer::get_Context
L0018  cbz      x0, L0040
L0019  ldr      x8, [x0, #0x78]
L0020  cbz      x8, L0040
L0021  adrp     x9, ext_00191
L0022  ldr      x9, [x9, #0xcf0]
L0023  adrp     x21, ext_00202
L0024  ldr      x20, [x8, #0x58]
L0025  ldr      x0, [x9]
L0026  ldr      x21, [x21, #0x5c8]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x21, x0
L0032  bl       ext_00483
L0033  cbz      x20, L0040
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x0, x20
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        BattleGlobalEvent::AddMonsterCountChangeEventListener
L0040  bl       ext_00011

; 101713  GPSkillMonsterCountAddBuff::OnMonsterCountChange(isCreateMonster, actor)
L0000  sub      sp, sp, #0xa0
L0001  str      x24, [sp, #0x60]
L0002  stp      x23, x22, [sp, #0x70]
L0003  stp      x21, x20, [sp, #0x80]
L0004  stp      x19, x30, [sp, #0x90]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x9ee]
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x500]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x5c0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xd60]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xa08]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xe68]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xcb8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xa10]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x22, #0x9ee]
L0037  adrp     x24, ext_00001
L0038  adrp     x22, ext_00001
L0039  adrp     x23, ext_00191
L0040  ldrb     w8, [x19, #0x30]
L0041  ldr      x24, [x24, #0xcb8]
L0042  ldr      x22, [x22, #0xa10]
L0043  ldr      x23, [x23, #0xe68]
L0044  tbz      w21, #0, L0114
L0045  cbz      w8, L0180
L0046  mov      x0, x19
L0047  mov      x1, x20
L0048  bl       GPSkillMonsterCountAddBuff::TryAddBuff
L0049  ldr      w8, [x19, #0x24]
L0050  cmp      w8, #3
L0051  b.ne     L0287
L0052  ldr      x8, [x19, #0x10]
L0053  cbz      x8, L0293
L0054  ldr      x8, [x8, #0x58]
L0055  cbz      x8, L0293
L0056  ldr      x0, [x8, #0x58]
L0057  ldr      x8, [x19, #0x48]
L0058  ldur     q0, [x19, #0x38]
L0059  str      x8, [sp, #0x30]
L0060  str      q0, [sp, #0x20]
L0061  cbz      x0, L0293
L0062  adrp     x8, ext_00202
L0063  ldr      x8, [x8, #0x5c0]
L0064  ldr      q0, [sp, #0x20]
L0065  ldr      x9, [sp, #0x30]
L0066  add      x1, sp, #0x40
L0067  ldr      x2, [x8]
L0068  str      q0, [sp, #0x40]
L0069  str      x9, [sp, #0x50]
L0070  bl       ext_00482
L0071  tbnz     w0, #0, L0287
L0072  ldr      x9, [x19, #0x28]
L0073  ldr      x8, [x19, #0x10]
L0074  mov      w10, #1
L0075  str      w10, [x19, #0x40]
L0076  strb     w10, [x19, #0x44]
L0077  str      x9, [x19, #0x38]
L0078  strb     wzr, [x19, #0x4c]
L0079  cbz      x8, L0293
L0080  ldr      x8, [x8, #0x58]
L0081  cbz      x8, L0293
L0082  add      x9, x19, #0x38
L0083  ldr      x0, [x8, #0x58]
L0084  ldr      x8, [x9, #0x10]
L0085  ldr      q0, [x9]
L0086  str      x8, [sp, #0x10]
L0087  str      q0, [sp]
L0088  cbz      x0, L0293
L0089  ldr      q0, [sp]
L0090  ldr      x8, [sp, #0x10]
L0091  adrp     x9, ext_00202
L0092  ldr      x9, [x9, #0x500]
L0093  str      q0, [sp, #0x20]
L0094  str      x8, [sp, #0x30]
L0095  ldr      w11, [x0, #0x1c]
L0096  ldr      x8, [x0, #0x10]
L0097  ldr      x10, [x9]
L0098  add      w9, w11, #1
L0099  str      w9, [x0, #0x1c]
L0100  cbz      x8, L0293
L0101  ldrsw    x9, [x0, #0x18]
L0102  ldr      w11, [x8, #0x18]
L0103  cmp      w9, w11
L0104  b.hs     L0278
L0105  add      w10, w9, #1
L0106  str      w10, [x0, #0x18]
L0107  ldr      x10, [sp, #0x30]
L0108  ldr      q0, [sp, #0x20]
L0109  mov      w11, #0x18
L0110  madd     x8, x9, x11, x8
L0111  str      x10, [x8, #0x30]
L0112  str      q0, [x8, #0x20]
L0113  b        L0287
L0114  cbz      w8, L0287
L0115  ldr      x0, [x19, #0x10]
L0116  cbz      x0, L0293
L0117  mov      x1, xzr
L0118  bl       BattlePlayer::get_Context
L0119  cbz      x0, L0293
L0120  ldr      x0, [x0, #0x78]
L0121  cbz      x0, L0293
L0122  ldr      x8, [x0]
L0123  ldr      x9, [x8, #0x2e8]
L0124  ldr      x1, [x8, #0x2f0]
L0125  blr      x9
L0126  cbz      x0, L0293
L0127  ldr      w8, [x0, #0x18]
L0128  ldr      w9, [x19, #0x20]
L0129  mov      x20, x0
L0130  cmp      w8, w9
L0131  b.ge     L0287
L0132  ldr      w9, [x19, #0x24]
L0133  cmp      w9, #2
L0134  b.le     L0245
L0135  cmp      w9, #3
L0136  b.ne     L0259
L0137  ldr      x8, [x19, #0x10]
L0138  cbz      x8, L0293
L0139  ldr      x8, [x8, #0x28]
L0140  cbz      x8, L0293
L0141  ldr      x20, [x8, #0x40]
L0142  cbz      x20, L0293
L0143  ldr      w8, [x20, #0x18]
L0144  cmp      w8, #1
L0145  b.lt     L0158
L0146  mov      w21, wzr
L0147  ldr      x2, [x23]
L0148  mov      x0, x20
L0149  mov      w1, w21
L0150  bl       ext_00039
L0151  mov      x1, x0
L0152  mov      x0, x19
L0153  bl       GPSkillMonsterCountAddBuff::TryRemoveBuff
L0154  ldr      w8, [x20, #0x18]
L0155  add      w21, w21, #1
L0156  cmp      w21, w8
L0157  b.lt     L0147
L0158  ldr      x8, [x19, #0x10]
L0159  cbz      x8, L0293
L0160  ldr      x8, [x8, #0x30]
L0161  cbz      x8, L0293
L0162  ldr      x20, [x8, #0x30]
L0163  cbz      x20, L0293
L0164  ldr      w8, [x20, #0x18]
L0165  cmp      w8, #1
L0166  b.lt     L0259
L0167  mov      w21, wzr
L0168  ldr      x2, [x22]
L0169  mov      x0, x20
L0170  mov      w1, w21
L0171  bl       ext_00039
L0172  mov      x1, x0
L0173  mov      x0, x19
L0174  bl       GPSkillMonsterCountAddBuff::TryRemoveBuff
L0175  ldr      w8, [x20, #0x18]
L0176  add      w21, w21, #1
L0177  cmp      w21, w8
L0178  b.lt     L0168
L0179  b        L0259
L0180  ldr      x0, [x19, #0x10]
L0181  cbz      x0, L0293
L0182  mov      x1, xzr
L0183  bl       BattlePlayer::get_Context
L0184  cbz      x0, L0293
L0185  ldr      x0, [x0, #0x78]
L0186  cbz      x0, L0293
L0187  ldr      x8, [x0]
L0188  ldr      x9, [x8, #0x2e8]
L0189  ldr      x1, [x8, #0x2f0]
L0190  blr      x9
L0191  cbz      x0, L0293
L0192  ldr      w8, [x0, #0x18]
L0193  ldr      w9, [x19, #0x20]
L0194  mov      x20, x0
L0195  cmp      w8, w9
L0196  b.lt     L0287
L0197  ldr      w9, [x19, #0x24]
L0198  cmp      w9, #2
L0199  b.le     L0261
L0200  cmp      w9, #3
L0201  b.ne     L0275
L0202  ldr      x8, [x19, #0x10]
L0203  cbz      x8, L0293
L0204  ldr      x8, [x8, #0x28]
L0205  cbz      x8, L0293
L0206  ldr      x20, [x8, #0x40]
L0207  cbz      x20, L0293
L0208  ldr      w8, [x20, #0x18]
L0209  cmp      w8, #1
L0210  b.lt     L0223
L0211  mov      w21, wzr
L0212  ldr      x2, [x23]
L0213  mov      x0, x20
L0214  mov      w1, w21
L0215  bl       ext_00039
L0216  mov      x1, x0
L0217  mov      x0, x19
L0218  bl       GPSkillMonsterCountAddBuff::TryAddBuff
L0219  ldr      w8, [x20, #0x18]
L0220  add      w21, w21, #1
L0221  cmp      w21, w8
L0222  b.lt     L0212
L0223  ldr      x8, [x19, #0x10]
L0224  cbz      x8, L0293
L0225  ldr      x8, [x8, #0x30]
L0226  cbz      x8, L0293
L0227  ldr      x20, [x8, #0x30]
L0228  cbz      x20, L0293
L0229  ldr      w8, [x20, #0x18]
L0230  cmp      w8, #1
L0231  b.lt     L0275
L0232  mov      w21, wzr
L0233  ldr      x2, [x22]
L0234  mov      x0, x20
L0235  mov      w1, w21
L0236  bl       ext_00039
L0237  mov      x1, x0
L0238  mov      x0, x19
L0239  bl       GPSkillMonsterCountAddBuff::TryAddBuff
L0240  ldr      w8, [x20, #0x18]
L0241  add      w21, w21, #1
L0242  cmp      w21, w8
L0243  b.lt     L0233
L0244  b        L0275
L0245  cmp      w8, #1
L0246  b.lt     L0259
L0247  mov      w21, wzr
L0248  ldr      x2, [x24]
L0249  mov      x0, x20
L0250  mov      w1, w21
L0251  bl       ext_00039
L0252  mov      x1, x0
L0253  mov      x0, x19
L0254  bl       GPSkillMonsterCountAddBuff::TryRemoveBuff
L0255  ldr      w8, [x20, #0x18]
L0256  add      w21, w21, #1
L0257  cmp      w21, w8
L0258  b.lt     L0248
L0259  strb     wzr, [x19, #0x30]
L0260  b        L0287
L0261  cmp      w8, #1
L0262  b.lt     L0275
L0263  mov      w21, wzr
L0264  ldr      x2, [x24]
L0265  mov      x0, x20
L0266  mov      w1, w21
L0267  bl       ext_00039
L0268  mov      x1, x0
L0269  mov      x0, x19
L0270  bl       GPSkillMonsterCountAddBuff::TryAddBuff
L0271  ldr      w8, [x20, #0x18]
L0272  add      w21, w21, #1
L0273  cmp      w21, w8
L0274  b.lt     L0264
L0275  mov      w8, #1
L0276  strb     w8, [x19, #0x30]
L0277  b        L0287
L0278  ldr      x8, [x10, #0x20]
L0279  ldr      q0, [sp, #0x20]
L0280  ldr      x9, [sp, #0x30]
L0281  add      x1, sp, #0x40
L0282  ldr      x8, [x8, #0xc0]
L0283  ldr      x2, [x8, #0x70]
L0284  str      q0, [sp, #0x40]
L0285  str      x9, [sp, #0x50]
L0286  bl       ext_00474
L0287  ldp      x19, x30, [sp, #0x90]
L0288  ldp      x21, x20, [sp, #0x80]
L0289  ldp      x23, x22, [sp, #0x70]
L0290  ldr      x24, [sp, #0x60]
L0291  add      sp, sp, #0xa0
L0292  ret
L0293  bl       ext_00011

; 101714  GPSkillMonsterCountAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9ef]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xcf0]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x5c8]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x9ef]
L0014  ldr      x0, [x19, #0x10]
L0015  cbz      x0, L0040
L0016  mov      x1, xzr
L0017  bl       BattlePlayer::get_Context
L0018  cbz      x0, L0040
L0019  ldr      x8, [x0, #0x78]
L0020  cbz      x8, L0040
L0021  adrp     x9, ext_00191
L0022  ldr      x9, [x9, #0xcf0]
L0023  adrp     x21, ext_00202
L0024  ldr      x20, [x8, #0x58]
L0025  ldr      x0, [x9]
L0026  ldr      x21, [x21, #0x5c8]
L0027  bl       ext_00004
L0028  ldr      x2, [x21]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x21, x0
L0032  bl       ext_00483
L0033  cbz      x20, L0040
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x0, x20
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  ldp      x21, x20, [sp], #0x20
L0039  b        BattleGlobalEvent::RemoveMonsterCountChangeEventListener
L0040  bl       ext_00011

; 101715  GPSkillMonsterCountAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0x9f0]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x588]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x588]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x9f0]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00095
L0024  str      x20, [x19, #0x28]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        GamePlaySkillBase::.ctor
