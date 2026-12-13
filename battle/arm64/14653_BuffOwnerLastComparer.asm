; 98795  BuffOwnerLastComparer::.ctor(ownerConfigId)
L0000  str      w1, [x0]
L0001  ret

; 98796  BuffOwnerLastComparer::Compare(l, r)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  cbz      x1, L0014
L0002  ldr      x9, [x1]
L0003  mov      x8, x1
L0004  mov      x19, x0
L0005  mov      x0, x8
L0006  ldp      x10, x1, [x9, #0x1a8]
L0007  blr      x10
L0008  ldr      w8, [x19]
L0009  cmp      w0, w8
L0010  mov      w8, #1
L0011  cneg     w0, w8, ne
L0012  ldp      x19, x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011
