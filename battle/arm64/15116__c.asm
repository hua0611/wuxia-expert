; 101802  <>c::.cctor()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00202
L0004  ldrb     w8, [x19, #0xa30]
L0005  ldr      x20, [x20, #0x6c0]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0x6c0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0xa30]
L0012  ldr      x0, [x20]
L0013  bl       ext_00004
L0014  mov      x1, xzr
L0015  mov      x19, x0
L0016  bl       ext_00015
L0017  ldr      x8, [x20]
L0018  ldr      x8, [x8, #0xb8]
L0019  str      x19, [x8]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret

; 101803  <>c::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015

; 101804  <>c::<TryRandomSkill>b__40_0(t)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0005
L0002  ldr      w0, [x1, #0x24]
L0003  ldr      x30, [sp], #0x10
L0004  ret
L0005  bl       ext_00011

; 101805  <>c::<TryRandomSkill>b__40_1(t)
L0000  mov      w0, wzr
L0001  ret

; 101806  <>c::<LimitSameProfessionEquip>b__46_0(t)
L0000  mov      w0, #0x64
L0001  ret

; 101807  <>c::<LimitSameProfessionEquip>b__46_1(t)
L0000  mov      w0, wzr
L0001  ret

; 101808  <>c::<AutoRandomSelectHero>b__47_0(t)
L0000  mov      w0, #0x64
L0001  ret

; 101809  <>c::<AutoRandomSelectHero>b__47_1(t)
L0000  mov      w0, wzr
L0001  ret
