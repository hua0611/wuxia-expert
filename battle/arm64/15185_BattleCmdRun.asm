; 102259  BattleCmdRun::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 102261  BattleCmdRun::InitFromPool()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  mov      x19, x0
L0003  ldp      x9, x1, [x8, #0x1f8]
L0004  blr      x9
L0005  str      xzr, [x19, #0x10]
L0006  ldp      x19, x30, [sp], #0x10
L0007  ret

; 102262  BattleCmdRun::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  mov      x19, x0
L0003  ldr      x9, [x8, #0x208]
L0004  ldr      x1, [x8, #0x210]
L0005  blr      x9
L0006  str      xzr, [x19, #0x10]
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret

; 102263  BattleCmdRun::BindActor(context)
L0000  str      x1, [x0, #0x10]
L0001  ret

; 102266  BattleCmdRun::Run(player)
L0000  ldr      x8, [x0]
L0001  ldp      x3, x2, [x8, #0x1d8]
L0002  br       x3

; 102267  BattleCmdRun::Clear()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x1e8]
L0002  br       x2

; 102268  BattleCmdRun::OnRun(player)
L0000  ret

; 102269  BattleCmdRun::OnClear()
L0000  ret

; 102270  BattleCmdRun::OnInit()
L0000  ret

; 102271  BattleCmdRun::OnDestroy()
L0000  ret

; 102272  BattleCmdRun::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
