; 102090  WaveFuncByWaveState::Init()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x10]
L0002  strb     wzr, [x0, #0x24]
L0003  strb     wzr, [x0, #0x30]
L0004  strb     wzr, [x0, #0x40]
L0005  cbz      x9, L0064
L0006  ldr      x8, [x0, #0x18]
L0007  mov      x19, x0
L0008  cbz      x8, L0066
L0009  ldr      x9, [x9, #0x48]
L0010  cbz      x9, L0066
L0011  ldr      w10, [x9, #0x18]
L0012  cbz      w10, L0067
L0013  ldr      x0, [x8, #0x18]
L0014  cbz      x0, L0066
L0015  ldr      w1, [x9, #0x20]
L0016  bl       LevelMonsterMgr::GetWaveConfigByID
L0017  ldr      x8, [x19, #0x18]
L0018  str      x0, [x19, #0x28]
L0019  cbz      x8, L0066
L0020  ldr      x9, [x19, #0x10]
L0021  cbz      x9, L0066
L0022  ldr      x9, [x9, #0x48]
L0023  cbz      x9, L0066
L0024  ldr      w10, [x9, #0x18]
L0025  cmp      w10, #1
L0026  b.ls     L0067
L0027  ldr      x0, [x8, #0x18]
L0028  cbz      x0, L0066
L0029  ldr      w1, [x9, #0x24]
L0030  bl       LevelMonsterMgr::GetWaveConfigByID
L0031  ldr      x8, [x19, #0x28]
L0032  str      x0, [x19, #0x38]
L0033  cbz      x8, L0051
L0034  ldrb     w9, [x8, #0x6c]
L0035  cbnz     w9, L0050
L0036  ldrb     w9, [x8, #0x50]
L0037  cmp      w9, #2
L0038  b.ne     L0050
L0039  ldr      x9, [x19, #0x18]
L0040  cbz      x9, L0066
L0041  ldr      x0, [x9, #0x18]
L0042  cbz      x0, L0066
L0043  ldr      w1, [x8, #0x18]
L0044  bl       LevelMonsterMgr::isWaveFinish
L0045  mov      w8, #1
L0046  tbz      w0, #0, L0049
L0047  strb     w8, [x19, #0x24]
L0048  b        L0050
L0049  strb     w8, [x19, #0x30]
L0050  ldr      x0, [x19, #0x38]
L0051  cbz      x0, L0064
L0052  ldr      x8, [x19, #0x18]
L0053  cbz      x8, L0066
L0054  ldr      x8, [x8, #0x18]
L0055  cbz      x8, L0066
L0056  ldr      w1, [x0, #0x18]
L0057  mov      x0, x8
L0058  bl       LevelMonsterMgr::isWaveCreate
L0059  mov      w8, #1
L0060  tbz      w0, #0, L0063
L0061  strb     w8, [x19, #0x24]
L0062  b        L0064
L0063  strb     w8, [x19, #0x40]
L0064  ldp      x19, x30, [sp], #0x10
L0065  ret
L0066  bl       ext_00011
L0067  bl       ext_00012

; 102091  WaveFuncByWaveState::Trigger(time)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x24]
L0002  mov      x19, x0
L0003  cbz      w8, L0009
L0004  ldrb     w8, [x19, #0x24]
L0005  cmp      w8, #0
L0006  cset     w0, ne
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret
L0009  ldrb     w8, [x19, #0x30]
L0010  cbz      w8, L0020
L0011  ldr      x9, [x19, #0x18]
L0012  cbz      x9, L0034
L0013  ldr      x8, [x19, #0x28]
L0014  cbz      x8, L0034
L0015  ldr      x0, [x9, #0x18]
L0016  cbz      x0, L0034
L0017  ldr      w1, [x8, #0x18]
L0018  bl       LevelMonsterMgr::isWaveFinish
L0019  tbnz     w0, #0, L0031
L0020  ldrb     w8, [x19, #0x40]
L0021  cbz      w8, L0004
L0022  ldr      x9, [x19, #0x18]
L0023  cbz      x9, L0034
L0024  ldr      x8, [x19, #0x38]
L0025  cbz      x8, L0034
L0026  ldr      x0, [x9, #0x18]
L0027  cbz      x0, L0034
L0028  ldr      w1, [x8, #0x18]
L0029  bl       LevelMonsterMgr::isWaveCreate
L0030  tbz      w0, #0, L0004
L0031  mov      w0, #1
L0032  strb     w0, [x19, #0x24]
L0033  b        L0007
L0034  bl       ext_00011

; 102092  WaveFuncByWaveState::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
