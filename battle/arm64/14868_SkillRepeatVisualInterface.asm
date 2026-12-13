; 100222  SkillRepeatVisualInterface::Clear()
L0000  movi     v0.2d, #0000000000000000
L0001  str      xzr, [x0, #0x80]
L0002  stp      q0, q0, [x0, #0x60]
L0003  stp      q0, q0, [x0, #0x40]
L0004  stp      q0, q0, [x0, #0x20]
L0005  str      q0, [x0, #0x10]
L0006  ret

; 100223  SkillRepeatVisualInterface::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
