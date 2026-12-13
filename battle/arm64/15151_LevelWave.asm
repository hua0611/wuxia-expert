; 102060  LevelWave::Create(logic, mgr)
L0000  str      x1, [x0, #0x28]
L0001  str      x2, [x0, #0x18]
L0002  ret

; 102061  LevelWave::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xabb]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xabb]
L0013  movi     v0.2d, #0000000000000000
L0014  strb     wzr, [x19, #0x12]
L0015  strh     wzr, [x19, #0x10]
L0016  stur     q0, [x19, #0x18]
L0017  stur     q0, [x19, #0x28]
L0018  str      xzr, [x19, #0x38]
L0019  ldr      x0, [x20]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x20]
L0024  ldr      x8, [x0, #0xb8]
L0025  ldr      x8, [x8, #0x30]
L0026  str      x8, [x19, #0x40]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  ret

; 102062  LevelWave::Init(waveConfig, waveFunc)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x23, #0xabc]
L0006  ldr      x22, [x22, #0x9b8]
L0007  mov      x20, x2
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0xabc]
L0016  mov      w8, #1
L0017  str      x21, [x19, #0x20]
L0018  sturh    w8, [x19, #0x11]
L0019  str      x20, [x19, #0x30]
L0020  ldr      x0, [x22]
L0021  bl       ext_00030
L0022  cbz      x0, L0031
L0023  mov      w1, #0x206
L0024  mov      x2, xzr
L0025  bl       ParamConfigMgr::GetFloatParam
L0026  str      x0, [x19, #0x40]
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  ldp      x23, x22, [sp], #0x30
L0030  ret
L0031  bl       ext_00011

; 102063  LevelWave::CreteWave()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00202
L0004  ldrb     w8, [x20, #0xabd]
L0005  ldr      x21, [x21, #0xc58]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc68]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xc58]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xabd]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0038
L0019  adrp     x8, ext_00202
L0020  ldr      x8, [x8, #0xc68]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  cbz      x0, L0038
L0024  ldr      x2, [x19, #0x18]
L0025  ldr      x1, [x19, #0x28]
L0026  mov      x20, x0
L0027  bl       WaveRefresh::Create
L0028  ldr      x8, [x19, #0x30]
L0029  cbz      x8, L0038
L0030  ldr      x1, [x19, #0x20]
L0031  ldr      w2, [x8, #0x20]
L0032  mov      x0, x20
L0033  bl       WaveRefresh::Init
L0034  ldp      x19, x30, [sp, #0x10]
L0035  mov      x0, x20
L0036  ldp      x21, x20, [sp], #0x20
L0037  ret
L0038  bl       ext_00011

; 102064  LevelWave::CreateCurWave(time)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x1
L0003  mov      x20, x0
L0004  bl       LevelWave::CreteWave
L0005  str      x0, [x20, #0x38]
L0006  cbz      x0, L0021
L0007  ldr      x8, [x0, #0x20]
L0008  mov      w9, #1
L0009  str      x19, [x0, #0x10]
L0010  strb     w9, [x0, #0x18]
L0011  str      x8, [x0, #0x30]
L0012  ldr      x8, [x20, #0x20]
L0013  cbz      x8, L0021
L0014  ldr      x0, [x20, #0x18]
L0015  cbz      x0, L0021
L0016  ldrb     w2, [x8, #0x1c]
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x20, [sp], #0x20
L0020  b        LevelMonsterMgr::TriggerWaveEvent
L0021  bl       ext_00011

; 102065  LevelWave::IsWait()
L0000  ldr      x8, [x0, #0x20]
L0001  cbz      x8, L0009
L0002  ldrb     w8, [x8, #0x50]
L0003  cmp      w8, #2
L0004  cset     w9, eq
L0005  cmp      w8, #4
L0006  cset     w8, eq
L0007  orr      w0, w9, w8
L0008  ret
L0009  mov      w0, wzr
L0010  ret

; 102066  LevelWave::OnUpdate(time)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xabe]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xc50]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xc58]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xabe]
L0015  ldrb     w8, [x19, #0x11]
L0016  cbz      w8, L0074
L0017  ldr      x0, [x19, #0x30]
L0018  cbz      x0, L0074
L0019  ldr      x8, [x19, #0x20]
L0020  cbz      x8, L0074
L0021  ldrb     w8, [x19, #0x10]
L0022  cbnz     w8, L0033
L0023  ldr      x8, [x0]
L0024  mov      x1, x20
L0025  ldp      x9, x2, [x8, #0x198]
L0026  blr      x9
L0027  tbz      w0, #0, L0033
L0028  mov      w8, #1
L0029  mov      x0, x19
L0030  mov      x1, x20
L0031  strb     w8, [x19, #0x10]
L0032  bl       LevelWave::CreateCurWave
L0033  ldr      x0, [x19, #0x38]
L0034  cbz      x0, L0074
L0035  mov      x1, x20
L0036  bl       WaveRefresh::Finish
L0037  tbz      w0, #0, L0077
L0038  ldrb     w8, [x19, #0x12]
L0039  cbnz     w8, L0049
L0040  ldr      x8, [x19, #0x20]
L0041  cbz      x8, L0082
L0042  ldrb     w9, [x8, #0x50]
L0043  cmp      w9, #2
L0044  b.ne     L0049
L0045  ldr      x0, [x19, #0x18]
L0046  cbz      x0, L0082
L0047  ldr      w1, [x8, #0x18]
L0048  bl       LevelMonsterMgr::AddFinishWaveRecord
L0049  ldr      x0, [x19, #0x38]
L0050  cbz      x0, L0082
L0051  adrp     x20, ext_00202
L0052  ldr      x20, [x20, #0xc58]
L0053  bl       WaveRefresh::Stop
L0054  ldr      x0, [x20]
L0055  bl       ext_00030
L0056  cbz      x0, L0082
L0057  adrp     x8, ext_00202
L0058  ldr      x8, [x8, #0xc50]
L0059  ldr      x1, [x19, #0x38]
L0060  ldr      x2, [x8]
L0061  bl       ext_00065
L0062  ldr      x8, [x19, #0x20]
L0063  mov      w9, #0x100
L0064  str      xzr, [x19, #0x38]
L0065  sturh    w9, [x19, #0x11]
L0066  cbz      x8, L0082
L0067  ldrb     w8, [x8, #0x60]
L0068  cmp      w8, #1
L0069  b.ne     L0074
L0070  ldr      x8, [x19, #0x18]
L0071  cbz      x8, L0082
L0072  mov      w9, #1
L0073  strb     w9, [x8, #0x6c]
L0074  ldp      x19, x30, [sp, #0x10]
L0075  ldp      x21, x20, [sp], #0x20
L0076  ret
L0077  ldr      x0, [x19, #0x38]
L0078  cbz      x0, L0082
L0079  ldp      x19, x30, [sp, #0x10]
L0080  ldp      x21, x20, [sp], #0x20
L0081  b        WaveRefresh::OnUpdate
L0082  bl       ext_00011

; 102067  LevelWave::Stop()
L0000  mov      w8, #0x100
L0001  sturh    w8, [x0, #0x11]
L0002  ret

; 102068  LevelWave::End()
L0000  ldrb     w0, [x0, #0x12]
L0001  ret

; 102069  LevelWave::TriggerSkillEvent(actror, skill)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xabf]
L0005  mov      w20, w2
L0006  mov      x21, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xc50]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xc58]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0xabf]
L0017  ldr      x0, [x19, #0x30]
L0018  cbz      x0, L0040
L0019  ldr      x8, [x0]
L0020  mov      x1, x21
L0021  mov      w2, w20
L0022  ldp      x9, x3, [x8, #0x188]
L0023  blr      x9
L0024  tbz      w0, #0, L0040
L0025  ldr      x0, [x19, #0x38]
L0026  cbz      x0, L0039
L0027  adrp     x20, ext_00202
L0028  ldr      x20, [x20, #0xc58]
L0029  bl       WaveRefresh::Stop
L0030  ldr      x0, [x20]
L0031  bl       ext_00030
L0032  cbz      x0, L0044
L0033  adrp     x8, ext_00202
L0034  ldr      x8, [x8, #0xc50]
L0035  ldr      x1, [x19, #0x38]
L0036  ldr      x2, [x8]
L0037  bl       ext_00065
L0038  str      xzr, [x19, #0x38]
L0039  strb     wzr, [x19, #0x10]
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldr      x22, [sp], #0x30
L0043  ret
L0044  bl       ext_00011

; 102070  LevelWave::AddRemainingDropItem()
L0000  ldr      x0, [x0, #0x38]
L0001  cbz      x0, L0003
L0002  b        WaveRefresh::AddRemainingDropItem
L0003  ret

; 102071  LevelWave::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00202
L0004  ldrb     w8, [x21, #0xac0]
L0005  ldr      x20, [x20, #0xc58]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xc50]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xc58]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0xac0]
L0019  mov      w8, #0x100
L0020  sturh    w8, [x19, #0x11]
L0021  ldr      x0, [x20]
L0022  bl       ext_00030
L0023  cbz      x0, L0047
L0024  adrp     x8, ext_00202
L0025  ldr      x8, [x8, #0xc50]
L0026  ldr      x1, [x19, #0x38]
L0027  adrp     x20, ext_00001
L0028  ldr      x2, [x8]
L0029  ldr      x20, [x20, #0x698]
L0030  bl       ext_00065
L0031  movi     v0.2d, #0000000000000000
L0032  strb     wzr, [x19, #0x10]
L0033  stur     q0, [x19, #0x18]
L0034  stur     q0, [x19, #0x28]
L0035  str      xzr, [x19, #0x38]
L0036  ldr      x0, [x20]
L0037  ldr      w8, [x0, #0xe0]
L0038  cbnz     w8, L0041
L0039  bl       ext_00016
L0040  ldr      x0, [x20]
L0041  ldr      x8, [x0, #0xb8]
L0042  ldr      x8, [x8, #0x30]
L0043  str      x8, [x19, #0x40]
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldp      x21, x20, [sp], #0x20
L0046  ret
L0047  bl       ext_00011

; 102072  LevelWave::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
