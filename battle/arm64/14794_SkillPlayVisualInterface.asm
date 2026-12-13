; 99807  SkillPlayVisualInterface::Clear()
L0000  movi     v0.2d, #0000000000000000
L0001  stp      xzr, xzr, [x0, #0x10]
L0002  stur     q0, [x0, #0x28]
L0003  stur     q0, [x0, #0x38]
L0004  ret

; 99808  SkillPlayVisualInterface::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
