; 101968  DropBattleInnerCurrencyItemEntity::.ctor(context)
L0000  b        DropBootyItemEntity::.ctor

; 101969  DropBattleInnerCurrencyItemEntity::OnInit()
L0000  ret

; 101970  DropBattleInnerCurrencyItemEntity::OnDestroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  ldrb     w8, [x19, #0xa8d]
L0004  mov      x20, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x19, #0xa8d]
L0011  ldr      x19, [x20, #0x78]
L0012  cbz      x19, L0035
L0013  ldr      x8, [x20, #0x48]
L0014  cbz      x8, L0038
L0015  ldr      x20, [x8, #0x18]
L0016  cbz      x20, L0038
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0x698]
L0019  ldr      w21, [x19, #0x70]
L0020  ldr      x0, [x8]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  ldr      w8, [x20, #0x18]
L0025  cbz      w8, L0039
L0026  add      x0, x20, #0x20
L0027  mov      x1, xzr
L0028  bl       FP::AsInt
L0029  add      w1, w0, w21
L0030  mov      x0, x19
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      x2, xzr
L0033  ldp      x21, x20, [sp], #0x20
L0034  b        BattlePlayer::set_SmallGameCurrencyCount
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldp      x21, x20, [sp], #0x20
L0037  ret
L0038  bl       ext_00011
L0039  bl       ext_00012
