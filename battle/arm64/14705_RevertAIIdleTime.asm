; 98980  RevertAIIdleTime::OnCreate()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x18]
L0002  cbz      x8, L0011
L0003  ldr      x8, [x8, #0x18]
L0004  cbz      x8, L0011
L0005  ldr      w9, [x8, #0x18]
L0006  cbz      w9, L0012
L0007  ldr      x8, [x8, #0x20]
L0008  str      x8, [x0, #0x38]
L0009  ldr      x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011
L0012  bl       ext_00012

; 98981  RevertAIIdleTime::GetRevertIdleAITimeRate()
L0000  ldr      x0, [x0, #0x38]
L0001  ret

; 98982  RevertAIIdleTime::.ctor()
L0000  mov      x1, xzr
L0001  b        BuffBaseFunc::.ctor
