; 101848  BattleSystem::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0x10]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101849  BattleSystem::Init(battle)
L0000  ldr      x8, [x0]
L0001  str      x1, [x0, #0x10]
L0002  ldp      x2, x1, [x8, #0x188]
L0003  br       x2

; 101850  BattleSystem::Destroy()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x1a8]
L0002  br       x2

; 101851  BattleSystem::CallFixedUpdate()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x198]
L0002  br       x2

; 101852  BattleSystem::OnInit()
L0000  mov      w0, #1
L0001  ret

; 101853  BattleSystem::FixedUpdate()
L0000  ret

; 101854  BattleSystem::OnDestroy()
L0000  ret

; 101855  BattleSystem::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
