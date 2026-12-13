; 100496  FTimerList::AddTail(node)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0015
L0002  str      x0, [x1, #0x50]
L0003  ldr      x8, [x0, #0x18]
L0004  cbz      x8, L0008
L0005  str      x1, [x8, #0x10]
L0006  str      x8, [x1, #0x18]
L0007  b        L0009
L0008  str      x1, [x0, #0x10]
L0009  ldr      w8, [x0, #0x20]
L0010  str      x1, [x0, #0x18]
L0011  add      w8, w8, #1
L0012  str      w8, [x0, #0x20]
L0013  ldr      x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 100497  FTimerList::AddToHead(node)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0015
L0002  str      x0, [x1, #0x50]
L0003  ldr      x8, [x0, #0x10]
L0004  cbz      x8, L0008
L0005  str      x1, [x8, #0x18]
L0006  str      x8, [x1, #0x10]
L0007  b        L0009
L0008  str      x1, [x0, #0x18]
L0009  ldr      w8, [x0, #0x20]
L0010  str      x1, [x0, #0x10]
L0011  add      w8, w8, #1
L0012  str      w8, [x0, #0x20]
L0013  ldr      x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 100498  FTimerList::AddSorted(node, triggerTime)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00336
L0005  ldrb     w8, [x22, #0xf1]
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xf1]
L0015  cbz      x19, L0060
L0016  str      x21, [x19, #0x40]
L0017  mov      x23, x20
L0018  ldr      x24, [x23, #0x18]!
L0019  cbz      x24, L0034
L0020  adrp     x25, ext_00001
L0021  ldr      x25, [x25, #0x698]
L0022  ldr      x0, [x25]
L0023  ldr      x22, [x24, #0x40]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x22
L0028  mov      x1, x21
L0029  mov      x2, xzr
L0030  bl       FP::op_LessThan
L0031  tbnz     w0, #0, L0041
L0032  ldr      x24, [x24, #0x18]
L0033  cbnz     x24, L0022
L0034  mov      x0, x20
L0035  mov      x1, x19
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldp      x25, x24, [sp], #0x40
L0040  b        FTimerList::AddToHead
L0041  str      x20, [x19, #0x50]
L0042  mov      x8, x24
L0043  ldr      x9, [x8, #0x10]!
L0044  cbz      x9, L0049
L0045  str      x19, [x9, #0x18]
L0046  stp      x9, x24, [x19, #0x10]
L0047  mov      x23, x8
L0048  b        L0051
L0049  stp      xzr, x24, [x19, #0x10]
L0050  str      x19, [x24, #0x10]
L0051  str      x19, [x23]
L0052  ldr      w8, [x20, #0x20]
L0053  add      w8, w8, #1
L0054  str      w8, [x20, #0x20]
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldp      x25, x24, [sp], #0x40
L0059  ret
L0060  bl       ext_00011

; 100499  FTimerList::Remove(node)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0024
L0002  mov      x10, x1
L0003  ldr      x9, [x10, #0x10]!
L0004  ldr      x8, [x10, #8]
L0005  str      xzr, [x10, #0x40]
L0006  cbz      x8, L0008
L0007  str      x9, [x8, #0x10]
L0008  cbz      x9, L0010
L0009  str      x8, [x9, #0x18]
L0010  stp      xzr, xzr, [x10]
L0011  ldr      x10, [x0, #0x10]
L0012  cmp      x10, x1
L0013  b.ne     L0015
L0014  str      x9, [x0, #0x10]
L0015  ldr      x9, [x0, #0x18]
L0016  cmp      x9, x1
L0017  b.ne     L0019
L0018  str      x8, [x0, #0x18]
L0019  ldr      w8, [x0, #0x20]
L0020  sub      w8, w8, #1
L0021  str      w8, [x0, #0x20]
L0022  ldr      x30, [sp], #0x10
L0023  ret
L0024  bl       ext_00011

; 100500  FTimerList::Clear()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  str      wzr, [x0, #0x20]
L0002  ret

; 100501  FTimerList::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
