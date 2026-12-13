; 98899  BuffFuncReviseDotTriggerInterval::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd4d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xd4d]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0091
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0091
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0092
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  ldr      x8, [x19, #0x18]
L0027  str      w0, [x19, #0x38]
L0028  cbz      x8, L0091
L0029  ldr      x8, [x8, #0x18]
L0030  cbz      x8, L0091
L0031  ldr      w9, [x8, #0x18]
L0032  cmp      w9, #1
L0033  b.ls     L0092
L0034  add      x0, x8, #0x28
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  ldr      x8, [x19, #0x18]
L0038  str      w0, [x19, #0x3c]
L0039  cbz      x8, L0091
L0040  ldr      x8, [x8, #0x18]
L0041  cbz      x8, L0091
L0042  ldr      w9, [x8, #0x18]
L0043  cmp      w9, #2
L0044  b.ls     L0092
L0045  add      x0, x8, #0x30
L0046  mov      x1, xzr
L0047  bl       FP::AsInt
L0048  ldr      x8, [x19, #0x18]
L0049  str      w0, [x19, #0x40]
L0050  cbz      x8, L0091
L0051  ldr      x8, [x8, #0x18]
L0052  cbz      x8, L0091
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w9, #3
L0055  b.ls     L0092
L0056  add      x0, x8, #0x38
L0057  mov      x1, xzr
L0058  bl       FP::AsInt
L0059  ldr      x8, [x19, #0x18]
L0060  str      w0, [x19, #0x44]
L0061  cbz      x8, L0091
L0062  ldr      x8, [x8, #0x18]
L0063  cbz      x8, L0091
L0064  ldr      w9, [x8, #0x18]
L0065  cmp      w9, #4
L0066  b.ls     L0092
L0067  ldr      x20, [x8, #0x40]
L0068  mov      w0, #0x2710
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  mov      x1, x0
L0072  mov      x0, x20
L0073  mov      x2, xzr
L0074  bl       FP::op_Division
L0075  ldr      x8, [x19, #0x18]
L0076  str      x0, [x19, #0x48]
L0077  cbz      x8, L0091
L0078  ldr      x8, [x8, #0x18]
L0079  cbz      x8, L0091
L0080  ldr      w9, [x8, #0x18]
L0081  cmp      w9, #5
L0082  b.ls     L0092
L0083  add      x0, x8, #0x48
L0084  mov      x1, xzr
L0085  bl       FP::AsInt
L0086  str      w0, [x19, #0x50]
L0087  mov      x0, x19
L0088  ldp      x19, x30, [sp, #0x10]
L0089  ldr      x20, [sp], #0x20
L0090  b        BuffFuncReviseDotTriggerInterval::ProcessBuffImmediately
L0091  bl       ext_00011
L0092  bl       ext_00012

; 98900  BuffFuncReviseDotTriggerInterval::ProcessBuffImmediately()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xd4e]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x10]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xd4e]
L0023  ldr      w8, [x19, #0x38]
L0024  adrp     x25, ext_00241
L0025  ldr      x25, [x25, #0x10]
L0026  cmp      w8, #2
L0027  b.eq     L0091
L0028  cmp      w8, #1
L0029  b.ne     L0112
L0030  mov      x0, x19
L0031  mov      x1, xzr
L0032  bl       BuffBaseFunc::get_Context
L0033  cbz      x0, L0118
L0034  ldr      x0, [x0, #0x40]
L0035  cbz      x0, L0118
L0036  mov      w1, wzr
L0037  mov      x2, xzr
L0038  bl       ActorEntityMgr::GetAllActors
L0039  cbz      x0, L0112
L0040  ldr      w8, [x0, #0x18]
L0041  mov      x20, x0
L0042  cmp      w8, #1
L0043  b.lt     L0112
L0044  adrp     x26, ext_00001
L0045  ldr      x26, [x26, #0xcb8]
L0046  mov      w21, wzr
L0047  ldr      x2, [x26]
L0048  mov      x0, x20
L0049  mov      w1, w21
L0050  bl       ext_00039
L0051  cbz      x0, L0118
L0052  ldr      x8, [x0]
L0053  ldr      x1, [x19, #0x20]
L0054  mov      x22, x0
L0055  ldp      x9, x2, [x8, #0x138]
L0056  blr      x9
L0057  tbnz     w0, #0, L0086
L0058  ldr      x8, [x22, #0xa0]
L0059  cbz      x8, L0118
L0060  ldr      x22, [x8, #0x28]
L0061  cbz      x22, L0118
L0062  ldr      w8, [x22, #0x18]
L0063  cmp      w8, #1
L0064  b.lt     L0086
L0065  mov      w23, wzr
L0066  ldr      x2, [x25]
L0067  mov      x0, x22
L0068  mov      w1, w23
L0069  bl       ext_00039
L0070  cbz      x0, L0118
L0071  mov      x24, x0
L0072  ldr      x0, [x0, #0x78]
L0073  cbz      x0, L0118
L0074  ldr      x8, [x0]
L0075  ldr      x1, [x19, #0x20]
L0076  ldp      x9, x2, [x8, #0x138]
L0077  blr      x9
L0078  tbz      w0, #0, L0082
L0079  mov      x0, x19
L0080  mov      x1, x24
L0081  bl       BuffFuncReviseDotTriggerInterval::ProcessImmediatelyReverseBuffTriggerIntervalCaster
L0082  ldr      w8, [x22, #0x18]
L0083  add      w23, w23, #1
L0084  cmp      w23, w8
L0085  b.lt     L0066
L0086  ldr      w8, [x20, #0x18]
L0087  add      w21, w21, #1
L0088  cmp      w21, w8
L0089  b.lt     L0047
L0090  b        L0112
L0091  ldr      x8, [x19, #0x20]
L0092  cbz      x8, L0118
L0093  ldr      x8, [x8, #0xa0]
L0094  cbz      x8, L0118
L0095  ldr      x20, [x8, #0x28]
L0096  cbz      x20, L0118
L0097  ldr      w8, [x20, #0x18]
L0098  cmp      w8, #1
L0099  b.lt     L0112
L0100  mov      w21, wzr
L0101  ldr      x2, [x25]
L0102  mov      x0, x20
L0103  mov      w1, w21
L0104  bl       ext_00039
L0105  mov      x1, x0
L0106  mov      x0, x19
L0107  bl       BuffFuncReviseDotTriggerInterval::ProcessImmediatelyReverseBuffTriggerIntervalOwner
L0108  ldr      w8, [x20, #0x18]
L0109  add      w21, w21, #1
L0110  cmp      w21, w8
L0111  b.lt     L0101
L0112  ldp      x19, x30, [sp, #0x40]
L0113  ldp      x21, x20, [sp, #0x30]
L0114  ldp      x23, x22, [sp, #0x20]
L0115  ldp      x25, x24, [sp, #0x10]
L0116  ldr      x26, [sp], #0x50
L0117  ret
L0118  bl       ext_00011

; 98901  BuffFuncReviseDotTriggerInterval::ProcessImmediatelyReverseBuffTriggerIntervalCaster(buffItem)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd4f]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd4f]
L0016  cbz      x20, L0052
L0017  ldr      w8, [x19, #0x38]
L0018  cmp      w8, #1
L0019  b.ne     L0052
L0020  ldr      x8, [x20, #0x30]
L0021  cbz      x8, L0056
L0022  ldrb     w8, [x8, #0x15]
L0023  cmp      w8, #4
L0024  b.ne     L0027
L0025  ldrb     w8, [x20, #0x88]
L0026  cbz      w8, L0033
L0027  mov      x0, x19
L0028  mov      x1, x20
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  b        BuffFuncReviseDotTriggerInterval::ReviseDotInternal
L0033  ldr      x20, [x20, #0xa0]
L0034  cbz      x20, L0052
L0035  ldr      w8, [x20, #0x18]
L0036  cmp      w8, #1
L0037  b.lt     L0052
L0038  adrp     x22, ext_00241
L0039  ldr      x22, [x22, #0x10]
L0040  mov      w21, wzr
L0041  ldr      x2, [x22]
L0042  mov      x0, x20
L0043  mov      w1, w21
L0044  bl       ext_00039
L0045  mov      x1, x0
L0046  mov      x0, x19
L0047  bl       BuffFuncReviseDotTriggerInterval::ReviseDotInternal
L0048  ldr      w8, [x20, #0x18]
L0049  add      w21, w21, #1
L0050  cmp      w21, w8
L0051  b.lt     L0041
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldr      x22, [sp], #0x30
L0055  ret
L0056  bl       ext_00011

; 98902  BuffFuncReviseDotTriggerInterval::ProcessImmediatelyReverseBuffTriggerIntervalOwner(buffItem)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd50]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x10]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd50]
L0016  cbz      x20, L0052
L0017  ldr      w8, [x19, #0x38]
L0018  cmp      w8, #2
L0019  b.ne     L0052
L0020  ldr      x8, [x20, #0x30]
L0021  cbz      x8, L0056
L0022  ldrb     w8, [x8, #0x15]
L0023  cmp      w8, #4
L0024  b.ne     L0027
L0025  ldrb     w8, [x20, #0x88]
L0026  cbz      w8, L0033
L0027  mov      x0, x19
L0028  mov      x1, x20
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  b        BuffFuncReviseDotTriggerInterval::ReviseDotInternal
L0033  ldr      x20, [x20, #0xa0]
L0034  cbz      x20, L0052
L0035  ldr      w8, [x20, #0x18]
L0036  cmp      w8, #1
L0037  b.lt     L0052
L0038  adrp     x22, ext_00241
L0039  ldr      x22, [x22, #0x10]
L0040  mov      w21, wzr
L0041  ldr      x2, [x22]
L0042  mov      x0, x20
L0043  mov      w1, w21
L0044  bl       ext_00039
L0045  mov      x1, x0
L0046  mov      x0, x19
L0047  bl       BuffFuncReviseDotTriggerInterval::ReviseDotInternal
L0048  ldr      w8, [x20, #0x18]
L0049  add      w21, w21, #1
L0050  cmp      w21, w8
L0051  b.lt     L0041
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  ldr      x22, [sp], #0x30
L0055  ret
L0056  bl       ext_00011

; 98903  BuffFuncReviseDotTriggerInterval::ReviseDotInternal(buffItem)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd51]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00017
L0012  ldr      x0, [x0, #0x958]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00017
L0015  ldr      x0, [x0, #0x980]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00017
L0018  ldr      x0, [x0, #0x960]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xd51]
L0022  cbz      x20, L0155
L0023  ldr      x8, [x20, #0x38]
L0024  cbz      x8, L0159
L0025  ldr      x8, [x8, #0x28]
L0026  cbz      x8, L0159
L0027  ldr      w1, [x8, #0x10]
L0028  cmp      w1, #1
L0029  b.lt     L0155
L0030  ldr      w8, [x19, #0x3c]
L0031  adrp     x22, ext_00001
L0032  ldr      x22, [x22, #0x698]
L0033  cmp      w8, #3
L0034  b.eq     L0047
L0035  cmp      w8, #2
L0036  b.eq     L0093
L0037  cmp      w8, #1
L0038  b.ne     L0155
L0039  ldr      w8, [x20, #0x14]
L0040  ldr      w9, [x19, #0x40]
L0041  cmp      w8, w9
L0042  b.eq     L0104
L0043  ldr      w9, [x19, #0x44]
L0044  cmp      w8, w9
L0045  b.eq     L0104
L0046  b        L0155
L0047  adrp     x21, ext_00017
L0048  ldr      x21, [x21, #0x980]
L0049  add      x0, sp, #8
L0050  str      xzr, [sp, #8]
L0051  ldr      x2, [x21]
L0052  bl       ext_00227
L0053  ldrb     w8, [sp, #8]
L0054  cbz      w8, L0140
L0055  ldr      w8, [sp, #0xc]
L0056  ldr      w9, [x19, #0x40]
L0057  cmp      w9, w8
L0058  b.ne     L0140
L0059  mov      x0, x20
L0060  bl       BufferItem::GetBuffDotTickTime
L0061  ldr      x8, [x22]
L0062  mov      x21, x0
L0063  ldr      w9, [x8, #0xe0]
L0064  cbnz     w9, L0068
L0065  mov      x0, x8
L0066  bl       ext_00016
L0067  ldr      x8, [x22]
L0068  ldr      x8, [x8, #0xb8]
L0069  ldr      x1, [x19, #0x48]
L0070  mov      x2, xzr
L0071  ldr      x0, [x8, #0x18]
L0072  bl       FP::op_Addition
L0073  mov      x1, x0
L0074  mov      x0, x21
L0075  mov      x2, xzr
L0076  bl       FP::op_Multiply
L0077  ldr      x8, [x22]
L0078  mov      x2, xzr
L0079  mov      x21, x0
L0080  ldr      x8, [x8, #0xb8]
L0081  ldr      x1, [x8, #0x30]
L0082  bl       FP::op_GreaterThanOrEqual
L0083  tbz      w0, #0, L0155
L0084  ldr      x0, [x20, #0x68]
L0085  cbz      x0, L0155
L0086  ldr      w8, [x19, #0x50]
L0087  mov      x1, x21
L0088  mov      x3, xzr
L0089  cmp      w8, #1
L0090  cset     w2, eq
L0091  bl       BuffDot::ReviseDotTriggerInterval
L0092  b        L0155
L0093  ldr      x8, [x20, #0x30]
L0094  cbz      x8, L0155
L0095  ldr      x8, [x8, #0x28]
L0096  cbz      x8, L0159
L0097  ldrh     w8, [x8, #0x10]
L0098  ldr      w9, [x19, #0x40]
L0099  cmp      w9, w8
L0100  b.eq     L0104
L0101  ldr      w9, [x19, #0x44]
L0102  cmp      w9, w8
L0103  b.ne     L0155
L0104  mov      x0, x20
L0105  bl       BufferItem::GetBuffDotTickTime
L0106  ldr      x8, [x22]
L0107  mov      x21, x0
L0108  ldr      w9, [x8, #0xe0]
L0109  cbnz     w9, L0113
L0110  mov      x0, x8
L0111  bl       ext_00016
L0112  ldr      x8, [x22]
L0113  ldr      x8, [x8, #0xb8]
L0114  ldr      x1, [x19, #0x48]
L0115  mov      x2, xzr
L0116  ldr      x0, [x8, #0x18]
L0117  bl       FP::op_Addition
L0118  mov      x1, x0
L0119  mov      x0, x21
L0120  mov      x2, xzr
L0121  bl       FP::op_Multiply
L0122  ldr      x8, [x22]
L0123  mov      x2, xzr
L0124  mov      x21, x0
L0125  ldr      x8, [x8, #0xb8]
L0126  ldr      x1, [x8, #0x30]
L0127  bl       FP::op_GreaterThanOrEqual
L0128  tbz      w0, #0, L0155
L0129  ldr      x0, [x20, #0x68]
L0130  cbz      x0, L0155
L0131  ldr      w8, [x19, #0x50]
L0132  mov      x1, x21
L0133  ldp      x19, x30, [sp, #0x20]
L0134  ldp      x21, x20, [sp, #0x10]
L0135  cmp      w8, #1
L0136  cset     w2, eq
L0137  mov      x3, xzr
L0138  ldr      x22, [sp], #0x30
L0139  b        BuffDot::ReviseDotTriggerInterval
L0140  ldr      x8, [x20, #0x38]
L0141  cbz      x8, L0155
L0142  ldr      x8, [x8, #0x28]
L0143  cbz      x8, L0155
L0144  ldr      w1, [x8, #0x10]
L0145  ldr      x2, [x21]
L0146  add      x0, sp, #8
L0147  str      xzr, [sp, #8]
L0148  bl       ext_00227
L0149  ldrb     w8, [sp, #8]
L0150  cbz      w8, L0155
L0151  ldr      w8, [sp, #0xc]
L0152  ldr      w9, [x19, #0x40]
L0153  cmp      w9, w8
L0154  b.eq     L0059
L0155  ldp      x19, x30, [sp, #0x20]
L0156  ldp      x21, x20, [sp, #0x10]
L0157  ldr      x22, [sp], #0x30
L0158  ret
L0159  bl       ext_00011

; 98904  BuffFuncReviseDotTriggerInterval::ProcessReverseBuffTriggerIntervalCaster(buffId, attrConfig, rate, stayfont)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  ldrb     w8, [x24, #0xd52]
L0006  mov      x19, x4
L0007  mov      x20, x3
L0008  mov      x22, x2
L0009  mov      w23, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x24, #0xd52]
L0017  ldr      w8, [x21, #0x38]
L0018  cmp      w8, #1
L0019  b.ne     L0042
L0020  adrp     x25, ext_00001
L0021  ldr      x24, [x20]
L0022  ldr      x25, [x25, #0x698]
L0023  mov      x0, x21
L0024  mov      w1, w23
L0025  mov      x2, x22
L0026  bl       BuffFuncReviseDotTriggerInterval::GetReverseRate
L0027  ldr      x8, [x25]
L0028  mov      x22, x0
L0029  ldr      w9, [x8, #0xe0]
L0030  cbnz     w9, L0033
L0031  mov      x0, x8
L0032  bl       ext_00016
L0033  mov      x0, x24
L0034  mov      x1, x22
L0035  mov      x2, xzr
L0036  bl       FP::op_Addition
L0037  str      x0, [x20]
L0038  ldr      w8, [x21, #0x50]
L0039  cmp      w8, #1
L0040  cset     w8, eq
L0041  strb     w8, [x19]
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  ldp      x25, x24, [sp], #0x40
L0046  ret

; 98905  BuffFuncReviseDotTriggerInterval::ProcessReverseBuffTriggerIntervalOwner(buffId, attrConfig, rate, stayfont)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  ldrb     w8, [x24, #0xd53]
L0006  mov      x19, x4
L0007  mov      x20, x3
L0008  mov      x22, x2
L0009  mov      w23, w1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x24, #0xd53]
L0017  ldr      w8, [x21, #0x38]
L0018  cmp      w8, #2
L0019  b.ne     L0042
L0020  adrp     x25, ext_00001
L0021  ldr      x24, [x20]
L0022  ldr      x25, [x25, #0x698]
L0023  mov      x0, x21
L0024  mov      w1, w23
L0025  mov      x2, x22
L0026  bl       BuffFuncReviseDotTriggerInterval::GetReverseRate
L0027  ldr      x8, [x25]
L0028  mov      x22, x0
L0029  ldr      w9, [x8, #0xe0]
L0030  cbnz     w9, L0033
L0031  mov      x0, x8
L0032  bl       ext_00016
L0033  mov      x0, x24
L0034  mov      x1, x22
L0035  mov      x2, xzr
L0036  bl       FP::op_Addition
L0037  str      x0, [x20]
L0038  ldr      w8, [x21, #0x50]
L0039  cmp      w8, #1
L0040  cset     w8, eq
L0041  strb     w8, [x19]
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  ldp      x25, x24, [sp], #0x40
L0046  ret

; 98906  BuffFuncReviseDotTriggerInterval::GetReverseRate(buffId, attrConfig)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x23, ext_00184
L0006  ldrb     w8, [x22, #0xd54]
L0007  ldr      x23, [x23, #0x9a0]
L0008  mov      x20, x2
L0009  mov      w21, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x9a0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00017
L0019  ldr      x0, [x0, #0x958]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00017
L0022  ldr      x0, [x0, #0x980]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00017
L0025  ldr      x0, [x0, #0x960]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x22, #0xd54]
L0029  ldr      x0, [x23]
L0030  bl       ext_00030
L0031  cbz      x0, L0115
L0032  mov      w1, w21
L0033  mov      x2, xzr
L0034  bl       BuffConfigMgr::GetBuffConfig
L0035  ldr      w8, [x19, #0x3c]
L0036  cmp      w8, #3
L0037  b.eq     L0062
L0038  cmp      w8, #2
L0039  b.eq     L0049
L0040  cmp      w8, #1
L0041  b.ne     L0100
L0042  ldr      w8, [x19, #0x40]
L0043  cmp      w8, w21
L0044  b.eq     L0098
L0045  ldr      w8, [x19, #0x44]
L0046  cmp      w8, w21
L0047  b.eq     L0098
L0048  b        L0100
L0049  cbz      x0, L0100
L0050  ldr      x8, [x0, #0x10]
L0051  cbz      x8, L0115
L0052  ldr      x8, [x8, #0x28]
L0053  cbz      x8, L0115
L0054  ldrh     w8, [x8, #0x10]
L0055  ldr      w9, [x19, #0x40]
L0056  cmp      w9, w8
L0057  b.eq     L0098
L0058  ldr      w9, [x19, #0x44]
L0059  cmp      w9, w8
L0060  b.eq     L0098
L0061  b        L0100
L0062  adrp     x21, ext_00017
L0063  ldr      x21, [x21, #0x980]
L0064  cbz      x20, L0074
L0065  ldr      x8, [x20, #0x28]
L0066  cbz      x8, L0075
L0067  ldr      w1, [x8, #0x10]
L0068  ldr      x2, [x21]
L0069  add      x0, sp, #8
L0070  str      xzr, [sp, #8]
L0071  bl       ext_00227
L0072  ldr      x8, [sp, #8]
L0073  b        L0075
L0074  mov      x8, xzr
L0075  tst      w8, #0xff
L0076  b.eq     L0081
L0077  ldr      w9, [x19, #0x40]
L0078  lsr      x8, x8, #0x20
L0079  cmp      w9, w8
L0080  b.eq     L0098
L0081  cbz      x20, L0091
L0082  ldr      x8, [x20, #0x28]
L0083  cbz      x8, L0092
L0084  ldr      w1, [x8, #0x10]
L0085  ldr      x2, [x21]
L0086  add      x0, sp, #8
L0087  str      xzr, [sp, #8]
L0088  bl       ext_00227
L0089  ldr      x8, [sp, #8]
L0090  b        L0092
L0091  mov      x8, xzr
L0092  tst      w8, #0xff
L0093  b.eq     L0100
L0094  ldr      w9, [x19, #0x44]
L0095  lsr      x8, x8, #0x20
L0096  cmp      w9, w8
L0097  b.ne     L0100
L0098  add      x8, x19, #0x48
L0099  b        L0109
L0100  adrp     x19, ext_00001
L0101  ldr      x19, [x19, #0x698]
L0102  ldr      x0, [x19]
L0103  ldr      w8, [x0, #0xe0]
L0104  cbnz     w8, L0107
L0105  bl       ext_00016
L0106  ldr      x0, [x19]
L0107  ldr      x8, [x0, #0xb8]
L0108  add      x8, x8, #0x30
L0109  ldr      x0, [x8]
L0110  ldp      x19, x30, [sp, #0x30]
L0111  ldp      x21, x20, [sp, #0x20]
L0112  ldp      x23, x22, [sp, #0x10]
L0113  add      sp, sp, #0x40
L0114  ret
L0115  bl       ext_00011

; 98907  BuffFuncReviseDotTriggerInterval::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
