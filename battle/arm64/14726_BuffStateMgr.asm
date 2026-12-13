; 99182  BuffStateMgr::Init(actor)
L0000  b        BuffStateMgr::InitAllState

; 99183  BuffStateMgr::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x10]
L0003  cbz      x8, L0023
L0004  mov      x19, x0
L0005  mov      x21, xzr
L0006  ldr      w9, [x8, #0x18]
L0007  cmp      x21, w9, sxtw
L0008  b.ge     L0024
L0009  cmp      x21, x9
L0010  b.hs     L0027
L0011  add      x9, x8, x21, lsl #3
L0012  ldr      x20, [x9, #0x20]
L0013  cbz      x20, L0021
L0014  mov      x0, x20
L0015  bl       BuffState::Leave
L0016  ldr      x8, [x20]
L0017  mov      x0, x20
L0018  ldp      x9, x1, [x8, #0x198]
L0019  blr      x9
L0020  ldr      x8, [x19, #0x10]
L0021  add      x21, x21, #1
L0022  cbnz     x8, L0006
L0023  bl       ext_00011
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldp      x21, x20, [sp], #0x20
L0026  ret
L0027  bl       ext_00012

; 99184  BuffStateMgr::SetState(stateId, param1)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0014
L0003  ldr      w9, [x8, #0x18]
L0004  cmp      w9, w1
L0005  b.ls     L0015
L0006  add      x8, x8, w1, sxtw #3
L0007  ldr      x0, [x8, #0x20]
L0008  cbz      x0, L0012
L0009  mov      x1, x2
L0010  ldr      x30, [sp], #0x10
L0011  b        BuffState::Enter
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011
L0015  bl       ext_00012

; 99185  BuffStateMgr::ClrState(stateId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0013
L0003  ldr      w9, [x8, #0x18]
L0004  cmp      w9, w1
L0005  b.ls     L0014
L0006  add      x8, x8, w1, sxtw #3
L0007  ldr      x0, [x8, #0x20]
L0008  cbz      x0, L0011
L0009  ldr      x30, [sp], #0x10
L0010  b        BuffState::Leave
L0011  ldr      x30, [sp], #0x10
L0012  ret
L0013  bl       ext_00011
L0014  bl       ext_00012

; 99186  BuffStateMgr::GetStateParamFromVisual(stateId, param)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xe11]
L0005  mov      x19, x2
L0006  mov      w20, w1
L0007  mov      x21, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xe11]
L0014  fmov     s0, wzr
L0015  tbnz     w20, #0x1f, L0039
L0016  ldr      x8, [x21, #0x10]
L0017  cbz      x8, L0045
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      w9, w20
L0020  b.le     L0039
L0021  b.ls     L0046
L0022  add      x8, x8, w20, sxtw #3
L0023  ldr      x8, [x8, #0x20]
L0024  cbz      x8, L0039
L0025  ldrb     w9, [x8, #0x1c]
L0026  cbz      w9, L0039
L0027  adrp     x9, ext_00001
L0028  ldr      x9, [x9, #0x698]
L0029  add      x20, x8, #0x20
L0030  ldr      x0, [x9]
L0031  ldr      w9, [x0, #0xe0]
L0032  cbnz     w9, L0034
L0033  bl       ext_00016
L0034  mov      x0, x20
L0035  mov      x1, xzr
L0036  bl       FP::AsFloat
L0037  mov      w0, #1
L0038  b        L0040
L0039  mov      w0, wzr
L0040  str      s0, [x19]
L0041  ldp      x19, x30, [sp, #0x20]
L0042  ldp      x21, x20, [sp, #0x10]
L0043  ldr      x22, [sp], #0x30
L0044  ret
L0045  bl       ext_00011
L0046  bl       ext_00012

; 99187  BuffStateMgr::InitAllState(actor)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xe12]
L0006  ldr      x22, [x22, #0x350]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x358]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x350]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x360]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xe12]
L0021  ldr      x0, [x22]
L0022  ldr      x21, [x20, #0x10]
L0023  bl       ext_00004
L0024  mov      x1, xzr
L0025  mov      x20, x0
L0026  bl       ext_00015
L0027  mov      w8, #5
L0028  str      w8, [x20, #0x18]
L0029  str      x19, [x20, #0x10]
L0030  cbz      x21, L0107
L0031  cbz      x20, L0037
L0032  ldr      x8, [x21]
L0033  mov      x0, x20
L0034  ldr      x1, [x8, #0x40]
L0035  bl       ext_00019
L0036  cbz      x0, L0104
L0037  ldr      w8, [x21, #0x18]
L0038  cmp      w8, #5
L0039  b.ls     L0103
L0040  adrp     x8, ext_00241
L0041  ldr      x8, [x8, #0x358]
L0042  str      x20, [x21, #0x48]
L0043  ldr      x0, [x8]
L0044  bl       ext_00004
L0045  mov      x1, xzr
L0046  mov      x20, x0
L0047  bl       ext_00015
L0048  mov      w8, #0xb
L0049  str      w8, [x20, #0x18]
L0050  str      x19, [x20, #0x10]
L0051  cbz      x20, L0057
L0052  ldr      x8, [x21]
L0053  mov      x0, x20
L0054  ldr      x1, [x8, #0x40]
L0055  bl       ext_00019
L0056  cbz      x0, L0104
L0057  ldr      w8, [x21, #0x18]
L0058  cmp      w8, #0xb
L0059  b.ls     L0103
L0060  adrp     x22, ext_00241
L0061  ldr      x22, [x22, #0x360]
L0062  str      x20, [x21, #0x78]
L0063  ldr      x0, [x22]
L0064  bl       ext_00004
L0065  mov      x1, xzr
L0066  mov      x20, x0
L0067  bl       ext_00015
L0068  mov      w8, #0x16
L0069  str      w8, [x20, #0x18]
L0070  str      x19, [x20, #0x10]
L0071  cbz      x20, L0077
L0072  ldr      x8, [x21]
L0073  mov      x0, x20
L0074  ldr      x1, [x8, #0x40]
L0075  bl       ext_00019
L0076  cbz      x0, L0104
L0077  ldr      w8, [x21, #0x18]
L0078  cmp      w8, #0x16
L0079  b.ls     L0103
L0080  str      x20, [x21, #0xd0]
L0081  ldr      x0, [x22]
L0082  bl       ext_00004
L0083  mov      x1, xzr
L0084  mov      x20, x0
L0085  bl       ext_00015
L0086  mov      w8, #0xc
L0087  str      w8, [x20, #0x18]
L0088  str      x19, [x20, #0x10]
L0089  cbz      x20, L0095
L0090  ldr      x8, [x21]
L0091  mov      x0, x20
L0092  ldr      x1, [x8, #0x40]
L0093  bl       ext_00019
L0094  cbz      x0, L0104
L0095  ldr      w8, [x21, #0x18]
L0096  cmp      w8, #0xc
L0097  b.ls     L0103
L0098  str      x20, [x21, #0x80]
L0099  ldp      x19, x30, [sp, #0x20]
L0100  ldp      x21, x20, [sp, #0x10]
L0101  ldr      x22, [sp], #0x30
L0102  ret
L0103  bl       ext_00012
L0104  bl       ext_00020
L0105  mov      x1, xzr
L0106  bl       ext_00021
L0107  bl       ext_00011

; 99188  BuffStateMgr::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xe13]
L0005  ldr      x21, [x21, #0x368]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x368]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe13]
L0013  ldr      x0, [x21]
L0014  mov      w1, #0x22
L0015  bl       ext_00007
L0016  str      x0, [x19, #0x10]
L0017  mov      x0, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x1, xzr
L0020  ldp      x21, x20, [sp], #0x20
L0021  b        ext_00015
