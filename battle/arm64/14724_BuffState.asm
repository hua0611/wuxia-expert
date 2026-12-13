; 99171  BuffState::.ctor(buffStateId, actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w20, w1
L0003  mov      x1, xzr
L0004  mov      x19, x2
L0005  mov      x21, x0
L0006  bl       ext_00015
L0007  str      w20, [x21, #0x18]
L0008  str      x19, [x21, #0x10]
L0009  ldp      x19, x30, [sp, #0x10]
L0010  ldp      x21, x20, [sp], #0x20
L0011  ret

; 99172  BuffState::Enter(param1)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x1c]
L0002  cbz      w8, L0005
L0003  ldp      x19, x30, [sp], #0x10
L0004  ret
L0005  ldr      x8, [x0]
L0006  mov      w9, #1
L0007  str      x1, [x0, #0x20]
L0008  strb     w9, [x0, #0x1c]
L0009  ldp      x9, x2, [x8, #0x178]
L0010  mov      x19, x0
L0011  blr      x9
L0012  mov      x0, x19
L0013  ldp      x19, x30, [sp], #0x10
L0014  b        BuffState::SendBuffStateVisualEvent

; 99173  BuffState::SendBuffStateVisualEvent()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x21, #0xe10]
L0005  ldr      x20, [x20, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x348]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0x9b8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xe10]
L0016  ldr      x0, [x20]
L0017  adrp     x21, ext_00241
L0018  ldr      x20, [x19, #0x10]
L0019  ldr      w8, [x0, #0xe0]
L0020  ldr      x21, [x21, #0x348]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  ldr      x1, [x21]
L0024  mov      w0, #0x72
L0025  bl       ext_00258
L0026  cbz      x0, L0039
L0027  ldr      w8, [x19, #0x18]
L0028  mov      x2, x0
L0029  str      w8, [x0, #0x10]
L0030  cbz      x20, L0039
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      w1, #0x72
L0033  mov      x0, x20
L0034  mov      w3, wzr
L0035  mov      w4, wzr
L0036  mov      x5, xzr
L0037  ldp      x21, x20, [sp], #0x20
L0038  b        Entity::SendVisualEvent
L0039  bl       ext_00011

; 99174  BuffState::Leave()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x1c]
L0002  cbz      w8, L0011
L0003  ldr      x8, [x0]
L0004  strb     wzr, [x0, #0x1c]
L0005  mov      x19, x0
L0006  ldp      x9, x1, [x8, #0x188]
L0007  blr      x9
L0008  mov      x0, x19
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        BuffState::SendBuffStateVisualEvent
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret

; 99175  BuffState::Destroy()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x198]
L0002  br       x2

; 99176  BuffState::OnEnter(param1)
L0000  ret

; 99177  BuffState::OnLeave()
L0000  ret

; 99178  BuffState::OnDestroy()
L0000  ret
