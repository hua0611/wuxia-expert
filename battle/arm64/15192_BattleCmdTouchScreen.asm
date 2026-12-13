; 102293  BattleCmdTouchScreen::OnRun(player)
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xb3c]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0xb3c]
L0014  ldr      x8, [x20, #0x20]
L0015  cbz      x8, L0086
L0016  adrp     x22, ext_00001
L0017  ldr      x22, [x22, #0x698]
L0018  ldrsh    w21, [x8, #0x10]
L0019  ldr      x0, [x22]
L0020  ldr      w9, [x0, #0xe0]
L0021  cbnz     w9, L0023
L0022  bl       ext_00016
L0023  mov      w0, w21
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  ldr      x8, [x22]
L0027  mov      x2, xzr
L0028  ldr      x8, [x8, #0xb8]
L0029  ldr      x1, [x8, #0x18]
L0030  bl       FP::op_Division
L0031  mov      x21, x0
L0032  mov      w0, #0x64
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  mov      x1, x0
L0036  mov      x0, x21
L0037  mov      x2, xzr
L0038  bl       FP::op_Division
L0039  ldr      x8, [x20, #0x20]
L0040  cbz      x8, L0086
L0041  mov      x20, x0
L0042  ldrsh    w0, [x8, #0x12]
L0043  mov      x1, xzr
L0044  bl       FP::op_Implicit
L0045  ldr      x8, [x22]
L0046  mov      x2, xzr
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x1, [x8, #0x18]
L0049  bl       FP::op_Division
L0050  mov      x21, x0
L0051  mov      w0, #0x64
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  mov      x1, x0
L0055  mov      x0, x21
L0056  mov      x2, xzr
L0057  bl       FP::op_Division
L0058  cbz      x19, L0086
L0059  ldr      x19, [x19, #0x28]
L0060  mov      x21, x0
L0061  mov      w0, wzr
L0062  mov      x1, xzr
L0063  bl       FP::op_Implicit
L0064  mov      x2, x0
L0065  add      x0, sp, #0x18
L0066  mov      x1, x20
L0067  mov      x3, x21
L0068  mov      x4, xzr
L0069  stp      xzr, xzr, [sp, #0x20]
L0070  str      xzr, [sp, #0x18]
L0071  bl       TSVector::.ctor
L0072  cbz      x19, L0086
L0073  ldur     q0, [sp, #0x18]
L0074  ldr      x8, [sp, #0x28]
L0075  mov      x1, sp
L0076  mov      x0, x19
L0077  mov      x2, xzr
L0078  str      q0, [sp]
L0079  str      x8, [sp, #0x10]
L0080  bl       BattleHeroMgr::OnTouchScreen
L0081  ldp      x19, x30, [sp, #0x50]
L0082  ldp      x21, x20, [sp, #0x40]
L0083  ldr      x22, [sp, #0x30]
L0084  add      sp, sp, #0x60
L0085  ret
L0086  bl       ext_00011

; 102294  BattleCmdTouchScreen::OnClear()
L0000  ret

; 102295  BattleCmdTouchScreen::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xb3d]
L0005  ldr      x21, [x21, #0x288]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x288]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xb3d]
L0013  ldr      x1, [x21]
L0014  mov      x0, x19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  ldp      x21, x20, [sp], #0x20
L0017  b        ext_00517
