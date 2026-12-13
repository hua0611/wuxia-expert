; 100839  ParamConfigMgr::.ctor()
L0000  sub      sp, sp, #0x60
L0001  str      x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x24, ext_00000
L0006  adrp     x23, ext_00001
L0007  adrp     x20, ext_00001
L0008  adrp     x22, ext_00191
L0009  adrp     x21, ext_00137
L0010  ldrb     w8, [x24, #0x831]
L0011  ldr      x23, [x23, #0xb10]
L0012  ldr      x20, [x20, #0xb18]
L0013  ldr      x22, [x22, #0x190]
L0014  ldr      x21, [x21, #0x480]
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0049
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xb18]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0x198]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xb10]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0x1a0]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0x1a8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00191
L0033  ldr      x0, [x0, #0x1b0]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00191
L0036  ldr      x0, [x0, #0x190]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0x1b8]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00191
L0042  ldr      x0, [x0, #0x1c0]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00137
L0045  ldr      x0, [x0, #0x480]
L0046  bl       ext_00002
L0047  mov      w8, #1
L0048  strb     w8, [x24, #0x831]
L0049  adrp     x24, ext_00191
L0050  ldr      x24, [x24, #0x1c0]
L0051  ldr      x0, [x23]
L0052  stp      xzr, xzr, [sp, #0x10]
L0053  str      xzr, [sp, #8]
L0054  bl       ext_00004
L0055  ldr      x1, [x20]
L0056  mov      x20, x0
L0057  bl       ext_00052
L0058  str      x20, [x19, #0x10]
L0059  ldr      x1, [x22]
L0060  mov      x0, x19
L0061  bl       ext_00167
L0062  ldr      x0, [x21]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  ldr      x0, [x24]
L0067  bl       ext_00393
L0068  cbz      x0, L0096
L0069  adrp     x8, ext_00191
L0070  ldr      x8, [x8, #0x1b8]
L0071  adrp     x20, ext_00191
L0072  adrp     x22, ext_00191
L0073  adrp     x21, ext_00191
L0074  ldr      x1, [x8]
L0075  ldr      x20, [x20, #0x1a8]
L0076  ldr      x22, [x22, #0x198]
L0077  ldr      x21, [x21, #0x1a0]
L0078  add      x8, sp, #8
L0079  bl       ext_00126
L0080  ldr      x1, [x20]
L0081  add      x0, sp, #8
L0082  bl       ext_00127
L0083  tbz      w0, #0, L0093
L0084  ldr      x8, [sp, #0x18]
L0085  cbz      x8, L0102
L0086  ldr      x0, [x19, #0x10]
L0087  cbz      x0, L0103
L0088  ldr      w1, [x8, #0x10]
L0089  ldr      x2, [x8, #0x18]
L0090  ldr      x3, [x22]
L0091  bl       ext_00198
L0092  b        L0080
L0093  ldr      x1, [x21]
L0094  add      x0, sp, #8
L0095  bl       ext_00128
L0096  ldp      x19, x30, [sp, #0x50]
L0097  ldp      x21, x20, [sp, #0x40]
L0098  ldp      x23, x22, [sp, #0x30]
L0099  ldr      x24, [sp, #0x20]
L0100  add      sp, sp, #0x60
L0101  ret
L0102  bl       ext_00011
L0103  bl       ext_00011
L0104  b        L0107
L0105  b        L0107
L0106  b        L0107
L0107  mov      x19, x0
L0108  cmp      w1, #1
L0109  b.ne     L0120
L0110  mov      x0, x19
L0111  bl       ext_00129
L0112  ldr      x20, [x0]
L0113  bl       ext_00130
L0114  ldr      x1, [x21]
L0115  add      x0, sp, #8
L0116  bl       ext_00128
L0117  cbz      x20, L0096
L0118  mov      x0, x20
L0119  bl       ext_00131
L0120  mov      x20, xzr
L0121  b        L0123
L0122  mov      x19, x0
L0123  ldr      x1, [x21]
L0124  add      x0, sp, #8
L0125  bl       ext_00128
L0126  cbnz     x20, L0129
L0127  mov      x0, x19
L0128  bl       ext_00132
L0129  mov      x0, x20
L0130  bl       ext_00131
L0131  bl       ext_00133

; 100840  ParamConfigMgr::GetIntParam(paramID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x832]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x832]
L0015  mov      x0, x20
L0016  mov      w1, w19
L0017  bl       ParamConfigMgr::GetFloatParam
L0018  ldr      x8, [x21]
L0019  str      x0, [sp, #8]
L0020  ldr      w9, [x8, #0xe0]
L0021  cbnz     w9, L0024
L0022  mov      x0, x8
L0023  bl       ext_00016
L0024  add      x0, sp, #8
L0025  mov      x1, xzr
L0026  bl       FP::AsInt
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  ldr      x22, [sp], #0x30
L0030  ret

; 100841  ParamConfigMgr::GetFloatParam(paramID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x833]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0x1c8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x833]
L0018  ldr      x0, [x21]
L0019  str      xzr, [sp, #8]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, wzr
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  str      x0, [sp, #8]
L0027  ldr      x0, [x20, #0x10]
L0028  cbz      x0, L0040
L0029  adrp     x8, ext_00191
L0030  ldr      x8, [x8, #0x1c8]
L0031  add      x2, sp, #8
L0032  mov      w1, w19
L0033  ldr      x3, [x8]
L0034  bl       ext_00197
L0035  ldr      x0, [sp, #8]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011
