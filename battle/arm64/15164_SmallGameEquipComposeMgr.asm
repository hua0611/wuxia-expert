; 102173  SmallGameEquipComposeMgr::get_ComposeNowEquipDatas()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 102174  SmallGameEquipComposeMgr::.ctor(logic)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x25, ext_00202
L0006  adrp     x24, ext_00202
L0007  adrp     x23, ext_00023
L0008  adrp     x22, ext_00023
L0009  ldrb     w8, [x21, #0xafa]
L0010  ldr      x25, [x25, #0xdc8]
L0011  ldr      x24, [x24, #0xdd0]
L0012  ldr      x23, [x23, #0x580]
L0013  ldr      x22, [x22, #0x588]
L0014  mov      x19, x1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0031
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xdd0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00023
L0021  ldr      x0, [x0, #0x588]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x580]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0xdc8]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xafa]
L0031  ldr      x0, [x25]
L0032  bl       ext_00004
L0033  ldr      x1, [x24]
L0034  mov      x21, x0
L0035  bl       ext_00055
L0036  str      x21, [x20, #0x30]
L0037  ldr      x0, [x25]
L0038  bl       ext_00004
L0039  ldr      x1, [x24]
L0040  mov      x21, x0
L0041  bl       ext_00055
L0042  mov      w8, #1
L0043  str      x21, [x20, #0x38]
L0044  str      w8, [x20, #0x40]
L0045  ldr      x0, [x23]
L0046  bl       ext_00004
L0047  ldr      x1, [x22]
L0048  mov      x21, x0
L0049  bl       ext_00095
L0050  mov      x0, x20
L0051  mov      x1, xzr
L0052  str      x21, [x20, #0x48]
L0053  bl       ext_00015
L0054  str      x19, [x20, #0x10]
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldp      x25, x24, [sp], #0x40
L0059  ret

; 102175  SmallGameEquipComposeMgr::Init()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x20, ext_00202
L0005  ldrb     w8, [x21, #0xafb]
L0006  ldr      x20, [x20, #0x148]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x148]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xea8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0xdd8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xafb]
L0023  ldr      x0, [x20]
L0024  str      xzr, [sp, #8]
L0025  bl       ext_00030
L0026  cbz      x0, L0129
L0027  adrp     x21, ext_00001
L0028  ldr      x21, [x21, #0x698]
L0029  mov      w1, #1
L0030  mov      x2, xzr
L0031  bl       SmallGameConfigMgr::GetParamsValueByID
L0032  ldr      x8, [x21]
L0033  str      x0, [sp, #8]
L0034  ldr      w9, [x8, #0xe0]
L0035  cbnz     w9, L0038
L0036  mov      x0, x8
L0037  bl       ext_00016
L0038  add      x0, sp, #8
L0039  mov      x1, xzr
L0040  bl       FP::AsInt
L0041  str      w0, [x19, #0x18]
L0042  ldr      x0, [x20]
L0043  bl       ext_00030
L0044  cbz      x0, L0129
L0045  adrp     x22, ext_00018
L0046  ldr      x22, [x22, #0xea8]
L0047  mov      w1, #2
L0048  mov      x2, xzr
L0049  bl       SmallGameConfigMgr::GetParamsValueByID
L0050  str      x0, [sp, #8]
L0051  add      x0, sp, #8
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  str      w0, [x19, #0x1c]
L0055  ldr      w9, [x19, #0x18]
L0056  ldr      x8, [x22]
L0057  mul      w1, w9, w0
L0058  mov      x0, x8
L0059  bl       ext_00007
L0060  str      x0, [x19, #0x28]
L0061  cbz      x0, L0129
L0062  ldr      w8, [x0, #0x18]
L0063  lsl      x9, x8, #0x20
L0064  cmp      x9, #1
L0065  b.lt     L0075
L0066  mov      x9, xzr
L0067  sxtw     x10, w8
L0068  add      x11, x0, #0x20
L0069  cmp      x9, x8
L0070  b.hs     L0128
L0071  str      wzr, [x11, x9, lsl #2]
L0072  add      x9, x9, #1
L0073  cmp      x9, x10
L0074  b.lt     L0069
L0075  ldr      x0, [x20]
L0076  bl       ext_00030
L0077  cbz      x0, L0129
L0078  mov      w1, #3
L0079  mov      x2, xzr
L0080  bl       SmallGameConfigMgr::GetParamsValueByID
L0081  ldr      x8, [x21]
L0082  str      x0, [sp, #8]
L0083  ldr      w9, [x8, #0xe0]
L0084  cbnz     w9, L0087
L0085  mov      x0, x8
L0086  bl       ext_00016
L0087  add      x0, sp, #8
L0088  mov      x1, xzr
L0089  bl       FP::AsInt
L0090  ldr      x8, [x19, #0x30]
L0091  str      w0, [x19, #0x20]
L0092  cbz      x8, L0129
L0093  ldp      w2, w9, [x8, #0x18]
L0094  add      w9, w9, #1
L0095  cmp      w2, #1
L0096  stp      wzr, w9, [x8, #0x18]
L0097  b.lt     L0102
L0098  ldr      x0, [x8, #0x10]
L0099  mov      w1, wzr
L0100  mov      x3, xzr
L0101  bl       ext_00059
L0102  ldr      x8, [x19, #0x38]
L0103  cbz      x8, L0129
L0104  ldp      w2, w9, [x8, #0x18]
L0105  add      w9, w9, #1
L0106  cmp      w2, #1
L0107  stp      wzr, w9, [x8, #0x18]
L0108  b.lt     L0113
L0109  ldr      x0, [x8, #0x10]
L0110  mov      w1, wzr
L0111  mov      x3, xzr
L0112  bl       ext_00059
L0113  adrp     x8, ext_00160
L0114  ldr      d0, [x8, #0xb38]
L0115  mov      x0, x19
L0116  str      d0, [x19, #0x40]
L0117  bl       SmallGameEquipComposeMgr::InitDefaultEquip
L0118  mov      x0, x19
L0119  bl       SmallGameEquipComposeMgr::ReRandomSelectAreaEquips
L0120  mov      w1, #1
L0121  mov      w2, #1
L0122  mov      x0, x19
L0123  bl       SmallGameEquipComposeMgr::AfterMapDataChange
L0124  ldp      x19, x30, [sp, #0x20]
L0125  ldp      x21, x20, [sp, #0x10]
L0126  ldr      x22, [sp], #0x30
L0127  ret
L0128  bl       ext_00012
L0129  bl       ext_00011

; 102176  SmallGameEquipComposeMgr::InitDefaultEquip()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xafc]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x148]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xde0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xde8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0xafc]
L0019  ldr      x8, [x19, #0x10]
L0020  cbz      x8, L0161
L0021  ldr      x8, [x8, #0x10]
L0022  cbz      x8, L0161
L0023  ldr      x0, [x8, #0x38]
L0024  cbz      x0, L0161
L0025  mov      w1, wzr
L0026  bl       PlayerManager::GetPlayerByIdx
L0027  ldr      x8, [x19, #0x10]
L0028  cbz      x8, L0161
L0029  cbz      x0, L0155
L0030  ldr      x20, [x8, #0x60]
L0031  cbz      x20, L0155
L0032  adrp     x21, ext_00202
L0033  ldr      x21, [x21, #0x148]
L0034  ldr      x0, [x21]
L0035  bl       ext_00030
L0036  cbz      x0, L0161
L0037  ldr      w1, [x20, #0x10]
L0038  mov      x2, xzr
L0039  bl       SmallGameConfigMgr::GetLevelConfig
L0040  cbz      x0, L0155
L0041  mov      x20, x0
L0042  ldr      x0, [x21]
L0043  bl       ext_00030
L0044  cbz      x0, L0161
L0045  ldr      w1, [x20, #0x14]
L0046  mov      x2, xzr
L0047  bl       SmallGameConfigMgr::GetSmallGameHeroConfig
L0048  cbz      x0, L0161
L0049  ldr      w23, [x0, #0x20]
L0050  ldr      x0, [x21]
L0051  bl       ext_00030
L0052  cbz      x0, L0161
L0053  mov      w2, #1
L0054  mov      w1, w23
L0055  mov      x3, xzr
L0056  bl       SmallGameConfigMgr::GetEquipComposeConfig
L0057  ldr      x8, [x21]
L0058  mov      x20, x0
L0059  mov      x0, x8
L0060  bl       ext_00030
L0061  cbz      x20, L0161
L0062  cbz      x0, L0161
L0063  ldr      w1, [x20, #0x24]
L0064  mov      x2, xzr
L0065  bl       SmallGameConfigMgr::GetFillType
L0066  cbz      x0, L0161
L0067  adrp     x21, ext_00202
L0068  ldr      x21, [x21, #0xde0]
L0069  mov      w1, wzr
L0070  mov      x2, xzr
L0071  mov      x20, x0
L0072  bl       ext_00512
L0073  mov      w24, w0
L0074  mov      w1, #1
L0075  mov      x0, x20
L0076  mov      x2, xzr
L0077  bl       ext_00512
L0078  ldr      w25, [x19, #0x40]
L0079  add      w8, w25, #1
L0080  str      w8, [x19, #0x40]
L0081  ldr      x8, [x21]
L0082  mov      w21, w0
L0083  mov      x0, x8
L0084  bl       ext_00004
L0085  mov      w3, #1
L0086  mov      w1, w25
L0087  mov      w2, w23
L0088  mov      x22, x0
L0089  bl       GameCanSelectEquipData::.ctor
L0090  ldr      x0, [x19, #0x38]
L0091  cbz      x0, L0161
L0092  adrp     x9, ext_00202
L0093  ldr      x9, [x9, #0xde8]
L0094  ldr      w10, [x0, #0x1c]
L0095  ldr      x8, [x0, #0x10]
L0096  ldr      x9, [x9]
L0097  add      w10, w10, #1
L0098  str      w10, [x0, #0x1c]
L0099  cbz      x8, L0161
L0100  ldrsw    x10, [x0, #0x18]
L0101  ldr      w11, [x8, #0x18]
L0102  cmp      w10, w11
L0103  b.hs     L0109
L0104  add      w9, w10, #1
L0105  add      x8, x8, x10, lsl #3
L0106  str      w9, [x0, #0x18]
L0107  str      x22, [x8, #0x20]
L0108  b        L0114
L0109  ldr      x8, [x9, #0x20]
L0110  mov      x1, x22
L0111  ldr      x8, [x8, #0xc0]
L0112  ldr      x2, [x8, #0x70]
L0113  bl       ext_00075
L0114  cmp      w24, #1
L0115  b.lt     L0155
L0116  mov      x8, xzr
L0117  mov      x9, xzr
L0118  mov      w10, w24
L0119  mov      w11, w21
L0120  add      x12, x20, #0x20
L0121  cmp      w21, #1
L0122  b.lt     L0151
L0123  ldr      x14, [x20, #0x10]
L0124  ldr      w13, [x14]
L0125  cmp      x9, x13
L0126  b.hs     L0160
L0127  ldr      x15, [x14, #0x10]
L0128  mov      x13, xzr
L0129  and      x14, x15, #0xffffffff
L0130  madd     x15, x15, x8, x12
L0131  cmp      x13, x14
L0132  b.hs     L0160
L0133  ldr      w16, [x15, x13, lsl #2]
L0134  cmp      w16, #1
L0135  b.ne     L0148
L0136  cbz      x22, L0161
L0137  ldr      x16, [x19, #0x28]
L0138  cbz      x16, L0161
L0139  ldr      w17, [x19, #0x1c]
L0140  ldr      w0, [x16, #0x18]
L0141  mul      w17, w9, w17
L0142  add      x17, x13, x17
L0143  cmp      w17, w0
L0144  b.hs     L0160
L0145  ldr      w0, [x22, #0x10]
L0146  add      x16, x16, w17, sxtw #2
L0147  str      w0, [x16, #0x20]
L0148  add      x13, x13, #1
L0149  cmp      x11, x13
L0150  b.ne     L0131
L0151  add      x9, x9, #1
L0152  cmp      x9, x10
L0153  add      x8, x8, #4
L0154  b.ne     L0121
L0155  ldp      x19, x30, [sp, #0x30]
L0156  ldp      x21, x20, [sp, #0x20]
L0157  ldp      x23, x22, [sp, #0x10]
L0158  ldp      x25, x24, [sp], #0x40
L0159  ret
L0160  bl       ext_00012
L0161  bl       ext_00011

; 102177  SmallGameEquipComposeMgr::GetRefreshNeed()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xafd]
L0005  ldr      x21, [x21, #0x148]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x148]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xafd]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  cbz      x0, L0021
L0016  ldr      w1, [x19, #0x44]
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x2, xzr
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        SmallGameConfigMgr::GetRefreshNeedCostNum
L0021  bl       ext_00011

; 102178  SmallGameEquipComposeMgr::AfterMapDataChange(isUpdateSelectArea, isUpdateNowEquipData)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x23, ext_00000
L0007  adrp     x20, ext_00191
L0008  ldrb     w8, [x23, #0xafe]
L0009  ldr      x20, [x20, #0x9b8]
L0010  mov      w21, w2
L0011  mov      w22, w1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0049
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xdf0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0x9b8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00003
L0021  ldr      x0, [x0, #0x5a0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xdf8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00023
L0027  ldr      x0, [x0, #0x588]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0xe00]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0xe08]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00202
L0036  ldr      x0, [x0, #0xe10]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00023
L0039  ldr      x0, [x0, #0x580]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00202
L0042  ldr      x0, [x0, #0xe18]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00202
L0045  ldr      x0, [x0, #0xe20]
L0046  bl       ext_00002
L0047  mov      w8, #1
L0048  strb     w8, [x23, #0xafe]
L0049  ldr      x0, [x20]
L0050  adrp     x20, ext_00202
L0051  ldr      w8, [x0, #0xe0]
L0052  ldr      x20, [x20, #0xdf0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      x1, [x20]
L0056  mov      w0, #0x41d
L0057  bl       ext_00258
L0058  cbz      x0, L0263
L0059  adrp     x28, ext_00202
L0060  adrp     x27, ext_00202
L0061  adrp     x24, ext_00202
L0062  adrp     x25, ext_00202
L0063  adrp     x26, ext_00202
L0064  ldr      x28, [x28, #0xe18]
L0065  ldr      x27, [x27, #0xe00]
L0066  ldr      x8, [x19, #0x28]
L0067  ldr      x24, [x24, #0xe20]
L0068  ldr      x25, [x25, #0xe10]
L0069  ldr      x26, [x26, #0xdf8]
L0070  mov      x20, x0
L0071  str      x8, [x0, #0x10]
L0072  tbz      w22, #0, L0151
L0073  ldr      x0, [x28]
L0074  bl       ext_00004
L0075  ldr      x1, [x27]
L0076  mov      x22, x0
L0077  bl       ext_00055
L0078  str      x22, [x20, #0x20]
L0079  ldr      x8, [x19, #0x30]
L0080  cbz      x8, L0263
L0081  mov      w22, wzr
L0082  ldr      w8, [x8, #0x18]
L0083  cmp      w22, w8
L0084  b.ge     L0149
L0085  ldr      x0, [x24]
L0086  bl       ext_00004
L0087  mov      x1, xzr
L0088  mov      x23, x0
L0089  bl       SmallGameEquipComposeData::.ctor
L0090  ldr      x0, [x19, #0x30]
L0091  cbz      x0, L0263
L0092  ldr      x2, [x25]
L0093  mov      w1, w22
L0094  bl       ext_00039
L0095  cbz      x0, L0263
L0096  cbz      x23, L0263
L0097  ldr      w8, [x0, #0x10]
L0098  str      w8, [x23, #0x10]
L0099  ldr      x0, [x19, #0x30]
L0100  cbz      x0, L0263
L0101  ldr      x2, [x25]
L0102  mov      w1, w22
L0103  bl       ext_00039
L0104  cbz      x0, L0263
L0105  ldr      w8, [x0, #0x14]
L0106  str      w8, [x23, #0x14]
L0107  ldr      x0, [x19, #0x30]
L0108  cbz      x0, L0263
L0109  ldr      x2, [x25]
L0110  mov      w1, w22
L0111  bl       ext_00039
L0112  cbz      x0, L0263
L0113  ldr      w8, [x0, #0x18]
L0114  str      w8, [x23, #0x18]
L0115  ldr      x0, [x19, #0x30]
L0116  cbz      x0, L0263
L0117  ldr      x2, [x25]
L0118  mov      w1, w22
L0119  bl       ext_00039
L0120  cbz      x0, L0263
L0121  ldr      x8, [x0, #0x20]
L0122  str      x8, [x23, #0x20]
L0123  ldr      x0, [x20, #0x20]
L0124  cbz      x0, L0263
L0125  ldr      w10, [x0, #0x1c]
L0126  ldr      x8, [x0, #0x10]
L0127  ldr      x9, [x26]
L0128  add      w10, w10, #1
L0129  str      w10, [x0, #0x1c]
L0130  cbz      x8, L0263
L0131  ldrsw    x10, [x0, #0x18]
L0132  ldr      w11, [x8, #0x18]
L0133  cmp      w10, w11
L0134  b.hs     L0140
L0135  add      w9, w10, #1
L0136  add      x8, x8, x10, lsl #3
L0137  str      w9, [x0, #0x18]
L0138  str      x23, [x8, #0x20]
L0139  b        L0145
L0140  ldr      x8, [x9, #0x20]
L0141  mov      x1, x23
L0142  ldr      x8, [x8, #0xc0]
L0143  ldr      x2, [x8, #0x70]
L0144  bl       ext_00075
L0145  ldr      x8, [x19, #0x30]
L0146  add      w22, w22, #1
L0147  cbnz     x8, L0082
L0148  b        L0263
L0149  mov      w8, #1
L0150  strb     w8, [x20, #0x18]
L0151  tbz      w21, #0, L0230
L0152  ldr      x0, [x28]
L0153  bl       ext_00004
L0154  ldr      x1, [x27]
L0155  mov      x21, x0
L0156  bl       ext_00055
L0157  str      x21, [x20, #0x30]
L0158  ldr      x8, [x19, #0x38]
L0159  cbz      x8, L0263
L0160  mov      w21, wzr
L0161  ldr      w8, [x8, #0x18]
L0162  cmp      w21, w8
L0163  b.ge     L0228
L0164  ldr      x0, [x24]
L0165  bl       ext_00004
L0166  mov      x1, xzr
L0167  mov      x22, x0
L0168  bl       SmallGameEquipComposeData::.ctor
L0169  ldr      x0, [x19, #0x38]
L0170  cbz      x0, L0263
L0171  ldr      x2, [x25]
L0172  mov      w1, w21
L0173  bl       ext_00039
L0174  cbz      x0, L0263
L0175  cbz      x22, L0263
L0176  ldr      w8, [x0, #0x10]
L0177  str      w8, [x22, #0x10]
L0178  ldr      x0, [x19, #0x38]
L0179  cbz      x0, L0263
L0180  ldr      x2, [x25]
L0181  mov      w1, w21
L0182  bl       ext_00039
L0183  cbz      x0, L0263
L0184  ldr      w8, [x0, #0x14]
L0185  str      w8, [x22, #0x14]
L0186  ldr      x0, [x19, #0x38]
L0187  cbz      x0, L0263
L0188  ldr      x2, [x25]
L0189  mov      w1, w21
L0190  bl       ext_00039
L0191  cbz      x0, L0263
L0192  ldr      w8, [x0, #0x18]
L0193  str      w8, [x22, #0x18]
L0194  ldr      x0, [x19, #0x38]
L0195  cbz      x0, L0263
L0196  ldr      x2, [x25]
L0197  mov      w1, w21
L0198  bl       ext_00039
L0199  cbz      x0, L0263
L0200  ldr      x8, [x0, #0x20]
L0201  str      x8, [x22, #0x20]
L0202  ldr      x0, [x20, #0x30]
L0203  cbz      x0, L0263
L0204  ldr      w10, [x0, #0x1c]
L0205  ldr      x8, [x0, #0x10]
L0206  ldr      x9, [x26]
L0207  add      w10, w10, #1
L0208  str      w10, [x0, #0x1c]
L0209  cbz      x8, L0263
L0210  ldrsw    x10, [x0, #0x18]
L0211  ldr      w11, [x8, #0x18]
L0212  cmp      w10, w11
L0213  b.hs     L0219
L0214  add      w9, w10, #1
L0215  add      x8, x8, x10, lsl #3
L0216  str      w9, [x0, #0x18]
L0217  str      x22, [x8, #0x20]
L0218  b        L0224
L0219  ldr      x8, [x9, #0x20]
L0220  mov      x1, x22
L0221  ldr      x8, [x8, #0xc0]
L0222  ldr      x2, [x8, #0x70]
L0223  bl       ext_00075
L0224  ldr      x8, [x19, #0x38]
L0225  add      w21, w21, #1
L0226  cbnz     x8, L0161
L0227  b        L0263
L0228  mov      w8, #1
L0229  strb     w8, [x20, #0x28]
L0230  ldr      w8, [x19, #0x44]
L0231  adrp     x9, ext_00023
L0232  ldr      x9, [x9, #0x580]
L0233  adrp     x21, ext_00023
L0234  str      w8, [x20, #0x38]
L0235  ldr      x0, [x9]
L0236  ldr      x21, [x21, #0x588]
L0237  bl       ext_00004
L0238  ldr      x1, [x21]
L0239  mov      x21, x0
L0240  bl       ext_00095
L0241  str      x21, [x20, #0x40]
L0242  cbz      x21, L0263
L0243  adrp     x8, ext_00003
L0244  ldr      x8, [x8, #0x5a0]
L0245  ldr      x1, [x19, #0x48]
L0246  mov      x0, x21
L0247  ldr      x2, [x8]
L0248  bl       ext_00513
L0249  ldr      x0, [x19, #0x10]
L0250  cbz      x0, L0263
L0251  mov      x2, x20
L0252  ldp      x19, x30, [sp, #0x50]
L0253  ldp      x21, x20, [sp, #0x40]
L0254  ldp      x23, x22, [sp, #0x30]
L0255  ldp      x25, x24, [sp, #0x20]
L0256  ldp      x27, x26, [sp, #0x10]
L0257  mov      w1, #0x41d
L0258  mov      w3, #1
L0259  mov      w4, wzr
L0260  mov      x5, xzr
L0261  ldr      x28, [sp], #0x60
L0262  b        Entity::SendVisualEvent
L0263  bl       ext_00011

; 102179  SmallGameEquipComposeMgr::GetNowEquipIndexByGID(equipGID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xaff]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xe08]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xaff]
L0016  ldr      x0, [x20, #0x38]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0xe10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x10]
L0029  cmp      w8, w19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x38]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_00011
L0035  mov      w21, #-1
L0036  mov      w0, w21
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret

; 102180  SmallGameEquipComposeMgr::GetSelectAreaDataIndexByGID(equipGID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb00]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xe08]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xe10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xb00]
L0016  ldr      x0, [x20, #0x30]
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00202
L0019  ldr      x22, [x22, #0xe10]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0035
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x0, L0034
L0028  ldr      w8, [x0, #0x10]
L0029  cmp      w8, w19
L0030  b.eq     L0036
L0031  ldr      x0, [x20, #0x30]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0021
L0034  bl       ext_00011
L0035  mov      w21, #-1
L0036  mov      w0, w21
L0037  ldp      x19, x30, [sp, #0x20]
L0038  ldp      x21, x20, [sp, #0x10]
L0039  ldr      x22, [sp], #0x30
L0040  ret

; 102181  SmallGameEquipComposeMgr::GetEquipDataByGID(equipGID)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb01]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xe10]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb01]
L0012  mov      x0, x19
L0013  mov      w1, w20
L0014  bl       SmallGameEquipComposeMgr::GetNowEquipIndexByGID
L0015  tbnz     w0, #0x1f, L0025
L0016  mov      w1, w0
L0017  ldr      x0, [x19, #0x38]
L0018  cbz      x0, L0032
L0019  adrp     x8, ext_00202
L0020  ldr      x8, [x8, #0xe10]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x2, [x8]
L0023  ldp      x21, x20, [sp], #0x20
L0024  b        ext_00039
L0025  mov      x0, x19
L0026  mov      w1, w20
L0027  bl       SmallGameEquipComposeMgr::GetSelectAreaDataIndexByGID
L0028  tbnz     w0, #0x1f, L0033
L0029  mov      w1, w0
L0030  ldr      x0, [x19, #0x30]
L0031  cbnz     x0, L0019
L0032  bl       ext_00011
L0033  ldp      x19, x30, [sp, #0x10]
L0034  mov      x0, xzr
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret

; 102182  SmallGameEquipComposeMgr::CheckIsCanUpdateInSelectArea(selectEquipGID, targetEquipGID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb02]
L0005  mov      w22, w2
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x558]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00017
L0013  ldr      x0, [x0, #0x508]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0xb02]
L0017  ldr      x8, [x19, #0x48]
L0018  cbz      x8, L0095
L0019  ldr      w9, [x8, #0x1c]
L0020  mov      x0, x19
L0021  mov      w1, w20
L0022  add      w9, w9, #1
L0023  stp      wzr, w9, [x8, #0x18]
L0024  bl       SmallGameEquipComposeMgr::GetEquipDataByGID
L0025  mov      x21, x0
L0026  mov      x0, x19
L0027  mov      w1, w22
L0028  bl       SmallGameEquipComposeMgr::GetEquipDataByGID
L0029  cbz      x0, L0044
L0030  cbz      x21, L0044
L0031  mov      x1, x21
L0032  mov      x20, x0
L0033  bl       GameCanSelectEquipData::IsCanUpdate
L0034  tbz      w0, #0, L0088
L0035  cbz      x21, L0095
L0036  ldr      w1, [x21, #0x10]
L0037  mov      x0, x19
L0038  bl       SmallGameEquipComposeMgr::GetNowEquipIndexByGID
L0039  tbnz     w0, #0x1f, L0058
L0040  mov      x0, x19
L0041  mov      x1, x21
L0042  bl       SmallGameEquipComposeMgr::RemoveFromNowEquipArea
L0043  b        L0061
L0044  cmp      w22, #0
L0045  b.gt     L0054
L0046  cbz      x21, L0054
L0047  mov      x0, x19
L0048  mov      x1, x21
L0049  bl       SmallGameEquipComposeMgr::RemoveFromNowEquipArea
L0050  mov      x0, x19
L0051  mov      x1, x21
L0052  bl       SmallGameEquipComposeMgr::AddToSelectAreaEquipData
L0053  b        L0088
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldp      x21, x20, [sp, #0x10]
L0056  ldr      x22, [sp], #0x30
L0057  ret
L0058  mov      x0, x19
L0059  mov      x1, x21
L0060  bl       SmallGameEquipComposeMgr::RemoveFromSelectArea
L0061  ldr      x0, [x19, #0x48]
L0062  cbz      x0, L0095
L0063  adrp     x9, ext_00023
L0064  ldr      x9, [x9, #0x558]
L0065  ldr      w10, [x0, #0x1c]
L0066  ldr      w1, [x20, #0x10]
L0067  ldr      x8, [x0, #0x10]
L0068  ldr      x9, [x9]
L0069  add      w10, w10, #1
L0070  str      w10, [x0, #0x1c]
L0071  cbz      x8, L0095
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
L0085  ldr      w8, [x20, #0x18]
L0086  add      w8, w8, #1
L0087  str      w8, [x20, #0x18]
L0088  mov      x0, x19
L0089  ldp      x19, x30, [sp, #0x20]
L0090  ldp      x21, x20, [sp, #0x10]
L0091  mov      w1, #1
L0092  mov      w2, #1
L0093  ldr      x22, [sp], #0x30
L0094  b        SmallGameEquipComposeMgr::AfterMapDataChange
L0095  bl       ext_00011

; 102183  SmallGameEquipComposeMgr::GetCanUpdateIndexFromGID(equipData, needRemoveEquipGID)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xb03]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xe10]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x548]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xb03]
L0021  cbz      x19, L0060
L0022  ldr      w8, [x19, #0x18]
L0023  cmp      w8, #1
L0024  b.lt     L0053
L0025  adrp     x24, ext_00023
L0026  adrp     x25, ext_00202
L0027  ldr      x24, [x24, #0x548]
L0028  ldr      x25, [x25, #0xe10]
L0029  mov      w22, wzr
L0030  ldr      x2, [x24]
L0031  mov      x0, x19
L0032  mov      w1, w22
L0033  bl       ext_00193
L0034  mov      w1, w0
L0035  mov      x0, x21
L0036  bl       SmallGameEquipComposeMgr::GetNowEquipIndexByGID
L0037  tbnz     w0, #0x1f, L0049
L0038  mov      w23, w0
L0039  ldr      x0, [x21, #0x38]
L0040  cbz      x0, L0060
L0041  ldr      x2, [x25]
L0042  mov      w1, w23
L0043  bl       ext_00039
L0044  cbz      x20, L0060
L0045  mov      x1, x0
L0046  mov      x0, x20
L0047  bl       GameCanSelectEquipData::IsCanUpdate
L0048  tbnz     w0, #0, L0054
L0049  ldr      w8, [x19, #0x18]
L0050  add      w22, w22, #1
L0051  cmp      w22, w8
L0052  b.lt     L0030
L0053  mov      w23, #-1
L0054  mov      w0, w23
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldp      x25, x24, [sp], #0x40
L0059  ret
L0060  bl       ext_00011

; 102184  SmallGameEquipComposeMgr::UnloadRepeatPosEquipAndAdd(selectEquipGID, tempSelectGridID)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xb04]
L0008  mov      x20, x2
L0009  mov      w21, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0035
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x558]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00017
L0016  ldr      x0, [x0, #0x508]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00191
L0019  ldr      x0, [x0, #0x628]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00023
L0022  ldr      x0, [x0, #0x588]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00023
L0025  ldr      x0, [x0, #0x538]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0x548]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00023
L0031  ldr      x0, [x0, #0x580]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x22, #0xb04]
L0035  ldr      x8, [x19, #0x48]
L0036  cbz      x8, L0153
L0037  ldr      w9, [x8, #0x1c]
L0038  mov      x0, x19
L0039  mov      w1, w21
L0040  add      w9, w9, #1
L0041  stp      wzr, w9, [x8, #0x18]
L0042  bl       SmallGameEquipComposeMgr::GetEquipDataByGID
L0043  cbz      x0, L0130
L0044  ldr      w1, [x0, #0x10]
L0045  mov      x21, x0
L0046  mov      x0, x19
L0047  bl       SmallGameEquipComposeMgr::GetNowEquipIndexByGID
L0048  cbz      x20, L0153
L0049  ldr      w8, [x20, #0x18]
L0050  cmp      w8, #1
L0051  b.lt     L0143
L0052  adrp     x8, ext_00023
L0053  ldr      x8, [x8, #0x580]
L0054  mov      w22, w0
L0055  adrp     x23, ext_00023
L0056  ldr      x0, [x8]
L0057  ldr      x23, [x23, #0x588]
L0058  bl       ext_00004
L0059  ldr      x1, [x23]
L0060  mov      x23, x0
L0061  bl       ext_00095
L0062  ldr      w8, [x20, #0x18]
L0063  cmp      w8, #1
L0064  b.lt     L0119
L0065  adrp     x26, ext_00023
L0066  adrp     x27, ext_00191
L0067  adrp     x28, ext_00023
L0068  ldr      x26, [x26, #0x548]
L0069  ldr      x27, [x27, #0x628]
L0070  ldr      x28, [x28, #0x558]
L0071  mov      w24, wzr
L0072  ldr      x2, [x26]
L0073  ldr      x25, [x19, #0x28]
L0074  mov      x0, x20
L0075  mov      w1, w24
L0076  bl       ext_00193
L0077  cbz      x25, L0153
L0078  ldr      w8, [x25, #0x18]
L0079  cmp      w0, w8
L0080  b.hs     L0154
L0081  add      x8, x25, w0, sxtw #2
L0082  ldr      w25, [x8, #0x20]
L0083  cmp      w25, #1
L0084  b.lt     L0115
L0085  cbz      x23, L0153
L0086  ldr      x2, [x27]
L0087  mov      x0, x23
L0088  mov      w1, w25
L0089  bl       ext_00435
L0090  tbz      w0, #0x1f, L0115
L0091  ldr      w8, [x21, #0x10]
L0092  cmp      w25, w8
L0093  b.eq     L0115
L0094  ldr      w10, [x23, #0x1c]
L0095  ldr      x8, [x23, #0x10]
L0096  ldr      x9, [x28]
L0097  add      w10, w10, #1
L0098  str      w10, [x23, #0x1c]
L0099  cbz      x8, L0153
L0100  ldrsw    x10, [x23, #0x18]
L0101  ldr      w11, [x8, #0x18]
L0102  cmp      w10, w11
L0103  b.hs     L0109
L0104  add      w9, w10, #1
L0105  add      x8, x8, x10, lsl #2
L0106  str      w9, [x23, #0x18]
L0107  str      w25, [x8, #0x20]
L0108  b        L0115
L0109  ldr      x8, [x9, #0x20]
L0110  mov      x0, x23
L0111  mov      w1, w25
L0112  ldr      x8, [x8, #0xc0]
L0113  ldr      x2, [x8, #0x70]
L0114  bl       ext_00088
L0115  ldr      w8, [x20, #0x18]
L0116  add      w24, w24, #1
L0117  cmp      w24, w8
L0118  b.lt     L0072
L0119  mov      x0, x19
L0120  mov      x1, x21
L0121  mov      x2, x23
L0122  bl       SmallGameEquipComposeMgr::GetCanUpdateIndexFromGID
L0123  tbnz     w0, #0x1f, L0137
L0124  mov      w2, w0
L0125  lsr      w3, w22, #0x1f
L0126  mov      x0, x19
L0127  mov      x1, x21
L0128  bl       SmallGameEquipComposeMgr::TryComposeEquip
L0129  b        L0143
L0130  ldp      x19, x30, [sp, #0x50]
L0131  ldp      x21, x20, [sp, #0x40]
L0132  ldp      x23, x22, [sp, #0x30]
L0133  ldp      x25, x24, [sp, #0x20]
L0134  ldp      x27, x26, [sp, #0x10]
L0135  ldr      x28, [sp], #0x60
L0136  ret
L0137  lsr      w4, w22, #0x1f
L0138  mov      x0, x19
L0139  mov      x1, x21
L0140  mov      x2, x23
L0141  mov      x3, x20
L0142  bl       SmallGameEquipComposeMgr::TryAddNewEquipOrRemovePos
L0143  mov      x0, x19
L0144  ldp      x19, x30, [sp, #0x50]
L0145  ldp      x21, x20, [sp, #0x40]
L0146  ldp      x23, x22, [sp, #0x30]
L0147  ldp      x25, x24, [sp, #0x20]
L0148  ldp      x27, x26, [sp, #0x10]
L0149  mov      w1, #1
L0150  mov      w2, #1
L0151  ldr      x28, [sp], #0x60
L0152  b        SmallGameEquipComposeMgr::AfterMapDataChange
L0153  bl       ext_00011
L0154  bl       ext_00012

; 102185  SmallGameEquipComposeMgr::TryAddNewEquipOrRemovePos(equipData, needRemoveEquipGID, tempSelectGridID, isFromSelectGridArea)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0xb05]
L0008  mov      w22, w4
L0009  mov      x19, x3
L0010  mov      x23, x2
L0011  mov      x20, x1
L0012  mov      x21, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0x628]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x538]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xe10]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00023
L0024  ldr      x0, [x0, #0x548]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x24, #0xb05]
L0028  cbz      x23, L0162
L0029  ldr      w8, [x23, #0x18]
L0030  adrp     x25, ext_00023
L0031  ldr      x25, [x25, #0x548]
L0032  cmp      w8, #1
L0033  b.lt     L0089
L0034  adrp     x26, ext_00202
L0035  ldr      x26, [x26, #0xe10]
L0036  mov      w24, wzr
L0037  ldr      x2, [x25]
L0038  mov      x0, x23
L0039  mov      w1, w24
L0040  bl       ext_00193
L0041  mov      w1, w0
L0042  mov      x0, x21
L0043  bl       SmallGameEquipComposeMgr::GetNowEquipIndexByGID
L0044  ldr      x8, [x21, #0x38]
L0045  cbz      x8, L0162
L0046  ldr      x2, [x26]
L0047  mov      w1, w0
L0048  mov      x0, x8
L0049  bl       ext_00039
L0050  mov      x1, x0
L0051  mov      x0, x21
L0052  bl       SmallGameEquipComposeMgr::AddToSelectAreaEquipData
L0053  ldr      x2, [x25]
L0054  mov      x0, x23
L0055  mov      w1, w24
L0056  bl       ext_00193
L0057  mov      w1, w0
L0058  mov      x0, x21
L0059  bl       SmallGameEquipComposeMgr::RemoveMapStatusByGID
L0060  ldr      x8, [x21, #0x28]
L0061  cbz      x8, L0162
L0062  mov      w27, #8
L0063  ldr      w9, [x8, #0x18]
L0064  sub      x28, x27, #8
L0065  cmp      x28, w9, sxtw
L0066  b.ge     L0085
L0067  cmp      x28, x9
L0068  b.hs     L0161
L0069  ldr      x2, [x25]
L0070  ldr      w29, [x8, x27, lsl #2]
L0071  mov      x0, x23
L0072  mov      w1, w24
L0073  bl       ext_00193
L0074  ldr      x8, [x21, #0x28]
L0075  cmp      w29, w0
L0076  b.ne     L0082
L0077  cbz      x8, L0162
L0078  ldr      w9, [x8, #0x18]
L0079  cmp      x28, x9
L0080  b.hs     L0161
L0081  str      wzr, [x8, x27, lsl #2]
L0082  add      x27, x27, #1
L0083  cbnz     x8, L0063
L0084  b        L0162
L0085  ldr      w8, [x23, #0x18]
L0086  add      w24, w24, #1
L0087  cmp      w24, w8
L0088  b.lt     L0037
L0089  tbz      w22, #0, L0116
L0090  mov      x0, x21
L0091  mov      x1, x20
L0092  bl       SmallGameEquipComposeMgr::TryAddNewEquip
L0093  cbz      x19, L0162
L0094  ldr      w8, [x19, #0x18]
L0095  cmp      w8, #1
L0096  b.lt     L0154
L0097  mov      w22, wzr
L0098  ldr      x2, [x25]
L0099  ldr      x23, [x21, #0x28]
L0100  mov      x0, x19
L0101  mov      w1, w22
L0102  bl       ext_00193
L0103  cbz      x20, L0162
L0104  cbz      x23, L0162
L0105  ldr      w8, [x23, #0x18]
L0106  cmp      w0, w8
L0107  b.hs     L0161
L0108  ldr      w8, [x20, #0x10]
L0109  add      x9, x23, w0, sxtw #2
L0110  add      w22, w22, #1
L0111  str      w8, [x9, #0x20]
L0112  ldr      w8, [x19, #0x18]
L0113  cmp      w22, w8
L0114  b.lt     L0098
L0115  b        L0154
L0116  ldr      x8, [x21, #0x28]
L0117  cbz      x8, L0162
L0118  ldr      w8, [x8, #0x18]
L0119  cmp      w8, #1
L0120  b.lt     L0154
L0121  adrp     x23, ext_00191
L0122  ldr      x23, [x23, #0x628]
L0123  mov      x22, xzr
L0124  cbz      x19, L0162
L0125  ldr      x2, [x23]
L0126  mov      x0, x19
L0127  mov      w1, w22
L0128  bl       ext_00435
L0129  ldr      x9, [x21, #0x28]
L0130  tbnz     w0, #0x1f, L0140
L0131  cbz      x20, L0162
L0132  cbz      x9, L0162
L0133  ldr      w8, [x9, #0x18]
L0134  cmp      x22, x8
L0135  b.hs     L0161
L0136  ldr      w10, [x20, #0x10]
L0137  add      x9, x9, x22, lsl #2
L0138  str      w10, [x9, #0x20]
L0139  b        L0151
L0140  cbz      x9, L0162
L0141  ldr      w8, [x9, #0x18]
L0142  cmp      x22, x8
L0143  b.hs     L0161
L0144  cbz      x20, L0162
L0145  add      x9, x9, x22, lsl #2
L0146  ldr      w10, [x9, #0x20]
L0147  ldr      w11, [x20, #0x10]
L0148  cmp      w10, w11
L0149  b.ne     L0151
L0150  str      wzr, [x9, #0x20]
L0151  add      x22, x22, #1
L0152  cmp      x22, w8, sxtw
L0153  b.lt     L0124
L0154  ldp      x29, x30, [sp, #0x50]
L0155  ldp      x20, x19, [sp, #0x40]
L0156  ldp      x22, x21, [sp, #0x30]
L0157  ldp      x24, x23, [sp, #0x20]
L0158  ldp      x26, x25, [sp, #0x10]
L0159  ldp      x28, x27, [sp], #0x60
L0160  ret
L0161  bl       ext_00012
L0162  bl       ext_00011

; 102186  SmallGameEquipComposeMgr::TryComposeEquip(equipData, canUpdateIndex, isFromSelectGridArea)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xb06]
L0006  mov      w20, w3
L0007  mov      w22, w2
L0008  mov      x19, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x558]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00017
L0015  ldr      x0, [x0, #0x508]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xe10]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xb06]
L0022  ldr      x23, [x21, #0x48]
L0023  cbz      x23, L0080
L0024  ldr      w8, [x23, #0x1c]
L0025  add      w8, w8, #1
L0026  stp      wzr, w8, [x23, #0x18]
L0027  ldr      x0, [x21, #0x38]
L0028  cbz      x0, L0080
L0029  adrp     x24, ext_00202
L0030  ldr      x24, [x24, #0xe10]
L0031  mov      w1, w22
L0032  ldr      x2, [x24]
L0033  bl       ext_00039
L0034  cbz      x0, L0080
L0035  adrp     x9, ext_00023
L0036  ldr      x9, [x9, #0x558]
L0037  ldr      w10, [x23, #0x1c]
L0038  ldr      w1, [x0, #0x10]
L0039  ldr      x8, [x23, #0x10]
L0040  ldr      x9, [x9]
L0041  add      w10, w10, #1
L0042  str      w10, [x23, #0x1c]
L0043  cbz      x8, L0080
L0044  ldrsw    x10, [x23, #0x18]
L0045  ldr      w11, [x8, #0x18]
L0046  cmp      w10, w11
L0047  b.hs     L0053
L0048  add      w9, w10, #1
L0049  add      x8, x8, x10, lsl #2
L0050  str      w9, [x23, #0x18]
L0051  str      w1, [x8, #0x20]
L0052  b        L0058
L0053  ldr      x8, [x9, #0x20]
L0054  mov      x0, x23
L0055  ldr      x8, [x8, #0xc0]
L0056  ldr      x2, [x8, #0x70]
L0057  bl       ext_00088
L0058  ldr      x0, [x21, #0x38]
L0059  cbz      x0, L0080
L0060  ldr      x2, [x24]
L0061  mov      w1, w22
L0062  bl       ext_00039
L0063  cbz      x0, L0080
L0064  ldr      w8, [x0, #0x18]
L0065  mov      x1, x19
L0066  add      w8, w8, #1
L0067  str      w8, [x0, #0x18]
L0068  mov      x0, x21
L0069  tbz      w20, #0, L0075
L0070  ldp      x19, x30, [sp, #0x30]
L0071  ldp      x21, x20, [sp, #0x20]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  ldr      x24, [sp], #0x40
L0074  b        SmallGameEquipComposeMgr::RemoveFromSelectArea
L0075  ldp      x19, x30, [sp, #0x30]
L0076  ldp      x21, x20, [sp, #0x20]
L0077  ldp      x23, x22, [sp, #0x10]
L0078  ldr      x24, [sp], #0x40
L0079  b        SmallGameEquipComposeMgr::RemoveFromNowEquipArea
L0080  bl       ext_00011

; 102187  SmallGameEquipComposeMgr::TryAddNewEquip(equipData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb07]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xde8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb07]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SmallGameEquipComposeMgr::RemoveFromSelectArea
L0015  ldr      x0, [x20, #0x38]
L0016  cbz      x0, L0043
L0017  adrp     x9, ext_00202
L0018  ldr      x9, [x9, #0xde8]
L0019  ldr      w10, [x0, #0x1c]
L0020  ldr      x8, [x0, #0x10]
L0021  ldr      x9, [x9]
L0022  add      w10, w10, #1
L0023  str      w10, [x0, #0x1c]
L0024  cbz      x8, L0043
L0025  ldrsw    x10, [x0, #0x18]
L0026  ldr      w11, [x8, #0x18]
L0027  cmp      w10, w11
L0028  b.hs     L0036
L0029  add      w9, w10, #1
L0030  add      x8, x8, x10, lsl #3
L0031  str      w9, [x0, #0x18]
L0032  str      x19, [x8, #0x20]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret
L0036  ldr      x8, [x9, #0x20]
L0037  mov      x1, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldr      x8, [x8, #0xc0]
L0040  ldr      x2, [x8, #0x70]
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        ext_00075
L0043  bl       ext_00011

; 102188  SmallGameEquipComposeMgr::ReRandomSelectAreaEquips()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xb08]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x148]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xde0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xde8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xdd8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00023
L0023  ldr      x0, [x0, #0x538]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0x548]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xb08]
L0030  ldr      w9, [x19, #0x44]
L0031  ldr      x8, [x19, #0x30]
L0032  add      w9, w9, #1
L0033  str      w9, [x19, #0x44]
L0034  cbz      x8, L0126
L0035  ldp      w2, w9, [x8, #0x18]
L0036  adrp     x20, ext_00202
L0037  ldr      x20, [x20, #0x148]
L0038  add      w9, w9, #1
L0039  cmp      w2, #1
L0040  stp      wzr, w9, [x8, #0x18]
L0041  b.lt     L0046
L0042  ldr      x0, [x8, #0x10]
L0043  mov      w1, wzr
L0044  mov      x3, xzr
L0045  bl       ext_00059
L0046  ldr      x0, [x20]
L0047  bl       ext_00030
L0048  cbz      x0, L0126
L0049  mov      x1, xzr
L0050  bl       SmallGameConfigMgr::GetCanRandomEquipIDs
L0051  ldr      w8, [x19, #0x20]
L0052  cmp      w8, #1
L0053  b.lt     L0116
L0054  adrp     x26, ext_00023
L0055  adrp     x27, ext_00202
L0056  adrp     x28, ext_00202
L0057  ldr      x26, [x26, #0x548]
L0058  ldr      x27, [x27, #0xde0]
L0059  ldr      x28, [x28, #0xde8]
L0060  mov      x20, x0
L0061  mov      w25, wzr
L0062  ldr      x8, [x19, #0x10]
L0063  cbz      x8, L0126
L0064  ldr      x8, [x8, #0x10]
L0065  cbz      x8, L0126
L0066  cbz      x20, L0126
L0067  ldr      x0, [x8, #0x30]
L0068  cbz      x0, L0126
L0069  ldr      w2, [x20, #0x18]
L0070  mov      w1, wzr
L0071  mov      x3, xzr
L0072  bl       TSRandom::Next
L0073  ldr      w23, [x19, #0x40]
L0074  ldr      x21, [x19, #0x30]
L0075  mov      w1, w0
L0076  mov      x0, x20
L0077  add      w8, w23, #1
L0078  str      w8, [x19, #0x40]
L0079  ldr      x2, [x26]
L0080  bl       ext_00193
L0081  ldr      x8, [x27]
L0082  mov      w24, w0
L0083  mov      x0, x8
L0084  bl       ext_00004
L0085  mov      w3, #1
L0086  mov      w1, w23
L0087  mov      w2, w24
L0088  mov      x22, x0
L0089  bl       GameCanSelectEquipData::.ctor
L0090  cbz      x21, L0126
L0091  ldr      w10, [x21, #0x1c]
L0092  ldr      x8, [x21, #0x10]
L0093  ldr      x9, [x28]
L0094  add      w10, w10, #1
L0095  str      w10, [x21, #0x1c]
L0096  cbz      x8, L0126
L0097  ldrsw    x10, [x21, #0x18]
L0098  ldr      w11, [x8, #0x18]
L0099  cmp      w10, w11
L0100  b.hs     L0106
L0101  add      w9, w10, #1
L0102  add      x8, x8, x10, lsl #3
L0103  str      w9, [x21, #0x18]
L0104  str      x22, [x8, #0x20]
L0105  b        L0112
L0106  ldr      x8, [x9, #0x20]
L0107  mov      x0, x21
L0108  mov      x1, x22
L0109  ldr      x8, [x8, #0xc0]
L0110  ldr      x2, [x8, #0x70]
L0111  bl       ext_00075
L0112  ldr      w8, [x19, #0x20]
L0113  add      w25, w25, #1
L0114  cmp      w25, w8
L0115  b.lt     L0062
L0116  mov      x0, x19
L0117  ldp      x19, x30, [sp, #0x50]
L0118  ldp      x21, x20, [sp, #0x40]
L0119  ldp      x23, x22, [sp, #0x30]
L0120  ldp      x25, x24, [sp, #0x20]
L0121  ldp      x27, x26, [sp, #0x10]
L0122  mov      w1, #1
L0123  mov      w2, wzr
L0124  ldr      x28, [sp], #0x60
L0125  b        SmallGameEquipComposeMgr::AfterMapDataChange
L0126  bl       ext_00011

; 102189  SmallGameEquipComposeMgr::RemoveFromSelectArea(equipData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb09]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xe28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xe08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xe10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xb09]
L0019  ldr      x0, [x20, #0x30]
L0020  cbz      x0, L0046
L0021  ldr      w8, [x0, #0x18]
L0022  subs     w21, w8, #1
L0023  b.mi     L0047
L0024  adrp     x22, ext_00202
L0025  adrp     x23, ext_00202
L0026  ldr      x22, [x22, #0xe10]
L0027  ldr      x23, [x23, #0xe28]
L0028  ldr      x2, [x22]
L0029  mov      w1, w21
L0030  bl       ext_00039
L0031  cbz      x0, L0046
L0032  cbz      x19, L0046
L0033  ldr      w8, [x0, #0x10]
L0034  ldr      w9, [x19, #0x10]
L0035  cmp      w8, w9
L0036  b.ne     L0042
L0037  ldr      x0, [x20, #0x30]
L0038  cbz      x0, L0046
L0039  ldr      x2, [x23]
L0040  mov      w1, w21
L0041  bl       ext_00086
L0042  subs     w21, w21, #1
L0043  b.mi     L0047
L0044  ldr      x0, [x20, #0x30]
L0045  cbnz     x0, L0028
L0046  bl       ext_00011
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldp      x23, x22, [sp], #0x30
L0050  ret

; 102190  SmallGameEquipComposeMgr::RemoveMapStatusByGID(equipGID)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x11, [x0, #0x28]
L0002  cbz      x11, L0022
L0003  ldr      w8, [x11, #0x18]
L0004  lsl      x9, x8, #0x20
L0005  cmp      x9, #1
L0006  b.lt     L0019
L0007  mov      x9, xzr
L0008  sxtw     x10, w8
L0009  add      x11, x11, #0x20
L0010  cmp      x9, x8
L0011  b.hs     L0021
L0012  ldr      w12, [x11, x9, lsl #2]
L0013  cmp      w12, w1
L0014  b.ne     L0016
L0015  str      wzr, [x11, x9, lsl #2]
L0016  add      x9, x9, #1
L0017  cmp      x9, x10
L0018  b.lt     L0010
L0019  ldr      x30, [sp], #0x10
L0020  ret
L0021  bl       ext_00012
L0022  bl       ext_00011

; 102191  SmallGameEquipComposeMgr::AddToSelectAreaEquipData(equipData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb0a]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xde8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xb0a]
L0012  mov      x0, x20
L0013  mov      x1, x19
L0014  bl       SmallGameEquipComposeMgr::RemoveFromNowEquipArea
L0015  ldr      x0, [x20, #0x30]
L0016  cbz      x0, L0043
L0017  adrp     x9, ext_00202
L0018  ldr      x9, [x9, #0xde8]
L0019  ldr      w10, [x0, #0x1c]
L0020  ldr      x8, [x0, #0x10]
L0021  ldr      x9, [x9]
L0022  add      w10, w10, #1
L0023  str      w10, [x0, #0x1c]
L0024  cbz      x8, L0043
L0025  ldrsw    x10, [x0, #0x18]
L0026  ldr      w11, [x8, #0x18]
L0027  cmp      w10, w11
L0028  b.hs     L0036
L0029  add      w9, w10, #1
L0030  add      x8, x8, x10, lsl #3
L0031  str      w9, [x0, #0x18]
L0032  str      x19, [x8, #0x20]
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldp      x21, x20, [sp], #0x20
L0035  ret
L0036  ldr      x8, [x9, #0x20]
L0037  mov      x1, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  ldr      x8, [x8, #0xc0]
L0040  ldr      x2, [x8, #0x70]
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        ext_00075
L0043  bl       ext_00011

; 102192  SmallGameEquipComposeMgr::RemoveFromNowEquipArea(equipData)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb0b]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xe28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xe08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xe10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xb0b]
L0019  ldr      x0, [x20, #0x38]
L0020  cbz      x0, L0054
L0021  ldr      w8, [x0, #0x18]
L0022  subs     w21, w8, #1
L0023  b.mi     L0047
L0024  adrp     x22, ext_00202
L0025  adrp     x23, ext_00202
L0026  ldr      x22, [x22, #0xe10]
L0027  ldr      x23, [x23, #0xe28]
L0028  ldr      x2, [x22]
L0029  mov      w1, w21
L0030  bl       ext_00039
L0031  cbz      x0, L0054
L0032  cbz      x19, L0054
L0033  ldr      w8, [x0, #0x10]
L0034  ldr      w9, [x19, #0x10]
L0035  cmp      w8, w9
L0036  b.ne     L0042
L0037  ldr      x0, [x20, #0x38]
L0038  cbz      x0, L0054
L0039  ldr      x2, [x23]
L0040  mov      w1, w21
L0041  bl       ext_00086
L0042  subs     w21, w21, #1
L0043  b.mi     L0048
L0044  ldr      x0, [x20, #0x38]
L0045  cbnz     x0, L0028
L0046  b        L0054
L0047  cbz      x19, L0054
L0048  ldr      w1, [x19, #0x10]
L0049  mov      x0, x20
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldp      x23, x22, [sp], #0x30
L0053  b        SmallGameEquipComposeMgr::RemoveMapStatusByGID
L0054  bl       ext_00011

; 102193  SmallGameEquipComposeMgr::GetSmallGameEquipLeftCD(equipGid)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb0c]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xe08]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xe10]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xb0c]
L0019  ldr      x0, [x20, #0x38]
L0020  cbz      x0, L0061
L0021  adrp     x22, ext_00202
L0022  adrp     x23, ext_00001
L0023  ldr      x22, [x22, #0xe10]
L0024  ldr      x23, [x23, #0x698]
L0025  mov      w21, wzr
L0026  ldr      w8, [x0, #0x18]
L0027  cmp      w21, w8
L0028  b.ge     L0040
L0029  ldr      x2, [x22]
L0030  mov      w1, w21
L0031  bl       ext_00039
L0032  cbz      x0, L0061
L0033  ldr      w8, [x0, #0x10]
L0034  cmp      w8, w19
L0035  b.eq     L0050
L0036  ldr      x0, [x20, #0x38]
L0037  add      w21, w21, #1
L0038  cbnz     x0, L0026
L0039  b        L0061
L0040  ldr      x0, [x23]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  ldp      x19, x30, [sp, #0x20]
L0045  ldp      x21, x20, [sp, #0x10]
L0046  mov      w0, wzr
L0047  mov      x1, xzr
L0048  ldp      x23, x22, [sp], #0x30
L0049  b        FP::op_Implicit
L0050  ldr      x0, [x20, #0x38]
L0051  cbz      x0, L0061
L0052  ldr      x2, [x22]
L0053  mov      w1, w21
L0054  bl       ext_00039
L0055  cbz      x0, L0061
L0056  ldr      x0, [x0, #0x20]
L0057  ldp      x19, x30, [sp, #0x20]
L0058  ldp      x21, x20, [sp, #0x10]
L0059  ldp      x23, x22, [sp], #0x30
L0060  ret
L0061  bl       ext_00011
