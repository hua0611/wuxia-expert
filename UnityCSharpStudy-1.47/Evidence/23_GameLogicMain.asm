; 193  GameLogicMain::Start
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  adrp     x19, api_001
L0004  ldrb     w8, [x20, #0x8bb]
L0005  ldr      x19, [x19, #0x5e8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, api_001
L0008  ldr      x0, [x0, #0x5e8]
L0009  bl       api_002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x8bb]
L0012  mov      x0, xzr
L0013  bl       api_003
L0014  ldr      x0, [x19]
L0015  bl       api_004
L0016  cbz      x0, L0021
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x1, xzr
L0019  ldr      x20, [sp], #0x20
L0020  b        GameApp::Start
L0021  bl       api_005

; 194  GameLogicMain::Update
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  adrp     x19, api_001
L0004  ldrb     w8, [x20, #0x8bc]
L0005  ldr      x19, [x19, #0x5e8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, api_001
L0008  ldr      x0, [x0, #0x5e8]
L0009  bl       api_002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x8bc]
L0012  mov      x0, xzr
L0013  bl       api_003
L0014  ldr      x0, [x19]
L0015  bl       api_004
L0016  cbz      x0, L0021
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x1, xzr
L0019  ldr      x20, [sp], #0x20
L0020  b        GameApp::Update
L0021  bl       api_005

; 195  GameLogicMain::LateUpdate
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  adrp     x19, api_001
L0004  ldrb     w8, [x20, #0x8bd]
L0005  ldr      x19, [x19, #0x5e8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, api_001
L0008  ldr      x0, [x0, #0x5e8]
L0009  bl       api_002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x8bd]
L0012  mov      x0, xzr
L0013  bl       api_003
L0014  ldr      x0, [x19]
L0015  bl       api_004
L0016  cbz      x0, L0021
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x1, xzr
L0019  ldr      x20, [sp], #0x20
L0020  b        GameApp::LateUpdate
L0021  bl       api_005

; 196  GameLogicMain::FixedUpdate
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, api_000
L0003  adrp     x19, api_001
L0004  ldrb     w8, [x20, #0x8be]
L0005  ldr      x19, [x19, #0x5e8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, api_001
L0008  ldr      x0, [x0, #0x5e8]
L0009  bl       api_002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x8be]
L0012  mov      x0, xzr
L0013  bl       api_003
L0014  ldr      x0, [x19]
L0015  bl       api_004
L0016  cbz      x0, L0021
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      x1, xzr
L0019  ldr      x20, [sp], #0x20
L0020  b        GameApp::FixedUpdate
L0021  bl       api_005
