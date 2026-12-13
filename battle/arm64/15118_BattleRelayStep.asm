; 101810  BattleRelayStep::get_SmoothWindowCount()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x58]
L0002  cbz      x8, L0006
L0003  ldr      w0, [x8, #0x3c]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101811  BattleRelayStep::get_RealFps()
L0000  adrp     x8, ext_00500
L0001  ldr      s0, [x0, #0x48]
L0002  ldr      s1, [x8, #0xccc]
L0003  fcmp     s0, s1
L0004  b.ls     L0022
L0005  ldr      s1, [x0, #0x4c]
L0006  adrp     x10, ext_00169
L0007  ldr      d4, [x10, #0xe28]
L0008  mov      w8, #0x7f800000
L0009  scvtf    s1, s1
L0010  fcvt     d2, s0
L0011  fmov     s3, w8
L0012  fdiv     s0, s1, s0
L0013  mov      w9, #-0x80000000
L0014  fcvtzs   w8, s0
L0015  fcmp     s0, s3
L0016  csel     w8, w9, w8, eq
L0017  fcmp     d2, d4
L0018  str      w8, [x0, #0x50]
L0019  b.le     L0023
L0020  str      xzr, [x0, #0x48]
L0021  b        L0023
L0022  ldr      w8, [x0, #0x50]
L0023  mov      w0, w8
L0024  ret

; 101812  BattleRelayStep::BindSource(client, source)
L0000  stp      x2, x1, [x0, #0x38]
L0001  ret

; 101813  BattleRelayStep::OnInit()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa31]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xa31]
L0012  str      xzr, [sp, #8]
L0013  ldr      x8, [x19, #0x10]
L0014  cbz      x8, L0047
L0015  ldr      x8, [x8, #0x10]
L0016  cbz      x8, L0047
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0x698]
L0019  ldr      x20, [x19, #0x58]
L0020  ldr      w21, [x8, #0x18]
L0021  ldr      x0, [x9]
L0022  ldr      w9, [x0, #0xe0]
L0023  cbnz     w9, L0025
L0024  bl       ext_00016
L0025  mov      w0, w21
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  ldr      x8, [x19, #0x40]
L0029  cbz      x8, L0047
L0030  ldr      x1, [x8, #0x80]
L0031  mov      x2, xzr
L0032  bl       FP::op_Multiply
L0033  str      x0, [sp, #8]
L0034  add      x0, sp, #8
L0035  mov      x1, xzr
L0036  bl       FP::AsInt
L0037  cbz      x20, L0047
L0038  ldr      x2, [x19, #0x38]
L0039  mov      w1, w0
L0040  mov      x0, x20
L0041  mov      x3, xzr
L0042  bl       RelaySmoothTimeFrame::BindSource
L0043  ldp      x19, x30, [sp, #0x20]
L0044  ldp      x21, x20, [sp, #0x10]
L0045  add      sp, sp, #0x30
L0046  ret
L0047  bl       ext_00011

; 101814  BattleRelayStep::UpdateStep()
L0000  str      d8, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xa32]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x9d0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xa32]
L0015  strb     wzr, [sp, #0xc]
L0016  ldr      x0, [x19, #0x40]
L0017  cbz      x0, L0158
L0018  adrp     x24, ext_00001
L0019  ldr      x24, [x24, #0x9d0]
L0020  mov      x1, xzr
L0021  bl       BattleClient::get_IsTraceReady
L0022  ldrb     w9, [x19, #0x60]
L0023  adrp     x21, ext_00001
L0024  ldr      x21, [x21, #0xa00]
L0025  and      w8, w0, #1
L0026  mov      w20, w0
L0027  cmp      w9, w8
L0028  adrp     x25, ext_00000
L0029  b.ne     L0032
L0030  tbnz     w20, #0, L0034
L0031  b        L0040
L0032  strb     w8, [x19, #0x60]
L0033  tbz      w20, #0, L0036
L0034  mov      w22, wzr
L0035  b        L0075
L0036  ldr      x0, [x19, #0x58]
L0037  cbz      x0, L0158
L0038  mov      x1, xzr
L0039  bl       RelaySmoothTimeFrame::ResetWindow
L0040  ldrb     w8, [x25, #0x6ec]
L0041  cbnz     w8, L0047
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xa00]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x25, #0x6ec]
L0047  ldr      x8, [x21]
L0048  ldr      x8, [x8, #0xb8]
L0049  ldr      x22, [x8]
L0050  cbz      x22, L0158
L0051  ldr      x8, [x22]
L0052  ldr      x1, [x24]
L0053  ldrh     w9, [x8, #0x12e]
L0054  cbz      x9, L0063
L0055  ldr      x10, [x8, #0xb0]
L0056  add      x10, x10, #8
L0057  ldur     x11, [x10, #-8]
L0058  cmp      x11, x1
L0059  b.eq     L0067
L0060  subs     x9, x9, #1
L0061  add      x10, x10, #0x10
L0062  b.ne     L0057
L0063  mov      w2, #4
L0064  mov      x0, x22
L0065  bl       ext_00042
L0066  b        L0071
L0067  ldr      w9, [x10]
L0068  add      w9, w9, #4
L0069  add      x8, x8, w9, sxtw #4
L0070  add      x0, x8, #0x138
L0071  ldp      x8, x1, [x0]
L0072  mov      x0, x22
L0073  blr      x8
L0074  mov      w22, w0
L0075  adrp     x8, ext_00500
L0076  ldr      s8, [x8, #0xccc]
L0077  mov      w26, wzr
L0078  mov      w27, #1
L0079  tbz      w20, #0, L0091
L0080  ldr      w8, [x19, #0x30]
L0081  cmp      w26, w8
L0082  b.ge     L0151
L0083  ldr      x0, [x19, #0x38]
L0084  cbz      x0, L0158
L0085  ldr      w8, [x19, #0x1c]
L0086  mov      x2, xzr
L0087  add      w1, w8, #1
L0088  bl       RelayFrameDataSet::CanRunNextFrame
L0089  tbnz     w0, #0, L0100
L0090  b        L0151
L0091  ldr      x0, [x19, #0x58]
L0092  cbz      x0, L0158
L0093  ldr      w8, [x19, #0x1c]
L0094  add      x3, sp, #0xc
L0095  mov      w2, w22
L0096  mov      x4, xzr
L0097  add      w1, w8, #1
L0098  bl       RelaySmoothTimeFrame::CanRunNextFrame
L0099  tbz      w0, #0, L0151
L0100  ldr      w8, [x19, #0x1c]
L0101  mov      x0, x19
L0102  add      w1, w8, #1
L0103  str      w1, [x19, #0x1c]
L0104  bl       BattleStep::Simulate
L0105  ldrb     w8, [x25, #0x6ec]
L0106  cbnz     w8, L0110
L0107  mov      x0, x21
L0108  bl       ext_00002
L0109  strb     w27, [x25, #0x6ec]
L0110  ldr      x8, [x21]
L0111  ldr      x8, [x8, #0xb8]
L0112  ldr      x23, [x8]
L0113  cbz      x23, L0158
L0114  ldr      x8, [x23]
L0115  ldr      x1, [x24]
L0116  ldrh     w9, [x8, #0x12e]
L0117  cbz      x9, L0126
L0118  ldr      x10, [x8, #0xb0]
L0119  add      x10, x10, #8
L0120  ldur     x11, [x10, #-8]
L0121  cmp      x11, x1
L0122  b.eq     L0130
L0123  subs     x9, x9, #1
L0124  add      x10, x10, #0x10
L0125  b.ne     L0120
L0126  mov      w2, #3
L0127  mov      x0, x23
L0128  bl       ext_00042
L0129  b        L0134
L0130  ldr      w9, [x10]
L0131  add      w9, w9, #3
L0132  add      x8, x8, w9, sxtw #4
L0133  add      x0, x8, #0x138
L0134  ldp      x8, x1, [x0]
L0135  mov      x0, x23
L0136  add      w26, w26, #1
L0137  blr      x8
L0138  ldr      s1, [x19, #0x54]
L0139  fcmp     s1, s8
L0140  b.le     L0148
L0141  ldr      w8, [x19, #0x4c]
L0142  ldr      s2, [x19, #0x48]
L0143  fsub     s1, s0, s1
L0144  add      w8, w8, #1
L0145  fadd     s1, s1, s2
L0146  str      w8, [x19, #0x4c]
L0147  str      s1, [x19, #0x48]
L0148  str      s0, [x19, #0x54]
L0149  tbz      w20, #0, L0091
L0150  b        L0080
L0151  ldp      x19, x30, [sp, #0x50]
L0152  ldp      x21, x20, [sp, #0x40]
L0153  ldp      x23, x22, [sp, #0x30]
L0154  ldp      x25, x24, [sp, #0x20]
L0155  ldp      x27, x26, [sp, #0x10]
L0156  ldr      d8, [sp], #0x60
L0157  ret
L0158  bl       ext_00011

; 101815  BattleRelayStep::RefreshSmoothFrame()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa33]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa33]
L0011  str      xzr, [sp, #8]
L0012  ldr      x8, [x19, #0x10]
L0013  cbz      x8, L0045
L0014  ldr      x8, [x8, #0x10]
L0015  cbz      x8, L0045
L0016  adrp     x9, ext_00001
L0017  ldr      x9, [x9, #0x698]
L0018  ldr      w20, [x8, #0x18]
L0019  ldr      x0, [x9]
L0020  ldr      w9, [x0, #0xe0]
L0021  cbnz     w9, L0023
L0022  bl       ext_00016
L0023  mov      w0, w20
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  ldr      x8, [x19, #0x40]
L0027  cbz      x8, L0045
L0028  ldr      x1, [x8, #0x80]
L0029  mov      x2, xzr
L0030  bl       FP::op_Multiply
L0031  str      x0, [sp, #8]
L0032  add      x0, sp, #8
L0033  mov      x1, xzr
L0034  bl       FP::AsInt
L0035  ldr      x8, [x19, #0x58]
L0036  cbz      x8, L0045
L0037  ldr      x2, [x19, #0x38]
L0038  mov      w1, w0
L0039  mov      x0, x8
L0040  mov      x3, xzr
L0041  bl       RelaySmoothTimeFrame::BindSource
L0042  ldp      x19, x30, [sp, #0x10]
L0043  ldr      x20, [sp], #0x20
L0044  ret
L0045  bl       ext_00011

; 101816  BattleRelayStep::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00202
L0004  ldrb     w8, [x21, #0xa34]
L0005  ldr      x20, [x20, #0x798]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0x798]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa34]
L0013  mov      w8, #0x32
L0014  str      w8, [x19, #0x30]
L0015  ldr      x0, [x20]
L0016  bl       ext_00004
L0017  mov      x1, xzr
L0018  mov      x20, x0
L0019  bl       RelaySmoothTimeFrame::.ctor
L0020  str      x20, [x19, #0x58]
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  ldp      x21, x20, [sp], #0x20
L0024  b        BattleStep::.ctor
