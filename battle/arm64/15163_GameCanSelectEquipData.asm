; 102165  GameCanSelectEquipData::get_EquipGID()
L0000  ldr      w0, [x0, #0x10]
L0001  ret

; 102166  GameCanSelectEquipData::get_EquipID()
L0000  ldr      w0, [x0, #0x14]
L0001  ret

; 102167  GameCanSelectEquipData::get_EquipLevel()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 102168  GameCanSelectEquipData::get_PassTime()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 102169  GameCanSelectEquipData::set_PassTime(value)
L0000  str      x1, [x0, #0x20]
L0001  ret

; 102170  GameCanSelectEquipData::.ctor(equipGID, equipID, equipLevel)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0xaf8]
L0007  ldr      x23, [x23, #0x698]
L0008  mov      w20, w3
L0009  mov      w21, w2
L0010  mov      w22, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0xaf8]
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  bl       ext_00015
L0021  stp      w22, w21, [x19, #0x10]
L0022  str      w20, [x19, #0x18]
L0023  ldr      x0, [x23]
L0024  ldr      w8, [x0, #0xe0]
L0025  cbnz     w8, L0028
L0026  bl       ext_00016
L0027  ldr      x0, [x23]
L0028  ldr      x8, [x0, #0xb8]
L0029  ldr      x8, [x8, #0x30]
L0030  str      x8, [x19, #0x20]
L0031  ldp      x19, x30, [sp, #0x30]
L0032  ldp      x21, x20, [sp, #0x20]
L0033  ldp      x23, x22, [sp, #0x10]
L0034  ldr      x24, [sp], #0x40
L0035  ret

; 102171  GameCanSelectEquipData::IsCanUpdate(otherData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  ldrb     w8, [x21, #0xaf9]
L0006  ldr      x22, [x22, #0x148]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x148]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xaf9]
L0015  ldr      x0, [x22]
L0016  bl       ext_00030
L0017  cbz      x0, L0042
L0018  ldp      w1, w8, [x20, #0x14]
L0019  mov      x3, xzr
L0020  add      w2, w8, #1
L0021  bl       SmallGameConfigMgr::GetEquipComposeConfig
L0022  cbz      x0, L0038
L0023  cbz      x19, L0042
L0024  ldr      w8, [x20, #0x10]
L0025  ldr      w9, [x19, #0x10]
L0026  cmp      w8, w9
L0027  b.eq     L0037
L0028  ldr      w8, [x20, #0x14]
L0029  ldr      w9, [x19, #0x14]
L0030  cmp      w8, w9
L0031  b.ne     L0037
L0032  ldr      w8, [x20, #0x18]
L0033  ldr      w9, [x19, #0x18]
L0034  cmp      w8, w9
L0035  cset     w0, eq
L0036  b        L0038
L0037  mov      w0, wzr
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  bl       ext_00011

; 102172  GameCanSelectEquipData::UpdateLevel()
L0000  ldr      w8, [x0, #0x18]
L0001  add      w8, w8, #1
L0002  str      w8, [x0, #0x18]
L0003  ret
