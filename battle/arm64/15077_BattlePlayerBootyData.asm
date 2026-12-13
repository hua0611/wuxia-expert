; 101568  BattlePlayerBootyData::get_DropBootyParams()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x988]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x3e8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x988]
L0011  ldr      x20, [x19, #0x28]
L0012  cbnz     x20, L0021
L0013  adrp     x8, ext_00202
L0014  ldr      x8, [x8, #0x3e8]
L0015  ldr      x0, [x8]
L0016  bl       ext_00004
L0017  mov      x1, xzr
L0018  mov      x20, x0
L0019  bl       ext_00015
L0020  str      x20, [x19, #0x28]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  mov      x0, x20
L0023  ldr      x20, [sp], #0x20
L0024  ret

; 101569  BattlePlayerBootyData::Init(param, context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x989]
L0004  mov      x20, x2
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x350]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x358]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x989]
L0015  ldr      x8, [x19, #0x10]
L0016  cbz      x8, L0077
L0017  ldp      w2, w9, [x8, #0x18]
L0018  add      w9, w9, #1
L0019  cmp      w2, #1
L0020  stp      wzr, w9, [x8, #0x18]
L0021  b.lt     L0026
L0022  ldr      x0, [x8, #0x10]
L0023  mov      w1, wzr
L0024  mov      x3, xzr
L0025  bl       ext_00059
L0026  ldr      x0, [x19, #0x18]
L0027  str      x20, [x19, #0x20]
L0028  cbz      x0, L0077
L0029  adrp     x8, ext_00202
L0030  ldr      x8, [x8, #0x350]
L0031  ldr      x1, [x8]
L0032  bl       ext_00266
L0033  ldr      x8, [x19, #0x20]
L0034  str      xzr, [x19, #0x30]
L0035  cbz      x8, L0070
L0036  ldr      x8, [x8, #0x78]
L0037  cbz      x8, L0070
L0038  ldr      x8, [x8, #0x60]
L0039  cbz      x8, L0070
L0040  mov      x0, x19
L0041  bl       BattlePlayerBootyData::get_DropBootyParams
L0042  ldr      x8, [x19, #0x20]
L0043  cbz      x8, L0077
L0044  ldr      x8, [x8, #0x78]
L0045  cbz      x8, L0077
L0046  ldr      x8, [x8, #0x60]
L0047  cbz      x8, L0077
L0048  ldr      x8, [x8, #0x78]
L0049  cbz      x8, L0077
L0050  ldr      w9, [x8, #0x18]
L0051  cbz      w9, L0078
L0052  cbz      x0, L0077
L0053  ldr      w8, [x8, #0x20]
L0054  str      w8, [x0, #0x10]
L0055  mov      x0, x19
L0056  bl       BattlePlayerBootyData::get_DropBootyParams
L0057  ldr      x8, [x19, #0x20]
L0058  cbz      x8, L0077
L0059  ldr      x8, [x8, #0x78]
L0060  cbz      x8, L0077
L0061  ldr      x8, [x8, #0x60]
L0062  cbz      x8, L0077
L0063  ldr      x8, [x8, #0x80]
L0064  cbz      x8, L0077
L0065  ldr      w9, [x8, #0x18]
L0066  cbz      w9, L0078
L0067  cbz      x0, L0077
L0068  ldr      w8, [x8, #0x20]
L0069  str      w8, [x0, #0x14]
L0070  mov      x0, x19
L0071  bl       BattlePlayerBootyData::get_DropBootyParams
L0072  cbz      x0, L0077
L0073  str      xzr, [x0, #0x18]
L0074  ldp      x19, x30, [sp, #0x10]
L0075  ldp      x21, x20, [sp], #0x20
L0076  ret
L0077  bl       ext_00011
L0078  bl       ext_00012

; 101570  BattlePlayerBootyData::OnBootyDrop(Booty)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x98a]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x3f0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x3f8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x400]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x408]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x410]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0x98a]
L0025  str      xzr, [sp, #8]
L0026  cbz      x19, L0096
L0027  ldr      w8, [x19, #0x28]
L0028  cmp      w8, #1
L0029  b.lt     L0096
L0030  str      xzr, [sp, #8]
L0031  ldr      x0, [x20, #0x18]
L0032  cbz      x0, L0100
L0033  adrp     x8, ext_00202
L0034  ldr      x8, [x8, #0x3f8]
L0035  ldr      w1, [x19, #0x24]
L0036  add      x2, sp, #8
L0037  ldr      x3, [x8]
L0038  bl       ext_00013
L0039  ldr      x21, [sp, #8]
L0040  tbz      w0, #0, L0047
L0041  cbz      x21, L0100
L0042  ldr      w8, [x21, #0x28]
L0043  ldr      w9, [x19, #0x28]
L0044  add      w8, w9, w8
L0045  str      w8, [x21, #0x28]
L0046  b        L0093
L0047  adrp     x8, ext_00202
L0048  ldr      x8, [x8, #0x408]
L0049  adrp     x22, ext_00202
L0050  ldr      x0, [x8]
L0051  ldr      w8, [x0, #0xe0]
L0052  ldr      x22, [x22, #0x400]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      x2, [x22]
L0056  mov      x0, x19
L0057  mov      x1, x21
L0058  bl       ext_00450
L0059  str      x0, [sp, #8]
L0060  cbz      x0, L0100
L0061  mov      x2, x0
L0062  ldr      x0, [x20, #0x18]
L0063  cbz      x0, L0100
L0064  adrp     x8, ext_00202
L0065  ldr      x8, [x8, #0x3f0]
L0066  ldr      w1, [x2, #0x24]
L0067  ldr      x3, [x8]
L0068  bl       ext_00090
L0069  ldr      x0, [x20, #0x10]
L0070  cbz      x0, L0100
L0071  adrp     x9, ext_00202
L0072  ldr      x9, [x9, #0x410]
L0073  ldr      w10, [x0, #0x1c]
L0074  ldr      x1, [sp, #8]
L0075  ldr      x8, [x0, #0x10]
L0076  ldr      x9, [x9]
L0077  add      w10, w10, #1
L0078  str      w10, [x0, #0x1c]
L0079  cbz      x8, L0100
L0080  ldrsw    x10, [x0, #0x18]
L0081  ldr      w11, [x8, #0x18]
L0082  cmp      w10, w11
L0083  b.hs     L0089
L0084  add      w9, w10, #1
L0085  add      x8, x8, x10, lsl #3
L0086  str      w9, [x0, #0x18]
L0087  str      x1, [x8, #0x20]
L0088  b        L0093
L0089  ldr      x8, [x9, #0x20]
L0090  ldr      x8, [x8, #0xc0]
L0091  ldr      x2, [x8, #0x70]
L0092  bl       ext_00075
L0093  mov      x0, x20
L0094  mov      x1, x19
L0095  bl       BattlePlayerBootyData::CalNeedShowItemNum
L0096  ldp      x19, x30, [sp, #0x20]
L0097  ldp      x21, x20, [sp, #0x10]
L0098  ldr      x22, [sp], #0x30
L0099  ret
L0100  bl       ext_00011

; 101571  BattlePlayerBootyData::OnActorDropEvent(cfg)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x1
L0003  mov      x19, x0
L0004  bl       BattlePlayerBootyData::get_DropBootyParams
L0005  cbz      x0, L0040
L0006  cbz      x20, L0040
L0007  ldr      w8, [x0, #0x10]
L0008  ldrb     w9, [x20, #0x22]
L0009  cmp      w8, w9
L0010  b.ne     L0037
L0011  mov      x0, x19
L0012  bl       BattlePlayerBootyData::get_DropBootyParams
L0013  cbz      x0, L0040
L0014  ldr      w8, [x0, #0x14]
L0015  ldr      w9, [x20, #0x24]
L0016  cmp      w8, w9
L0017  b.ne     L0037
L0018  mov      x0, x19
L0019  bl       BattlePlayerBootyData::get_DropBootyParams
L0020  cbz      x0, L0040
L0021  ldr      x8, [x0, #0x18]
L0022  ldrsw    x9, [x20, #0x28]
L0023  add      x8, x8, x9
L0024  str      x8, [x0, #0x18]
L0025  ldr      x8, [x19, #0x20]
L0026  cbz      x8, L0040
L0027  ldr      x0, [x8, #0x78]
L0028  cbz      x0, L0040
L0029  ldr      x2, [x19, #0x28]
L0030  ldp      x19, x30, [sp, #0x10]
L0031  mov      w1, #0x40a
L0032  mov      w3, wzr
L0033  mov      w4, wzr
L0034  mov      x5, xzr
L0035  ldr      x20, [sp], #0x20
L0036  b        Entity::SendVisualEvent
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldr      x20, [sp], #0x20
L0039  ret
L0040  bl       ext_00011

; 101572  BattlePlayerBootyData::CalNeedShowItemNum(Booty)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x20, x1
L0003  mov      x19, x0
L0004  bl       BattlePlayerBootyData::get_DropBootyParams
L0005  cbz      x0, L0025
L0006  cbz      x20, L0025
L0007  ldr      w8, [x0, #0x10]
L0008  ldrb     w9, [x20, #0x22]
L0009  cmp      w8, w9
L0010  b.ne     L0022
L0011  mov      x0, x19
L0012  bl       BattlePlayerBootyData::get_DropBootyParams
L0013  cbz      x0, L0025
L0014  ldr      w8, [x0, #0x14]
L0015  ldr      w9, [x20, #0x24]
L0016  cmp      w8, w9
L0017  b.ne     L0022
L0018  ldr      x8, [x19, #0x30]
L0019  ldrsw    x9, [x20, #0x28]
L0020  add      x8, x8, x9
L0021  str      x8, [x19, #0x30]
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldr      x20, [sp], #0x20
L0024  ret
L0025  bl       ext_00011

; 101573  BattlePlayerBootyData::FinalBootyAward()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x98b]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0x418]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x98b]
L0011  mov      x0, x19
L0012  bl       BattlePlayerBootyData::get_DropBootyParams
L0013  cbz      x0, L0036
L0014  ldr      x8, [x19, #0x30]
L0015  str      x8, [x0, #0x18]
L0016  ldr      x8, [x19, #0x20]
L0017  cbz      x8, L0036
L0018  ldr      x0, [x8, #0x78]
L0019  cbz      x0, L0036
L0020  ldr      x2, [x19, #0x28]
L0021  mov      w1, #0x40a
L0022  mov      w3, wzr
L0023  mov      w4, wzr
L0024  mov      x5, xzr
L0025  bl       Entity::SendVisualEvent
L0026  ldr      x8, [x19, #0x10]
L0027  cbz      x8, L0032
L0028  ldr      w9, [x8, #0x18]
L0029  cmp      w9, #1
L0030  csel     x0, xzr, x8, lt
L0031  b        L0033
L0032  mov      x0, xzr
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 101574  BattlePlayerBootyData::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00202
L0006  adrp     x20, ext_00202
L0007  adrp     x22, ext_00202
L0008  adrp     x21, ext_00202
L0009  ldrb     w8, [x23, #0x98c]
L0010  ldr      x24, [x24, #0x330]
L0011  ldr      x20, [x20, #0x338]
L0012  ldr      x22, [x22, #0x340]
L0013  ldr      x21, [x21, #0x348]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0x348]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0x340]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x338]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0x330]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0x98c]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00006
L0041  str      x20, [x19, #0x18]
L0042  mov      x0, x19
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  mov      x1, xzr
L0047  ldr      x24, [sp], #0x40
L0048  b        ext_00015
