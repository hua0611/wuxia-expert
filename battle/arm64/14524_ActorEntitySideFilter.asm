; 98050  ActorEntitySideFilter::.ctor(side, filterEnemy)
L0000  and      w8, w2, #1
L0001  str      w1, [x0, #4]
L0002  strb     w8, [x0, #8]
L0003  strb     wzr, [x0]
L0004  ret

; 98051  ActorEntitySideFilter::IsMatch(side)
L0000  ldrb     w8, [x0]
L0001  cbz      w8, L0004
L0002  mov      w0, #1
L0003  ret
L0004  cbz      w1, L0011
L0005  ldr      w8, [x0, #4]
L0006  ldrb     w9, [x0, #8]
L0007  cmp      w8, w1
L0008  cbz      w9, L0013
L0009  cset     w0, ne
L0010  ret
L0011  mov      w0, wzr
L0012  ret
L0013  cset     w0, eq
L0014  ret
