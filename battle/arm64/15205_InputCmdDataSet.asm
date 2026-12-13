; 102369  InputCmdDataSet::get_TotalRunFrameCount()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 102370  InputCmdDataSet::set_TotalRunFrameCount(value)
L0000  str      w1, [x0, #0x18]
L0001  ret

; 102371  InputCmdDataSet::BeginFrameInput(frame, playerID)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xb67]
L0007  mov      w21, w2
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x3a8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x3b0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x2e0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x2f8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xb67]
L0025  ldr      x0, [x19, #0x10]
L0026  str      w20, [x19, #0x1c]
L0027  cbz      x0, L0091
L0028  adrp     x26, ext_00184
L0029  adrp     x25, ext_00184
L0030  adrp     x24, ext_00184
L0031  ldr      x26, [x26, #0x2f8]
L0032  ldr      x25, [x25, #0x3a8]
L0033  ldr      x24, [x24, #0x3b0]
L0034  mov      w23, wzr
L0035  ldr      w8, [x0, #0x18]
L0036  cmp      w23, w8
L0037  b.ge     L0050
L0038  ldr      x2, [x26]
L0039  mov      w1, w23
L0040  bl       ext_00039
L0041  cbz      x0, L0091
L0042  ldr      w8, [x0, #0x10]
L0043  mov      x22, x0
L0044  cmp      w8, w21
L0045  b.eq     L0079
L0046  ldr      x0, [x19, #0x10]
L0047  add      w23, w23, #1
L0048  cbnz     x0, L0035
L0049  b        L0091
L0050  ldr      x0, [x25]
L0051  bl       ext_00004
L0052  mov      w1, w21
L0053  mov      x2, xzr
L0054  mov      x22, x0
L0055  bl       InputCmdDataPlayerSet::.ctor
L0056  ldr      x0, [x19, #0x10]
L0057  cbz      x0, L0091
L0058  ldr      w10, [x0, #0x1c]
L0059  ldr      x8, [x0, #0x10]
L0060  ldr      x9, [x24]
L0061  add      w10, w10, #1
L0062  str      w10, [x0, #0x1c]
L0063  cbz      x8, L0091
L0064  ldrsw    x10, [x0, #0x18]
L0065  ldr      w11, [x8, #0x18]
L0066  cmp      w10, w11
L0067  b.hs     L0074
L0068  add      w9, w10, #1
L0069  add      x8, x8, x10, lsl #3
L0070  str      w9, [x0, #0x18]
L0071  str      x22, [x8, #0x20]
L0072  cbnz     x22, L0080
L0073  b        L0091
L0074  ldr      x8, [x9, #0x20]
L0075  mov      x1, x22
L0076  ldr      x8, [x8, #0xc0]
L0077  ldr      x2, [x8, #0x70]
L0078  bl       ext_00075
L0079  cbz      x22, L0091
L0080  mov      x0, x22
L0081  mov      w1, w20
L0082  mov      x2, xzr
L0083  bl       InputCmdDataPlayerSet::BeginFrameInput
L0084  str      x22, [x19, #0x20]
L0085  ldp      x19, x30, [sp, #0x40]
L0086  ldp      x21, x20, [sp, #0x30]
L0087  ldp      x23, x22, [sp, #0x20]
L0088  ldp      x25, x24, [sp, #0x10]
L0089  ldr      x26, [sp], #0x50
L0090  ret
L0091  bl       ext_00011

; 102372  InputCmdDataSet::AddCmd(cmdRun)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x20]
L0002  cbz      x0, L0006
L0003  mov      x2, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        InputCmdDataPlayerSet::AddCmd
L0006  bl       ext_00011

; 102373  InputCmdDataSet::EndFrameInput()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x20]
L0003  cbz      x0, L0009
L0004  mov      x1, xzr
L0005  bl       InputCmdDataPlayerSet::EndFrameInput
L0006  str      xzr, [x19, #0x20]
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 102374  InputCmdDataSet::GetCurrStepSerilizeData(frameId, writeBuff)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xb68]
L0006  mov      x19, x2
L0007  mov      w20, w1
L0008  mov      x21, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0x2e0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x2f8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x318]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x22, #0xb68]
L0021  ldr      x22, [x21, #0x28]
L0022  cbz      x22, L0052
L0023  ldr      w8, [x21, #0x1c]
L0024  str      w8, [x22, #0x10]
L0025  ldr      x0, [x21, #0x10]
L0026  cbz      x0, L0052
L0027  adrp     x25, ext_00184
L0028  adrp     x24, ext_00184
L0029  ldr      x25, [x25, #0x2f8]
L0030  ldr      x24, [x24, #0x318]
L0031  mov      x23, xzr
L0032  ldrsw    x8, [x0, #0x18]
L0033  cmp      x23, x8
L0034  b.ge     L0053
L0035  ldr      x2, [x25]
L0036  mov      w1, w23
L0037  bl       ext_00039
L0038  ldr      x8, [x22, #0x18]
L0039  cbz      x8, L0052
L0040  ldr      w9, [x8, #0x18]
L0041  cmp      x23, x9
L0042  b.hs     L0068
L0043  cbz      x0, L0052
L0044  add      x8, x8, x23, lsl #3
L0045  ldr      x2, [x8, #0x20]
L0046  mov      w1, w20
L0047  mov      x3, xzr
L0048  bl       InputCmdDataPlayerSet::GetCurrStepInputData
L0049  ldr      x0, [x21, #0x10]
L0050  add      x23, x23, #1
L0051  cbnz     x0, L0032
L0052  bl       ext_00011
L0053  strb     w8, [x22, #0x14]
L0054  ldr      x0, [x24]
L0055  bl       ext_00004
L0056  mov      x1, xzr
L0057  mov      x20, x0
L0058  bl       ext_00351
L0059  mov      x0, x22
L0060  mov      x1, x19
L0061  mov      x3, x20
L0062  ldp      x19, x30, [sp, #0x30]
L0063  ldp      x21, x20, [sp, #0x20]
L0064  ldp      x23, x22, [sp, #0x10]
L0065  mov      w2, wzr
L0066  ldp      x25, x24, [sp], #0x40
L0067  b        BattleStepFrameInputData::pack
L0068  bl       ext_00012

; 102375  InputCmdDataSet::ToSerilizeData(writeBuff)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x22, ext_00000
L0008  adrp     x21, ext_00184
L0009  ldrb     w8, [x22, #0xb69]
L0010  ldr      x21, [x21, #0x3b8]
L0011  mov      x19, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0043
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x498]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x3c0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x3b8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00018
L0024  ldr      x0, [x0, #0xbf0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0x2e0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00184
L0030  ldr      x0, [x0, #0x2f8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00018
L0033  ldr      x0, [x0, #0xb58]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00137
L0036  ldr      x0, [x0, #0x148]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00184
L0039  ldr      x0, [x0, #0x3c8]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x22, #0xb69]
L0043  ldr      x0, [x21]
L0044  str      xzr, [sp, #0x18]
L0045  bl       ext_00004
L0046  mov      x1, xzr
L0047  mov      x21, x0
L0048  bl       ext_00015
L0049  cbz      x21, L0107
L0050  mov      w8, #1
L0051  str      w8, [x21, #0x10]
L0052  ldr      x8, [x20, #0x10]
L0053  cbz      x8, L0107
L0054  ldr      w8, [x8, #0x18]
L0055  mov      x0, x21
L0056  mov      x1, x19
L0057  mov      w2, wzr
L0058  strb     w8, [x21, #0x18]
L0059  ldr      w8, [x20, #0x18]
L0060  str      w8, [x21, #0x14]
L0061  bl       InputFrameSaveData::pack
L0062  mov      w8, w0
L0063  mov      w0, wzr
L0064  cbnz     w8, L0192
L0065  ldr      x0, [x20, #0x10]
L0066  cbz      x0, L0107
L0067  adrp     x24, ext_00184
L0068  adrp     x26, ext_00184
L0069  adrp     x25, ext_00018
L0070  adrp     x29, ext_00137
L0071  ldr      x24, [x24, #0x2f8]
L0072  ldr      x26, [x26, #0x3c0]
L0073  ldr      x25, [x25, #0xb58]
L0074  ldr      x29, [x29, #0x148]
L0075  mov      w28, wzr
L0076  mov      w27, wzr
L0077  mov      w21, wzr
L0078  ldr      w8, [x0, #0x18]
L0079  cmp      w21, w8
L0080  b.ge     L0108
L0081  ldr      x2, [x24]
L0082  mov      w1, w21
L0083  bl       ext_00039
L0084  cbz      x0, L0107
L0085  ldr      x23, [x0, #0x20]
L0086  mov      x22, x0
L0087  cbnz     x23, L0093
L0088  ldr      x0, [x26]
L0089  bl       ext_00004
L0090  mov      x23, x0
L0091  bl       InputFrameOnePlayerData::.ctor
L0092  str      x23, [x22, #0x20]
L0093  add      x3, sp, #0x1c
L0094  add      x4, sp, #0x18
L0095  mov      x0, x22
L0096  mov      x1, x23
L0097  mov      x2, x19
L0098  mov      x5, xzr
L0099  bl       InputCmdDataPlayerSet::ToSerializeData
L0100  tbz      w0, #0, L0191
L0101  ldp      w9, w8, [sp, #0x18]
L0102  ldr      x0, [x20, #0x10]
L0103  add      w21, w21, #1
L0104  add      w28, w8, w28
L0105  add      w27, w9, w27
L0106  cbnz     x0, L0078
L0107  bl       ext_00011
L0108  ldr      x0, [x25]
L0109  mov      w1, #4
L0110  bl       ext_00007
L0111  mov      x21, x0
L0112  ldr      w8, [x20, #0x18]
L0113  ldr      x0, [x29]
L0114  add      x1, sp, #0x14
L0115  str      w8, [sp, #0x14]
L0116  bl       ext_00040
L0117  cbz      x21, L0107
L0118  adrp     x22, ext_00018
L0119  ldr      x22, [x22, #0xbf0]
L0120  mov      x20, x0
L0121  cbz      x0, L0127
L0122  ldr      x8, [x21]
L0123  mov      x0, x20
L0124  ldr      x1, [x8, #0x40]
L0125  bl       ext_00019
L0126  cbz      x0, L0201
L0127  ldr      w8, [x21, #0x18]
L0128  cbz      w8, L0200
L0129  str      x20, [x21, #0x20]
L0130  ldr      x0, [x22]
L0131  add      x1, sp, #0x10
L0132  str      w28, [sp, #0x10]
L0133  bl       ext_00040
L0134  mov      x20, x0
L0135  cbz      x0, L0141
L0136  ldr      x8, [x21]
L0137  mov      x0, x20
L0138  ldr      x1, [x8, #0x40]
L0139  bl       ext_00019
L0140  cbz      x0, L0201
L0141  ldr      w8, [x21, #0x18]
L0142  cmp      w8, #1
L0143  b.ls     L0200
L0144  str      x20, [x21, #0x28]
L0145  ldr      x0, [x22]
L0146  add      x1, sp, #0xc
L0147  str      w27, [sp, #0xc]
L0148  bl       ext_00040
L0149  mov      x20, x0
L0150  cbz      x0, L0156
L0151  ldr      x8, [x21]
L0152  mov      x0, x20
L0153  ldr      x1, [x8, #0x40]
L0154  bl       ext_00019
L0155  cbz      x0, L0201
L0156  ldr      w8, [x21, #0x18]
L0157  cmp      w8, #2
L0158  b.ls     L0200
L0159  str      x20, [x21, #0x30]
L0160  cbz      x19, L0107
L0161  ldr      w8, [x19, #0x18]
L0162  ldr      x0, [x22]
L0163  add      x1, sp, #8
L0164  str      w8, [sp, #8]
L0165  bl       ext_00040
L0166  mov      x19, x0
L0167  cbz      x0, L0173
L0168  ldr      x8, [x21]
L0169  mov      x0, x19
L0170  ldr      x1, [x8, #0x40]
L0171  bl       ext_00019
L0172  cbz      x0, L0201
L0173  ldr      w8, [x21, #0x18]
L0174  cmp      w8, #3
L0175  b.ls     L0200
L0176  str      x19, [x21, #0x38]
L0177  adrp     x8, ext_00023
L0178  ldr      x8, [x8, #0x498]
L0179  ldr      x0, [x8]
L0180  ldr      w8, [x0, #0xe0]
L0181  cbnz     w8, L0183
L0182  bl       ext_00016
L0183  adrp     x8, ext_00184
L0184  ldr      x8, [x8, #0x3c8]
L0185  mov      x1, x21
L0186  mov      x2, xzr
L0187  ldr      x0, [x8]
L0188  bl       ext_00334
L0189  mov      w0, #1
L0190  b        L0192
L0191  mov      w0, wzr
L0192  ldp      x29, x30, [sp, #0x70]
L0193  ldp      x20, x19, [sp, #0x60]
L0194  ldp      x22, x21, [sp, #0x50]
L0195  ldp      x24, x23, [sp, #0x40]
L0196  ldp      x26, x25, [sp, #0x30]
L0197  ldp      x28, x27, [sp, #0x20]
L0198  add      sp, sp, #0x80
L0199  ret
L0200  bl       ext_00012
L0201  bl       ext_00020
L0202  mov      x1, xzr
L0203  bl       ext_00021

; 102376  InputCmdDataSet::GetFrameDataCnt()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x22, ext_00023
L0007  adrp     x20, ext_00023
L0008  ldrb     w8, [x21, #0xb6a]
L0009  ldr      x22, [x22, #0x580]
L0010  ldr      x20, [x20, #0x588]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0039
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0x558]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0x588]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x2e0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x2e8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x308]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00184
L0029  ldr      x0, [x0, #0x310]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00184
L0032  ldr      x0, [x0, #0x2f8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00023
L0035  ldr      x0, [x0, #0x580]
L0036  bl       ext_00002
L0037  mov      w8, #1
L0038  strb     w8, [x21, #0xb6a]
L0039  ldr      x0, [x22]
L0040  bl       ext_00004
L0041  ldr      x1, [x20]
L0042  mov      x20, x0
L0043  bl       ext_00095
L0044  ldr      x0, [x19, #0x10]
L0045  cbz      x0, L0105
L0046  adrp     x25, ext_00184
L0047  adrp     x26, ext_00184
L0048  adrp     x27, ext_00023
L0049  ldr      x25, [x25, #0x2f8]
L0050  ldr      x26, [x26, #0x310]
L0051  ldr      x27, [x27, #0x558]
L0052  mov      w21, wzr
L0053  ldr      w8, [x0, #0x18]
L0054  cmp      w21, w8
L0055  b.ge     L0106
L0056  ldr      x2, [x25]
L0057  mov      w1, w21
L0058  bl       ext_00039
L0059  cbz      x0, L0105
L0060  mov      x23, x0
L0061  ldr      x0, [x0, #0x18]
L0062  cbz      x0, L0105
L0063  mov      w24, wzr
L0064  mov      w22, wzr
L0065  ldr      w8, [x0, #0x18]
L0066  cmp      w24, w8
L0067  b.ge     L0080
L0068  ldr      x2, [x26]
L0069  mov      w1, w24
L0070  bl       ext_00039
L0071  cbz      x0, L0105
L0072  ldr      x8, [x0, #0x20]
L0073  cbz      x8, L0105
L0074  ldr      w8, [x8, #0x18]
L0075  ldr      x0, [x23, #0x18]
L0076  add      w24, w24, #1
L0077  add      w22, w8, w22
L0078  cbnz     x0, L0065
L0079  b        L0105
L0080  cbz      x20, L0105
L0081  ldr      w10, [x20, #0x1c]
L0082  ldr      x8, [x20, #0x10]
L0083  ldr      x9, [x27]
L0084  add      w10, w10, #1
L0085  str      w10, [x20, #0x1c]
L0086  cbz      x8, L0105
L0087  ldrsw    x10, [x20, #0x18]
L0088  ldr      w11, [x8, #0x18]
L0089  cmp      w10, w11
L0090  b.hs     L0096
L0091  add      w9, w10, #1
L0092  add      x8, x8, x10, lsl #2
L0093  str      w9, [x20, #0x18]
L0094  str      w22, [x8, #0x20]
L0095  b        L0102
L0096  ldr      x8, [x9, #0x20]
L0097  mov      x0, x20
L0098  mov      w1, w22
L0099  ldr      x8, [x8, #0xc0]
L0100  ldr      x2, [x8, #0x70]
L0101  bl       ext_00088
L0102  ldr      x0, [x19, #0x10]
L0103  add      w21, w21, #1
L0104  cbnz     x0, L0053
L0105  bl       ext_00011
L0106  mov      x0, x20
L0107  ldp      x19, x30, [sp, #0x40]
L0108  ldp      x21, x20, [sp, #0x30]
L0109  ldp      x23, x22, [sp, #0x20]
L0110  ldp      x25, x24, [sp, #0x10]
L0111  ldp      x27, x26, [sp], #0x50
L0112  ret

; 102377  InputCmdDataSet::GetMaxFrameCmdCnt()
L0000  mov      w0, #0x3e8
L0001  ret

; 102378  InputCmdDataSet::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00184
L0006  adrp     x20, ext_00184
L0007  adrp     x22, ext_00184
L0008  adrp     x21, ext_00184
L0009  ldrb     w8, [x23, #0xb6b]
L0010  ldr      x24, [x24, #0x3e8]
L0011  ldr      x20, [x20, #0x3f0]
L0012  ldr      x22, [x22, #0x320]
L0013  ldr      x21, [x21, #0x318]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x320]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x3f0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x3e8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x318]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0xb6b]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00055
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  mov      x20, x0
L0039  bl       BattleStepFrameInputData::.ctor
L0040  str      x20, [x19, #0x28]
L0041  ldr      x0, [x21]
L0042  bl       ext_00004
L0043  mov      x1, xzr
L0044  mov      x20, x0
L0045  bl       ext_00351
L0046  str      x20, [x19, #0x30]
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldp      x23, x22, [sp, #0x10]
L0051  mov      x1, xzr
L0052  ldr      x24, [sp], #0x40
L0053  b        ext_00015
