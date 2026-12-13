; 98892  BuffFuncReviseBuffTime::OnCreate()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xd47]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00017
L0010  ldr      x0, [x0, #0x508]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xd47]
L0014  str      xzr, [sp, #8]
L0015  ldr      x8, [x19, #0x50]
L0016  cbz      x8, L0106
L0017  ldr      w9, [x8, #0x1c]
L0018  adrp     x20, ext_00001
L0019  ldr      x20, [x20, #0x698]
L0020  mov      x0, x19
L0021  add      w9, w9, #1
L0022  mov      w1, wzr
L0023  stp      wzr, w9, [x8, #0x18]
L0024  bl       BuffFuncReviseBuffTime::GetFuncParam
L0025  ldr      x8, [x20]
L0026  str      x0, [sp, #8]
L0027  ldr      w9, [x8, #0xe0]
L0028  cbnz     w9, L0031
L0029  mov      x0, x8
L0030  bl       ext_00016
L0031  add      x0, sp, #8
L0032  mov      x1, xzr
L0033  bl       FP::AsInt
L0034  str      w0, [x19, #0x38]
L0035  mov      w1, #1
L0036  mov      x0, x19
L0037  bl       BuffFuncReviseBuffTime::GetFuncParam
L0038  str      x0, [x19, #0x40]
L0039  mov      w1, #2
L0040  mov      x0, x19
L0041  bl       BuffFuncReviseBuffTime::GetFuncParam
L0042  str      x0, [sp, #8]
L0043  add      x0, sp, #8
L0044  mov      x1, xzr
L0045  bl       FP::AsInt
L0046  str      w0, [x19, #0x48]
L0047  mov      w1, #3
L0048  mov      x0, x19
L0049  bl       BuffFuncReviseBuffTime::GetFuncParam
L0050  str      x0, [sp, #8]
L0051  add      x0, sp, #8
L0052  mov      x1, xzr
L0053  bl       FP::AsInt
L0054  mov      w1, w0
L0055  mov      x0, x19
L0056  bl       BuffFuncReviseBuffTime::AddToList
L0057  mov      w1, #4
L0058  mov      x0, x19
L0059  bl       BuffFuncReviseBuffTime::GetFuncParam
L0060  str      x0, [sp, #8]
L0061  add      x0, sp, #8
L0062  mov      x1, xzr
L0063  bl       FP::AsInt
L0064  mov      w1, w0
L0065  mov      x0, x19
L0066  bl       BuffFuncReviseBuffTime::AddToList
L0067  mov      w1, #5
L0068  mov      x0, x19
L0069  bl       BuffFuncReviseBuffTime::GetFuncParam
L0070  str      x0, [sp, #8]
L0071  add      x0, sp, #8
L0072  mov      x1, xzr
L0073  bl       FP::AsInt
L0074  mov      w1, w0
L0075  mov      x0, x19
L0076  bl       BuffFuncReviseBuffTime::AddToList
L0077  mov      w1, #6
L0078  mov      x0, x19
L0079  bl       BuffFuncReviseBuffTime::GetFuncParam
L0080  str      x0, [sp, #8]
L0081  add      x0, sp, #8
L0082  mov      x1, xzr
L0083  bl       FP::AsInt
L0084  mov      w1, w0
L0085  mov      x0, x19
L0086  bl       BuffFuncReviseBuffTime::AddToList
L0087  mov      w1, #7
L0088  mov      x0, x19
L0089  bl       BuffFuncReviseBuffTime::GetFuncParam
L0090  str      x0, [sp, #8]
L0091  add      x0, sp, #8
L0092  mov      x1, xzr
L0093  bl       FP::AsInt
L0094  mov      w1, w0
L0095  mov      x0, x19
L0096  bl       BuffFuncReviseBuffTime::AddToList
L0097  ldr      x8, [x19, #0x20]
L0098  cbz      x8, L0106
L0099  ldr      x0, [x8, #0xa0]
L0100  cbz      x0, L0106
L0101  ldr      x1, [x19, #0x10]
L0102  bl       BuffManger::ReviseCurrentBuffTimeByFunc
L0103  ldp      x19, x30, [sp, #0x10]
L0104  ldr      x20, [sp], #0x20
L0105  ret
L0106  bl       ext_00011

; 98893  BuffFuncReviseBuffTime::AddToList(value)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xd48]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0x558]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xd48]
L0012  cmp      w19, #1
L0013  b.lt     L0032
L0014  ldr      x0, [x20, #0x50]
L0015  cbz      x0, L0042
L0016  adrp     x9, ext_00023
L0017  ldr      x9, [x9, #0x558]
L0018  ldr      w10, [x0, #0x1c]
L0019  ldr      x8, [x0, #0x10]
L0020  ldr      x9, [x9]
L0021  add      w10, w10, #1
L0022  str      w10, [x0, #0x1c]
L0023  cbz      x8, L0042
L0024  ldrsw    x10, [x0, #0x18]
L0025  ldr      w11, [x8, #0x18]
L0026  cmp      w10, w11
L0027  b.hs     L0035
L0028  add      w9, w10, #1
L0029  add      x8, x8, x10, lsl #2
L0030  str      w9, [x0, #0x18]
L0031  str      w19, [x8, #0x20]
L0032  ldp      x19, x30, [sp, #0x10]
L0033  ldp      x21, x20, [sp], #0x20
L0034  ret
L0035  ldr      x8, [x9, #0x20]
L0036  mov      w1, w19
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldr      x8, [x8, #0xc0]
L0039  ldr      x2, [x8, #0x70]
L0040  ldp      x21, x20, [sp], #0x20
L0041  b        ext_00088
L0042  bl       ext_00011

; 98894  BuffFuncReviseBuffTime::ProcessReviseBuffTime(buffId, baseConfig, addTime, rateMultiplier)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  ldrb     w8, [x24, #0xd49]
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
L0016  strb     w8, [x24, #0xd49]
L0017  mov      x0, x21
L0018  mov      w1, w23
L0019  mov      x2, x22
L0020  bl       BuffFuncReviseBuffTime::IsTargetBuff
L0021  tbz      w0, #0, L0057
L0022  ldr      w8, [x21, #0x38]
L0023  adrp     x22, ext_00001
L0024  ldr      x22, [x22, #0x698]
L0025  cmp      w8, #2
L0026  b.eq     L0041
L0027  cmp      w8, #1
L0028  b.ne     L0057
L0029  ldr      x0, [x22]
L0030  ldr      x19, [x20]
L0031  ldr      x21, [x21, #0x40]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      x0, x19
L0036  mov      x1, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_Addition
L0039  str      x0, [x20]
L0040  b        L0057
L0041  ldr      x0, [x22]
L0042  ldr      x20, [x19]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0047
L0045  bl       ext_00016
L0046  ldr      x0, [x22]
L0047  ldr      x8, [x0, #0xb8]
L0048  ldr      x1, [x21, #0x40]
L0049  mov      x2, xzr
L0050  ldr      x0, [x8, #0x18]
L0051  bl       FP::op_Addition
L0052  mov      x1, x0
L0053  mov      x0, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Multiply
L0056  str      x0, [x19]
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  ldr      x24, [sp], #0x40
L0061  ret

; 98895  BuffFuncReviseBuffTime::GetFuncParam(index)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xd4a]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xd4a]
L0012  ldr      x8, [x20, #0x18]
L0013  cbz      x8, L0024
L0014  tbnz     w19, #0x1f, L0024
L0015  ldr      x8, [x8, #0x18]
L0016  cbz      x8, L0024
L0017  ldr      w9, [x8, #0x18]
L0018  cmp      w9, w19
L0019  b.le     L0024
L0020  b.ls     L0037
L0021  add      x8, x8, w19, sxtw #3
L0022  add      x8, x8, #0x20
L0023  b        L0033
L0024  adrp     x19, ext_00001
L0025  ldr      x19, [x19, #0x698]
L0026  ldr      x0, [x19]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x19]
L0031  ldr      x8, [x0, #0xb8]
L0032  add      x8, x8, #0x30
L0033  ldr      x0, [x8]
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00012

; 98896  BuffFuncReviseBuffTime::IsTargetBuff(buffId, baseConfig)
L0000  ldr      w8, [x0, #0x48]
L0001  cmp      w8, #2
L0002  b.eq     L0006
L0003  cmp      w8, #1
L0004  b.ne     L0009
L0005  b        BuffFuncReviseBuffTime::IsTargetValue
L0006  cbz      x2, L0009
L0007  ldrb     w1, [x2, #0x16]
L0008  b        BuffFuncReviseBuffTime::IsTargetValue
L0009  mov      w0, wzr
L0010  ret

; 98897  BuffFuncReviseBuffTime::IsTargetValue(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xd4b]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x538]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x548]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xd4b]
L0016  ldr      x0, [x20, #0x50]
L0017  cbz      x0, L0032
L0018  adrp     x22, ext_00023
L0019  ldr      x22, [x22, #0x548]
L0020  mov      w21, wzr
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w21, w8
L0023  b.ge     L0033
L0024  ldr      x2, [x22]
L0025  mov      w1, w21
L0026  bl       ext_00193
L0027  cmp      w0, w19
L0028  b.eq     L0035
L0029  ldr      x0, [x20, #0x50]
L0030  add      w21, w21, #1
L0031  cbnz     x0, L0021
L0032  bl       ext_00011
L0033  mov      w0, wzr
L0034  b        L0036
L0035  mov      w0, #1
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret

; 98898  BuffFuncReviseBuffTime::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00023
L0005  adrp     x20, ext_00194
L0006  ldrb     w8, [x21, #0xd4c]
L0007  ldr      x22, [x22, #0x580]
L0008  ldr      x20, [x20, #0x1a0]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00194
L0012  ldr      x0, [x0, #0x1a0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0x580]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xd4c]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x2, [x20]
L0022  mov      w1, #5
L0023  mov      x20, x0
L0024  bl       ext_00195
L0025  str      x20, [x19, #0x50]
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  mov      x1, xzr
L0030  ldr      x22, [sp], #0x30
L0031  b        BuffBaseFunc::.ctor
