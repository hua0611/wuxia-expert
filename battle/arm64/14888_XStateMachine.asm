; 100373  XStateMachine::Awake()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00336
L0004  adrp     x22, ext_00332
L0005  adrp     x20, ext_00332
L0006  ldrb     w8, [x21, #0xbf]
L0007  ldr      x22, [x22, #0x6b0]
L0008  ldr      x20, [x20, #0x6b8]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x6b8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x6b0]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xbf]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00055
L0024  ldr      x8, [x19]
L0025  str      x20, [x19, #0x20]
L0026  mov      x0, x19
L0027  ldp      x9, x1, [x8, #0x1d8]
L0028  blr      x9
L0029  ldr      x8, [x19]
L0030  mov      x0, x19
L0031  ldp      x9, x1, [x8, #0x1e8]
L0032  blr      x9
L0033  ldr      x0, [x19, #0x30]
L0034  cbz      x0, L0042
L0035  ldr      x8, [x0]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  mov      x1, xzr
L0039  ldp      x3, x2, [x8, #0x1a8]
L0040  ldr      x22, [sp], #0x30
L0041  br       x3
L0042  bl       ext_00011

; 100374  XStateMachine::OnCreate()
L0000  ret

; 100375  XStateMachine::initializeStateMachine()
L0000  ret

; 100376  XStateMachine::AddState(s)
L0000  sub      sp, sp, #0x70
L0001  stp      x23, x22, [sp, #0x40]
L0002  stp      x21, x20, [sp, #0x50]
L0003  stp      x19, x30, [sp, #0x60]
L0004  adrp     x21, ext_00336
L0005  ldrb     w8, [x21, #0xc0]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00332
L0010  ldr      x0, [x0, #0x658]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x660]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x668]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x670]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00332
L0022  ldr      x0, [x0, #0x678]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00332
L0025  ldr      x0, [x0, #0x680]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x21, #0xc0]
L0029  stp      xzr, xzr, [sp, #0x28]
L0030  str      xzr, [sp, #0x20]
L0031  ldr      x0, [x20, #0x20]
L0032  cbz      x0, L0119
L0033  adrp     x23, ext_00332
L0034  ldr      w8, [x0, #0x18]
L0035  ldr      x23, [x23, #0x670]
L0036  cbz      w8, L0065
L0037  adrp     x8, ext_00332
L0038  ldr      x8, [x8, #0x678]
L0039  adrp     x22, ext_00332
L0040  adrp     x21, ext_00332
L0041  ldr      x1, [x8]
L0042  ldr      x22, [x22, #0x660]
L0043  ldr      x21, [x21, #0x658]
L0044  add      x8, sp, #8
L0045  bl       ext_00126
L0046  ldur     q0, [sp, #8]
L0047  ldr      x8, [sp, #0x18]
L0048  str      q0, [sp, #0x20]
L0049  str      x8, [sp, #0x30]
L0050  ldr      x1, [x22]
L0051  add      x0, sp, #0x20
L0052  bl       ext_00127
L0053  tbz      w0, #0, L0077
L0054  ldr      x8, [sp, #0x30]
L0055  cbz      x8, L0117
L0056  cbz      x19, L0118
L0057  ldr      w8, [x8, #0x18]
L0058  ldr      w9, [x19, #0x18]
L0059  cmp      w8, w9
L0060  b.ne     L0050
L0061  ldr      x1, [x21]
L0062  add      x0, sp, #0x20
L0063  bl       ext_00128
L0064  b        L0112
L0065  ldr      w10, [x0, #0x1c]
L0066  ldr      x8, [x0, #0x10]
L0067  ldr      x9, [x23]
L0068  add      w10, w10, #1
L0069  str      w10, [x0, #0x1c]
L0070  cbz      x8, L0119
L0071  ldr      w10, [x8, #0x18]
L0072  cbz      w10, L0103
L0073  mov      w9, #1
L0074  str      w9, [x0, #0x18]
L0075  str      x19, [x8, #0x20]
L0076  b        L0108
L0077  ldr      x1, [x21]
L0078  add      x0, sp, #0x20
L0079  bl       ext_00128
L0080  ldr      x0, [x20, #0x20]
L0081  cbz      x0, L0119
L0082  ldr      w10, [x0, #0x1c]
L0083  ldr      x8, [x0, #0x10]
L0084  ldr      x9, [x23]
L0085  add      w10, w10, #1
L0086  str      w10, [x0, #0x1c]
L0087  cbz      x8, L0119
L0088  ldrsw    x10, [x0, #0x18]
L0089  ldr      w11, [x8, #0x18]
L0090  cmp      w10, w11
L0091  b.hs     L0097
L0092  add      w9, w10, #1
L0093  add      x8, x8, x10, lsl #3
L0094  str      w9, [x0, #0x18]
L0095  str      x19, [x8, #0x20]
L0096  b        L0112
L0097  ldr      x8, [x9, #0x20]
L0098  mov      x1, x19
L0099  ldr      x8, [x8, #0xc0]
L0100  ldr      x2, [x8, #0x70]
L0101  bl       ext_00075
L0102  b        L0112
L0103  ldr      x8, [x9, #0x20]
L0104  mov      x1, x19
L0105  ldr      x8, [x8, #0xc0]
L0106  ldr      x2, [x8, #0x70]
L0107  bl       ext_00075
L0108  str      x19, [x20, #0x30]
L0109  cbz      x19, L0119
L0110  ldr      w8, [x19, #0x18]
L0111  str      w8, [x20, #0x28]
L0112  ldp      x19, x30, [sp, #0x60]
L0113  ldp      x21, x20, [sp, #0x50]
L0114  ldp      x23, x22, [sp, #0x40]
L0115  add      sp, sp, #0x70
L0116  ret
L0117  bl       ext_00011
L0118  bl       ext_00011
L0119  bl       ext_00011
L0120  b        L0122
L0121  b        L0122
L0122  mov      x21, x0
L0123  cmp      w1, #1
L0124  b.ne     L0137
L0125  mov      x0, x21
L0126  bl       ext_00129
L0127  ldr      x22, [x0]
L0128  bl       ext_00130
L0129  adrp     x8, ext_00332
L0130  ldr      x8, [x8, #0x658]
L0131  add      x0, sp, #0x20
L0132  ldr      x1, [x8]
L0133  bl       ext_00128
L0134  cbz      x22, L0080
L0135  mov      x0, x22
L0136  bl       ext_00131
L0137  mov      x22, xzr
L0138  b        L0140
L0139  mov      x21, x0
L0140  adrp     x8, ext_00332
L0141  ldr      x8, [x8, #0x658]
L0142  ldr      x1, [x8]
L0143  add      x0, sp, #0x20
L0144  bl       ext_00128
L0145  cbnz     x22, L0148
L0146  mov      x0, x21
L0147  bl       ext_00132
L0148  mov      x0, x22
L0149  bl       ext_00131
L0150  bl       ext_00133

; 100377  XStateMachine::PerformTransition(trans, data)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00336
L0005  adrp     x22, ext_00332
L0006  ldrb     w8, [x23, #0xc1]
L0007  ldr      x22, [x22, #0x698]
L0008  mov      x20, x2
L0009  mov      w21, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00332
L0013  ldr      x0, [x0, #0x680]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00332
L0016  ldr      x0, [x0, #0x6a8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00332
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x23, #0xc1]
L0023  ldr      x8, [x22]
L0024  ldr      x8, [x8, #0xb8]
L0025  ldr      w8, [x8]
L0026  cmp      w8, w21
L0027  b.eq     L0081
L0028  ldr      x0, [x19, #0x30]
L0029  cbz      x0, L0086
L0030  mov      w1, w21
L0031  bl       SMBaseState::GetOutputState
L0032  ldr      x8, [x22]
L0033  ldr      x8, [x8, #0xb8]
L0034  ldr      w8, [x8, #4]
L0035  cmp      w0, w8
L0036  b.eq     L0081
L0037  mov      w21, w0
L0038  ldr      x0, [x19, #0x20]
L0039  cbz      x0, L0086
L0040  adrp     x25, ext_00332
L0041  ldr      x22, [x19, #0x30]
L0042  ldr      x25, [x25, #0x6a8]
L0043  mov      w23, wzr
L0044  ldr      w8, [x0, #0x18]
L0045  cmp      w23, w8
L0046  b.ge     L0059
L0047  ldr      x2, [x25]
L0048  mov      w1, w23
L0049  bl       ext_00039
L0050  cbz      x0, L0086
L0051  ldr      w8, [x0, #0x18]
L0052  mov      x24, x0
L0053  cmp      w8, w21
L0054  b.eq     L0060
L0055  ldr      x0, [x19, #0x20]
L0056  add      w23, w23, #1
L0057  cbnz     x0, L0044
L0058  b        L0086
L0059  mov      x24, xzr
L0060  cbz      x22, L0086
L0061  ldr      x8, [x22]
L0062  mov      x0, x22
L0063  ldp      x9, x1, [x8, #0x1b8]
L0064  blr      x9
L0065  ldr      w8, [x19, #0x28]
L0066  str      x24, [x19, #0x30]
L0067  stp      w21, w8, [x19, #0x28]
L0068  cbz      x24, L0086
L0069  ldr      x9, [x24]
L0070  str      w8, [x24, #0x20]
L0071  mov      x0, x24
L0072  mov      x1, x20
L0073  ldp      x8, x2, [x9, #0x1a8]
L0074  blr      x8
L0075  ldr      x8, [x19]
L0076  mov      x0, x19
L0077  ldp      x9, x1, [x8, #0x1f8]
L0078  blr      x9
L0079  ldr      x8, [x19, #0x30]
L0080  cbz      x8, L0086
L0081  ldp      x19, x30, [sp, #0x30]
L0082  ldp      x21, x20, [sp, #0x20]
L0083  ldp      x23, x22, [sp, #0x10]
L0084  ldp      x25, x24, [sp], #0x40
L0085  ret
L0086  bl       ext_00011

; 100378  XStateMachine::OnStateChange()
L0000  ret

; 100379  XStateMachine::OnDestroy()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00336
L0005  ldrb     w8, [x20, #0xc2]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00332
L0009  ldr      x0, [x0, #0x6c0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00332
L0012  ldr      x0, [x0, #0x6c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00332
L0015  ldr      x0, [x0, #0x6d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00332
L0018  ldr      x0, [x0, #0x6d8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xc2]
L0022  ldr      x0, [x19, #0x30]
L0023  cbz      x0, L0031
L0024  ldr      x8, [x0]
L0025  mov      w9, #1
L0026  strb     w9, [x0, #0x1c]
L0027  ldp      x9, x1, [x8, #0x1b8]
L0028  blr      x9
L0029  str      xzr, [x19, #0x30]
L0030  str      wzr, [x19, #0x28]
L0031  ldr      x19, [x19, #0x20]
L0032  cbz      x19, L0073
L0033  adrp     x22, ext_00332
L0034  ldr      x22, [x22, #0x6d8]
L0035  ldr      x0, [x22]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0040
L0038  bl       ext_00016
L0039  ldr      x0, [x22]
L0040  ldr      x8, [x0, #0xb8]
L0041  adrp     x23, ext_00332
L0042  ldr      x20, [x8, #8]
L0043  ldr      x23, [x23, #0x6c8]
L0044  cbnz     x20, L0065
L0045  adrp     x24, ext_00332
L0046  adrp     x20, ext_00332
L0047  ldr      w8, [x0, #0xe0]
L0048  ldr      x24, [x24, #0x6c0]
L0049  ldr      x20, [x20, #0x6d0]
L0050  cbnz     w8, L0053
L0051  bl       ext_00016
L0052  ldr      x0, [x22]
L0053  ldr      x8, [x0, #0xb8]
L0054  ldr      x0, [x24]
L0055  ldr      x21, [x8]
L0056  bl       ext_00004
L0057  ldr      x2, [x20]
L0058  mov      x1, x21
L0059  mov      x3, xzr
L0060  mov      x20, x0
L0061  bl       ext_00028
L0062  ldr      x8, [x22]
L0063  ldr      x8, [x8, #0xb8]
L0064  str      x20, [x8, #8]
L0065  ldr      x2, [x23]
L0066  mov      x0, x19
L0067  mov      x1, x20
L0068  ldp      x19, x30, [sp, #0x30]
L0069  ldp      x21, x20, [sp, #0x20]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x24, [sp], #0x40
L0072  b        ext_00339
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  ldr      x24, [sp], #0x40
L0077  ret

; 100380  XStateMachine::.ctor()
L0000  mov      x1, xzr
L0001  b        ActorEntityCmpt::.ctor
