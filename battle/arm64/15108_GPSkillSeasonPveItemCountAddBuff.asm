; 101716  GPSkillSeasonPveItemCountAddBuff::OnInit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9f1]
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
L0016  strb     w8, [x20, #0x9f1]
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
L0033  str      w0, [x19, #0x30]
L0034  cbz      x8, L0128
L0035  ldr      x8, [x8, #0x18]
L0036  cbz      x8, L0128
L0037  ldr      w9, [x8, #0x18]
L0038  cmp      w9, #1
L0039  b.ls     L0129
L0040  ldr      x0, [x8, #0x28]
L0041  mov      x1, xzr
L0042  bl       FP::op_Explicit
L0043  ldr      x8, [x19, #0x28]
L0044  str      w0, [x19, #0x20]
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

; 101717  GPSkillSeasonPveItemCountAddBuff::OnStart()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9f2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xf30]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9f2]
L0011  ldr      x0, [x19, #0x10]
L0012  cbz      x0, L0045
L0013  mov      x1, xzr
L0014  bl       BattlePlayer::get_Context
L0015  cbz      x0, L0045
L0016  ldr      x0, [x0, #0x78]
L0017  cbz      x0, L0048
L0018  mov      x1, xzr
L0019  bl       BattleLevelLogic::GetSeasonPveStartData
L0020  cbz      x0, L0045
L0021  ldr      w8, [x19, #0x30]
L0022  str      wzr, [x19, #0x34]
L0023  cmp      w8, #2
L0024  b.eq     L0032
L0025  cmp      w8, #1
L0026  b.ne     L0045
L0027  mov      x1, xzr
L0028  bl       SeasonPveStartData::GetWeaponIDInfoList
L0029  cbz      x0, L0035
L0030  ldr      w8, [x0, #0x18]
L0031  b        L0036
L0032  mov      x1, xzr
L0033  bl       SeasonPveStartData::GetCurseIDInfoList
L0034  cbnz     x0, L0030
L0035  mov      w8, wzr
L0036  cmp      w8, #1
L0037  str      w8, [x19, #0x34]
L0038  b.lt     L0045
L0039  mov      x0, x19
L0040  bl       GPSkillSeasonPveItemCountAddBuff::AddToCache
L0041  mov      x0, x19
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldr      x20, [sp], #0x20
L0044  b        GPSkillSeasonPveItemCountAddBuff::CheckAddBuff
L0045  ldp      x19, x30, [sp, #0x10]
L0046  ldr      x20, [sp], #0x20
L0047  ret
L0048  bl       ext_00011

; 101718  GPSkillSeasonPveItemCountAddBuff::CheckAddBuff()
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x9f3]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #0x420]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x428]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x430]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x438]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xd60]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa08]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00191
L0028  ldr      x0, [x0, #0xe68]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xa10]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0x9f3]
L0035  stp      xzr, xzr, [sp, #0x28]
L0036  str      xzr, [sp, #0x20]
L0037  ldr      x8, [x19, #0x10]
L0038  cbz      x8, L0175
L0039  ldr      x8, [x8, #0x28]
L0040  cbz      x8, L0175
L0041  ldr      w1, [x19, #0x20]
L0042  cmp      w1, #8
L0043  b.hi     L0055
L0044  ldr      x20, [x8, #0x80]
L0045  adrp     x8, ext_00114
L0046  add      x8, x8, #0x80a
L0047  adrp     x23, ext_00191
L0048  adr      x9, L0053
L0049  ldrb     w10, [x8, x1]
L0050  add      x9, x9, x10, lsl #2
L0051  ldr      x23, [x23, #0xe68]
L0052  br       x9
L0053  mov      x0, x19
L0054  bl       GPSkillSeasonPveItemCountAddBuff::AddByProfession
L0055  ldp      x19, x30, [sp, #0x70]
L0056  ldp      x21, x20, [sp, #0x60]
L0057  ldp      x23, x22, [sp, #0x50]
L0058  ldr      x24, [sp, #0x40]
L0059  add      sp, sp, #0x80
L0060  ret
L0061  cbz      x20, L0175
L0062  ldr      w8, [x20, #0x18]
L0063  cmp      w8, #1
L0064  b.lt     L0077
L0065  mov      w21, wzr
L0066  ldr      x2, [x23]
L0067  mov      x0, x20
L0068  mov      w1, w21
L0069  bl       ext_00039
L0070  mov      x1, x0
L0071  mov      x0, x19
L0072  bl       GPSkillSeasonPveItemCountAddBuff::Trigger
L0073  ldr      w8, [x20, #0x18]
L0074  add      w21, w21, #1
L0075  cmp      w21, w8
L0076  b.lt     L0066
L0077  ldr      x8, [x19, #0x10]
L0078  cbz      x8, L0175
L0079  ldr      x8, [x8, #0x30]
L0080  cbz      x8, L0175
L0081  ldr      x20, [x8, #0x30]
L0082  cbz      x20, L0175
L0083  ldr      w8, [x20, #0x18]
L0084  cmp      w8, #1
L0085  b.lt     L0055
L0086  adrp     x22, ext_00001
L0087  ldr      x22, [x22, #0xa10]
L0088  mov      w21, wzr
L0089  ldr      x2, [x22]
L0090  mov      x0, x20
L0091  mov      w1, w21
L0092  bl       ext_00039
L0093  mov      x1, x0
L0094  mov      x0, x19
L0095  bl       GPSkillSeasonPveItemCountAddBuff::Trigger
L0096  ldr      w8, [x20, #0x18]
L0097  add      w21, w21, #1
L0098  cmp      w21, w8
L0099  b.lt     L0089
L0100  b        L0055
L0101  mov      x0, x19
L0102  bl       GPSkillSeasonPveItemCountAddBuff::RandomAdd
L0103  b        L0055
L0104  cbz      x20, L0175
L0105  adrp     x8, ext_00137
L0106  ldr      x8, [x8, #0x438]
L0107  adrp     x24, ext_00137
L0108  adrp     x22, ext_00137
L0109  mov      x0, x20
L0110  ldr      x1, [x8]
L0111  ldr      x24, [x24, #0x428]
L0112  ldr      x22, [x22, #0x420]
L0113  add      x8, sp, #8
L0114  bl       ext_00126
L0115  ldur     q0, [sp, #8]
L0116  ldr      x8, [sp, #0x18]
L0117  str      q0, [sp, #0x20]
L0118  str      x8, [sp, #0x30]
L0119  ldr      x1, [x24]
L0120  add      x0, sp, #0x20
L0121  bl       ext_00127
L0122  tbz      w0, #0, L0137
L0123  ldr      x21, [sp, #0x30]
L0124  cbz      x21, L0141
L0125  ldr      x8, [x21]
L0126  ldr      x1, [x8, #0x2b0]
L0127  ldr      x9, [x8, #0x2a8]
L0128  mov      x0, x21
L0129  blr      x9
L0130  tbz      w0, #0, L0119
L0131  ldrb     w8, [x21, #0x89]
L0132  cbz      w8, L0119
L0133  mov      x0, x19
L0134  mov      x1, x21
L0135  bl       GPSkillSeasonPveItemCountAddBuff::Trigger
L0136  b        L0119
L0137  ldr      x1, [x22]
L0138  add      x0, sp, #0x20
L0139  bl       ext_00128
L0140  b        L0055
L0141  bl       ext_00011
L0142  b        L0145
L0143  b        L0145
L0144  b        L0145
L0145  mov      x21, x0
L0146  cmp      w1, #1
L0147  b.ne     L0176
L0148  mov      x0, x21
L0149  bl       ext_00129
L0150  ldr      x22, [x0]
L0151  bl       ext_00130
L0152  adrp     x8, ext_00137
L0153  ldr      x8, [x8, #0x420]
L0154  add      x0, sp, #0x20
L0155  ldr      x1, [x8]
L0156  bl       ext_00128
L0157  cbnz     x22, L0178
L0158  cbz      x20, L0175
L0159  ldr      w8, [x20, #0x18]
L0160  cmp      w8, #1
L0161  b.lt     L0055
L0162  mov      w21, wzr
L0163  ldr      x2, [x23]
L0164  mov      x0, x20
L0165  mov      w1, w21
L0166  bl       ext_00039
L0167  mov      x1, x0
L0168  mov      x0, x19
L0169  bl       GPSkillSeasonPveItemCountAddBuff::Trigger
L0170  ldr      w8, [x20, #0x18]
L0171  add      w21, w21, #1
L0172  cmp      w21, w8
L0173  b.lt     L0163
L0174  b        L0055
L0175  bl       ext_00011
L0176  mov      x22, xzr
L0177  b        L0181
L0178  mov      x0, x22
L0179  bl       ext_00131
L0180  mov      x21, x0
L0181  adrp     x8, ext_00137
L0182  ldr      x8, [x8, #0x420]
L0183  ldr      x1, [x8]
L0184  add      x0, sp, #0x20
L0185  bl       ext_00128
L0186  cbnz     x22, L0189
L0187  mov      x0, x21
L0188  bl       ext_00132
L0189  mov      x0, x22
L0190  bl       ext_00131
L0191  bl       ext_00133

; 101719  GPSkillSeasonPveItemCountAddBuff::Trigger(actorEntity)
L0000  sub      sp, sp, #0x70
L0001  str      x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x9f4]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x4c8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x4d0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x4d8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x4e0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0x9f4]
L0023  stp      xzr, xzr, [sp, #0x28]
L0024  str      xzr, [sp, #0x20]
L0025  ldr      x0, [x20, #0x28]
L0026  cbz      x0, L0066
L0027  adrp     x8, ext_00202
L0028  ldr      x8, [x8, #0x4e0]
L0029  adrp     x22, ext_00202
L0030  adrp     x21, ext_00202
L0031  ldr      x1, [x8]
L0032  ldr      x22, [x22, #0x4d0]
L0033  ldr      x21, [x21, #0x4c8]
L0034  add      x8, sp, #8
L0035  bl       ext_00203
L0036  ldur     q0, [sp, #8]
L0037  ldr      x8, [sp, #0x18]
L0038  str      q0, [sp, #0x20]
L0039  str      x8, [sp, #0x30]
L0040  ldr      x1, [x22]
L0041  add      x0, sp, #0x20
L0042  bl       ext_00204
L0043  tbz      w0, #0, L0056
L0044  cbz      x19, L0064
L0045  ldr      x0, [x19, #0xa0]
L0046  cbz      x0, L0065
L0047  ldr      w1, [sp, #0x30]
L0048  ldr      w4, [x20, #0x34]
L0049  mov      w6, #1
L0050  mov      x2, x19
L0051  mov      w3, wzr
L0052  mov      w5, w4
L0053  mov      x7, xzr
L0054  bl       BuffManger::AddBuff
L0055  b        L0040
L0056  ldr      x1, [x21]
L0057  add      x0, sp, #0x20
L0058  bl       ext_00205
L0059  ldp      x19, x30, [sp, #0x60]
L0060  ldp      x21, x20, [sp, #0x50]
L0061  ldr      x22, [sp, #0x40]
L0062  add      sp, sp, #0x70
L0063  ret
L0064  bl       ext_00011
L0065  bl       ext_00011
L0066  bl       ext_00011
L0067  b        L0070
L0068  b        L0070
L0069  b        L0070
L0070  mov      x19, x0
L0071  cmp      w1, #1
L0072  b.ne     L0083
L0073  mov      x0, x19
L0074  bl       ext_00129
L0075  ldr      x20, [x0]
L0076  bl       ext_00130
L0077  ldr      x1, [x21]
L0078  add      x0, sp, #0x20
L0079  bl       ext_00205
L0080  cbz      x20, L0059
L0081  mov      x0, x20
L0082  bl       ext_00131
L0083  mov      x20, xzr
L0084  b        L0086
L0085  mov      x19, x0
L0086  ldr      x1, [x21]
L0087  add      x0, sp, #0x20
L0088  bl       ext_00205
L0089  cbnz     x20, L0092
L0090  mov      x0, x19
L0091  bl       ext_00132
L0092  mov      x0, x20
L0093  bl       ext_00131
L0094  bl       ext_00133

; 101720  GPSkillSeasonPveItemCountAddBuff::RandomAdd()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x9f5]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0031
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf18]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa08]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xea8]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0x9f5]
L0031  ldr      x8, [x19, #0x10]
L0032  cbz      x8, L0089
L0033  ldr      x9, [x8, #0x28]
L0034  cbz      x9, L0089
L0035  ldr      x8, [x8, #0x30]
L0036  cbz      x8, L0089
L0037  ldr      x22, [x9, #0x40]
L0038  cbz      x22, L0089
L0039  ldr      x21, [x8, #0x30]
L0040  cbz      x21, L0089
L0041  adrp     x8, ext_00001
L0042  ldr      x8, [x8, #0xea8]
L0043  adrp     x25, ext_00001
L0044  ldr      w23, [x22, #0x18]
L0045  ldr      w24, [x21, #0x18]
L0046  ldr      x0, [x8]
L0047  ldr      x25, [x25, #0xf18]
L0048  bl       ext_00004
L0049  ldr      x2, [x25]
L0050  add      w1, w24, w23
L0051  mov      x20, x0
L0052  bl       ext_00073
L0053  cbz      x20, L0089
L0054  adrp     x23, ext_00137
L0055  ldr      x23, [x23, #0x70]
L0056  mov      x0, x20
L0057  mov      x1, x22
L0058  ldr      x2, [x23]
L0059  bl       ext_00155
L0060  ldr      x2, [x23]
L0061  mov      x0, x20
L0062  mov      x1, x21
L0063  bl       ext_00155
L0064  ldr      x0, [x19, #0x10]
L0065  cbz      x0, L0089
L0066  mov      x1, xzr
L0067  bl       BattlePlayer::get_Context
L0068  cbz      x0, L0089
L0069  ldr      x0, [x0, #0x30]
L0070  cbz      x0, L0089
L0071  ldr      w8, [x20, #0x18]
L0072  adrp     x21, ext_00001
L0073  ldr      x21, [x21, #0xcb8]
L0074  mov      w1, wzr
L0075  sub      w2, w8, #1
L0076  mov      x3, xzr
L0077  bl       TSRandom::Next
L0078  ldr      x2, [x21]
L0079  mov      w1, w0
L0080  mov      x0, x20
L0081  bl       ext_00039
L0082  mov      x1, x0
L0083  mov      x0, x19
L0084  ldp      x19, x30, [sp, #0x30]
L0085  ldp      x21, x20, [sp, #0x20]
L0086  ldp      x23, x22, [sp, #0x10]
L0087  ldp      x25, x24, [sp], #0x40
L0088  b        GPSkillSeasonPveItemCountAddBuff::Trigger
L0089  bl       ext_00011

; 101721  GPSkillSeasonPveItemCountAddBuff::AddByProfession(professionId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x9f6]
L0006  mov      w19, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0020
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xe70]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xd60]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe68]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x21, #0x9f6]
L0020  ldr      x8, [x20, #0x10]
L0021  cbz      x8, L0070
L0022  ldr      x8, [x8, #0x28]
L0023  cbz      x8, L0070
L0024  ldr      x21, [x8, #0x80]
L0025  cbz      x21, L0070
L0026  ldr      w8, [x21, #0x18]
L0027  cmp      w8, #1
L0028  b.lt     L0065
L0029  adrp     x24, ext_00191
L0030  adrp     x25, ext_00191
L0031  ldr      x24, [x24, #0xe70]
L0032  ldr      x25, [x25, #0xe68]
L0033  mov      w22, wzr
L0034  ldr      x0, [x24]
L0035  bl       ext_00030
L0036  ldr      x2, [x25]
L0037  mov      x23, x0
L0038  mov      x0, x21
L0039  mov      w1, w22
L0040  bl       ext_00039
L0041  cbz      x0, L0070
L0042  ldr      x8, [x0]
L0043  ldp      x9, x1, [x8, #0x1a8]
L0044  blr      x9
L0045  cbz      x23, L0070
L0046  mov      w1, w0
L0047  mov      x0, x23
L0048  mov      x2, xzr
L0049  bl       HeroConfigMgr::GetHeroConfig
L0050  cbz      x0, L0061
L0051  ldr      w8, [x0, #0x20]
L0052  cmp      w8, w19
L0053  b.ne     L0061
L0054  ldr      x2, [x25]
L0055  mov      x0, x21
L0056  mov      w1, w22
L0057  bl       ext_00039
L0058  mov      x1, x0
L0059  mov      x0, x20
L0060  bl       GPSkillSeasonPveItemCountAddBuff::Trigger
L0061  ldr      w8, [x21, #0x18]
L0062  add      w22, w22, #1
L0063  cmp      w22, w8
L0064  b.lt     L0034
L0065  ldp      x19, x30, [sp, #0x30]
L0066  ldp      x21, x20, [sp, #0x20]
L0067  ldp      x23, x22, [sp, #0x10]
L0068  ldp      x25, x24, [sp], #0x40
L0069  ret
L0070  bl       ext_00011

; 101722  GPSkillSeasonPveItemCountAddBuff::AddToCache()
L0000  sub      sp, sp, #0x60
L0001  str      x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9f7]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x500]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x9f7]
L0012  str      wzr, [sp, #0x1c]
L0013  stur     wzr, [sp, #0x1f]
L0014  strh     wzr, [sp, #0x18]
L0015  strb     wzr, [sp, #0x1a]
L0016  ldr      w8, [x19, #0x20]
L0017  cmp      w8, #6
L0018  b.lo     L0022
L0019  sub      w9, w8, #7
L0020  cmp      w9, #1
L0021  b.hi     L0098
L0022  stur     wzr, [sp, #0x1f]
L0023  str      wzr, [sp, #0x1c]
L0024  strh     wzr, [sp, #0x18]
L0025  strb     wzr, [sp, #0x1a]
L0026  ldr      x9, [x19, #0x10]
L0027  cbz      x9, L0102
L0028  ldr      x11, [x9, #0x58]
L0029  cbz      x11, L0102
L0030  ldr      x10, [x19, #0x28]
L0031  ldr      w9, [x19, #0x34]
L0032  ldr      x0, [x11, #0x58]
L0033  ldr      w11, [sp, #0x1c]
L0034  ldur     w12, [sp, #0x1f]
L0035  ldrh     w13, [sp, #0x18]
L0036  ldrb     w14, [sp, #0x1a]
L0037  str      w11, [sp, #0x10]
L0038  stur     w12, [sp, #0x13]
L0039  strh     w13, [sp, #0xc]
L0040  strb     w14, [sp, #0xe]
L0041  cbz      x0, L0102
L0042  adrp     x12, ext_00202
L0043  ldr      x12, [x12, #0x500]
L0044  ldr      w11, [sp, #0x10]
L0045  ldur     w13, [sp, #0x13]
L0046  ldrh     w14, [sp, #0xc]
L0047  ldrb     w15, [sp, #0xe]
L0048  str      w11, [sp, #0x48]
L0049  stur     w13, [sp, #0x4b]
L0050  strh     w14, [sp, #0x24]
L0051  strb     w15, [sp, #0x26]
L0052  ldr      w14, [x0, #0x1c]
L0053  ldr      x11, [x0, #0x10]
L0054  ldr      x13, [x12]
L0055  add      w12, w14, #1
L0056  str      w12, [x0, #0x1c]
L0057  cbz      x11, L0102
L0058  ldrsw    x12, [x0, #0x18]
L0059  ldr      w14, [x11, #0x18]
L0060  cmp      w12, w14
L0061  b.hs     L0080
L0062  add      w13, w12, #1
L0063  str      w13, [x0, #0x18]
L0064  mov      w13, #0x18
L0065  mov      w14, #1
L0066  madd     x11, x12, x13, x11
L0067  str      x10, [x11, #0x20]
L0068  str      w9, [x11, #0x28]
L0069  strb     w14, [x11, #0x2c]
L0070  ldur     w9, [sp, #0x4b]
L0071  ldr      w10, [sp, #0x48]
L0072  strb     w8, [x11, #0x34]
L0073  str      w9, [x11, #0x30]
L0074  stur     w10, [x11, #0x2d]
L0075  ldrb     w8, [sp, #0x26]
L0076  ldrh     w9, [sp, #0x24]
L0077  strb     w8, [x11, #0x37]
L0078  sturh    w9, [x11, #0x35]
L0079  b        L0098
L0080  ldr      x11, [x13, #0x20]
L0081  mov      w12, #1
L0082  add      x1, sp, #0x28
L0083  ldr      x11, [x11, #0xc0]
L0084  ldr      x2, [x11, #0x70]
L0085  str      x10, [sp, #0x28]
L0086  ldr      w10, [sp, #0x48]
L0087  str      w9, [sp, #0x30]
L0088  ldur     w9, [sp, #0x4b]
L0089  ldrh     w11, [sp, #0x24]
L0090  stur     w10, [sp, #0x35]
L0091  ldrb     w10, [sp, #0x26]
L0092  strb     w12, [sp, #0x34]
L0093  str      w9, [sp, #0x38]
L0094  strb     w8, [sp, #0x3c]
L0095  sturh    w11, [sp, #0x3d]
L0096  strb     w10, [sp, #0x3f]
L0097  bl       ext_00474
L0098  ldp      x19, x30, [sp, #0x50]
L0099  ldr      x20, [sp, #0x40]
L0100  add      sp, sp, #0x60
L0101  ret
L0102  bl       ext_00011

; 101723  GPSkillSeasonPveItemCountAddBuff::OnDestroy()
L0000  ret

; 101724  GPSkillSeasonPveItemCountAddBuff::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00023
L0006  ldrb     w8, [x21, #0x9f8]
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
L0018  strb     w8, [x21, #0x9f8]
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
