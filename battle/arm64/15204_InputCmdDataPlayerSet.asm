; 102357  InputCmdDataPlayerSet::.ctor(playerID)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00184
L0006  adrp     x21, ext_00184
L0007  adrp     x22, ext_00184
L0008  ldrb     w8, [x23, #0xb61]
L0009  ldr      x24, [x24, #0x340]
L0010  ldr      x21, [x21, #0x348]
L0011  ldr      x22, [x22, #0x350]
L0012  mov      w19, w1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x348]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x340]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0x350]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x23, #0xb61]
L0026  ldr      x0, [x24]
L0027  bl       ext_00004
L0028  ldr      x1, [x21]
L0029  mov      x21, x0
L0030  bl       ext_00055
L0031  str      x21, [x20, #0x18]
L0032  ldr      x0, [x22]
L0033  bl       ext_00004
L0034  mov      x1, xzr
L0035  mov      x21, x0
L0036  bl       ext_00523
L0037  mov      x0, x20
L0038  mov      x1, xzr
L0039  str      x21, [x20, #0x38]
L0040  bl       ext_00015
L0041  str      w19, [x20, #0x10]
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  ldr      x24, [sp], #0x40
L0046  ret

; 102358  InputCmdDataPlayerSet::PopFrameData(frameId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb62]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x300]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x308]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x310]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xb62]
L0018  ldr      x0, [x19, #0x18]
L0019  cbz      x0, L0052
L0020  ldr      w8, [x0, #0x18]
L0021  cmp      w8, #1
L0022  b.lt     L0032
L0023  adrp     x21, ext_00184
L0024  ldr      x21, [x21, #0x310]
L0025  mov      w1, wzr
L0026  ldr      x2, [x21]
L0027  bl       ext_00039
L0028  cbz      x0, L0052
L0029  ldr      w8, [x0, #0x10]
L0030  cmp      w8, w20
L0031  b.ls     L0034
L0032  mov      x19, xzr
L0033  b        L0048
L0034  ldr      x0, [x19, #0x18]
L0035  cbz      x0, L0052
L0036  ldr      x2, [x21]
L0037  mov      w1, wzr
L0038  bl       ext_00039
L0039  ldr      x8, [x19, #0x18]
L0040  cbz      x8, L0052
L0041  adrp     x9, ext_00184
L0042  ldr      x9, [x9, #0x300]
L0043  mov      x19, x0
L0044  mov      x0, x8
L0045  mov      w1, wzr
L0046  ldr      x2, [x9]
L0047  bl       ext_00086
L0048  mov      x0, x19
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  bl       ext_00011

; 102359  InputCmdDataPlayerSet::BeginFrameInput(frame)
L0000  str      w1, [x0, #0x28]
L0001  str      xzr, [x0, #0x30]
L0002  ret

; 102360  InputCmdDataPlayerSet::AddCmd(cmdRun)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb63]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x358]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x360]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x368]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xb63]
L0019  ldr      x8, [x19, #0x30]
L0020  cbnz     x8, L0054
L0021  adrp     x8, ext_00184
L0022  ldr      x8, [x8, #0x360]
L0023  ldr      w22, [x19, #0x28]
L0024  ldr      x0, [x8]
L0025  bl       ext_00004
L0026  mov      w1, w22
L0027  mov      x21, x0
L0028  bl       InputCmdFrameData::.ctor
L0029  ldr      x0, [x19, #0x18]
L0030  str      x21, [x19, #0x30]
L0031  cbz      x0, L0074
L0032  adrp     x9, ext_00184
L0033  ldr      x9, [x9, #0x368]
L0034  ldr      w10, [x0, #0x1c]
L0035  ldr      x8, [x0, #0x10]
L0036  ldr      x9, [x9]
L0037  add      w10, w10, #1
L0038  str      w10, [x0, #0x1c]
L0039  cbz      x8, L0074
L0040  ldrsw    x10, [x0, #0x18]
L0041  ldr      w11, [x8, #0x18]
L0042  cmp      w10, w11
L0043  b.hs     L0049
L0044  add      w9, w10, #1
L0045  add      x8, x8, x10, lsl #3
L0046  str      w9, [x0, #0x18]
L0047  str      x21, [x8, #0x20]
L0048  b        L0054
L0049  ldr      x8, [x9, #0x20]
L0050  mov      x1, x21
L0051  ldr      x8, [x8, #0xc0]
L0052  ldr      x2, [x8, #0x70]
L0053  bl       ext_00075
L0054  adrp     x8, ext_00184
L0055  ldr      x8, [x8, #0x358]
L0056  ldr      x0, [x8]
L0057  bl       ext_00004
L0058  mov      x1, xzr
L0059  mov      x21, x0
L0060  bl       BattleFrameCmd::.ctor
L0061  cbz      x20, L0074
L0062  ldr      x8, [x20]
L0063  mov      x0, x20
L0064  mov      x1, x21
L0065  ldp      x9, x2, [x8, #0x1b8]
L0066  blr      x9
L0067  ldr      x0, [x19, #0x30]
L0068  cbz      x0, L0074
L0069  mov      x1, x21
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  ldr      x22, [sp], #0x30
L0073  b        InputCmdFrameData::AddCmd
L0074  bl       ext_00011

; 102361  InputCmdDataPlayerSet::EndFrameInput()
L0000  str      wzr, [x0, #0x28]
L0001  str      xzr, [x0, #0x30]
L0002  ret

; 102362  InputCmdDataPlayerSet::GetCurrStepInputData(frameId, onePlayerData)
L0000  sub      sp, sp, #0x60
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0xb64]
L0008  mov      x19, x2
L0009  mov      w21, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0044
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0x498]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x370]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x408]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00018
L0022  ldr      x0, [x0, #0xbf0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00184
L0025  ldr      x0, [x0, #0x2e8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x308]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x310]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00184
L0034  ldr      x0, [x0, #0x2f0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00018
L0037  ldr      x0, [x0, #0xb58]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00184
L0040  ldr      x0, [x0, #0x378]
L0041  bl       ext_00002
L0042  mov      w8, #1
L0043  strb     w8, [x22, #0xb64]
L0044  cbz      x19, L0187
L0045  ldr      w8, [x20, #0x10]
L0046  str      w8, [x19, #0x10]
L0047  ldr      x0, [x20, #0x18]
L0048  cbz      x0, L0187
L0049  ldr      w8, [x0, #0x18]
L0050  subs     w1, w8, #1
L0051  b.lt     L0072
L0052  adrp     x8, ext_00184
L0053  ldr      x8, [x8, #0x310]
L0054  ldr      x2, [x8]
L0055  bl       ext_00039
L0056  cbz      x0, L0072
L0057  ldr      w8, [x0, #0x10]
L0058  mov      x20, x0
L0059  cmp      w8, w21
L0060  b.ne     L0072
L0061  ldr      x0, [x20, #0x18]
L0062  cbz      x0, L0081
L0063  ldr      x8, [x19, #0x18]
L0064  cbz      x8, L0187
L0065  ldr      w9, [x8, #0x18]
L0066  cbz      w9, L0188
L0067  add      x1, x8, #0x20
L0068  mov      x2, xzr
L0069  bl       BattleFrameCmd::CopyTo
L0070  mov      w24, #1
L0071  b        L0082
L0072  mov      w24, wzr
L0073  str      w24, [x19, #0x14]
L0074  ldp      x19, x30, [sp, #0x50]
L0075  ldp      x21, x20, [sp, #0x40]
L0076  ldp      x23, x22, [sp, #0x30]
L0077  ldp      x25, x24, [sp, #0x20]
L0078  ldp      x27, x26, [sp, #0x10]
L0079  add      sp, sp, #0x60
L0080  ret
L0081  mov      w24, wzr
L0082  ldr      x0, [x20, #0x20]
L0083  cbz      x0, L0187
L0084  ldr      x8, [x19, #0x18]
L0085  cbz      x8, L0187
L0086  ldr      w9, [x0, #0x18]
L0087  ldr      w8, [x8, #0x18]
L0088  add      w9, w9, w24
L0089  cmp      w9, w8
L0090  b.le     L0149
L0091  adrp     x8, ext_00018
L0092  ldr      x8, [x8, #0xb58]
L0093  mov      w1, #2
L0094  ldr      x0, [x8]
L0095  bl       ext_00007
L0096  ldr      x8, [x19, #0x18]
L0097  cbz      x8, L0187
L0098  adrp     x23, ext_00018
L0099  ldr      x23, [x23, #0xbf0]
L0100  mov      x21, x0
L0101  ldr      x8, [x8, #0x18]
L0102  add      x1, sp, #0xc
L0103  ldr      x0, [x23]
L0104  str      w8, [sp, #0xc]
L0105  bl       ext_00040
L0106  cbz      x21, L0187
L0107  mov      x22, x0
L0108  cbz      x0, L0114
L0109  ldr      x8, [x21]
L0110  mov      x0, x22
L0111  ldr      x1, [x8, #0x40]
L0112  bl       ext_00019
L0113  cbz      x0, L0189
L0114  ldr      w8, [x21, #0x18]
L0115  cbz      w8, L0188
L0116  str      x22, [x21, #0x20]
L0117  ldr      x8, [x20, #0x20]
L0118  cbz      x8, L0187
L0119  ldr      w8, [x8, #0x18]
L0120  ldr      x0, [x23]
L0121  add      x1, sp, #8
L0122  str      w8, [sp, #8]
L0123  bl       ext_00040
L0124  mov      x22, x0
L0125  cbz      x0, L0131
L0126  ldr      x8, [x21]
L0127  mov      x0, x22
L0128  ldr      x1, [x8, #0x40]
L0129  bl       ext_00019
L0130  cbz      x0, L0189
L0131  ldr      w8, [x21, #0x18]
L0132  cmp      w8, #1
L0133  b.ls     L0188
L0134  adrp     x8, ext_00023
L0135  ldr      x8, [x8, #0x498]
L0136  str      x22, [x21, #0x28]
L0137  adrp     x22, ext_00184
L0138  ldr      x0, [x8]
L0139  ldr      w8, [x0, #0xe0]
L0140  ldr      x22, [x22, #0x378]
L0141  cbnz     w8, L0143
L0142  bl       ext_00016
L0143  ldr      x0, [x22]
L0144  mov      x1, x21
L0145  mov      x2, xzr
L0146  bl       ext_00262
L0147  ldr      x0, [x20, #0x20]
L0148  cbz      x0, L0187
L0149  adrp     x25, ext_00184
L0150  adrp     x26, ext_00202
L0151  adrp     x27, ext_00184
L0152  ldr      x25, [x25, #0x2f0]
L0153  ldr      x26, [x26, #0x408]
L0154  ldr      x27, [x27, #0x370]
L0155  mov      w21, wzr
L0156  ldr      w8, [x0, #0x18]
L0157  cmp      w21, w8
L0158  b.ge     L0073
L0159  ldr      x8, [x19, #0x18]
L0160  cbz      x8, L0187
L0161  ldr      w8, [x8, #0x18]
L0162  cmp      w24, w8
L0163  b.ge     L0073
L0164  ldr      x2, [x25]
L0165  mov      w1, w21
L0166  bl       ext_00039
L0167  ldr      x8, [x19, #0x18]
L0168  cbz      x8, L0187
L0169  ldr      w9, [x8, #0x18]
L0170  cmp      w24, w9
L0171  b.hs     L0188
L0172  mov      x22, x0
L0173  ldr      x0, [x26]
L0174  add      x8, x8, x24, lsl #3
L0175  ldr      x23, [x8, #0x20]
L0176  ldr      w9, [x0, #0xe0]
L0177  cbnz     w9, L0179
L0178  bl       ext_00016
L0179  ldr      x2, [x27]
L0180  mov      x0, x22
L0181  mov      x1, x23
L0182  bl       ext_00450
L0183  ldr      x0, [x20, #0x20]
L0184  add      w21, w21, #1
L0185  add      x24, x24, #1
L0186  cbnz     x0, L0156
L0187  bl       ext_00011
L0188  bl       ext_00012
L0189  bl       ext_00020
L0190  mov      x1, xzr
L0191  bl       ext_00021

; 102363  InputCmdDataPlayerSet::ToSerializeData(onePlayerData, writeBuff, otherCmdCnt, shootPointCmdCnt)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0xb65]
L0008  mov      x21, x4
L0009  mov      x23, x3
L0010  mov      x20, x2
L0011  mov      x19, x1
L0012  mov      x22, x0
L0013  tbnz     w8, #0, L0046
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x380]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x388]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x390]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x398]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0x2e8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0x308]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00184
L0033  ldr      x0, [x0, #0x310]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00184
L0036  ldr      x0, [x0, #0x2f0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00184
L0039  ldr      x0, [x0, #0x318]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00184
L0042  ldr      x0, [x0, #0x350]
L0043  bl       ext_00002
L0044  mov      w8, #1
L0045  strb     w8, [x24, #0xb65]
L0046  cbz      x19, L0187
L0047  str      wzr, [x19, #0x14]
L0048  ldr      w8, [x22, #0x10]
L0049  str      w8, [x19, #0x10]
L0050  str      wzr, [x23]
L0051  str      wzr, [x21]
L0052  ldr      x24, [x22, #0x18]
L0053  cbz      x24, L0187
L0054  ldr      w8, [x24, #0x18]
L0055  cmp      w8, #1
L0056  b.lt     L0105
L0057  adrp     x28, ext_00184
L0058  adrp     x29, ext_00184
L0059  ldr      x28, [x28, #0x310]
L0060  ldr      x29, [x29, #0x2f0]
L0061  mov      w25, wzr
L0062  ldr      x2, [x28]
L0063  mov      x0, x24
L0064  mov      w1, w25
L0065  bl       ext_00039
L0066  cbz      x0, L0187
L0067  mov      x26, x0
L0068  ldr      x0, [x0, #0x20]
L0069  cbz      x0, L0187
L0070  mov      w27, wzr
L0071  ldr      w8, [x0, #0x18]
L0072  cmp      w27, w8
L0073  b.ge     L0101
L0074  ldr      x2, [x29]
L0075  mov      w1, w27
L0076  bl       ext_00039
L0077  ldrsw    x8, [x19, #0x14]
L0078  ldr      x9, [x19, #0x18]
L0079  add      w10, w8, #1
L0080  str      w10, [x19, #0x14]
L0081  cbz      x9, L0187
L0082  ldr      w10, [x9, #0x18]
L0083  cmp      w8, w10
L0084  b.hs     L0188
L0085  add      x8, x9, x8, lsl #3
L0086  ldr      x8, [x8, #0x20]
L0087  cbz      x8, L0187
L0088  ldr      w9, [x26, #0x10]
L0089  str      w9, [x8, #0x10]
L0090  cbz      x0, L0187
L0091  add      x1, x8, #0x18
L0092  mov      x2, xzr
L0093  bl       BattleFrameCmd::CopyTo
L0094  ldr      w8, [x23]
L0095  add      w27, w27, #1
L0096  add      w8, w8, #1
L0097  str      w8, [x23]
L0098  ldr      x0, [x26, #0x20]
L0099  cbnz     x0, L0071
L0100  b        L0187
L0101  ldr      w8, [x24, #0x18]
L0102  add      w25, w25, #1
L0103  cmp      w25, w8
L0104  b.lt     L0062
L0105  cbz      x20, L0187
L0106  adrp     x8, ext_00184
L0107  ldr      x8, [x8, #0x318]
L0108  adrp     x26, ext_00184
L0109  ldr      x26, [x26, #0x380]
L0110  adrp     x27, ext_00184
L0111  ldr      x0, [x8]
L0112  adrp     x28, ext_00184
L0113  adrp     x29, ext_00184
L0114  ldr      w24, [x20, #0x18]
L0115  ldr      x27, [x27, #0x390]
L0116  ldr      x28, [x28, #0x388]
L0117  ldr      x29, [x29, #0x398]
L0118  bl       ext_00004
L0119  mov      x1, xzr
L0120  mov      x23, x0
L0121  bl       ext_00351
L0122  mov      x0, x19
L0123  mov      x1, x20
L0124  mov      w2, wzr
L0125  mov      x3, x23
L0126  mov      x4, xzr
L0127  bl       InputFrameOnePlayerData::pack
L0128  ldr      x0, [x26]
L0129  ldr      x25, [x19, #0x20]
L0130  bl       ext_00004
L0131  ldr      x2, [x27]
L0132  mov      x1, x22
L0133  mov      x3, xzr
L0134  mov      x26, x0
L0135  bl       ext_00524
L0136  ldr      x0, [x28]
L0137  bl       ext_00004
L0138  ldr      x2, [x29]
L0139  mov      x1, x22
L0140  mov      x3, xzr
L0141  mov      x27, x0
L0142  bl       ext_00525
L0143  mov      x0, x22
L0144  mov      x1, x25
L0145  mov      x2, x20
L0146  mov      x3, x23
L0147  mov      x4, x26
L0148  mov      x5, x27
L0149  bl       InputCmdDataPlayerSet::SerializePersistentData
L0150  mov      w8, w0
L0151  mov      w0, wzr
L0152  tbz      w8, #0, L0180
L0153  ldr      x8, [x19, #0x20]
L0154  cbz      x8, L0187
L0155  ldr      w8, [x8, #0x10]
L0156  adrp     x9, ext_00184
L0157  ldr      x9, [x9, #0x350]
L0158  str      w8, [x21]
L0159  ldr      x21, [x20, #0x10]
L0160  ldr      x0, [x9]
L0161  ldr      w22, [x20, #0x1c]
L0162  bl       ext_00004
L0163  mov      x1, x21
L0164  mov      w2, w22
L0165  mov      x3, xzr
L0166  mov      x20, x0
L0167  bl       ext_00526
L0168  cbz      x20, L0187
L0169  mov      x0, x20
L0170  mov      w1, w24
L0171  mov      x2, xzr
L0172  bl       ext_00527
L0173  mov      x0, x19
L0174  mov      x1, x20
L0175  mov      w2, wzr
L0176  mov      x3, x23
L0177  mov      x4, xzr
L0178  bl       InputFrameOnePlayerData::pack
L0179  mov      w0, #1
L0180  ldp      x29, x30, [sp, #0x50]
L0181  ldp      x20, x19, [sp, #0x40]
L0182  ldp      x22, x21, [sp, #0x30]
L0183  ldp      x24, x23, [sp, #0x20]
L0184  ldp      x26, x25, [sp, #0x10]
L0185  ldp      x28, x27, [sp], #0x60
L0186  ret
L0187  bl       ext_00011
L0188  bl       ext_00012

; 102364  InputCmdDataPlayerSet::SerializePersistentData(frameHead, writeBuff, pbStack, funcGetCmd, funcSerializeCmd)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x22, ext_00000
L0008  ldrb     w8, [x22, #0xb66]
L0009  mov      x23, x5
L0010  mov      x24, x4
L0011  mov      x21, x3
L0012  mov      x20, x2
L0013  mov      x19, x1
L0014  str      x0, [sp, #0x10]
L0015  tbnz     w8, #0, L0027
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x3a0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x308]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x310]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x22, #0xb66]
L0027  str      wzr, [sp, #0x1c]
L0028  cbz      x20, L0134
L0029  adrp     x8, ext_00184
L0030  ldr      x8, [x8, #0x3a0]
L0031  ldr      w9, [x20, #0x18]
L0032  ldr      x0, [x8]
L0033  str      w9, [sp, #0xc]
L0034  bl       ext_00004
L0035  mov      x1, xzr
L0036  mov      x25, x0
L0037  bl       InputPersistentFrameNode::.ctor
L0038  str      wzr, [sp, #0x1c]
L0039  cbz      x19, L0134
L0040  ldr      x8, [sp, #0x10]
L0041  str      wzr, [x19, #0x10]
L0042  ldr      x26, [x8, #0x18]
L0043  cbz      x26, L0134
L0044  ldr      w8, [x26, #0x18]
L0045  cmp      w8, #1
L0046  b.lt     L0108
L0047  adrp     x22, ext_00184
L0048  ldr      x22, [x22, #0x310]
L0049  mov      w27, wzr
L0050  ldr      x2, [x22]
L0051  mov      x0, x26
L0052  mov      w1, w27
L0053  bl       ext_00039
L0054  cbz      x24, L0134
L0055  mov      x29, x0
L0056  ldr      x8, [x24, #0x18]
L0057  ldr      x0, [x24, #0x40]
L0058  ldr      x2, [x24, #0x28]
L0059  mov      x1, x29
L0060  blr      x8
L0061  cbz      x0, L0104
L0062  cbz      x25, L0134
L0063  ldrh     w8, [x25, #0x14]
L0064  mov      x28, x0
L0065  cbz      w8, L0079
L0066  cbz      x29, L0134
L0067  mov      w9, #0xffff
L0068  cmp      w8, w9
L0069  b.eq     L0081
L0070  ldr      w9, [x25, #0x10]
L0071  ldr      w10, [x29, #0x10]
L0072  add      w9, w9, w8
L0073  cmp      w9, w10
L0074  b.lo     L0081
L0075  add      w8, w8, #1
L0076  strh     w8, [x25, #0x14]
L0077  cbnz     x23, L0097
L0078  b        L0134
L0079  cbnz     x29, L0089
L0080  b        L0134
L0081  ldr      w3, [sp, #0x1c]
L0082  ldr      x0, [sp, #0x10]
L0083  mov      x1, x19
L0084  mov      x2, x25
L0085  mov      x4, x20
L0086  mov      x5, x21
L0087  bl       InputCmdDataPlayerSet::FlushBuff
L0088  tbz      w0, #0, L0125
L0089  ldr      w2, [x29, #0x10]
L0090  add      x5, sp, #0x1c
L0091  mov      x1, x25
L0092  mov      x3, x20
L0093  mov      x4, x21
L0094  bl       InputCmdDataPlayerSet::BeginNewNode
L0095  tbz      w0, #0, L0125
L0096  cbz      x23, L0134
L0097  ldr      x8, [x23, #0x18]
L0098  ldr      x0, [x23, #0x40]
L0099  ldr      x3, [x23, #0x28]
L0100  mov      x1, x28
L0101  mov      x2, x20
L0102  blr      x8
L0103  tbz      w0, #0, L0125
L0104  ldr      w8, [x26, #0x18]
L0105  add      w27, w27, #1
L0106  cmp      w27, w8
L0107  b.lt     L0050
L0108  cbz      x25, L0134
L0109  ldrh     w8, [x25, #0x14]
L0110  cbz      w8, L0119
L0111  ldr      w3, [sp, #0x1c]
L0112  ldr      x0, [sp, #0x10]
L0113  mov      x1, x19
L0114  mov      x2, x25
L0115  mov      x4, x20
L0116  mov      x5, x21
L0117  bl       InputCmdDataPlayerSet::FlushBuff
L0118  tbz      w0, #0, L0125
L0119  ldr      w8, [x20, #0x18]
L0120  ldr      w9, [sp, #0xc]
L0121  mov      w0, #1
L0122  sub      w8, w8, w9
L0123  str      w8, [x19, #0x14]
L0124  b        L0126
L0125  mov      w0, wzr
L0126  ldp      x29, x30, [sp, #0x70]
L0127  ldp      x20, x19, [sp, #0x60]
L0128  ldp      x22, x21, [sp, #0x50]
L0129  ldp      x24, x23, [sp, #0x40]
L0130  ldp      x26, x25, [sp, #0x30]
L0131  ldp      x28, x27, [sp, #0x20]
L0132  add      sp, sp, #0x80
L0133  ret
L0134  bl       ext_00011

; 102365  InputCmdDataPlayerSet::GetTouchScreenCmd(frameData)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      x0, [x1, #0x18]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 102366  InputCmdDataPlayerSet::SerializeTouchScreenCmd(cmdData, writeBuff)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0030
L0003  ldr      x8, [x1, #0x18]
L0004  mov      x20, x1
L0005  cbz      x8, L0030
L0006  ldr      x8, [x8, #0x40]
L0007  cbz      x8, L0030
L0008  mov      x19, x2
L0009  cbz      x2, L0030
L0010  ldrh     w1, [x8, #0x10]
L0011  mov      x0, x19
L0012  mov      x2, xzr
L0013  bl       ext_00528
L0014  cbz      w0, L0017
L0015  mov      w0, wzr
L0016  b        L0027
L0017  ldr      x8, [x20, #0x18]
L0018  cbz      x8, L0030
L0019  ldr      x8, [x8, #0x40]
L0020  cbz      x8, L0030
L0021  ldrh     w1, [x8, #0x12]
L0022  mov      x0, x19
L0023  mov      x2, xzr
L0024  bl       ext_00528
L0025  cmp      w0, #0
L0026  cset     w0, eq
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011

; 102367  InputCmdDataPlayerSet::BeginNewNode(currNode, frameId, writeBuff, stack, nodePos)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0018
L0002  mov      x0, x1
L0003  mov      w8, #1
L0004  strh     w8, [x1, #0x14]
L0005  str      w2, [x1, #0x10]
L0006  cbz      x3, L0018
L0007  ldr      w8, [x3, #0x18]
L0008  mov      x1, x3
L0009  mov      w2, wzr
L0010  mov      x3, x4
L0011  mov      x4, xzr
L0012  str      w8, [x5]
L0013  bl       InputPersistentFrameNode::pack
L0014  cmp      w0, #0
L0015  cset     w0, eq
L0016  ldr      x30, [sp], #0x10
L0017  ret
L0018  bl       ext_00011

; 102368  InputCmdDataPlayerSet::FlushBuff(head, node, nodePos, writeBuff, stack)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0036
L0004  ldr      w8, [x1, #0x10]
L0005  add      w8, w8, #1
L0006  str      w8, [x1, #0x10]
L0007  cbz      x4, L0036
L0008  mov      x21, x0
L0009  ldr      x0, [x0, #0x38]
L0010  cbz      x0, L0036
L0011  mov      x20, x2
L0012  ldr      w2, [x4, #0x1c]
L0013  ldr      x1, [x4, #0x10]
L0014  mov      w22, w3
L0015  mov      x3, xzr
L0016  mov      x19, x5
L0017  bl       ext_00529
L0018  ldr      x0, [x21, #0x38]
L0019  cbz      x0, L0036
L0020  mov      w1, w22
L0021  mov      x2, xzr
L0022  bl       ext_00527
L0023  cbz      x20, L0036
L0024  ldr      x1, [x21, #0x38]
L0025  mov      x0, x20
L0026  mov      w2, wzr
L0027  mov      x3, x19
L0028  mov      x4, xzr
L0029  bl       InputPersistentFrameNode::pack
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  cmp      w0, #0
L0033  cset     w0, eq
L0034  ldr      x22, [sp], #0x30
L0035  ret
L0036  bl       ext_00011
