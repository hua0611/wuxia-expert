; 99496  MoveCmptParam::AddPath(pos)
L0000  sub      sp, sp, #0x80
L0001  stp      x21, x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xeb5]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xb30]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xeb5]
L0013  ldr      x0, [x20, #0x10]
L0014  ldr      x8, [x19, #0x10]
L0015  ldr      q0, [x19]
L0016  str      x8, [sp, #0x10]
L0017  str      q0, [sp]
L0018  cbz      x0, L0057
L0019  ldr      q0, [sp]
L0020  ldr      x8, [sp, #0x10]
L0021  adrp     x9, ext_00202
L0022  ldr      x9, [x9, #0xb30]
L0023  str      q0, [sp, #0x20]
L0024  str      x8, [sp, #0x30]
L0025  ldr      w11, [x0, #0x1c]
L0026  ldr      x8, [x0, #0x10]
L0027  ldr      x10, [x9]
L0028  add      w9, w11, #1
L0029  str      w9, [x0, #0x1c]
L0030  cbz      x8, L0057
L0031  ldrsw    x9, [x0, #0x18]
L0032  ldr      w11, [x8, #0x18]
L0033  cmp      w9, w11
L0034  b.hs     L0044
L0035  add      w10, w9, #1
L0036  str      w10, [x0, #0x18]
L0037  ldr      x10, [sp, #0x30]
L0038  ldr      q0, [sp, #0x20]
L0039  mov      w11, #0x18
L0040  madd     x8, x9, x11, x8
L0041  str      x10, [x8, #0x30]
L0042  str      q0, [x8, #0x20]
L0043  b        L0053
L0044  ldr      x8, [x10, #0x20]
L0045  ldr      q0, [sp, #0x20]
L0046  ldr      x9, [sp, #0x30]
L0047  add      x1, sp, #0x40
L0048  ldr      x8, [x8, #0xc0]
L0049  ldr      x2, [x8, #0x70]
L0050  str      q0, [sp, #0x40]
L0051  str      x9, [sp, #0x50]
L0052  bl       ext_00289
L0053  ldp      x19, x30, [sp, #0x70]
L0054  ldp      x21, x20, [sp, #0x60]
L0055  add      sp, sp, #0x80
L0056  ret
L0057  bl       ext_00011

; 99497  MoveCmptParam::ClearPath()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xeb6]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xb18]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xeb6]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0019
L0013  ldr      w9, [x8, #0x1c]
L0014  add      w9, w9, #1
L0015  stp      wzr, w9, [x8, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 99498  MoveCmptParam::ResetParam()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xeb7]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xeb7]
L0013  mov      x0, x19
L0014  bl       MoveCmptParam::ClearPath
L0015  mov      w8, #1
L0016  str      w8, [x19, #0x18]
L0017  ldr      x0, [x20]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      w0, wzr
L0022  mov      x1, xzr
L0023  bl       FP::op_Implicit
L0024  str      x0, [x19, #0x20]
L0025  mov      w0, wzr
L0026  mov      x1, xzr
L0027  bl       FP::op_Implicit
L0028  str      x0, [x19, #0x28]
L0029  mov      w0, wzr
L0030  mov      x1, xzr
L0031  bl       FP::op_Implicit
L0032  str      x0, [x19, #0x30]
L0033  mov      w0, wzr
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  str      x0, [x19, #0x38]
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  str      x0, [x19, #0x40]
L0041  mov      w0, wzr
L0042  mov      x1, xzr
L0043  bl       FP::op_Implicit
L0044  str      x0, [x19, #0x48]
L0045  strb     wzr, [x19, #0x50]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldp      x21, x20, [sp], #0x20
L0048  ret

; 99499  MoveCmptParam::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  adrp     x20, ext_00202
L0006  ldrb     w8, [x21, #0xeb8]
L0007  ldr      x22, [x22, #0xb08]
L0008  ldr      x20, [x20, #0xb10]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xb10]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb08]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xeb8]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00293
L0024  mov      w8, #1
L0025  str      x20, [x19, #0x10]
L0026  str      w8, [x19, #0x18]
L0027  mov      x0, x19
L0028  ldp      x19, x30, [sp, #0x20]
L0029  ldp      x21, x20, [sp, #0x10]
L0030  mov      x1, xzr
L0031  ldr      x22, [sp], #0x30
L0032  b        ext_00015
