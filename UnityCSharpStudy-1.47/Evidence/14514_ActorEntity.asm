; 97901  ActorEntity::op_Equality(obj1, obj2)
L0000  cmp      x0, x1
L0001  b.eq     L0007
L0002  cbz      x0, L0009
L0003  ldrb     w8, [x0, #0x1a0]
L0004  cbz      x1, L0011
L0005  ldrb     w9, [x1, #0x1a0]
L0006  b        L0012
L0007  mov      w0, #1
L0008  ret
L0009  mov      w8, #1
L0010  cbnz     x1, L0005
L0011  mov      w9, #1
L0012  tst      w9, w8
L0013  cset     w0, ne
L0014  ret

; 97902  ActorEntity::op_Inequality(obj1, obj2)
L0000  cmp      x0, x1
L0001  b.eq     L0007
L0002  cbz      x0, L0009
L0003  ldrb     w8, [x0, #0x1a0]
L0004  cbz      x1, L0011
L0005  ldrb     w9, [x1, #0x1a0]
L0006  b        L0012
L0007  mov      w0, wzr
L0008  ret
L0009  mov      w8, #1
L0010  cbnz     x1, L0005
L0011  mov      w9, #1
L0012  tst      w9, w8
L0013  cset     w0, eq
L0014  ret

; 97903  ActorEntity::Equals(obj2)
L0000  ldrb     w8, [x0, #0x1a0]
L0001  cmp      x1, #0
L0002  cset     w9, eq
L0003  tst      w8, w9
L0004  cset     w8, ne
L0005  cmp      x0, x1
L0006  cset     w9, eq
L0007  orr      w0, w9, w8
L0008  ret
