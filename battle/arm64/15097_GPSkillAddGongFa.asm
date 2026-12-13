; 101673  GPSkillAddGongFa::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x9d0]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x9d0]
L0011  ldr      x8, [x19, #0x18]
L0012  cbz      x8, L0031
L0013  ldr      x8, [x8, #0x18]
L0014  cbz      x8, L0031
L0015  ldr      w9, [x8, #0x18]
L0016  cbz      w9, L0032
L0017  adrp     x9, ext_00001
L0018  ldr      x9, [x9, #0x698]
L0019  ldr      x20, [x8, #0x20]
L0020  ldr      x0, [x9]
L0021  ldr      w9, [x0, #0xe0]
L0022  cbnz     w9, L0024
L0023  bl       ext_00016
L0024  mov      x0, x20
L0025  mov      x1, xzr
L0026  bl       FP::op_Explicit
L0027  str      w0, [x19, #0x20]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011
L0032  bl       ext_00012

; 101674  GPSkillAddGongFa::OnStart()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0010
L0003  ldr      x8, [x8, #0x58]
L0004  cbz      x8, L0010
L0005  ldr      w1, [x0, #0x20]
L0006  mov      x0, x8
L0007  mov      w2, wzr
L0008  ldr      x30, [sp], #0x10
L0009  b        GamePlaySkillCtrl::LearnGongFa
L0010  bl       ext_00011

; 101675  GPSkillAddGongFa::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
