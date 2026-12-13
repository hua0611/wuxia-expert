; 102242  BattleCmdMgr::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 102243  BattleCmdMgr::.ctor(playerID, context)
L0000  sub      sp, sp, #0x60
L0001  stp      x25, x24, [sp, #0x20]
L0002  stp      x23, x22, [sp, #0x30]
L0003  stp      x21, x20, [sp, #0x40]
L0004  stp      x19, x30, [sp, #0x50]
L0005  adrp     x24, ext_00000
L0006  adrp     x25, ext_00202
L0007  adrp     x22, ext_00202
L0008  adrp     x23, ext_00001
L0009  ldrb     w8, [x24, #0xb2a]
L0010  ldr      x25, [x25, #0xf58]
L0011  ldr      x22, [x22, #0xf60]
L0012  ldr      x23, [x23, #0x698]
L0013  mov      x19, x2
L0014  mov      w21, w1
L0015  mov      x20, x0
L0016  tbnz     w8, #0, L0028
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xf60]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xf58]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x24, #0xb2a]
L0028  ldr      x0, [x25]
L0029  bl       ext_00004
L0030  ldr      x1, [x22]
L0031  mov      x22, x0
L0032  bl       ext_00055
L0033  str      x22, [x20, #0x20]
L0034  ldr      x0, [x23]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0039
L0037  bl       ext_00016
L0038  ldr      x0, [x23]
L0039  ldr      x8, [x0, #0xb8]
L0040  add      x0, sp, #8
L0041  mov      x4, xzr
L0042  ldr      x1, [x8, #0x30]
L0043  stp      xzr, xzr, [sp, #0x10]
L0044  str      xzr, [sp, #8]
L0045  mov      x2, x1
L0046  mov      x3, x1
L0047  bl       TSVector::.ctor
L0048  ldr      x8, [sp, #0x18]
L0049  ldur     q0, [sp, #8]
L0050  mov      w0, #0x64
L0051  mov      x1, xzr
L0052  str      x8, [x20, #0x38]
L0053  stur     q0, [x20, #0x28]
L0054  bl       FP::op_Implicit
L0055  ldr      x8, [x23]
L0056  mov      x2, xzr
L0057  ldr      x8, [x8, #0xb8]
L0058  ldr      x1, [x8, #0x18]
L0059  bl       FP::op_Multiply
L0060  str      x0, [x20, #0x40]
L0061  mov      x0, x20
L0062  mov      x1, xzr
L0063  bl       ext_00015
L0064  str      w21, [x20, #0x18]
L0065  str      x19, [x20, #0x10]
L0066  ldp      x19, x30, [sp, #0x50]
L0067  ldp      x21, x20, [sp, #0x40]
L0068  ldp      x23, x22, [sp, #0x30]
L0069  ldp      x25, x24, [sp, #0x20]
L0070  add      sp, sp, #0x60
L0071  ret

; 102244  BattleCmdMgr::RunFrameCmd()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  ldrb     w8, [x19, #0xb2b]
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xf68]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xf70]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0xb2b]
L0015  ldr      w8, [x20, #0x18]
L0016  cbz      w8, L0025
L0017  ldr      x9, [x20, #0x10]
L0018  cbz      x9, L0051
L0019  ldr      x0, [x9, #0x38]
L0020  cbz      x0, L0051
L0021  sub      w1, w8, #1
L0022  bl       PlayerManager::GetPlayerByIdx
L0023  mov      x19, x0
L0024  b        L0026
L0025  mov      x19, xzr
L0026  ldr      x20, [x20, #0x20]
L0027  cbz      x20, L0051
L0028  ldr      w8, [x20, #0x18]
L0029  cmp      w8, #1
L0030  b.lt     L0047
L0031  adrp     x22, ext_00202
L0032  ldr      x22, [x22, #0xf70]
L0033  mov      w21, wzr
L0034  ldr      x2, [x22]
L0035  mov      x0, x20
L0036  mov      w1, w21
L0037  bl       ext_00039
L0038  cbz      x0, L0051
L0039  ldr      x8, [x0]
L0040  mov      x1, x19
L0041  ldp      x9, x2, [x8, #0x1d8]
L0042  blr      x9
L0043  ldr      w8, [x20, #0x18]
L0044  add      w21, w21, #1
L0045  cmp      w21, w8
L0046  b.lt     L0034
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret
L0051  bl       ext_00011

; 102245  BattleCmdMgr::EndFrame()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xb2c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xf78]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xf68]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xf70]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xb2c]
L0018  ldr      x19, [x19, #0x20]
L0019  cbz      x19, L0059
L0020  ldr      w2, [x19, #0x18]
L0021  cmp      w2, #1
L0022  b.lt     L0043
L0023  adrp     x22, ext_00202
L0024  ldr      x22, [x22, #0xf70]
L0025  mov      w20, wzr
L0026  ldr      x2, [x22]
L0027  mov      x0, x19
L0028  mov      w1, w20
L0029  bl       ext_00039
L0030  cbz      x0, L0059
L0031  ldr      x8, [x0]
L0032  mov      x21, x0
L0033  ldp      x9, x1, [x8, #0x1e8]
L0034  blr      x9
L0035  ldr      x8, [x21]
L0036  mov      x0, x21
L0037  ldp      x9, x1, [x8, #0x1c8]
L0038  blr      x9
L0039  ldr      w2, [x19, #0x18]
L0040  add      w20, w20, #1
L0041  cmp      w20, w2
L0042  b.lt     L0026
L0043  ldr      w8, [x19, #0x1c]
L0044  cmp      w2, #1
L0045  add      w8, w8, #1
L0046  stp      wzr, w8, [x19, #0x18]
L0047  b.lt     L0055
L0048  ldr      x0, [x19, #0x10]
L0049  ldp      x19, x30, [sp, #0x20]
L0050  ldp      x21, x20, [sp, #0x10]
L0051  mov      w1, wzr
L0052  mov      x3, xzr
L0053  ldr      x22, [sp], #0x30
L0054  b        ext_00059
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
L0059  bl       ext_00011

; 102246  BattleCmdMgr::AddCmdData(cmdData)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xb2d]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0x498]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00018
L0012  ldr      x0, [x0, #0xf48]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00018
L0015  ldr      x0, [x0, #0xb58]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xf80]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xb2d]
L0022  mov      x0, x20
L0023  bl       BattleCmdRunFactory::CreateRunData
L0024  cbz      x0, L0033
L0025  ldr      x8, [x19, #0x10]
L0026  mov      x1, x0
L0027  str      x8, [x0, #0x10]
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  add      sp, sp, #0x30
L0032  b        BattleCmdMgr::AddToCmdQueue
L0033  adrp     x8, ext_00018
L0034  ldr      x8, [x8, #0xb58]
L0035  mov      w1, #1
L0036  ldr      x0, [x8]
L0037  bl       ext_00007
L0038  cbz      x20, L0074
L0039  adrp     x8, ext_00018
L0040  ldr      x8, [x8, #0xf48]
L0041  mov      x19, x0
L0042  ldrb     w9, [x20, #0x10]
L0043  add      x1, sp, #0xc
L0044  ldr      x0, [x8]
L0045  strb     w9, [sp, #0xc]
L0046  bl       ext_00040
L0047  cbz      x19, L0074
L0048  mov      x20, x0
L0049  cbz      x0, L0055
L0050  ldr      x8, [x19]
L0051  mov      x0, x20
L0052  ldr      x1, [x8, #0x40]
L0053  bl       ext_00019
L0054  cbz      x0, L0076
L0055  ldr      w8, [x19, #0x18]
L0056  cbz      w8, L0075
L0057  adrp     x8, ext_00023
L0058  ldr      x8, [x8, #0x498]
L0059  str      x20, [x19, #0x20]
L0060  adrp     x20, ext_00202
L0061  ldr      x0, [x8]
L0062  ldr      w8, [x0, #0xe0]
L0063  ldr      x20, [x20, #0xf80]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  ldr      x0, [x20]
L0067  mov      x1, x19
L0068  mov      x2, xzr
L0069  bl       ext_00262
L0070  ldp      x19, x30, [sp, #0x20]
L0071  ldp      x21, x20, [sp, #0x10]
L0072  add      sp, sp, #0x30
L0073  ret
L0074  bl       ext_00011
L0075  bl       ext_00012
L0076  bl       ext_00020
L0077  mov      x1, xzr
L0078  bl       ext_00021

; 102247  BattleCmdMgr::AddToCmdQueue(cmdRun)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xb2e]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0x230]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x238]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0xb2e]
L0018  ldr      x0, [x19, #0x20]
L0019  cbz      x0, L0091
L0020  adrp     x9, ext_00184
L0021  ldr      x9, [x9, #0x238]
L0022  ldr      w10, [x0, #0x1c]
L0023  ldr      x8, [x0, #0x10]
L0024  ldr      x9, [x9]
L0025  add      w10, w10, #1
L0026  str      w10, [x0, #0x1c]
L0027  cbz      x8, L0091
L0028  ldrsw    x10, [x0, #0x18]
L0029  ldr      w11, [x8, #0x18]
L0030  cmp      w10, w11
L0031  b.hs     L0038
L0032  add      w9, w10, #1
L0033  add      x8, x8, x10, lsl #3
L0034  str      w9, [x0, #0x18]
L0035  str      x20, [x8, #0x20]
L0036  cbnz     x20, L0044
L0037  b        L0091
L0038  ldr      x8, [x9, #0x20]
L0039  mov      x1, x20
L0040  ldr      x8, [x8, #0xc0]
L0041  ldr      x2, [x8, #0x70]
L0042  bl       ext_00075
L0043  cbz      x20, L0091
L0044  ldr      x8, [x20]
L0045  mov      x0, x20
L0046  ldp      x9, x1, [x8, #0x1a8]
L0047  blr      x9
L0048  cmp      w0, #9
L0049  b.ne     L0088
L0050  adrp     x8, ext_00184
L0051  ldr      x8, [x8, #0x230]
L0052  ldr      x9, [x20]
L0053  ldr      x8, [x8]
L0054  ldrb     w11, [x9, #0x130]
L0055  ldrb     w10, [x8, #0x130]
L0056  cmp      w11, w10
L0057  b.lo     L0091
L0058  ldr      x9, [x9, #0xc8]
L0059  add      x9, x9, x10, lsl #3
L0060  ldur     x9, [x9, #-8]
L0061  cmp      x9, x8
L0062  b.ne     L0091
L0063  ldr      x8, [x20, #0x20]
L0064  cbz      x8, L0091
L0065  adrp     x9, ext_00001
L0066  ldr      x9, [x9, #0x698]
L0067  ldrsh    w21, [x8, #0x10]
L0068  ldr      x0, [x9]
L0069  ldr      w9, [x0, #0xe0]
L0070  cbnz     w9, L0072
L0071  bl       ext_00016
L0072  mov      w0, w21
L0073  mov      x1, xzr
L0074  bl       FP::op_Implicit
L0075  ldr      x1, [x19, #0x40]
L0076  mov      x2, xzr
L0077  bl       FP::op_Division
L0078  str      x0, [x19, #0x28]
L0079  ldr      x8, [x20, #0x20]
L0080  cbz      x8, L0091
L0081  ldrsh    w0, [x8, #0x12]
L0082  mov      x1, xzr
L0083  bl       FP::op_Implicit
L0084  ldr      x1, [x19, #0x40]
L0085  mov      x2, xzr
L0086  bl       FP::op_Division
L0087  str      x0, [x19, #0x38]
L0088  ldp      x19, x30, [sp, #0x10]
L0089  ldp      x21, x20, [sp], #0x20
L0090  ret
L0091  bl       ext_00011

; 102248  BattleCmdMgr::CanAddTouchScreenCmd(newPos)
L0000  sub      sp, sp, #0x1b0
L0001  stp      x28, x22, [sp, #0x180]
L0002  stp      x21, x20, [sp, #0x190]
L0003  stp      x19, x30, [sp, #0x1a0]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0xb2f]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0xb2f]
L0019  ldr      x8, [x20, #0x38]
L0020  ldur     q0, [x20, #0x28]
L0021  ldr      x0, [x21]
L0022  str      x8, [sp, #0x170]
L0023  str      q0, [sp, #0x160]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x21]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      q0, [sp, #0x160]
L0030  add      x0, sp, #0x140
L0031  add      x1, sp, #0x120
L0032  ldr      x9, [x8, #0x48]
L0033  ldur     q1, [x8, #0x38]
L0034  ldr      x8, [sp, #0x170]
L0035  mov      x2, xzr
L0036  str      q0, [sp, #0x140]
L0037  str      x9, [sp, #0x130]
L0038  str      q1, [sp, #0x120]
L0039  str      x8, [sp, #0x150]
L0040  bl       TSVector::op_Equality
L0041  tbz      w0, #0, L0067
L0042  ldr      x8, [x19, #0x10]
L0043  ldr      q0, [x19]
L0044  ldr      x0, [x21]
L0045  str      x8, [sp, #0x170]
L0046  str      q0, [sp, #0x160]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0051
L0049  bl       ext_00016
L0050  ldr      x0, [x21]
L0051  ldr      x8, [x0, #0xb8]
L0052  ldr      q0, [sp, #0x160]
L0053  add      x0, sp, #0x100
L0054  add      x1, sp, #0xe0
L0055  ldr      x9, [x8, #0x48]
L0056  ldur     q1, [x8, #0x38]
L0057  ldr      x8, [sp, #0x170]
L0058  mov      x2, xzr
L0059  str      q0, [sp, #0x100]
L0060  str      x9, [sp, #0xf0]
L0061  str      q1, [sp, #0xe0]
L0062  str      x8, [sp, #0x110]
L0063  bl       TSVector::op_Equality
L0064  tbz      w0, #0, L0067
L0065  mov      w0, wzr
L0066  b        L0164
L0067  add      x20, x20, #0x28
L0068  ldr      x8, [x20, #0x10]
L0069  ldr      q0, [x20]
L0070  ldr      x0, [x21]
L0071  str      x8, [sp, #0x170]
L0072  str      q0, [sp, #0x160]
L0073  ldr      w8, [x0, #0xe0]
L0074  cbnz     w8, L0077
L0075  bl       ext_00016
L0076  ldr      x0, [x21]
L0077  ldr      x8, [x0, #0xb8]
L0078  ldr      q0, [sp, #0x160]
L0079  add      x0, sp, #0xc0
L0080  add      x1, sp, #0xa0
L0081  ldr      x9, [x8, #0x48]
L0082  ldur     q1, [x8, #0x38]
L0083  ldr      x8, [sp, #0x170]
L0084  mov      x2, xzr
L0085  str      q0, [sp, #0xc0]
L0086  str      x9, [sp, #0xb0]
L0087  str      q1, [sp, #0xa0]
L0088  str      x8, [sp, #0xd0]
L0089  bl       TSVector::op_Inequality
L0090  tbz      w0, #0, L0116
L0091  ldr      x8, [x19, #0x10]
L0092  ldr      q0, [x19]
L0093  ldr      x0, [x21]
L0094  str      x8, [sp, #0x170]
L0095  str      q0, [sp, #0x160]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0100
L0098  bl       ext_00016
L0099  ldr      x0, [x21]
L0100  ldr      x8, [x0, #0xb8]
L0101  ldr      q0, [sp, #0x160]
L0102  add      x0, sp, #0x80
L0103  add      x1, sp, #0x60
L0104  ldr      x9, [x8, #0x48]
L0105  ldur     q1, [x8, #0x38]
L0106  ldr      x8, [sp, #0x170]
L0107  mov      x2, xzr
L0108  str      q0, [sp, #0x80]
L0109  str      x9, [sp, #0x70]
L0110  str      q1, [sp, #0x60]
L0111  str      x8, [sp, #0x90]
L0112  bl       TSVector::op_Equality
L0113  tbz      w0, #0, L0116
L0114  mov      w0, #1
L0115  b        L0164
L0116  ldr      x8, [x20, #0x10]
L0117  ldr      q0, [x20]
L0118  ldr      x0, [x21]
L0119  adrp     x20, ext_00001
L0120  str      x8, [sp, #0x170]
L0121  str      q0, [sp, #0x160]
L0122  ldr      x8, [x19, #0x10]
L0123  ldr      q0, [x19]
L0124  str      x8, [sp, #0x50]
L0125  str      q0, [sp, #0x40]
L0126  ldr      w8, [x0, #0xe0]
L0127  ldr      x20, [x20, #0x698]
L0128  cbnz     w8, L0130
L0129  bl       ext_00016
L0130  ldr      q0, [sp, #0x160]
L0131  ldr      x8, [sp, #0x170]
L0132  ldr      q1, [sp, #0x40]
L0133  ldr      x9, [sp, #0x50]
L0134  add      x0, sp, #0x20
L0135  mov      x1, sp
L0136  mov      x2, xzr
L0137  str      q0, [sp, #0x20]
L0138  str      x8, [sp, #0x30]
L0139  str      q1, [sp]
L0140  str      x9, [sp, #0x10]
L0141  bl       TSVector::DistanceSquare
L0142  ldr      x8, [x20]
L0143  mov      x19, x0
L0144  ldr      w9, [x8, #0xe0]
L0145  cbnz     w9, L0149
L0146  mov      x0, x8
L0147  bl       ext_00016
L0148  ldr      x8, [x20]
L0149  ldr      x8, [x8, #0xb8]
L0150  mov      w0, #2
L0151  mov      x1, xzr
L0152  ldr      x20, [x8, #0x50]
L0153  bl       FP::op_Implicit
L0154  mov      x1, x0
L0155  mov      x0, x20
L0156  mov      x2, xzr
L0157  bl       FP::op_Multiply
L0158  mov      x1, x0
L0159  mov      x0, x19
L0160  mov      x2, xzr
L0161  bl       FP::op_LessThan
L0162  mvn      w8, w0
L0163  and      w0, w8, #1
L0164  ldp      x19, x30, [sp, #0x1a0]
L0165  ldp      x21, x20, [sp, #0x190]
L0166  ldp      x28, x22, [sp, #0x180]
L0167  add      sp, sp, #0x1b0
L0168  ret
