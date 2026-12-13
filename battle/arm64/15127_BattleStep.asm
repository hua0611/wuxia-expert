; 101836  BattleStep::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101837  BattleStep::get_RealFps()
L0000  mov      w0, wzr
L0001  ret

; 101838  BattleStep::SetLateStepAction(action)
L0000  str      x1, [x0, #0x28]
L0001  ret

; 101839  BattleStep::get_CurrFrameId()
L0000  ldr      w0, [x0, #0x1c]
L0001  ret

; 101840  BattleStep::Init(battle)
L0000  ldr      x8, [x0]
L0001  str      x1, [x0, #0x10]
L0002  ldp      x2, x1, [x8, #0x198]
L0003  br       x2

; 101841  BattleStep::OnInit()
L0000  ret

; 101842  BattleStep::UpdateStep()
L0000  sub      sp, sp, #0x40
L0001  str      d10, [sp, #0x10]
L0002  stp      d9, d8, [sp, #0x18]
L0003  str      x20, [sp, #0x28]
L0004  stp      x19, x30, [sp, #0x30]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xa3e]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x9d0]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xa3e]
L0017  str      xzr, [sp, #8]
L0018  ldr      x0, [x19, #0x10]
L0019  cbz      x0, L0114
L0020  mov      x1, xzr
L0021  bl       Battle::IsStartBattle
L0022  tbz      w0, #0, L0108
L0023  adrp     x20, ext_00000
L0024  ldrb     w8, [x20, #0x6ec]
L0025  cbnz     w8, L0031
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xa00]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x20, #0x6ec]
L0031  adrp     x8, ext_00001
L0032  ldr      x8, [x8, #0xa00]
L0033  ldr      x8, [x8]
L0034  ldr      x8, [x8, #0xb8]
L0035  ldr      x20, [x8]
L0036  cbz      x20, L0114
L0037  adrp     x10, ext_00001
L0038  ldr      x8, [x20]
L0039  ldr      x10, [x10, #0x9d0]
L0040  ldrh     w9, [x8, #0x12e]
L0041  ldr      x1, [x10]
L0042  cbz      x9, L0051
L0043  ldr      x10, [x8, #0xb0]
L0044  add      x10, x10, #8
L0045  ldur     x11, [x10, #-8]
L0046  cmp      x11, x1
L0047  b.eq     L0055
L0048  subs     x9, x9, #1
L0049  add      x10, x10, #0x10
L0050  b.ne     L0045
L0051  mov      w2, #2
L0052  mov      x0, x20
L0053  bl       ext_00042
L0054  b        L0059
L0055  ldr      w9, [x10]
L0056  add      w9, w9, #2
L0057  add      x8, x8, w9, sxtw #4
L0058  add      x0, x8, #0x138
L0059  ldp      x8, x1, [x0]
L0060  mov      x0, x20
L0061  blr      x8
L0062  ldr      x8, [x19, #0x10]
L0063  cbz      x8, L0114
L0064  ldr      x8, [x8, #0x10]
L0065  cbz      x8, L0114
L0066  adrp     x9, ext_00001
L0067  ldr      x9, [x9, #0x698]
L0068  ldr      x8, [x8, #0x10]
L0069  mov      v8.16b, v0.16b
L0070  ldr      x0, [x9]
L0071  str      x8, [sp, #8]
L0072  ldr      w8, [x0, #0xe0]
L0073  cbnz     w8, L0075
L0074  bl       ext_00016
L0075  add      x0, sp, #8
L0076  mov      x1, xzr
L0077  bl       FP::AsFloat
L0078  adrp     x8, ext_00500
L0079  ldr      s1, [x8, #0x6f8]
L0080  ldr      w8, [x19, #0x1c]
L0081  fcmp     s0, s1
L0082  b.ls     L0103
L0083  cbz      w8, L0103
L0084  mov      v9.16b, v0.16b
L0085  ldr      s0, [x19, #0x18]
L0086  fadd     s10, s9, s0
L0087  fcmp     s10, s8
L0088  b.hi     L0108
L0089  ldr      x8, [x19, #0x10]
L0090  cbz      x8, L0114
L0091  ldr      x8, [x8, #0x10]
L0092  cbz      x8, L0114
L0093  ldrb     w8, [x8, #0xa8]
L0094  cbnz     w8, L0108
L0095  ldr      w8, [x19, #0x1c]
L0096  mov      x0, x19
L0097  add      w1, w8, #1
L0098  str      w1, [x19, #0x1c]
L0099  bl       BattleStep::Simulate
L0100  str      s10, [x19, #0x18]
L0101  fadd     s10, s9, s10
L0102  b        L0087
L0103  add      w1, w8, #1
L0104  mov      x0, x19
L0105  str      w1, [x19, #0x1c]
L0106  bl       BattleStep::Simulate
L0107  str      s8, [x19, #0x18]
L0108  ldp      x19, x30, [sp, #0x30]
L0109  ldr      x20, [sp, #0x28]
L0110  ldp      d9, d8, [sp, #0x18]
L0111  ldr      d10, [sp, #0x10]
L0112  add      sp, sp, #0x40
L0113  ret
L0114  bl       ext_00011

; 101843  BattleStep::StepNext()
L0000  ldr      w8, [x0, #0x1c]
L0001  add      w1, w8, #1
L0002  str      w1, [x0, #0x1c]
L0003  b        BattleStep::Simulate

; 101844  BattleStep::Simulate(frameId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w19, w1
L0003  mov      x20, x0
L0004  bl       BattleStep::UpdateContextTime
L0005  ldr      x8, [x20, #0x10]
L0006  cbz      x8, L0040
L0007  ldr      x8, [x8, #0x10]
L0008  cbz      x8, L0040
L0009  ldr      x21, [x8, #0x48]
L0010  cbz      x21, L0040
L0011  mov      x0, x21
L0012  mov      w1, w19
L0013  mov      x2, xzr
L0014  bl       BattleInput::BeginFrame
L0015  mov      x0, x21
L0016  mov      w1, w19
L0017  mov      x2, xzr
L0018  bl       BattleInput::RunCmd
L0019  ldr      x0, [x20, #0x10]
L0020  cbz      x0, L0040
L0021  mov      w1, w19
L0022  mov      x2, xzr
L0023  bl       Battle::FixedUpdate
L0024  mov      x0, x21
L0025  mov      w1, w19
L0026  mov      x2, xzr
L0027  bl       BattleInput::EndFrame
L0028  ldr      x8, [x20, #0x28]
L0029  cbz      x8, L0037
L0030  ldr      x3, [x8, #0x18]
L0031  ldr      x0, [x8, #0x40]
L0032  ldr      x2, [x8, #0x28]
L0033  mov      w1, w19
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldp      x21, x20, [sp], #0x20
L0036  br       x3
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret
L0040  bl       ext_00011

; 101845  BattleStep::UpdateContextTime(frameId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xa3f]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xa3f]
L0012  ldr      x8, [x20, #0x10]
L0013  cbz      x8, L0034
L0014  ldr      x21, [x8, #0x10]
L0015  cbz      x21, L0034
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0x698]
L0018  ldr      x20, [x21, #0x10]
L0019  ldr      x0, [x8]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      w0, w19
L0024  mov      x1, xzr
L0025  bl       FP::op_Implicit
L0026  mov      x1, x0
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  bl       FP::op_Multiply
L0030  str      x0, [x21, #0x20]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldp      x21, x20, [sp], #0x20
L0033  ret
L0034  bl       ext_00011

; 101846  BattleStep::RecoverFrameTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa40]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9d0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa40]
L0011  adrp     x20, ext_00000
L0012  ldrb     w8, [x20, #0x6ec]
L0013  cbnz     w8, L0019
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa00]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x6ec]
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0xa00]
L0021  ldr      x8, [x8]
L0022  ldr      x8, [x8, #0xb8]
L0023  ldr      x20, [x8]
L0024  cbz      x20, L0054
L0025  adrp     x10, ext_00001
L0026  ldr      x8, [x20]
L0027  ldr      x10, [x10, #0x9d0]
L0028  ldrh     w9, [x8, #0x12e]
L0029  ldr      x1, [x10]
L0030  cbz      x9, L0039
L0031  ldr      x10, [x8, #0xb0]
L0032  add      x10, x10, #8
L0033  ldur     x11, [x10, #-8]
L0034  cmp      x11, x1
L0035  b.eq     L0043
L0036  subs     x9, x9, #1
L0037  add      x10, x10, #0x10
L0038  b.ne     L0033
L0039  mov      w2, #2
L0040  mov      x0, x20
L0041  bl       ext_00042
L0042  b        L0047
L0043  ldr      w9, [x10]
L0044  add      w9, w9, #2
L0045  add      x8, x8, w9, sxtw #4
L0046  add      x0, x8, #0x138
L0047  ldp      x8, x1, [x0]
L0048  mov      x0, x20
L0049  blr      x8
L0050  str      s0, [x19, #0x18]
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldr      x20, [sp], #0x20
L0053  ret
L0054  bl       ext_00011

; 101847  BattleStep::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xa41]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa41]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0017
L0016  bl       ext_00016
L0017  mov      w0, #1
L0018  mov      x1, xzr
L0019  bl       FP::op_Implicit
L0020  str      x0, [x19, #0x20]
L0021  mov      x0, x19
L0022  ldp      x19, x30, [sp, #0x10]
L0023  mov      x1, xzr
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00015
