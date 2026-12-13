; 101676  GPSkillChangeCaptainLevel::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9d1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9d1]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0030
L0013  ldr      x20, [x8, #0x18]
L0014  cbz      x20, L0030
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0x698]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  ldr      w8, [x20, #0x18]
L0022  cbz      w8, L0031
L0023  add      x0, x20, #0x20
L0024  mov      x1, xzr
L0025  bl       FP::AsInt
L0026  str      w0, [x19, #0x20]
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret
L0030  bl       ext_00011
L0031  bl       ext_00012

; 101677  GPSkillChangeCaptainLevel::OnStart()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0009
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0009
L0005  ldr      w9, [x0, #0x20]
L0006  str      w9, [x8, #0x60]
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 101678  GPSkillChangeCaptainLevel::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
