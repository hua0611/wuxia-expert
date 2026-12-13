; 98824  BuffFuncHPChangeAddBuff::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd15]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xa40]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa48]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xf58]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00023
L0020  ldr      x0, [x0, #0x558]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xd15]
L0024  ldr      x8, [x19, #0x18]
L0025  cbz      x8, L0214
L0026  ldr      x20, [x8, #0x18]
L0027  cbz      x20, L0214
L0028  adrp     x21, ext_00001
L0029  ldr      x21, [x21, #0x698]
L0030  ldr      x0, [x21]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  ldr      w8, [x20, #0x18]
L0035  cbz      w8, L0215
L0036  add      x0, x20, #0x20
L0037  mov      x1, xzr
L0038  bl       FP::AsInt
L0039  ldr      x8, [x19, #0x18]
L0040  str      w0, [x19, #0x38]
L0041  cbz      x8, L0214
L0042  ldr      x8, [x8, #0x18]
L0043  cbz      x8, L0214
L0044  ldr      w9, [x8, #0x18]
L0045  cmp      w9, #1
L0046  b.ls     L0215
L0047  ldr      x20, [x8, #0x28]
L0048  mov      w0, #0x2710
L0049  mov      x1, xzr
L0050  bl       FP::op_Implicit
L0051  mov      x1, x0
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  bl       FP::op_Division
L0055  ldr      x8, [x19, #0x18]
L0056  str      x0, [x19, #0x40]
L0057  cbz      x8, L0214
L0058  ldr      x8, [x8, #0x18]
L0059  cbz      x8, L0214
L0060  ldr      w9, [x8, #0x18]
L0061  cmp      w9, #2
L0062  b.ls     L0215
L0063  add      x0, x8, #0x30
L0064  mov      x1, xzr
L0065  bl       FP::AsInt
L0066  ldr      x8, [x19, #0x18]
L0067  str      w0, [x19, #0x48]
L0068  cbz      x8, L0214
L0069  ldr      x8, [x8, #0x18]
L0070  cbz      x8, L0214
L0071  ldr      w9, [x8, #0x18]
L0072  cmp      w9, #3
L0073  b.ls     L0215
L0074  add      x0, x8, #0x38
L0075  mov      x1, xzr
L0076  bl       FP::AsInt
L0077  ldr      x8, [x19, #0x80]
L0078  cbz      x8, L0214
L0079  adrp     x20, ext_00023
L0080  ldr      x20, [x20, #0x558]
L0081  ldr      w11, [x8, #0x1c]
L0082  ldr      x9, [x8, #0x10]
L0083  ldr      x10, [x20]
L0084  add      w11, w11, #1
L0085  str      w11, [x8, #0x1c]
L0086  cbz      x9, L0214
L0087  ldrsw    x11, [x8, #0x18]
L0088  ldr      w12, [x9, #0x18]
L0089  mov      w1, w0
L0090  cmp      w11, w12
L0091  b.hs     L0097
L0092  add      w10, w11, #1
L0093  add      x9, x9, x11, lsl #2
L0094  str      w10, [x8, #0x18]
L0095  str      w1, [x9, #0x20]
L0096  b        L0102
L0097  ldr      x9, [x10, #0x20]
L0098  mov      x0, x8
L0099  ldr      x9, [x9, #0xc0]
L0100  ldr      x2, [x9, #0x70]
L0101  bl       ext_00088
L0102  ldr      x8, [x19, #0x18]
L0103  cbz      x8, L0214
L0104  ldr      x9, [x8, #0x18]
L0105  cbz      x9, L0214
L0106  ldr      w10, [x9, #0x18]
L0107  cmp      w10, #4
L0108  b.ls     L0215
L0109  ldr      x9, [x9, #0x40]
L0110  str      x9, [x19, #0x60]
L0111  ldr      x9, [x8, #0x18]
L0112  cbz      x9, L0214
L0113  ldr      w10, [x9, #0x18]
L0114  cmp      w10, #5
L0115  b.ls     L0215
L0116  ldr      x9, [x9, #0x48]
L0117  str      x9, [x19, #0x70]
L0118  ldr      x8, [x8, #0x18]
L0119  cbz      x8, L0214
L0120  ldr      w9, [x8, #0x18]
L0121  cmp      w9, #6
L0122  b.ls     L0215
L0123  add      x0, x8, #0x50
L0124  mov      x1, xzr
L0125  bl       FP::AsInt
L0126  cmp      w0, #1
L0127  b.lt     L0150
L0128  mov      w1, w0
L0129  ldr      x0, [x19, #0x80]
L0130  cbz      x0, L0214
L0131  ldr      w10, [x0, #0x1c]
L0132  ldr      x8, [x0, #0x10]
L0133  ldr      x9, [x20]
L0134  add      w10, w10, #1
L0135  str      w10, [x0, #0x1c]
L0136  cbz      x8, L0214
L0137  ldrsw    x10, [x0, #0x18]
L0138  ldr      w11, [x8, #0x18]
L0139  cmp      w10, w11
L0140  b.hs     L0146
L0141  add      w9, w10, #1
L0142  add      x8, x8, x10, lsl #2
L0143  str      w9, [x0, #0x18]
L0144  str      w1, [x8, #0x20]
L0145  b        L0150
L0146  ldr      x8, [x9, #0x20]
L0147  ldr      x8, [x8, #0xc0]
L0148  ldr      x2, [x8, #0x70]
L0149  bl       ext_00088
L0150  ldr      x8, [x19, #0x18]
L0151  cbz      x8, L0214
L0152  ldr      x22, [x8, #0x18]
L0153  cbz      x22, L0214
L0154  ldr      x0, [x21]
L0155  ldr      w8, [x0, #0xe0]
L0156  cbnz     w8, L0158
L0157  bl       ext_00016
L0158  ldr      w8, [x22, #0x18]
L0159  cmp      w8, #7
L0160  b.ls     L0215
L0161  add      x0, x22, #0x58
L0162  mov      x1, xzr
L0163  bl       FP::AsInt
L0164  cmp      w0, #1
L0165  b.lt     L0188
L0166  mov      w1, w0
L0167  ldr      x0, [x19, #0x80]
L0168  cbz      x0, L0214
L0169  ldr      w10, [x0, #0x1c]
L0170  ldr      x8, [x0, #0x10]
L0171  ldr      x9, [x20]
L0172  add      w10, w10, #1
L0173  str      w10, [x0, #0x1c]
L0174  cbz      x8, L0214
L0175  ldrsw    x10, [x0, #0x18]
L0176  ldr      w11, [x8, #0x18]
L0177  cmp      w10, w11
L0178  b.hs     L0184
L0179  add      w9, w10, #1
L0180  add      x8, x8, x10, lsl #2
L0181  str      w9, [x0, #0x18]
L0182  str      w1, [x8, #0x20]
L0183  b        L0188
L0184  ldr      x8, [x9, #0x20]
L0185  ldr      x8, [x8, #0xc0]
L0186  ldr      x2, [x8, #0x70]
L0187  bl       ext_00088
L0188  ldr      x8, [x19, #0x20]
L0189  cbz      x8, L0214
L0190  adrp     x9, ext_00184
L0191  ldr      x9, [x9, #0xa40]
L0192  adrp     x21, ext_00184
L0193  ldr      x20, [x8, #0x200]
L0194  ldr      x0, [x9]
L0195  ldr      x21, [x21, #0xf58]
L0196  bl       ext_00004
L0197  ldr      x2, [x21]
L0198  mov      x1, x19
L0199  mov      x3, xzr
L0200  mov      x21, x0
L0201  bl       ext_00206
L0202  cbz      x20, L0214
L0203  adrp     x8, ext_00184
L0204  ldr      x8, [x8, #0xa48]
L0205  ldr      x3, [x19, #0x20]
L0206  mov      x0, x20
L0207  mov      x2, x21
L0208  ldr      x4, [x8]
L0209  ldp      x19, x30, [sp, #0x20]
L0210  ldp      x21, x20, [sp, #0x10]
L0211  mov      w1, #6
L0212  ldr      x22, [sp], #0x30
L0213  b        ext_00207
L0214  bl       ext_00011
L0215  bl       ext_00012

; 98825  BuffFuncHPChangeAddBuff::ResetHPSum()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xd16]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xd16]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  str      x0, [x19, #0x50]
L0021  mov      w0, wzr
L0022  mov      x1, xzr
L0023  bl       FP::op_Implicit
L0024  str      x0, [x19, #0x58]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  ret

; 98826  BuffFuncHPChangeAddBuff::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd17]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00184
L0007  ldr      x0, [x0, #0xa40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0xa58]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xf58]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xd17]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0041
L0019  adrp     x9, ext_00184
L0020  ldr      x9, [x9, #0xa40]
L0021  adrp     x21, ext_00184
L0022  ldr      x20, [x8, #0x200]
L0023  ldr      x0, [x9]
L0024  ldr      x21, [x21, #0xf58]
L0025  bl       ext_00004
L0026  ldr      x2, [x21]
L0027  mov      x1, x19
L0028  mov      x3, xzr
L0029  mov      x21, x0
L0030  bl       ext_00206
L0031  cbz      x20, L0041
L0032  adrp     x8, ext_00184
L0033  ldr      x8, [x8, #0xa58]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      w1, #6
L0036  mov      x0, x20
L0037  ldr      x3, [x8]
L0038  mov      x2, x21
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ext_00208
L0041  bl       ext_00011

; 98827  BuffFuncHPChangeAddBuff::AddBuff()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xd18]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xd18]
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0179
L0020  ldr      x8, [x8, #0x10]
L0021  cbz      x8, L0179
L0022  ldr      x8, [x8, #0x20]
L0023  adrp     x21, ext_00001
L0024  ldr      x21, [x21, #0x698]
L0025  ldr      x20, [x19, #0x60]
L0026  str      x8, [x19, #0x78]
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      w0, wzr
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  mov      x1, x0
L0035  mov      x0, x20
L0036  mov      x2, xzr
L0037  bl       FP::op_GreaterThan
L0038  tbz      w0, #0, L0079
L0039  ldr      x0, [x21]
L0040  ldr      x20, [x19, #0x50]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  mov      w0, wzr
L0045  mov      x1, xzr
L0046  bl       FP::op_Implicit
L0047  mov      x1, x0
L0048  mov      x0, x20
L0049  mov      x2, xzr
L0050  bl       FP::op_GreaterThan
L0051  tbnz     w0, #0, L0065
L0052  ldr      x0, [x21]
L0053  ldr      x20, [x19, #0x58]
L0054  ldr      w8, [x0, #0xe0]
L0055  cbnz     w8, L0057
L0056  bl       ext_00016
L0057  mov      w0, wzr
L0058  mov      x1, xzr
L0059  bl       FP::op_Implicit
L0060  mov      x1, x0
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThan
L0064  tbz      w0, #0, L0071
L0065  ldr      x8, [x19, #0x20]
L0066  cbz      x8, L0179
L0067  ldr      x8, [x8, #0x10]
L0068  cbz      x8, L0179
L0069  ldr      x0, [x8, #0x20]
L0070  b        L0078
L0071  ldr      x0, [x21]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  mov      w0, wzr
L0076  mov      x1, xzr
L0077  bl       FP::op_Implicit
L0078  str      x0, [x19, #0x68]
L0079  ldr      w8, [x19, #0x48]
L0080  sub      w8, w8, #1
L0081  cmp      w8, #8
L0082  b.hi     L0143
L0083  adrp     x9, ext_00114
L0084  add      x9, x9, #0xcdb
L0085  adr      x10, L0089
L0086  ldrb     w11, [x9, x8]
L0087  add      x10, x10, x11, lsl #2
L0088  br       x10
L0089  ldr      x0, [x19, #0x20]
L0090  ldr      x2, [x19, #0x80]
L0091  ldp      x19, x30, [sp, #0x20]
L0092  ldp      x21, x20, [sp, #0x10]
L0093  mov      x1, x0
L0094  ldp      x23, x22, [sp], #0x30
L0095  b        BuffFuncHelper::AddBuff
L0096  ldr      x1, [x19, #0x80]
L0097  ldr      x2, [x19, #0x20]
L0098  mov      w0, #0xa
L0099  b        L0158
L0100  mov      x0, x19
L0101  mov      x1, xzr
L0102  bl       BuffBaseFunc::get_Context
L0103  cbz      x0, L0179
L0104  ldr      x8, [x19, #0x20]
L0105  cbz      x8, L0179
L0106  ldr      x0, [x0, #0x40]
L0107  cbz      x0, L0179
L0108  ldr      w1, [x8, #0x58]
L0109  mov      w5, #1
L0110  mov      w2, wzr
L0111  mov      w3, wzr
L0112  mov      w4, wzr
L0113  mov      x6, xzr
L0114  bl       ActorEntityMgr::GetAllActorsBySide
L0115  ldr      x1, [x19, #0x20]
L0116  mov      w2, #1
L0117  bl       BuffFuncHelper::GetSamePlayerActors
L0118  cbz      x0, L0179
L0119  ldr      w8, [x0, #0x18]
L0120  mov      x20, x0
L0121  cmp      w8, #1
L0122  b.lt     L0143
L0123  adrp     x23, ext_00001
L0124  ldr      x23, [x23, #0xcb8]
L0125  mov      w21, wzr
L0126  ldr      x2, [x23]
L0127  mov      x0, x20
L0128  mov      w1, w21
L0129  bl       ext_00039
L0130  mov      x1, xzr
L0131  mov      x2, xzr
L0132  mov      x22, x0
L0133  bl       ActorEntity::op_Inequality
L0134  tbz      w0, #0, L0139
L0135  ldr      x2, [x19, #0x80]
L0136  mov      x0, x22
L0137  mov      x1, x22
L0138  bl       BuffFuncHelper::AddBuff
L0139  ldr      w8, [x20, #0x18]
L0140  add      w21, w21, #1
L0141  cmp      w21, w8
L0142  b.lt     L0126
L0143  ldp      x19, x30, [sp, #0x20]
L0144  ldp      x21, x20, [sp, #0x10]
L0145  ldp      x23, x22, [sp], #0x30
L0146  ret
L0147  ldr      x1, [x19, #0x80]
L0148  ldr      x2, [x19, #0x20]
L0149  mov      w0, #4
L0150  b        L0158
L0151  ldr      x1, [x19, #0x80]
L0152  ldr      x2, [x19, #0x20]
L0153  mov      w0, #0xb
L0154  b        L0158
L0155  ldr      x1, [x19, #0x80]
L0156  ldr      x2, [x19, #0x20]
L0157  mov      w0, #0xf
L0158  mov      x3, xzr
L0159  mov      w4, wzr
L0160  b        L0174
L0161  ldr      x1, [x19, #0x80]
L0162  ldr      x2, [x19, #0x20]
L0163  mov      w0, #0x10
L0164  b        L0172
L0165  ldr      x1, [x19, #0x80]
L0166  ldr      x2, [x19, #0x20]
L0167  mov      w0, #0x11
L0168  b        L0172
L0169  ldr      x1, [x19, #0x80]
L0170  ldr      x2, [x19, #0x20]
L0171  mov      w0, #0x12
L0172  mov      w4, #0x3f3
L0173  mov      x3, xzr
L0174  ldp      x19, x30, [sp, #0x20]
L0175  ldp      x21, x20, [sp, #0x10]
L0176  mov      w5, wzr
L0177  ldp      x23, x22, [sp], #0x30
L0178  b        BuffFuncHelper::TriggerBuff
L0179  bl       ext_00011

; 98828  BuffFuncHPChangeAddBuff::UpdateRecordData()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x20, #0xd19]
L0006  ldr      x22, [x22, #0x698]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd19]
L0014  ldr      x0, [x22]
L0015  ldr      x20, [x19, #0x60]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0019
L0018  bl       ext_00016
L0019  mov      w0, wzr
L0020  mov      x1, xzr
L0021  bl       FP::op_Implicit
L0022  mov      x1, x0
L0023  mov      x0, x20
L0024  mov      x2, xzr
L0025  bl       FP::op_GreaterThan
L0026  tbz      w0, #0, L0061
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0065
L0029  ldr      x8, [x8, #0x10]
L0030  cbz      x8, L0065
L0031  ldr      x0, [x22]
L0032  ldr      x20, [x8, #0x20]
L0033  ldr      x21, [x19, #0x68]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  mov      x1, x0
L0041  mov      x0, x21
L0042  mov      x2, xzr
L0043  bl       FP::op_Equality
L0044  tbnz     w0, #0, L0060
L0045  ldr      x0, [x22]
L0046  ldr      x21, [x19, #0x68]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      x0, x20
L0051  mov      x1, x21
L0052  mov      x2, xzr
L0053  bl       FP::op_Subtraction
L0054  ldr      x1, [x19, #0x60]
L0055  mov      x2, xzr
L0056  bl       FP::op_GreaterThan
L0057  tbz      w0, #0, L0061
L0058  mov      x0, x19
L0059  bl       BuffFuncHPChangeAddBuff::ResetHPSum
L0060  str      x20, [x19, #0x60]
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldr      x22, [sp], #0x30
L0064  ret
L0065  bl       ext_00011

; 98829  BuffFuncHPChangeAddBuff::OnActorHpChanged(changeHpValue)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xd1a]
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xa50]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xd1a]
L0018  ldr      x8, [x19, #0x20]
L0019  cbz      x8, L0214
L0020  ldrb     w8, [x8, #0x89]
L0021  cbz      w8, L0209
L0022  adrp     x24, ext_00001
L0023  ldr      x24, [x24, #0x698]
L0024  ldr      x22, [x19, #0x70]
L0025  ldr      x0, [x24]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       FP::op_Implicit
L0032  mov      x1, x0
L0033  mov      x0, x22
L0034  mov      x2, xzr
L0035  bl       FP::op_GreaterThan
L0036  tbz      w0, #0, L0068
L0037  ldr      x0, [x24]
L0038  ldr      x22, [x19, #0x78]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      w0, wzr
L0043  mov      x1, xzr
L0044  bl       FP::op_Implicit
L0045  mov      x1, x0
L0046  mov      x0, x22
L0047  mov      x2, xzr
L0048  bl       FP::op_Inequality
L0049  tbz      w0, #0, L0068
L0050  ldr      x8, [x19, #0x20]
L0051  cbz      x8, L0214
L0052  ldr      x8, [x8, #0x10]
L0053  cbz      x8, L0214
L0054  ldr      x0, [x24]
L0055  ldr      x22, [x8, #0x20]
L0056  ldr      x23, [x19, #0x78]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      x0, x22
L0061  mov      x1, x23
L0062  mov      x2, xzr
L0063  bl       FP::op_Subtraction
L0064  ldr      x1, [x19, #0x70]
L0065  mov      x2, xzr
L0066  bl       FP::op_LessThan
L0067  tbnz     w0, #0, L0209
L0068  adrp     x22, ext_00001
L0069  ldr      x22, [x22, #0xa50]
L0070  mov      x0, x19
L0071  bl       BuffFuncHPChangeAddBuff::UpdateRecordData
L0072  ldr      w8, [x19, #0x38]
L0073  cmp      w8, #1
L0074  b.eq     L0141
L0075  cmp      w8, #2
L0076  b.ne     L0209
L0077  ldr      x0, [x22]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  mov      w0, wzr
L0082  mov      x1, xzr
L0083  bl       Int128::op_Implicit
L0084  mov      x2, x0
L0085  mov      x3, x1
L0086  mov      x0, x21
L0087  mov      x1, x20
L0088  mov      x4, xzr
L0089  bl       Int128::op_GreaterThanOrEqual
L0090  tbnz     w0, #0, L0209
L0091  ldr      x0, [x22]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  mov      x0, x21
L0096  mov      x1, x20
L0097  mov      x2, xzr
L0098  bl       Int128::op_UnaryNegation
L0099  ldr      x8, [x19, #0x20]
L0100  cbz      x8, L0214
L0101  mov      x20, x0
L0102  ldr      x0, [x8, #0x188]
L0103  cbz      x0, L0214
L0104  mov      x21, x1
L0105  mov      x1, xzr
L0106  bl       ActorData::get_SingleHpRealMaxHp
L0107  mov      x2, x0
L0108  mov      x3, x1
L0109  mov      x0, x20
L0110  mov      x1, x21
L0111  mov      x4, xzr
L0112  bl       Int128::GetPercent
L0113  ldr      x8, [x24]
L0114  ldr      x21, [x19, #0x58]
L0115  mov      x20, x0
L0116  ldr      w9, [x8, #0xe0]
L0117  cbnz     w9, L0120
L0118  mov      x0, x8
L0119  bl       ext_00016
L0120  mov      x0, x21
L0121  mov      x1, x20
L0122  mov      x2, xzr
L0123  bl       FP::op_Addition
L0124  ldr      x1, [x19, #0x40]
L0125  mov      x2, xzr
L0126  str      x0, [x19, #0x58]
L0127  bl       FP::op_GreaterThanOrEqual
L0128  tbz      w0, #0, L0209
L0129  ldr      x0, [x24]
L0130  ldr      x20, [x19, #0x58]
L0131  ldr      x21, [x19, #0x40]
L0132  ldr      w8, [x0, #0xe0]
L0133  cbnz     w8, L0135
L0134  bl       ext_00016
L0135  mov      x0, x20
L0136  mov      x1, x21
L0137  mov      x2, xzr
L0138  bl       FP::op_Subtraction
L0139  str      x0, [x19, #0x58]
L0140  b        L0203
L0141  ldr      x0, [x22]
L0142  ldr      w8, [x0, #0xe0]
L0143  cbnz     w8, L0145
L0144  bl       ext_00016
L0145  mov      w0, wzr
L0146  mov      x1, xzr
L0147  bl       Int128::op_Implicit
L0148  mov      x2, x0
L0149  mov      x3, x1
L0150  mov      x0, x21
L0151  mov      x1, x20
L0152  mov      x4, xzr
L0153  bl       Int128::op_LessThanOrEqual
L0154  tbnz     w0, #0, L0209
L0155  ldr      x0, [x22]
L0156  ldr      w8, [x0, #0xe0]
L0157  cbnz     w8, L0159
L0158  bl       ext_00016
L0159  mov      x0, x21
L0160  mov      x1, x20
L0161  mov      x2, xzr
L0162  bl       Int128::op_Explicit
L0163  ldr      x8, [x19, #0x20]
L0164  cbz      x8, L0214
L0165  mov      x20, x0
L0166  ldr      x0, [x8, #0x188]
L0167  cbz      x0, L0214
L0168  mov      x1, xzr
L0169  bl       ActorData::get_SingleHpRealMaxHp
L0170  mov      x2, xzr
L0171  bl       Int128::op_Explicit
L0172  ldr      x8, [x24]
L0173  mov      x21, x0
L0174  ldr      w9, [x8, #0xe0]
L0175  cbnz     w9, L0178
L0176  mov      x0, x8
L0177  bl       ext_00016
L0178  mov      x0, x20
L0179  mov      x1, x21
L0180  mov      x2, xzr
L0181  bl       FP::op_Division
L0182  ldr      x8, [x19, #0x50]
L0183  mov      x1, x0
L0184  mov      x2, xzr
L0185  mov      x0, x8
L0186  bl       FP::op_Addition
L0187  ldr      x1, [x19, #0x40]
L0188  mov      x2, xzr
L0189  str      x0, [x19, #0x50]
L0190  bl       FP::op_GreaterThanOrEqual
L0191  tbz      w0, #0, L0209
L0192  ldr      x0, [x24]
L0193  ldr      x20, [x19, #0x50]
L0194  ldr      x21, [x19, #0x40]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0198
L0197  bl       ext_00016
L0198  mov      x0, x20
L0199  mov      x1, x21
L0200  mov      x2, xzr
L0201  bl       FP::op_Subtraction
L0202  str      x0, [x19, #0x50]
L0203  mov      x0, x19
L0204  ldp      x19, x30, [sp, #0x30]
L0205  ldp      x21, x20, [sp, #0x20]
L0206  ldp      x23, x22, [sp, #0x10]
L0207  ldr      x24, [sp], #0x40
L0208  b        BuffFuncHPChangeAddBuff::AddBuff
L0209  ldp      x19, x30, [sp, #0x30]
L0210  ldp      x21, x20, [sp, #0x20]
L0211  ldp      x23, x22, [sp, #0x10]
L0212  ldr      x24, [sp], #0x40
L0213  ret
L0214  bl       ext_00011

; 98830  BuffFuncHPChangeAddBuff::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xd1b]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd1b]
L0019  ldr      x0, [x20]
L0020  adrp     x21, ext_00023
L0021  adrp     x20, ext_00194
L0022  ldr      w8, [x0, #0xe0]
L0023  ldr      x21, [x21, #0x580]
L0024  ldr      x20, [x20, #0x1a0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      w0, wzr
L0028  mov      x1, xzr
L0029  bl       FP::op_Implicit
L0030  str      x0, [x19, #0x50]
L0031  mov      w0, wzr
L0032  mov      x1, xzr
L0033  bl       FP::op_Implicit
L0034  str      x0, [x19, #0x58]
L0035  mov      w0, wzr
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  str      x0, [x19, #0x68]
L0039  ldr      x0, [x21]
L0040  bl       ext_00004
L0041  ldr      x2, [x20]
L0042  mov      w1, #3
L0043  mov      x20, x0
L0044  bl       ext_00195
L0045  str      x20, [x19, #0x80]
L0046  mov      x0, x19
L0047  ldp      x19, x30, [sp, #0x10]
L0048  mov      x1, xzr
L0049  ldp      x21, x20, [sp], #0x20
L0050  b        BuffBaseFunc::.ctor
