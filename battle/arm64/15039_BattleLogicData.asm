; 101248  BattleLogicData::.ctor()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ext_00015
L0004  adrp     x8, ext_00160
L0005  ldr      d0, [x8, #0xb38]
L0006  str      wzr, [x19, #0x18]
L0007  str      d0, [x19, #0x10]
L0008  ldp      x19, x30, [sp], #0x10
L0009  ret

; 101249  BattleLogicData::Reset()
L0000  adrp     x8, ext_00160
L0001  ldr      d0, [x8, #0xb38]
L0002  str      wzr, [x0, #0x18]
L0003  str      d0, [x0, #0x10]
L0004  ret
