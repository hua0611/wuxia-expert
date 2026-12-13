; 100972  Entity::get_Context()
L0000  ldr      x0, [x0, #0x10]
L0001  ret

; 100973  Entity::get_EntityId()
L0000  ldr      w0, [x0, #0x18]
L0001  ret

; 100974  Entity::get_EventParam()
L0000  ldr      x0, [x0, #0x20]
L0001  ret

; 100977  Entity::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0x88c]
L0005  ldr      x21, [x21, #0x9b8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0x9b8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x88c]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  str      x20, [x19, #0x20]
L0021  bl       ext_00015
L0022  str      xzr, [x19, #0x10]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret

; 100978  Entity::InitEntity(context)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x88d]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xa48]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xa40]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x88d]
L0015  str      x20, [x19, #0x10]
L0016  cbz      x20, L0042
L0017  ldr      w8, [x20, #0xd0]
L0018  add      w8, w8, #1
L0019  str      w8, [x20, #0xd0]
L0020  ldr      x9, [x19, #0x30]
L0021  str      w8, [x19, #0x18]
L0022  cbnz     x9, L0039
L0023  adrp     x8, ext_00191
L0024  ldr      x8, [x8, #0xa48]
L0025  adrp     x21, ext_00191
L0026  ldr      x0, [x8]
L0027  ldr      x21, [x21, #0xa40]
L0028  bl       ext_00004
L0029  mov      x1, x19
L0030  mov      x20, x0
L0031  bl       EntityTransform::.ctor
L0032  str      x20, [x19, #0x30]
L0033  ldr      x0, [x21]
L0034  bl       ext_00004
L0035  mov      x1, x19
L0036  mov      x20, x0
L0037  bl       EntityVisualEventCache::.ctor
L0038  str      x20, [x19, #0x28]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  ldp      x21, x20, [sp], #0x20
L0041  ret
L0042  bl       ext_00011

; 100979  Entity::ClearWhenInPool()
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x88e]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x688]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x88e]
L0012  mov      x0, x19
L0013  bl       Entity::DestoryVisual
L0014  ldr      x0, [x19, #0x28]
L0015  cbz      x0, L0043
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0x688]
L0018  bl       EntityVisualEventCache::Clear
L0019  ldr      x0, [x21]
L0020  ldr      x20, [x19, #0x30]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x21]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldr      x9, [x8, #0x48]
L0027  ldur     q0, [x8, #0x38]
L0028  str      x9, [sp, #0x30]
L0029  str      q0, [sp, #0x20]
L0030  cbz      x20, L0043
L0031  ldr      q0, [sp, #0x20]
L0032  ldr      x8, [sp, #0x30]
L0033  mov      x1, sp
L0034  mov      x0, x20
L0035  str      q0, [sp]
L0036  str      x8, [sp, #0x10]
L0037  bl       EntityTransform::set_position
L0038  str      wzr, [x19, #0x18]
L0039  ldp      x19, x30, [sp, #0x50]
L0040  ldp      x21, x20, [sp, #0x40]
L0041  add      sp, sp, #0x60
L0042  ret
L0043  bl       ext_00011

; 100980  Entity::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x21, #0x88f]
L0006  ldr      x22, [x22, #0x9b8]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0x9b8]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x88f]
L0015  ldr      x0, [x22]
L0016  bl       ext_00004
L0017  mov      x1, xzr
L0018  mov      x21, x0
L0019  bl       ext_00015
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  str      x21, [x20, #0x20]
L0023  bl       ext_00015
L0024  mov      x0, x20
L0025  mov      x1, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldr      x22, [sp], #0x30
L0029  b        Entity::InitEntity

; 100981  Entity::SendVisualEvent(eventId, eventParam, canMerged, syncSend)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x38]
L0003  cbz      x8, L0016
L0004  mov      x20, x0
L0005  ldr      x0, [x0, #0x28]
L0006  cbz      x0, L0019
L0007  and      w3, w3, #1
L0008  mov      w19, w4
L0009  bl       EntityVisualEventCache::SendEvent
L0010  tbz      w19, #0, L0016
L0011  ldr      x0, [x20, #0x28]
L0012  cbz      x0, L0019
L0013  ldp      x19, x30, [sp, #0x10]
L0014  ldr      x20, [sp], #0x20
L0015  b        EntityVisualEventCache::Flush
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 100982  Entity::FlushVisualEvent()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        EntityVisualEventCache::Flush
L0005  bl       ext_00011

; 100983  Entity::HasVisualEvent()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x28]
L0002  cbz      x0, L0005
L0003  ldr      x30, [sp], #0x10
L0004  b        EntityVisualEventCache::HasEvent
L0005  bl       ext_00011

; 100984  Entity::CreateVisual()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x38]
L0002  cbnz     x8, L0011
L0003  ldr      x8, [x0, #0x10]
L0004  mov      x19, x0
L0005  cbz      x8, L0013
L0006  ldr      x0, [x8, #0xa0]
L0007  cbz      x0, L0013
L0008  mov      x1, x19
L0009  bl       EntityVisualFactory::CreateVisual
L0010  str      x0, [x19, #0x38]
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret
L0013  bl       ext_00011

; 100985  Entity::DestoryVisual()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  mov      x1, x0
L0004  ldr      x0, [x8, #0xa0]
L0005  cbz      x0, L0008
L0006  ldr      x30, [sp], #0x10
L0007  b        EntityVisualFactory::FreeVisual
L0008  bl       ext_00011
