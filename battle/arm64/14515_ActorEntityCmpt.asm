; 97961  ActorEntityCmpt::get_Context()
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0x10]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 97962  ActorEntityCmpt::get_OwnActor()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 97963  ActorEntityCmpt::BeforeAddToActor(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  str      x1, [x0, #0x10]
L0003  strb     wzr, [x0, #0x18]
L0004  ldp      x9, x1, [x8, #0x188]
L0005  blr      x9
L0006  mov      w0, #1
L0007  ldr      x30, [sp], #0x10
L0008  ret

; 97964  ActorEntityCmpt::Destroy()
L0000  ldrb     w8, [x0, #0x19]
L0001  cbz      w8, L0003
L0002  ret
L0003  ldr      x8, [x0, #0x10]
L0004  mov      w9, #1
L0005  strb     w9, [x0, #0x19]
L0006  cbz      x8, L0002
L0007  ldrb     w8, [x8, #0x1a0]
L0008  cbnz     w8, L0002
L0009  ldr      x8, [x0]
L0010  ldp      x2, x1, [x8, #0x1b8]
L0011  br       x2

; 97965  ActorEntityCmpt::CallStart()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0]
L0002  mov      x19, x0
L0003  ldp      x9, x1, [x8, #0x198]
L0004  blr      x9
L0005  mov      w8, #1
L0006  strb     w8, [x19, #0x18]
L0007  ldp      x19, x30, [sp], #0x10
L0008  ret

; 97966  ActorEntityCmpt::CallFixedUpdate(deltaTime)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x18]
L0003  mov      x19, x0
L0004  mov      x20, x1
L0005  cbnz     w8, L0012
L0006  ldr      x8, [x19]
L0007  mov      x0, x19
L0008  ldp      x9, x1, [x8, #0x198]
L0009  blr      x9
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x18]
L0012  ldr      x8, [x19]
L0013  mov      x0, x19
L0014  ldp      x19, x30, [sp, #0x10]
L0015  mov      x1, x20
L0016  ldp      x3, x2, [x8, #0x1a8]
L0017  ldr      x20, [sp], #0x20
L0018  br       x3

; 97967  ActorEntityCmpt::Awake()
L0000  ret

; 97968  ActorEntityCmpt::Start()
L0000  ret

; 97969  ActorEntityCmpt::FixedUpdate(deltaTime)
L0000  ret

; 97970  ActorEntityCmpt::OnDestroy()
L0000  ret

; 97971  ActorEntityCmpt::OnVisualReady()
L0000  ret

; 97972  ActorEntityCmpt::AddEventListener(eventType, eventCallback)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  mov      x3, x0
L0004  ldr      x0, [x8, #0x200]
L0005  cbz      x0, L0008
L0006  ldr      x30, [sp], #0x10
L0007  b        ActorEntityEventDispatcher::AddEventListenerImp
L0008  bl       ext_00011

; 97976  ActorEntityCmpt::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
