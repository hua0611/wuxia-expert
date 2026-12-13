; 98192  ActorIdComparer::Compare(left, right)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cmp      x1, x2
L0003  str      wzr, [sp, #0xc]
L0004  b.eq     L0014
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  mov      x0, x1
L0008  mov      x1, xzr
L0009  mov      x2, xzr
L0010  bl       ActorEntity::op_Equality
L0011  tbz      w0, #0, L0016
L0012  mov      w0, #-1
L0013  b        L0036
L0014  mov      w0, wzr
L0015  b        L0036
L0016  mov      x0, x19
L0017  mov      x1, xzr
L0018  mov      x2, xzr
L0019  bl       ActorEntity::op_Equality
L0020  tbz      w0, #0, L0023
L0021  mov      w0, #1
L0022  b        L0036
L0023  cbz      x20, L0039
L0024  mov      x0, x20
L0025  mov      x1, xzr
L0026  bl       ActorEntity::get_ActorID
L0027  str      w0, [sp, #0xc]
L0028  cbz      x19, L0039
L0029  mov      x0, x19
L0030  mov      x1, xzr
L0031  bl       ActorEntity::get_ActorID
L0032  mov      w1, w0
L0033  add      x0, sp, #0xc
L0034  mov      x2, xzr
L0035  bl       ext_00161
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 98193  ActorIdComparer::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
