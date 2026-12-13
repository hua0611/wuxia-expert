; 98074  ActorEntityMgr::get_Physics()
L0000  ldr      x0, [x0, #0x40]
L0001  ret

; 98075  ActorEntityMgr::get_SideDefCount()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x6ef]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcb0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x6ef]
L0011  mov      w1, #2
L0012  mov      x0, x19
L0013  bl       ActorEntityMgr::GetRawActorsBySide
L0014  cbz      x0, L0016
L0015  ldr      w0, [x0, #0x18]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret

; 98076  ActorEntityMgr::GetRawActorsBySide(side)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x28]
L0002  cbz      x8, L0010
L0003  ldr      w9, [x8, #0x18]
L0004  cmp      w9, w1
L0005  b.ls     L0011
L0006  add      x8, x8, w1, sxtw #3
L0007  ldr      x0, [x8, #0x20]
L0008  ldr      x30, [sp], #0x10
L0009  ret
L0010  bl       ext_00011
L0011  bl       ext_00012

; 98077  ActorEntityMgr::get_DoorEntityActor()
L0000  ldr      x0, [x0, #0x48]
L0001  ret

; 98078  ActorEntityMgr::add_OnActorCreate(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f0]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f0]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x50]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00109
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98079  ActorEntityMgr::remove_OnActorCreate(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f1]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f1]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x50]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00112
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98080  ActorEntityMgr::add_OnActorDestroy(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f2]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f2]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x58]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00109
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98081  ActorEntityMgr::remove_OnActorDestroy(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f3]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f3]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x58]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00112
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98082  ActorEntityMgr::add_OnActorDieAction(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f4]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f4]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x60]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00109
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98083  ActorEntityMgr::remove_OnActorDieAction(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f5]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f5]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x60]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00112
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98084  ActorEntityMgr::add_OnActorReliveAction(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f6]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f6]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x68]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00109
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98085  ActorEntityMgr::remove_OnActorReliveAction(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f7]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f7]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x68]!
L0016  ldr      x24, [x24, #0x980]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00112
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98086  ActorEntityMgr::add_OnActorKillAction(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f8]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x988]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f8]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x70]!
L0016  ldr      x24, [x24, #0x988]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00109
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98087  ActorEntityMgr::remove_OnActorKillAction(value)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x6f9]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x988]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x6f9]
L0014  adrp     x24, ext_00001
L0015  ldr      x21, [x20, #0x70]!
L0016  ldr      x24, [x24, #0x988]
L0017  mov      x0, x21
L0018  mov      x1, x19
L0019  mov      x2, xzr
L0020  bl       ext_00112
L0021  cbz      x0, L0029
L0022  ldr      x23, [x24]
L0023  mov      x22, x0
L0024  mov      x1, x23
L0025  bl       ext_00019
L0026  mov      x1, x0
L0027  cbnz     x0, L0030
L0028  b        L0041
L0029  mov      x1, xzr
L0030  mov      x0, x20
L0031  mov      x2, x21
L0032  bl       ext_00110
L0033  cmp      x21, x0
L0034  mov      x21, x0
L0035  b.ne     L0017
L0036  ldp      x19, x30, [sp, #0x30]
L0037  ldp      x21, x20, [sp, #0x20]
L0038  ldp      x23, x22, [sp, #0x10]
L0039  ldr      x24, [sp], #0x40
L0040  ret
L0041  mov      x0, x22
L0042  mov      x1, x23
L0043  bl       ext_00111

; 98088  ActorEntityMgr::OnInit()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0x6fa]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xe98]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xea0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xea8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x6fa]
L0019  ldr      x22, [x19, #0x28]
L0020  cbz      x22, L0050
L0021  adrp     x23, ext_00001
L0022  adrp     x25, ext_00001
L0023  adrp     x24, ext_00001
L0024  ldr      x23, [x23, #0xea8]
L0025  ldr      x25, [x25, #0xea0]
L0026  b        ext_00113
L0027  mov      x21, xzr
L0028  ldrsw    x8, [x22, #0x18]
L0029  cmp      x21, x8
L0030  b.ge     L0051
L0031  ldr      x0, [x23]
L0032  bl       ext_00004
L0033  ldr      x1, [x25]
L0034  mov      x20, x0
L0035  bl       ext_00055
L0036  cbz      x20, L0042
L0037  ldr      x8, [x22]
L0038  mov      x0, x20
L0039  ldr      x1, [x8, #0x40]
L0040  bl       ext_00019
L0041  cbz      x0, L0064
L0042  ldr      w8, [x22, #0x18]
L0043  cmp      x21, x8
L0044  b.hs     L0063
L0045  add      x8, x22, x21, lsl #3
L0046  str      x20, [x8, #0x20]
L0047  ldr      x22, [x19, #0x28]
L0048  add      x21, x21, #1
L0049  cbnz     x22, L0028
L0050  bl       ext_00011
L0051  ldr      x0, [x24]
L0052  bl       ext_00004
L0053  mov      x1, x19
L0054  mov      x20, x0
L0055  bl       ActorPhysics::.ctor
L0056  str      x20, [x19, #0x40]
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  mov      w0, #1
L0061  ldp      x25, x24, [sp], #0x40
L0062  ret
L0063  bl       ext_00012
L0064  bl       ext_00020
L0065  mov      x1, xzr
L0066  bl       ext_00021

; 98089  ActorEntityMgr::FixedUpdate()
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x6fb]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x6fb]
L0017  str      xzr, [sp, #8]
L0018  ldr      x0, [x19, #0x40]
L0019  cbz      x0, L0096
L0020  bl       ActorPhysics::PrebuildBvh
L0021  ldr      x20, [x19, #0x20]
L0022  mov      x0, x19
L0023  mov      x1, xzr
L0024  bl       BattleSystem::get_Context
L0025  cbz      x0, L0096
L0026  ldr      x8, [x0, #0x28]
L0027  cbz      x8, L0096
L0028  cbz      x20, L0096
L0029  ldr      w9, [x20, #0x18]
L0030  cmp      w9, #1
L0031  b.lt     L0089
L0032  adrp     x24, ext_00001
L0033  ldr      w22, [x8, #0x54]
L0034  ldr      x24, [x24, #0xcb8]
L0035  mov      w21, wzr
L0036  mov      w25, #1
L0037  ldr      x2, [x24]
L0038  mov      x0, x20
L0039  mov      w1, w21
L0040  bl       ext_00039
L0041  cbz      x0, L0096
L0042  ldr      x8, [x0]
L0043  mov      x23, x0
L0044  ldp      x9, x1, [x8, #0x1e8]
L0045  blr      x9
L0046  cmp      w0, #1
L0047  b.ne     L0055
L0048  mov      x0, x19
L0049  mov      x1, xzr
L0050  bl       BattleSystem::get_Context
L0051  cbz      x0, L0096
L0052  ldr      x1, [x0, #0x10]
L0053  str      x1, [sp, #8]
L0054  b        L0075
L0055  ldrb     w8, [x23, #0x48]
L0056  cbz      w8, L0068
L0057  add      x3, sp, #8
L0058  mov      x0, x19
L0059  mov      x1, x23
L0060  mov      w2, w22
L0061  bl       ActorEntityMgr::IsNeedSkipFrame
L0062  tbnz     w0, #0, L0078
L0063  ldr      x1, [sp, #8]
L0064  mov      x0, x23
L0065  mov      x2, xzr
L0066  bl       ActorEntity::CallFixedUpdate
L0067  b        L0085
L0068  mov      x0, x19
L0069  mov      x1, xzr
L0070  bl       BattleSystem::get_Context
L0071  cbz      x0, L0096
L0072  ldr      x1, [x0, #0x10]
L0073  str      x1, [sp, #8]
L0074  strb     w25, [x23, #0x48]
L0075  mov      x0, x23
L0076  mov      x2, xzr
L0077  bl       ActorEntity::CallFixedUpdate
L0078  mov      x0, x23
L0079  mov      x1, xzr
L0080  bl       Entity::HasVisualEvent
L0081  tbz      w0, #0, L0085
L0082  mov      x0, x23
L0083  mov      x1, xzr
L0084  bl       Entity::FlushVisualEvent
L0085  ldr      w8, [x20, #0x18]
L0086  add      w21, w21, #1
L0087  cmp      w21, w8
L0088  b.lt     L0037
L0089  mov      x0, x19
L0090  ldp      x19, x30, [sp, #0x40]
L0091  ldp      x21, x20, [sp, #0x30]
L0092  ldp      x23, x22, [sp, #0x20]
L0093  ldp      x25, x24, [sp, #0x10]
L0094  add      sp, sp, #0x50
L0095  b        ActorEntityMgr::CheckDiedActor
L0096  bl       ext_00011

; 98090  ActorEntityMgr::OnDestroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x6fc]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xbc0]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xec8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xcb8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x6fc]
L0021  ldr      x0, [x19, #0x40]
L0022  cbz      x0, L0094
L0023  bl       ActorPhysics::DestroyBvh
L0024  ldr      x20, [x19, #0x20]
L0025  cbz      x20, L0094
L0026  ldr      w8, [x20, #0x18]
L0027  cmp      w8, #1
L0028  b.lt     L0043
L0029  adrp     x22, ext_00001
L0030  ldr      x22, [x22, #0xcb8]
L0031  mov      w21, wzr
L0032  ldr      x2, [x22]
L0033  mov      x0, x20
L0034  mov      w1, w21
L0035  bl       ext_00039
L0036  cbz      x0, L0094
L0037  mov      x1, xzr
L0038  bl       ActorEntity::Destroy
L0039  ldr      w8, [x20, #0x18]
L0040  add      w21, w21, #1
L0041  cmp      w21, w8
L0042  b.lt     L0032
L0043  ldr      x8, [x19, #0x20]
L0044  cbz      x8, L0094
L0045  ldp      w2, w9, [x8, #0x18]
L0046  add      w9, w9, #1
L0047  cmp      w2, #1
L0048  stp      wzr, w9, [x8, #0x18]
L0049  b.lt     L0054
L0050  ldr      x0, [x8, #0x10]
L0051  mov      w1, wzr
L0052  mov      x3, xzr
L0053  bl       ext_00059
L0054  ldr      x0, [x19, #0x18]
L0055  cbz      x0, L0094
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xbc0]
L0058  ldr      x1, [x8]
L0059  bl       ext_00031
L0060  ldr      x8, [x19, #0x30]
L0061  cbz      x8, L0094
L0062  ldp      w2, w9, [x8, #0x18]
L0063  add      w9, w9, #1
L0064  cmp      w2, #1
L0065  stp      wzr, w9, [x8, #0x18]
L0066  b.lt     L0071
L0067  ldr      x0, [x8, #0x10]
L0068  mov      w1, wzr
L0069  mov      x3, xzr
L0070  bl       ext_00059
L0071  ldr      x8, [x19, #0x28]
L0072  cbz      x8, L0094
L0073  mov      x20, xzr
L0074  ldr      w9, [x8, #0x18]
L0075  cmp      w20, w9
L0076  b.ge     L0095
L0077  cmp      w20, w9
L0078  b.hs     L0100
L0079  add      x9, x8, x20, lsl #3
L0080  ldr      x9, [x9, #0x20]
L0081  cbz      x9, L0094
L0082  ldp      w2, w10, [x9, #0x18]
L0083  add      w10, w10, #1
L0084  cmp      w2, #1
L0085  stp      wzr, w10, [x9, #0x18]
L0086  b.lt     L0092
L0087  ldr      x0, [x9, #0x10]
L0088  mov      w1, wzr
L0089  mov      x3, xzr
L0090  bl       ext_00059
L0091  ldr      x8, [x19, #0x28]
L0092  add      x20, x20, #1
L0093  cbnz     x8, L0074
L0094  bl       ext_00011
L0095  str      xzr, [x19, #0x48]
L0096  ldp      x19, x30, [sp, #0x20]
L0097  ldp      x21, x20, [sp, #0x10]
L0098  ldr      x22, [sp], #0x30
L0099  ret
L0100  bl       ext_00012

; 98091  ActorEntityMgr::CheckDiedActor()
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0x6fd]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xb08]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xec0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb8]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0x6fd]
L0027  mov      x0, x19
L0028  mov      x1, xzr
L0029  bl       BattleSystem::get_Context
L0030  cbz      x0, L0101
L0031  ldr      x20, [x19, #0x30]
L0032  cbz      x20, L0101
L0033  ldr      w8, [x20, #0x18]
L0034  cmp      w8, #1
L0035  b.lt     L0094
L0036  adrp     x26, ext_00001
L0037  adrp     x27, ext_00001
L0038  adrp     x28, ext_00001
L0039  adrp     x29, ext_00001
L0040  ldr      x26, [x26, #0xcb8]
L0041  ldr      x22, [x0, #0x20]
L0042  ldr      x27, [x27, #0xb08]
L0043  ldr      x28, [x28, #0x698]
L0044  ldr      x29, [x29, #0xec0]
L0045  mov      w21, wzr
L0046  ldr      x2, [x26]
L0047  mov      x0, x20
L0048  mov      w1, w21
L0049  bl       ext_00039
L0050  cbz      x0, L0101
L0051  ldrb     w8, [x0, #0x1a0]
L0052  mov      x23, x0
L0053  cbz      w8, L0060
L0054  ldr      x2, [x29]
L0055  mov      x0, x20
L0056  mov      w1, w21
L0057  bl       ext_00086
L0058  sub      w21, w21, #1
L0059  b        L0085
L0060  ldr      x1, [x27]
L0061  mov      x0, x23
L0062  bl       ext_00051
L0063  cbz      x0, L0067
L0064  bl       ActorReliveCmpt::get_CanRelive
L0065  mov      w24, w0
L0066  b        L0068
L0067  mov      w24, wzr
L0068  ldr      x0, [x28]
L0069  ldr      x25, [x23, #0x168]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0073
L0072  bl       ext_00016
L0073  mov      x0, x25
L0074  mov      x1, x22
L0075  mov      x2, xzr
L0076  bl       FP::op_LessThanOrEqual
L0077  tbz      w0, #0, L0085
L0078  ldr      x8, [x23]
L0079  mov      x0, x23
L0080  ldr      x9, [x8, #0x218]
L0081  ldr      x1, [x8, #0x220]
L0082  blr      x9
L0083  orn      w8, w24, w0
L0084  tbz      w8, #0, L0090
L0085  ldr      w8, [x20, #0x18]
L0086  add      w21, w21, #1
L0087  cmp      w21, w8
L0088  b.lt     L0046
L0089  b        L0094
L0090  mov      x0, x19
L0091  mov      x1, x23
L0092  bl       ActorEntityMgr::DestroyActor
L0093  b        L0054
L0094  ldp      x29, x30, [sp, #0x50]
L0095  ldp      x20, x19, [sp, #0x40]
L0096  ldp      x22, x21, [sp, #0x30]
L0097  ldp      x24, x23, [sp, #0x20]
L0098  ldp      x26, x25, [sp, #0x10]
L0099  ldp      x28, x27, [sp], #0x60
L0100  ret
L0101  bl       ext_00011

; 98092  ActorEntityMgr::CreateActorEntity(createData)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0044
L0003  mov      x21, x1
L0004  ldr      w1, [x1, #0x20]
L0005  ldr      w2, [x21, #0x10]
L0006  ldr      x3, [x21, #0x18]
L0007  ldr      x4, [x21, #0xa0]
L0008  ldrb     w5, [x21, #0xa8]
L0009  mov      x19, x0
L0010  bl       ActorEntityMgr::CreateActorEntityObject
L0011  mov      x1, xzr
L0012  mov      x2, xzr
L0013  mov      x20, x0
L0014  bl       ActorEntity::op_Equality
L0015  mov      w8, w0
L0016  mov      x0, xzr
L0017  tbnz     w8, #0, L0041
L0018  cbz      x20, L0044
L0019  mov      x0, x20
L0020  mov      x1, x21
L0021  mov      x2, xzr
L0022  bl       ActorEntity::Create
L0023  tbz      w0, #0, L0037
L0024  ldr      x0, [x19, #0x40]
L0025  cbz      x0, L0044
L0026  mov      x1, x20
L0027  bl       ActorPhysics::OnActorCreated
L0028  ldr      x8, [x19, #0x50]
L0029  cbz      x8, L0035
L0030  ldr      x9, [x8, #0x18]
L0031  ldr      x0, [x8, #0x40]
L0032  ldr      x2, [x8, #0x28]
L0033  mov      x1, x20
L0034  blr      x9
L0035  mov      x0, x20
L0036  b        L0041
L0037  mov      x0, x19
L0038  mov      x1, x20
L0039  bl       ActorEntityMgr::DestroyActor
L0040  mov      x0, xzr
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  ret
L0044  bl       ext_00011

; 98093  ActorEntityMgr::CreateActorEntityObject(actorType, side, ownPlayer, summoner, isDieBySummoner)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x6fe]
L0007  mov      w25, w5
L0008  mov      x23, x4
L0009  mov      x24, x3
L0010  mov      w19, w2
L0011  mov      w21, w1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0037
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xef0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xef8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x9c8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xf00]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xe20]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xf08]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xf10]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x22, #0x6fe]
L0037  sub      w8, w21, #1
L0038  cmp      w8, #5
L0039  mov      x22, xzr
L0040  b.hi     L0116
L0041  adrp     x9, ext_00114
L0042  add      x9, x9, #0x780
L0043  adr      x10, L0047
L0044  ldrb     w11, [x9, x8]
L0045  add      x10, x10, x11, lsl #2
L0046  br       x10
L0047  adrp     x22, ext_00001
L0048  ldr      x22, [x22, #0x9c8]
L0049  mov      x0, x20
L0050  mov      x1, xzr
L0051  bl       BattleSystem::get_Context
L0052  ldr      x8, [x22]
L0053  mov      x26, x0
L0054  mov      x0, x8
L0055  bl       ext_00004
L0056  mov      x1, x26
L0057  mov      x2, xzr
L0058  mov      x22, x0
L0059  bl       HeroEntity::.ctor
L0060  b        L0116
L0061  adrp     x22, ext_00001
L0062  ldr      x22, [x22, #0xf10]
L0063  mov      x0, x20
L0064  mov      x1, xzr
L0065  bl       BattleSystem::get_Context
L0066  ldr      x8, [x22]
L0067  mov      x26, x0
L0068  mov      x0, x8
L0069  bl       ext_00004
L0070  mov      x1, x26
L0071  mov      x2, xzr
L0072  mov      x22, x0
L0073  bl       WarSoulEntity::.ctor
L0074  b        L0116
L0075  adrp     x22, ext_00001
L0076  ldr      x22, [x22, #0xe20]
L0077  mov      x0, x20
L0078  mov      x1, xzr
L0079  bl       BattleSystem::get_Context
L0080  ldr      x8, [x22]
L0081  mov      x26, x0
L0082  mov      x0, x8
L0083  bl       ext_00004
L0084  mov      x1, x26
L0085  mov      x2, xzr
L0086  mov      x22, x0
L0087  bl       MonsterEntity::.ctor
L0088  b        L0116
L0089  adrp     x22, ext_00001
L0090  ldr      x22, [x22, #0xf08]
L0091  mov      x0, x20
L0092  mov      x1, xzr
L0093  bl       BattleSystem::get_Context
L0094  ldr      x8, [x22]
L0095  mov      x26, x0
L0096  mov      x0, x8
L0097  bl       ext_00004
L0098  mov      x1, x26
L0099  mov      x2, xzr
L0100  mov      x22, x0
L0101  bl       WarPartnerEntity::.ctor
L0102  b        L0116
L0103  adrp     x22, ext_00001
L0104  ldr      x22, [x22, #0xef8]
L0105  mov      x0, x20
L0106  mov      x1, xzr
L0107  bl       BattleSystem::get_Context
L0108  ldr      x8, [x22]
L0109  mov      x26, x0
L0110  mov      x0, x8
L0111  bl       ext_00004
L0112  mov      x1, x26
L0113  mov      x2, xzr
L0114  mov      x22, x0
L0115  bl       DoorEntity::.ctor
L0116  mov      x0, x22
L0117  mov      x1, xzr
L0118  mov      x2, xzr
L0119  bl       ActorEntity::op_Inequality
L0120  tbz      w0, #0, L0199
L0121  cbz      x22, L0206
L0122  and      w4, w25, #1
L0123  mov      x0, x22
L0124  mov      w1, w19
L0125  mov      x2, x24
L0126  mov      x3, x23
L0127  mov      x5, xzr
L0128  bl       ActorEntity::SetBaseData
L0129  ldr      x23, [x20, #0x18]
L0130  mov      x0, x22
L0131  mov      x1, xzr
L0132  bl       ActorEntity::get_ActorID
L0133  cbz      x23, L0206
L0134  adrp     x8, ext_00001
L0135  ldr      x8, [x8, #0xef0]
L0136  mov      w1, w0
L0137  mov      x0, x23
L0138  mov      x2, x22
L0139  ldr      x3, [x8]
L0140  bl       ext_00033
L0141  ldr      x0, [x20, #0x20]
L0142  cbz      x0, L0206
L0143  adrp     x23, ext_00001
L0144  ldr      x23, [x23, #0xf00]
L0145  ldr      w10, [x0, #0x1c]
L0146  ldr      x8, [x0, #0x10]
L0147  ldr      x9, [x23]
L0148  add      w10, w10, #1
L0149  str      w10, [x0, #0x1c]
L0150  cbz      x8, L0206
L0151  ldrsw    x10, [x0, #0x18]
L0152  ldr      w11, [x8, #0x18]
L0153  cmp      w10, w11
L0154  b.hs     L0160
L0155  add      w9, w10, #1
L0156  add      x8, x8, x10, lsl #3
L0157  str      w9, [x0, #0x18]
L0158  str      x22, [x8, #0x20]
L0159  b        L0165
L0160  ldr      x8, [x9, #0x20]
L0161  mov      x1, x22
L0162  ldr      x8, [x8, #0xc0]
L0163  ldr      x2, [x8, #0x70]
L0164  bl       ext_00075
L0165  cmp      w21, #4
L0166  b.eq     L0199
L0167  cmp      w21, #6
L0168  b.ne     L0171
L0169  str      x22, [x20, #0x48]
L0170  b        L0199
L0171  ldr      x8, [x20, #0x28]
L0172  cbz      x8, L0206
L0173  ldr      w9, [x8, #0x18]
L0174  cmp      w9, w19
L0175  b.ls     L0207
L0176  add      x8, x8, w19, sxtw #3
L0177  ldr      x0, [x8, #0x20]
L0178  cbz      x0, L0206
L0179  ldr      w10, [x0, #0x1c]
L0180  ldr      x8, [x0, #0x10]
L0181  ldr      x9, [x23]
L0182  add      w10, w10, #1
L0183  str      w10, [x0, #0x1c]
L0184  cbz      x8, L0206
L0185  ldrsw    x10, [x0, #0x18]
L0186  ldr      w11, [x8, #0x18]
L0187  cmp      w10, w11
L0188  b.hs     L0194
L0189  add      w9, w10, #1
L0190  add      x8, x8, x10, lsl #3
L0191  str      w9, [x0, #0x18]
L0192  str      x22, [x8, #0x20]
L0193  b        L0199
L0194  ldr      x8, [x9, #0x20]
L0195  mov      x1, x22
L0196  ldr      x8, [x8, #0xc0]
L0197  ldr      x2, [x8, #0x70]
L0198  bl       ext_00075
L0199  mov      x0, x22
L0200  ldp      x19, x30, [sp, #0x40]
L0201  ldp      x21, x20, [sp, #0x30]
L0202  ldp      x23, x22, [sp, #0x20]
L0203  ldp      x25, x24, [sp, #0x10]
L0204  ldr      x26, [sp], #0x50
L0205  ret
L0206  bl       ext_00011
L0207  bl       ext_00012

; 98094  ActorEntityMgr::DestroyActor(actor)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x6ff]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xee0]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xee8]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x6ff]
L0016  cbz      x20, L0078
L0017  ldrb     w8, [x20, #0x1a0]
L0018  cbz      w8, L0021
L0019  mov      w0, wzr
L0020  b        L0074
L0021  mov      x0, x20
L0022  mov      x1, xzr
L0023  bl       ActorEntity::get_ActorID
L0024  ldr      x8, [x19, #0x28]
L0025  cbz      x8, L0078
L0026  ldrsw    x9, [x20, #0x58]
L0027  ldr      w10, [x8, #0x18]
L0028  cmp      w9, w10
L0029  b.hs     L0079
L0030  mov      w21, w0
L0031  ldr      x0, [x19, #0x40]
L0032  cbz      x0, L0078
L0033  add      x8, x8, x9, lsl #3
L0034  ldr      x22, [x8, #0x20]
L0035  mov      x1, x20
L0036  bl       ActorPhysics::OnActorDestroying
L0037  cbz      x22, L0078
L0038  adrp     x23, ext_00001
L0039  ldr      x23, [x23, #0xee8]
L0040  mov      x0, x22
L0041  mov      x1, x20
L0042  ldr      x2, [x23]
L0043  bl       ext_00115
L0044  ldr      x8, [x19, #0x58]
L0045  cbz      x8, L0051
L0046  ldr      x9, [x8, #0x18]
L0047  ldr      x0, [x8, #0x40]
L0048  ldr      x2, [x8, #0x28]
L0049  mov      x1, x20
L0050  blr      x9
L0051  mov      x0, x20
L0052  mov      x1, xzr
L0053  bl       ActorEntity::Destroy
L0054  ldr      x0, [x19, #0x18]
L0055  cbz      x0, L0078
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xee0]
L0058  mov      w1, w21
L0059  ldr      x2, [x8]
L0060  bl       ext_00116
L0061  ldr      x0, [x19, #0x20]
L0062  cbz      x0, L0078
L0063  ldr      x2, [x23]
L0064  mov      x1, x20
L0065  bl       ext_00115
L0066  ldr      x8, [x20]
L0067  mov      x0, x20
L0068  ldp      x9, x1, [x8, #0x1e8]
L0069  blr      x9
L0070  cmp      w0, #6
L0071  b.ne     L0073
L0072  str      xzr, [x19, #0x48]
L0073  mov      w0, #1
L0074  ldp      x19, x30, [sp, #0x20]
L0075  ldp      x21, x20, [sp, #0x10]
L0076  ldp      x23, x22, [sp], #0x30
L0077  ret
L0078  bl       ext_00011
L0079  bl       ext_00012

; 98095  ActorEntityMgr::GetActorByID(actorID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x700]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xc30]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x700]
L0013  str      xzr, [sp, #8]
L0014  ldr      x0, [x20, #0x18]
L0015  cbz      x0, L0029
L0016  adrp     x8, ext_00001
L0017  ldr      x8, [x8, #0xc30]
L0018  add      x2, sp, #8
L0019  mov      w1, w19
L0020  ldr      x3, [x8]
L0021  bl       ext_00032
L0022  ldr      x8, [sp, #8]
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldp      x21, x20, [sp, #0x10]
L0025  tst      w0, #1
L0026  csel     x0, x8, xzr, ne
L0027  add      sp, sp, #0x30
L0028  ret
L0029  bl       ext_00011

; 98096  ActorEntityMgr::GetAllActors(containsNoInBattle)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x701]
L0005  mov      w21, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xf00]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf18]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xea8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x20, #0x701]
L0025  ldr      x20, [x19, #0x20]
L0026  tbnz     w21, #0, L0081
L0027  cbz      x20, L0080
L0028  adrp     x8, ext_00001
L0029  ldr      x8, [x8, #0xea8]
L0030  ldr      w21, [x20, #0x18]
L0031  adrp     x20, ext_00001
L0032  ldr      x0, [x8]
L0033  b        ext_00117
L0034  bl       ext_00004
L0035  ldr      x2, [x20]
L0036  mov      w1, w21
L0037  mov      x20, x0
L0038  bl       ext_00073
L0039  ldr      x0, [x19, #0x20]
L0040  cbz      x0, L0080
L0041  adrp     x22, ext_00001
L0042  adrp     x23, ext_00001
L0043  ldr      x22, [x22, #0xcb8]
L0044  ldr      x23, [x23, #0xf00]
L0045  mov      w21, wzr
L0046  ldr      w8, [x0, #0x18]
L0047  cmp      w21, w8
L0048  b.ge     L0081
L0049  ldr      x2, [x22]
L0050  mov      w1, w21
L0051  bl       ext_00039
L0052  cbz      x0, L0080
L0053  ldrb     w8, [x0, #0x89]
L0054  mov      x1, x0
L0055  cbz      w8, L0077
L0056  cbz      x20, L0080
L0057  ldr      w10, [x20, #0x1c]
L0058  ldr      x8, [x20, #0x10]
L0059  ldr      x9, [x23]
L0060  add      w10, w10, #1
L0061  str      w10, [x20, #0x1c]
L0062  cbz      x8, L0080
L0063  ldrsw    x10, [x20, #0x18]
L0064  ldr      w11, [x8, #0x18]
L0065  cmp      w10, w11
L0066  b.hs     L0072
L0067  add      w9, w10, #1
L0068  add      x8, x8, x10, lsl #3
L0069  str      w9, [x20, #0x18]
L0070  str      x1, [x8, #0x20]
L0071  b        L0077
L0072  ldr      x8, [x9, #0x20]
L0073  mov      x0, x20
L0074  ldr      x8, [x8, #0xc0]
L0075  ldr      x2, [x8, #0x70]
L0076  bl       ext_00075
L0077  ldr      x0, [x19, #0x20]
L0078  add      w21, w21, #1
L0079  cbnz     x0, L0046
L0080  bl       ext_00011
L0081  mov      x0, x20
L0082  ldp      x19, x30, [sp, #0x20]
L0083  ldp      x21, x20, [sp, #0x10]
L0084  ldp      x23, x22, [sp], #0x30
L0085  ret

; 98097  ActorEntityMgr::GetActorListByConfigId(actorConfigId)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x23, ext_00001
L0006  adrp     x21, ext_00001
L0007  ldrb     w8, [x22, #0x702]
L0008  ldr      x23, [x23, #0xea8]
L0009  ldr      x21, [x21, #0xea0]
L0010  mov      w19, w1
L0011  mov      x20, x0
L0012  tbnz     w8, #0, L0030
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xf00]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xea0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xcb8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xea8]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0x702]
L0030  ldr      x0, [x23]
L0031  bl       ext_00004
L0032  ldr      x1, [x21]
L0033  mov      x21, x0
L0034  bl       ext_00055
L0035  ldr      x0, [x20, #0x20]
L0036  cbz      x0, L0080
L0037  adrp     x24, ext_00001
L0038  adrp     x25, ext_00001
L0039  ldr      x24, [x24, #0xcb8]
L0040  ldr      x25, [x25, #0xf00]
L0041  mov      w22, wzr
L0042  ldr      w8, [x0, #0x18]
L0043  cmp      w22, w8
L0044  b.ge     L0081
L0045  ldr      x2, [x24]
L0046  mov      w1, w22
L0047  bl       ext_00039
L0048  cbz      x0, L0080
L0049  ldr      x8, [x0]
L0050  mov      x23, x0
L0051  ldp      x9, x1, [x8, #0x1a8]
L0052  blr      x9
L0053  cmp      w0, w19
L0054  b.ne     L0077
L0055  cbz      x21, L0080
L0056  ldr      w10, [x21, #0x1c]
L0057  ldr      x8, [x21, #0x10]
L0058  ldr      x9, [x25]
L0059  add      w10, w10, #1
L0060  str      w10, [x21, #0x1c]
L0061  cbz      x8, L0080
L0062  ldrsw    x10, [x21, #0x18]
L0063  ldr      w11, [x8, #0x18]
L0064  cmp      w10, w11
L0065  b.hs     L0071
L0066  add      w9, w10, #1
L0067  add      x8, x8, x10, lsl #3
L0068  str      w9, [x21, #0x18]
L0069  str      x23, [x8, #0x20]
L0070  b        L0077
L0071  ldr      x8, [x9, #0x20]
L0072  mov      x0, x21
L0073  mov      x1, x23
L0074  ldr      x8, [x8, #0xc0]
L0075  ldr      x2, [x8, #0x70]
L0076  bl       ext_00075
L0077  ldr      x0, [x20, #0x20]
L0078  add      w22, w22, #1
L0079  cbnz     x0, L0042
L0080  bl       ext_00011
L0081  mov      x0, x21
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldp      x25, x24, [sp], #0x40
L0086  ret

; 98098  ActorEntityMgr::GetAllEnemyActors(side)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  mov      w0, w1
L0003  mov      x1, xzr
L0004  bl       ActorEntityHelper::GetEnemySides
L0005  mov      w5, #1
L0006  mov      w1, w0
L0007  mov      x0, x19
L0008  mov      w2, wzr
L0009  mov      w3, wzr
L0010  mov      w4, wzr
L0011  ldp      x19, x30, [sp], #0x10
L0012  b        ActorEntityMgr::GetAllActorsBySide

; 98099  ActorEntityMgr::GetAllActorsBySide(side, changeLstData, actorEntityType, containDied, selectInBattle)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  ldrb     w8, [x25, #0x703]
L0007  mov      w19, w5
L0008  mov      w20, w4
L0009  mov      w21, w3
L0010  mov      w24, w2
L0011  mov      w22, w1
L0012  mov      x23, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xec8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb8]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x25, #0x703]
L0028  cbnz     w21, L0040
L0029  cmp      w22, #1
L0030  b.eq     L0040
L0031  tbnz     w24, #0, L0040
L0032  ldr      x8, [x23, #0x28]
L0033  cbz      x8, L0130
L0034  ldr      w9, [x8, #0x18]
L0035  cmp      w9, w22
L0036  b.ls     L0131
L0037  add      x8, x8, w22, sxtw #3
L0038  add      x25, x8, #0x20
L0039  b        L0123
L0040  mov      x25, x23
L0041  ldr      x8, [x25, #0x38]!
L0042  cbz      x8, L0130
L0043  ldp      w2, w9, [x8, #0x18]
L0044  add      w9, w9, #1
L0045  cmp      w2, #1
L0046  stp      wzr, w9, [x8, #0x18]
L0047  b.lt     L0052
L0048  ldr      x0, [x8, #0x10]
L0049  mov      w1, wzr
L0050  mov      x3, xzr
L0051  bl       ext_00059
L0052  ldr      x8, [x23, #0x28]
L0053  cbz      x8, L0130
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      w9, w22
L0056  b.ls     L0131
L0057  add      x8, x8, w22, sxtw #3
L0058  ldr      x22, [x8, #0x20]
L0059  cbz      x22, L0130
L0060  ldr      w8, [x22, #0x18]
L0061  cmp      w8, #1
L0062  b.lt     L0123
L0063  adrp     x26, ext_00001
L0064  adrp     x27, ext_00001
L0065  ldr      x26, [x26, #0xcb8]
L0066  ldr      x27, [x27, #0xf00]
L0067  mov      w23, wzr
L0068  ldr      x2, [x26]
L0069  mov      x0, x22
L0070  mov      w1, w23
L0071  bl       ext_00039
L0072  cbz      x0, L0130
L0073  mov      x1, xzr
L0074  mov      x24, x0
L0075  bl       ActorEntity::get_IsDied
L0076  tbz      w0, #0, L0078
L0077  tbz      w20, #0, L0119
L0078  cbz      w21, L0085
L0079  ldr      x8, [x24]
L0080  mov      x0, x24
L0081  ldp      x9, x1, [x8, #0x1e8]
L0082  blr      x9
L0083  cmp      w0, w21
L0084  b.ne     L0119
L0085  ldr      x2, [x26]
L0086  mov      x0, x22
L0087  mov      w1, w23
L0088  bl       ext_00039
L0089  mov      x1, x0
L0090  tbz      w19, #0, L0095
L0091  cbz      x1, L0130
L0092  ldrb     w8, [x1, #0x89]
L0093  cbnz     w8, L0098
L0094  b        L0119
L0095  cbz      x1, L0130
L0096  ldrb     w8, [x1, #0x89]
L0097  cbnz     w8, L0119
L0098  ldr      x0, [x25]
L0099  cbz      x0, L0130
L0100  ldr      w10, [x0, #0x1c]
L0101  ldr      x8, [x0, #0x10]
L0102  ldr      x9, [x27]
L0103  add      w10, w10, #1
L0104  str      w10, [x0, #0x1c]
L0105  cbz      x8, L0130
L0106  ldrsw    x10, [x0, #0x18]
L0107  ldr      w11, [x8, #0x18]
L0108  cmp      w10, w11
L0109  b.hs     L0115
L0110  add      w9, w10, #1
L0111  add      x8, x8, x10, lsl #3
L0112  str      w9, [x0, #0x18]
L0113  str      x1, [x8, #0x20]
L0114  b        L0119
L0115  ldr      x8, [x9, #0x20]
L0116  ldr      x8, [x8, #0xc0]
L0117  ldr      x2, [x8, #0x70]
L0118  bl       ext_00075
L0119  ldr      w8, [x22, #0x18]
L0120  add      w23, w23, #1
L0121  cmp      w23, w8
L0122  b.lt     L0068
L0123  ldr      x0, [x25]
L0124  ldp      x19, x30, [sp, #0x40]
L0125  ldp      x21, x20, [sp, #0x30]
L0126  ldp      x23, x22, [sp, #0x20]
L0127  ldp      x25, x24, [sp, #0x10]
L0128  ldp      x27, x26, [sp], #0x50
L0129  ret
L0130  bl       ext_00011
L0131  bl       ext_00012

; 98100  ActorEntityMgr::GetCaptainHeroEntity()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x704]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x9c8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x704]
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  bl       BattleSystem::get_Context
L0021  cbz      x0, L0082
L0022  ldr      x0, [x0, #0x40]
L0023  cbz      x0, L0082
L0024  mov      w1, #1
L0025  mov      w5, #1
L0026  mov      w2, wzr
L0027  mov      w3, wzr
L0028  mov      w4, wzr
L0029  bl       ActorEntityMgr::GetAllActorsBySide
L0030  cbz      x0, L0082
L0031  ldr      w8, [x0, #0x18]
L0032  mov      x19, x0
L0033  cmp      w8, #1
L0034  b.lt     L0076
L0035  adrp     x22, ext_00001
L0036  adrp     x23, ext_00001
L0037  ldr      x22, [x22, #0xcb8]
L0038  ldr      x23, [x23, #0x9c8]
L0039  mov      w20, wzr
L0040  ldr      x2, [x22]
L0041  mov      x0, x19
L0042  mov      w1, w20
L0043  bl       ext_00039
L0044  cbz      x0, L0051
L0045  ldr      x9, [x0]
L0046  ldr      x8, [x23]
L0047  ldrb     w11, [x9, #0x130]
L0048  ldrb     w10, [x8, #0x130]
L0049  cmp      w11, w10
L0050  b.hs     L0053
L0051  mov      x21, xzr
L0052  b        L0058
L0053  ldr      x9, [x9, #0xc8]
L0054  add      x9, x9, x10, lsl #3
L0055  ldur     x9, [x9, #-8]
L0056  cmp      x9, x8
L0057  csel     x21, x0, xzr, eq
L0058  mov      x0, x21
L0059  mov      x1, xzr
L0060  mov      x2, xzr
L0061  bl       ActorEntity::op_Inequality
L0062  tbz      w0, #0, L0072
L0063  cbz      x21, L0082
L0064  ldr      x8, [x21]
L0065  mov      x0, x21
L0066  ldr      x9, [x8, #0x2a8]
L0067  ldr      x1, [x8, #0x2b0]
L0068  blr      x9
L0069  tbz      w0, #0, L0072
L0070  ldrb     w8, [x21, #0x89]
L0071  cbnz     w8, L0077
L0072  ldr      w8, [x19, #0x18]
L0073  add      w20, w20, #1
L0074  cmp      w20, w8
L0075  b.lt     L0040
L0076  mov      x21, xzr
L0077  mov      x0, x21
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldp      x23, x22, [sp], #0x30
L0081  ret
L0082  bl       ext_00011

; 98101  ActorEntityMgr::GetAllActorsBySide(side, listResult)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x705]
L0006  mov      x19, x3
L0007  mov      x20, x0
L0008  str      x1, [sp]
L0009  str      w2, [sp, #8]
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf20]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0x705]
L0022  cbz      x19, L0056
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0xf28]
L0025  mov      x0, x19
L0026  ldr      x1, [x8]
L0027  bl       ext_00118
L0028  ldr      x8, [x20, #0x28]
L0029  cbz      x8, L0056
L0030  adrp     x23, ext_00001
L0031  ldr      x23, [x23, #0xf20]
L0032  mov      x21, xzr
L0033  ldr      w9, [x8, #0x18]
L0034  cmp      x21, w9, sxtw
L0035  b.ge     L0057
L0036  cmp      x21, x9
L0037  b.hs     L0062
L0038  add      x8, x8, x21, lsl #3
L0039  ldr      x22, [x8, #0x20]
L0040  cbz      x22, L0053
L0041  ldr      w8, [x22, #0x18]
L0042  cmp      w8, #1
L0043  b.lt     L0053
L0044  mov      x0, sp
L0045  mov      w1, w21
L0046  mov      x2, xzr
L0047  bl       ActorEntitySideFilter::IsMatch
L0048  tbz      w0, #0, L0053
L0049  ldr      x2, [x23]
L0050  mov      x0, x19
L0051  mov      x1, x22
L0052  bl       ext_00119
L0053  ldr      x8, [x20, #0x28]
L0054  add      x21, x21, #1
L0055  cbnz     x8, L0033
L0056  bl       ext_00011
L0057  ldp      x19, x30, [sp, #0x30]
L0058  ldp      x21, x20, [sp, #0x20]
L0059  ldp      x23, x22, [sp, #0x10]
L0060  add      sp, sp, #0x40
L0061  ret
L0062  bl       ext_00012

; 98102  ActorEntityMgr::OnActorDied(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x706]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xf00]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf30]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x706]
L0015  ldr      x21, [x20, #0x30]
L0016  cbz      x21, L0059
L0017  adrp     x8, ext_00001
L0018  ldr      x8, [x8, #0xf30]
L0019  mov      x0, x21
L0020  mov      x1, x19
L0021  ldr      x2, [x8]
L0022  bl       ext_00072
L0023  tbnz     w0, #0, L0047
L0024  adrp     x9, ext_00001
L0025  ldr      x9, [x9, #0xf00]
L0026  ldr      w10, [x21, #0x1c]
L0027  ldr      x8, [x21, #0x10]
L0028  ldr      x9, [x9]
L0029  add      w10, w10, #1
L0030  str      w10, [x21, #0x1c]
L0031  cbz      x8, L0059
L0032  ldrsw    x10, [x21, #0x18]
L0033  ldr      w11, [x8, #0x18]
L0034  cmp      w10, w11
L0035  b.hs     L0041
L0036  add      w9, w10, #1
L0037  add      x8, x8, x10, lsl #3
L0038  str      w9, [x21, #0x18]
L0039  str      x19, [x8, #0x20]
L0040  b        L0047
L0041  ldr      x8, [x9, #0x20]
L0042  mov      x0, x21
L0043  mov      x1, x19
L0044  ldr      x8, [x8, #0xc0]
L0045  ldr      x2, [x8, #0x70]
L0046  bl       ext_00075
L0047  ldr      x8, [x20, #0x60]
L0048  cbz      x8, L0056
L0049  ldr      x3, [x8, #0x18]
L0050  ldr      x0, [x8, #0x40]
L0051  ldr      x2, [x8, #0x28]
L0052  mov      x1, x19
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  br       x3
L0056  ldp      x19, x30, [sp, #0x10]
L0057  ldp      x21, x20, [sp], #0x20
L0058  ret
L0059  bl       ext_00011

; 98103  ActorEntityMgr::OnActorKill(killer, victim)
L0000  ldr      x8, [x0, #0x70]
L0001  cbz      x8, L0006
L0002  ldr      x4, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x3, [x8, #0x28]
L0005  br       x4
L0006  ret

; 98104  ActorEntityMgr::FindNearEnemyActor(centerPos, side, distance, listResult, maxResultCount, sortType)
L0000  sub      sp, sp, #0x110
L0001  stp      x28, x27, [sp, #0xb0]
L0002  stp      x26, x25, [sp, #0xc0]
L0003  stp      x24, x23, [sp, #0xd0]
L0004  stp      x22, x21, [sp, #0xe0]
L0005  stp      x20, x19, [sp, #0xf0]
L0006  stp      x29, x30, [sp, #0x100]
L0007  adrp     x26, ext_00000
L0008  ldrb     w8, [x26, #0x707]
L0009  mov      w22, w6
L0010  mov      w19, w5
L0011  mov      x20, x4
L0012  mov      x24, x3
L0013  mov      w25, w2
L0014  mov      x23, x1
L0015  mov      x21, x0
L0016  tbnz     w8, #0, L0043
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xf00]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xec8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xf38]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xcb0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xcb8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xf40]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0x688]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x26, #0x707]
L0043  cbz      x20, L0261
L0044  ldp      w2, w8, [x20, #0x18]
L0045  add      w8, w8, #1
L0046  cmp      w2, #1
L0047  stp      wzr, w8, [x20, #0x18]
L0048  b.lt     L0053
L0049  ldr      x0, [x20, #0x10]
L0050  mov      w1, wzr
L0051  mov      x3, xzr
L0052  bl       ext_00059
L0053  mov      w0, w25
L0054  mov      x1, xzr
L0055  bl       ActorEntityHelper::GetEnemySides
L0056  mov      w1, w0
L0057  mov      w5, #1
L0058  mov      x0, x21
L0059  mov      w2, wzr
L0060  mov      w3, wzr
L0061  mov      w4, wzr
L0062  bl       ActorEntityMgr::GetAllActorsBySide
L0063  adrp     x8, ext_00001
L0064  ldr      x8, [x8, #0x698]
L0065  mov      x25, x0
L0066  ldr      x8, [x8]
L0067  ldr      w9, [x8, #0xe0]
L0068  cbnz     w9, L0071
L0069  mov      x0, x8
L0070  bl       ext_00016
L0071  mov      w0, wzr
L0072  mov      x1, xzr
L0073  bl       FP::op_Implicit
L0074  mov      x1, x0
L0075  mov      x0, x24
L0076  mov      x2, xzr
L0077  bl       FP::op_GreaterThanOrEqual
L0078  tbz      w0, #0, L0090
L0079  adrp     x8, ext_00001
L0080  ldr      x8, [x8, #0x698]
L0081  ldr      x0, [x8]
L0082  ldr      w8, [x0, #0xe0]
L0083  cbnz     w8, L0085
L0084  bl       ext_00016
L0085  mov      x0, x24
L0086  mov      x1, x24
L0087  mov      x2, xzr
L0088  bl       FP::op_Multiply
L0089  mov      x24, x0
L0090  cbz      x25, L0261
L0091  ldr      w8, [x25, #0x18]
L0092  adrp     x29, ext_00001
L0093  ldr      x29, [x29, #0xcb8]
L0094  cmp      w8, #1
L0095  b.lt     L0203
L0096  mov      w26, wzr
L0097  ldr      x2, [x29]
L0098  mov      x0, x25
L0099  mov      w1, w26
L0100  bl       ext_00039
L0101  mov      x1, xzr
L0102  mov      x27, x0
L0103  bl       ActorEntityHelper::CanBeSelectAsTarget
L0104  tbz      w0, #0, L0199
L0105  cbz      x27, L0261
L0106  add      x8, sp, #0x70
L0107  mov      x0, x27
L0108  mov      x1, xzr
L0109  bl       ActorEntity::get_Position
L0110  ldr      q0, [sp, #0x70]
L0111  ldr      x8, [sp, #0x80]
L0112  adrp     x9, ext_00001
L0113  str      q0, [sp, #0x90]
L0114  str      x8, [sp, #0xa0]
L0115  ldr      x8, [x23, #0x10]
L0116  ldr      q0, [x23]
L0117  ldr      x9, [x9, #0x688]
L0118  str      x8, [sp, #0x80]
L0119  str      q0, [sp, #0x70]
L0120  ldr      x0, [x9]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0124
L0123  bl       ext_00016
L0124  ldr      q0, [sp, #0x90]
L0125  ldr      x8, [sp, #0xa0]
L0126  ldr      q1, [sp, #0x70]
L0127  ldr      x9, [sp, #0x80]
L0128  add      x0, sp, #0x50
L0129  add      x1, sp, #0x30
L0130  mov      x2, xzr
L0131  str      q0, [sp, #0x50]
L0132  str      x8, [sp, #0x60]
L0133  str      q1, [sp, #0x30]
L0134  str      x9, [sp, #0x40]
L0135  bl       TSVector::DistanceSquare
L0136  adrp     x8, ext_00001
L0137  ldr      x8, [x8, #0x698]
L0138  mov      x28, x0
L0139  ldr      x8, [x8]
L0140  ldr      w9, [x8, #0xe0]
L0141  cbnz     w9, L0144
L0142  mov      x0, x8
L0143  bl       ext_00016
L0144  mov      w0, wzr
L0145  mov      x1, xzr
L0146  bl       FP::op_Implicit
L0147  mov      x1, x0
L0148  mov      x0, x24
L0149  mov      x2, xzr
L0150  bl       FP::op_LessThanOrEqual
L0151  tbnz     w0, #0, L0163
L0152  adrp     x8, ext_00001
L0153  ldr      x8, [x8, #0x698]
L0154  ldr      x0, [x8]
L0155  ldr      w8, [x0, #0xe0]
L0156  cbnz     w8, L0158
L0157  bl       ext_00016
L0158  mov      x0, x28
L0159  mov      x1, x24
L0160  mov      x2, xzr
L0161  bl       FP::op_LessThan
L0162  tbz      w0, #0, L0199
L0163  cbz      w22, L0176
L0164  ldr      x8, [x23, #0x10]
L0165  ldr      q0, [x23]
L0166  add      x1, sp, #0x10
L0167  mov      x0, x21
L0168  mov      x2, x27
L0169  mov      x3, x20
L0170  mov      w4, w19
L0171  mov      w5, w22
L0172  str      x8, [sp, #0x20]
L0173  str      q0, [sp, #0x10]
L0174  bl       ActorEntityMgr::PushSortList
L0175  b        L0199
L0176  adrp     x9, ext_00001
L0177  ldr      w10, [x20, #0x1c]
L0178  ldr      x8, [x20, #0x10]
L0179  ldr      x9, [x9, #0xf00]
L0180  add      w10, w10, #1
L0181  ldr      x9, [x9]
L0182  str      w10, [x20, #0x1c]
L0183  cbz      x8, L0261
L0184  ldrsw    x10, [x20, #0x18]
L0185  ldr      w11, [x8, #0x18]
L0186  cmp      w10, w11
L0187  b.hs     L0193
L0188  add      w9, w10, #1
L0189  add      x8, x8, x10, lsl #3
L0190  str      w9, [x20, #0x18]
L0191  str      x27, [x8, #0x20]
L0192  b        L0199
L0193  ldr      x8, [x9, #0x20]
L0194  mov      x0, x20
L0195  mov      x1, x27
L0196  ldr      x8, [x8, #0xc0]
L0197  ldr      x2, [x8, #0x70]
L0198  bl       ext_00075
L0199  ldr      w8, [x25, #0x18]
L0200  add      w26, w26, #1
L0201  cmp      w26, w8
L0202  b.lt     L0097
L0203  cmp      w19, #1
L0204  b.lt     L0253
L0205  cbnz     w22, L0253
L0206  ldr      w8, [x20, #0x18]
L0207  cmp      w8, w19
L0208  b.le     L0253
L0209  adrp     x26, ext_00001
L0210  adrp     x25, ext_00001
L0211  ldr      x26, [x26, #0xf40]
L0212  ldr      x25, [x25, #0xf38]
L0213  mov      w22, wzr
L0214  mov      x0, x21
L0215  mov      x1, xzr
L0216  bl       BattleSystem::get_Context
L0217  cbz      x0, L0261
L0218  ldr      x0, [x0, #0x30]
L0219  cbz      x0, L0261
L0220  ldr      w2, [x20, #0x18]
L0221  mov      w1, wzr
L0222  mov      x3, xzr
L0223  bl       TSRandom::Next
L0224  ldr      x2, [x29]
L0225  mov      w23, w0
L0226  mov      x0, x20
L0227  mov      w1, w23
L0228  bl       ext_00039
L0229  ldr      x2, [x29]
L0230  mov      x24, x0
L0231  mov      x0, x20
L0232  mov      w1, w22
L0233  bl       ext_00039
L0234  ldr      x3, [x26]
L0235  mov      x2, x0
L0236  mov      x0, x20
L0237  mov      w1, w23
L0238  bl       ext_00085
L0239  ldr      x3, [x26]
L0240  mov      x0, x20
L0241  mov      w1, w22
L0242  mov      x2, x24
L0243  bl       ext_00085
L0244  add      w22, w22, #1
L0245  cmp      w19, w22
L0246  b.ne     L0214
L0247  ldr      w8, [x20, #0x18]
L0248  ldr      x3, [x25]
L0249  mov      x0, x20
L0250  mov      w1, w19
L0251  sub      w2, w8, w19
L0252  bl       ext_00120
L0253  ldp      x29, x30, [sp, #0x100]
L0254  ldp      x20, x19, [sp, #0xf0]
L0255  ldp      x22, x21, [sp, #0xe0]
L0256  ldp      x24, x23, [sp, #0xd0]
L0257  ldp      x26, x25, [sp, #0xc0]
L0258  ldp      x28, x27, [sp, #0xb0]
L0259  add      sp, sp, #0x110
L0260  ret
L0261  bl       ext_00011

; 98105  ActorEntityMgr::PushSortList(centerPos, entity, list, maxCount, sortType)
L0000  sub      sp, sp, #0x80
L0001  str      x28, [sp, #0x20]
L0002  stp      x27, x26, [sp, #0x30]
L0003  stp      x25, x24, [sp, #0x40]
L0004  stp      x23, x22, [sp, #0x50]
L0005  stp      x21, x20, [sp, #0x60]
L0006  stp      x19, x30, [sp, #0x70]
L0007  adrp     x24, ext_00000
L0008  ldrb     w8, [x24, #0x708]
L0009  mov      w22, w5
L0010  mov      w21, w4
L0011  mov      x19, x3
L0012  mov      x20, x2
L0013  mov      x23, x1
L0014  tbnz     w8, #0, L0032
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xf00]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf48]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xec0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xcb0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xcb8]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x24, #0x708]
L0032  adrp     x25, ext_00001
L0033  ldr      x25, [x25, #0xf00]
L0034  cmp      w21, #0
L0035  b.le     L0069
L0036  sub      w8, w22, #1
L0037  cmp      w8, #1
L0038  b.hi     L0084
L0039  cbz      x19, L0159
L0040  ldr      w8, [x19, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0123
L0043  adrp     x28, ext_00001
L0044  adrp     x27, ext_00001
L0045  adrp     x26, ext_00001
L0046  ldr      x28, [x28, #0xcb8]
L0047  ldr      x27, [x27, #0xf48]
L0048  ldr      x26, [x26, #0xec0]
L0049  mov      w24, wzr
L0050  ldr      x2, [x28]
L0051  mov      x0, x19
L0052  mov      w1, w24
L0053  bl       ext_00039
L0054  ldr      q0, [x23]
L0055  ldr      x8, [x23, #0x10]
L0056  mov      x4, sp
L0057  mov      w1, w22
L0058  mov      x2, x0
L0059  mov      x3, x20
L0060  str      q0, [sp]
L0061  str      x8, [sp, #0x10]
L0062  bl       ActorEntityMgr::Sort
L0063  tbnz     w0, #0, L0102
L0064  ldr      w8, [x19, #0x18]
L0065  add      w24, w24, #1
L0066  cmp      w24, w8
L0067  b.lt     L0050
L0068  b        L0123
L0069  cbz      x19, L0159
L0070  ldr      w10, [x19, #0x1c]
L0071  ldr      x8, [x19, #0x10]
L0072  ldr      x9, [x25]
L0073  add      w10, w10, #1
L0074  str      w10, [x19, #0x1c]
L0075  cbz      x8, L0159
L0076  ldrsw    x10, [x19, #0x18]
L0077  ldr      w11, [x8, #0x18]
L0078  cmp      w10, w11
L0079  b.hs     L0100
L0080  add      w9, w10, #1
L0081  add      x8, x8, x10, lsl #3
L0082  str      w9, [x19, #0x18]
L0083  b        L0137
L0084  cbz      x19, L0159
L0085  ldrsw    x8, [x19, #0x18]
L0086  cmp      w8, w21
L0087  b.ge     L0138
L0088  ldr      w11, [x19, #0x1c]
L0089  ldr      x9, [x19, #0x10]
L0090  ldr      x10, [x25]
L0091  add      w11, w11, #1
L0092  str      w11, [x19, #0x1c]
L0093  cbz      x9, L0159
L0094  ldr      w11, [x9, #0x18]
L0095  cmp      w8, w11
L0096  b.hs     L0146
L0097  add      w10, w8, #1
L0098  add      x8, x9, x8, lsl #3
L0099  b        L0136
L0100  ldr      x8, [x9, #0x20]
L0101  b        L0147
L0102  tbnz     w24, #0x1f, L0122
L0103  ldr      x3, [x27]
L0104  mov      x0, x19
L0105  mov      w1, w24
L0106  mov      x2, x20
L0107  bl       ext_00121
L0108  ldr      w8, [x19, #0x18]
L0109  cmp      w8, w21
L0110  b.le     L0138
L0111  ldr      x2, [x26]
L0112  mov      x0, x19
L0113  ldp      x19, x30, [sp, #0x70]
L0114  ldp      x21, x20, [sp, #0x60]
L0115  ldp      x23, x22, [sp, #0x50]
L0116  ldp      x25, x24, [sp, #0x40]
L0117  ldp      x27, x26, [sp, #0x30]
L0118  ldr      x28, [sp, #0x20]
L0119  sub      w1, w8, #1
L0120  add      sp, sp, #0x80
L0121  b        ext_00086
L0122  ldr      w8, [x19, #0x18]
L0123  cmp      w8, w21
L0124  b.ge     L0138
L0125  ldr      w11, [x19, #0x1c]
L0126  ldr      x9, [x19, #0x10]
L0127  ldr      x10, [x25]
L0128  add      w11, w11, #1
L0129  str      w11, [x19, #0x1c]
L0130  cbz      x9, L0159
L0131  ldr      w11, [x9, #0x18]
L0132  cmp      w8, w11
L0133  b.hs     L0146
L0134  add      w10, w8, #1
L0135  add      x8, x9, w8, sxtw #3
L0136  str      w10, [x19, #0x18]
L0137  str      x20, [x8, #0x20]
L0138  ldp      x19, x30, [sp, #0x70]
L0139  ldp      x21, x20, [sp, #0x60]
L0140  ldp      x23, x22, [sp, #0x50]
L0141  ldp      x25, x24, [sp, #0x40]
L0142  ldp      x27, x26, [sp, #0x30]
L0143  ldr      x28, [sp, #0x20]
L0144  add      sp, sp, #0x80
L0145  ret
L0146  ldr      x8, [x10, #0x20]
L0147  ldr      x8, [x8, #0xc0]
L0148  mov      x0, x19
L0149  mov      x1, x20
L0150  ldp      x19, x30, [sp, #0x70]
L0151  ldr      x2, [x8, #0x70]
L0152  ldp      x21, x20, [sp, #0x60]
L0153  ldp      x23, x22, [sp, #0x50]
L0154  ldp      x25, x24, [sp, #0x40]
L0155  ldp      x27, x26, [sp, #0x30]
L0156  ldr      x28, [sp, #0x20]
L0157  add      sp, sp, #0x80
L0158  b        ext_00075
L0159  bl       ext_00011

; 98106  ActorEntityMgr::Sort(sortType, actor1, actor2, centerPos)
L0000  sub      sp, sp, #0xf0
L0001  stp      x23, x22, [sp, #0xc0]
L0002  stp      x21, x20, [sp, #0xd0]
L0003  stp      x19, x30, [sp, #0xe0]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x709]
L0006  mov      x20, x4
L0007  mov      x19, x3
L0008  mov      x21, x2
L0009  mov      w22, w1
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xa50]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0x709]
L0022  cmp      w22, #1
L0023  b.eq     L0038
L0024  cmp      w22, #2
L0025  b.ne     L0123
L0026  cbz      x21, L0130
L0027  ldr      x0, [x21, #0x188]
L0028  cbz      x0, L0130
L0029  cbz      x19, L0130
L0030  ldr      x8, [x19, #0x188]
L0031  cbz      x8, L0130
L0032  ldr      w9, [x0, #0xa0]
L0033  ldr      w8, [x8, #0xa0]
L0034  cmp      w9, w8
L0035  b.ge     L0096
L0036  mov      w0, #1
L0037  b        L0124
L0038  cbz      x21, L0130
L0039  ldr      x8, [x21, #0x30]
L0040  cbz      x8, L0130
L0041  ldr      x9, [x8, #0x48]
L0042  ldur     q0, [x8, #0x38]
L0043  adrp     x8, ext_00001
L0044  ldr      x8, [x8, #0x688]
L0045  str      x9, [sp, #0xb0]
L0046  str      q0, [sp, #0xa0]
L0047  ldr      x9, [x20, #0x10]
L0048  ldr      q0, [x20]
L0049  ldr      x0, [x8]
L0050  str      x9, [sp, #0x90]
L0051  str      q0, [sp, #0x80]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  ldr      q0, [sp, #0xa0]
L0056  ldr      x8, [sp, #0xb0]
L0057  ldr      q1, [sp, #0x80]
L0058  ldr      x9, [sp, #0x90]
L0059  add      x0, sp, #0x60
L0060  add      x1, sp, #0x40
L0061  mov      x2, xzr
L0062  str      q0, [sp, #0x60]
L0063  str      x8, [sp, #0x70]
L0064  str      q1, [sp, #0x40]
L0065  str      x9, [sp, #0x50]
L0066  bl       TSVector::DistanceSquare
L0067  cbz      x19, L0130
L0068  ldr      x8, [x19, #0x30]
L0069  cbz      x8, L0130
L0070  ldr      x9, [x8, #0x48]
L0071  ldur     q0, [x8, #0x38]
L0072  adrp     x19, ext_00001
L0073  mov      x21, x0
L0074  str      x9, [sp, #0x30]
L0075  str      q0, [sp, #0x20]
L0076  ldr      x8, [x20, #0x10]
L0077  ldr      q0, [x20]
L0078  ldr      x19, [x19, #0x698]
L0079  add      x0, sp, #0x20
L0080  mov      x1, sp
L0081  mov      x2, xzr
L0082  str      x8, [sp, #0x10]
L0083  str      q0, [sp]
L0084  bl       TSVector::DistanceSquare
L0085  ldr      x8, [x19]
L0086  mov      x19, x0
L0087  ldr      w9, [x8, #0xe0]
L0088  cbnz     w9, L0091
L0089  mov      x0, x8
L0090  bl       ext_00016
L0091  mov      x0, x21
L0092  mov      x1, x19
L0093  mov      x2, xzr
L0094  bl       FP::op_GreaterThanOrEqual
L0095  b        L0124
L0096  b.ne     L0123
L0097  mov      x1, xzr
L0098  bl       ActorData::get_RealHp
L0099  mov      x20, x0
L0100  ldr      x0, [x19, #0x188]
L0101  cbz      x0, L0130
L0102  adrp     x22, ext_00001
L0103  ldr      x22, [x22, #0xa50]
L0104  mov      x19, x1
L0105  mov      x1, xzr
L0106  bl       ActorData::get_RealHp
L0107  mov      x21, x0
L0108  ldr      x0, [x22]
L0109  mov      x22, x1
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  mov      x0, x20
L0114  mov      x1, x19
L0115  mov      x2, x21
L0116  mov      x3, x22
L0117  ldp      x19, x30, [sp, #0xe0]
L0118  ldp      x21, x20, [sp, #0xd0]
L0119  ldp      x23, x22, [sp, #0xc0]
L0120  mov      x4, xzr
L0121  add      sp, sp, #0xf0
L0122  b        Int128::op_LessThanOrEqual
L0123  mov      w0, wzr
L0124  ldp      x19, x30, [sp, #0xe0]
L0125  ldp      x21, x20, [sp, #0xd0]
L0126  ldp      x23, x22, [sp, #0xc0]
L0127  and      w0, w0, #1
L0128  add      sp, sp, #0xf0
L0129  ret
L0130  bl       ext_00011

; 98107  ActorEntityMgr::FindNearActorBySide(centerPos, side, distance, targetNum, ignoreActor, type)
L0000  sub      sp, sp, #0x110
L0001  stp      x28, x27, [sp, #0xb0]
L0002  stp      x26, x25, [sp, #0xc0]
L0003  stp      x24, x23, [sp, #0xd0]
L0004  stp      x22, x21, [sp, #0xe0]
L0005  stp      x20, x19, [sp, #0xf0]
L0006  stp      x29, x30, [sp, #0x100]
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0x70a]
L0009  mov      w21, w7
L0010  mov      x23, x6
L0011  mov      x24, x4
L0012  mov      x27, x3
L0013  mov      x26, x2
L0014  mov      x22, x1
L0015  mov      x20, x0
L0016  str      w5, [sp, #0xc]
L0017  tbnz     w8, #0, L0056
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf50]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xf58]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xf60]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xf68]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0x698]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xf00]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xec8]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0xf38]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xf70]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xcb0]
L0047  bl       ext_00002
L0048  adrp     x0, ext_00001
L0049  ldr      x0, [x0, #0xcb8]
L0050  bl       ext_00002
L0051  adrp     x0, ext_00001
L0052  ldr      x0, [x0, #0x688]
L0053  bl       ext_00002
L0054  mov      w8, #1
L0055  strb     w8, [x19, #0x70a]
L0056  ldr      x8, [x20, #0x80]
L0057  cbz      x8, L0267
L0058  str      w21, [sp, #8]
L0059  ldp      w2, w9, [x8, #0x18]
L0060  add      w9, w9, #1
L0061  cmp      w2, #1
L0062  stp      wzr, w9, [x8, #0x18]
L0063  b.lt     L0068
L0064  ldr      x0, [x8, #0x10]
L0065  mov      w1, wzr
L0066  mov      x3, xzr
L0067  bl       ext_00059
L0068  ldr      x25, [x20, #0x78]
L0069  and      x2, x27, #0xffffffff
L0070  mov      x0, x20
L0071  mov      x1, x26
L0072  mov      x3, x25
L0073  bl       ActorEntityMgr::GetAllActorsBySide
L0074  cbz      x25, L0267
L0075  adrp     x29, ext_00001
L0076  ldr      x29, [x29, #0xf60]
L0077  mov      x0, x25
L0078  ldr      x1, [x29]
L0079  bl       ext_00122
L0080  tbz      w0, #0, L0204
L0081  adrp     x19, ext_00001
L0082  adrp     x21, ext_00001
L0083  ldr      x19, [x19, #0x698]
L0084  ldr      x21, [x21, #0x688]
L0085  ldr      x26, [x25, #0x20]
L0086  mov      x1, xzr
L0087  mov      x0, x26
L0088  bl       ActorEntityHelper::CanBeSelectAsTarget
L0089  tbz      w0, #0, L0200
L0090  mov      x0, x26
L0091  mov      x1, x23
L0092  mov      x2, xzr
L0093  bl       ActorEntity::op_Inequality
L0094  tbz      w0, #0, L0200
L0095  cbz      x26, L0267
L0096  ldr      x8, [x26, #0x190]
L0097  cbz      x8, L0267
L0098  ldr      x0, [x19]
L0099  ldr      x27, [x8, #0x18]
L0100  ldr      w9, [x0, #0xe0]
L0101  cbnz     w9, L0103
L0102  bl       ext_00016
L0103  mov      x0, x24
L0104  mov      x1, x27
L0105  mov      x2, xzr
L0106  bl       FP::op_Addition
L0107  mov      x27, x0
L0108  mov      w0, wzr
L0109  mov      x1, xzr
L0110  bl       FP::op_Implicit
L0111  mov      x1, x0
L0112  mov      x0, x27
L0113  mov      x2, xzr
L0114  bl       FP::op_GreaterThanOrEqual
L0115  tbz      w0, #0, L0125
L0116  ldr      x0, [x19]
L0117  ldr      w8, [x0, #0xe0]
L0118  cbnz     w8, L0120
L0119  bl       ext_00016
L0120  mov      x0, x27
L0121  mov      x1, x27
L0122  mov      x2, xzr
L0123  bl       FP::op_Multiply
L0124  mov      x27, x0
L0125  add      x8, sp, #0x70
L0126  mov      x0, x26
L0127  mov      x1, xzr
L0128  bl       ActorEntity::get_Position
L0129  ldr      q0, [sp, #0x70]
L0130  ldr      x8, [sp, #0x80]
L0131  ldr      x0, [x21]
L0132  str      q0, [sp, #0x90]
L0133  str      x8, [sp, #0xa0]
L0134  ldr      x8, [x22, #0x10]
L0135  ldr      q0, [x22]
L0136  str      x8, [sp, #0x80]
L0137  str      q0, [sp, #0x70]
L0138  ldr      w8, [x0, #0xe0]
L0139  cbnz     w8, L0141
L0140  bl       ext_00016
L0141  ldr      q0, [sp, #0x90]
L0142  ldr      x8, [sp, #0xa0]
L0143  ldr      q1, [sp, #0x70]
L0144  ldr      x9, [sp, #0x80]
L0145  add      x0, sp, #0x50
L0146  add      x1, sp, #0x30
L0147  mov      x2, xzr
L0148  str      q0, [sp, #0x50]
L0149  str      x8, [sp, #0x60]
L0150  str      q1, [sp, #0x30]
L0151  str      x9, [sp, #0x40]
L0152  bl       TSVector::DistanceSquare
L0153  ldr      x8, [x19]
L0154  mov      x28, x0
L0155  ldr      w9, [x8, #0xe0]
L0156  cbnz     w9, L0159
L0157  mov      x0, x8
L0158  bl       ext_00016
L0159  mov      w0, wzr
L0160  mov      x1, xzr
L0161  bl       FP::op_Implicit
L0162  mov      x1, x0
L0163  mov      x0, x27
L0164  mov      x2, xzr
L0165  bl       FP::op_LessThanOrEqual
L0166  tbnz     w0, #0, L0176
L0167  ldr      x0, [x19]
L0168  ldr      w8, [x0, #0xe0]
L0169  cbnz     w8, L0171
L0170  bl       ext_00016
L0171  mov      x0, x28
L0172  mov      x1, x27
L0173  mov      x2, xzr
L0174  bl       FP::op_LessThan
L0175  tbz      w0, #0, L0200
L0176  ldr      x0, [x20, #0x80]
L0177  cbz      x0, L0267
L0178  adrp     x9, ext_00001
L0179  ldr      w10, [x0, #0x1c]
L0180  ldr      x8, [x0, #0x10]
L0181  ldr      x9, [x9, #0xf00]
L0182  add      w10, w10, #1
L0183  ldr      x9, [x9]
L0184  str      w10, [x0, #0x1c]
L0185  cbz      x8, L0267
L0186  ldrsw    x10, [x0, #0x18]
L0187  ldr      w11, [x8, #0x18]
L0188  cmp      w10, w11
L0189  b.hs     L0195
L0190  add      w9, w10, #1
L0191  add      x8, x8, x10, lsl #3
L0192  str      w9, [x0, #0x18]
L0193  str      x26, [x8, #0x20]
L0194  b        L0200
L0195  ldr      x8, [x9, #0x20]
L0196  mov      x1, x26
L0197  ldr      x8, [x8, #0xc0]
L0198  ldr      x2, [x8, #0x70]
L0199  bl       ext_00075
L0200  ldr      x1, [x29]
L0201  mov      x0, x25
L0202  bl       ext_00122
L0203  tbnz     w0, #0, L0085
L0204  ldr      w8, [sp, #8]
L0205  cmp      w8, #2
L0206  b.eq     L0229
L0207  cmp      w8, #1
L0208  b.ne     L0237
L0209  adrp     x8, ext_00001
L0210  ldr      x8, [x8, #0xf58]
L0211  adrp     x19, ext_00001
L0212  ldr      x21, [x20, #0x80]
L0213  ldr      x0, [x8]
L0214  ldr      x19, [x19, #0xf50]
L0215  bl       ext_00004
L0216  ldr      x2, [x19]
L0217  mov      x1, x20
L0218  mov      x3, xzr
L0219  mov      x22, x0
L0220  bl       ext_00123
L0221  cbz      x21, L0267
L0222  adrp     x8, ext_00001
L0223  ldr      x8, [x8, #0xf70]
L0224  mov      x0, x21
L0225  mov      x1, x22
L0226  ldr      x2, [x8]
L0227  bl       ext_00124
L0228  b        L0237
L0229  ldr      x8, [x22, #0x10]
L0230  ldr      q0, [x22]
L0231  ldr      x1, [x20, #0x80]
L0232  add      x2, sp, #0x10
L0233  mov      x0, x20
L0234  str      x8, [sp, #0x20]
L0235  str      q0, [sp, #0x10]
L0236  bl       ActorEntityMgr::SortActorEntityByFindNearest
L0237  ldr      x0, [x20, #0x80]
L0238  cbz      x0, L0267
L0239  ldr      w8, [x0, #0x18]
L0240  ldr      w1, [sp, #0xc]
L0241  subs     w2, w8, w1
L0242  b.le     L0249
L0243  adrp     x8, ext_00001
L0244  ldr      x8, [x8, #0xf38]
L0245  ldr      x3, [x8]
L0246  bl       ext_00120
L0247  ldr      x0, [x20, #0x80]
L0248  cbz      x0, L0267
L0249  ldr      w8, [x0, #0x18]
L0250  cmp      w8, #1
L0251  b.lt     L0258
L0252  adrp     x8, ext_00001
L0253  ldr      x8, [x8, #0xcb8]
L0254  mov      w1, wzr
L0255  ldr      x2, [x8]
L0256  bl       ext_00039
L0257  b        L0259
L0258  mov      x0, xzr
L0259  ldp      x29, x30, [sp, #0x100]
L0260  ldp      x20, x19, [sp, #0xf0]
L0261  ldp      x22, x21, [sp, #0xe0]
L0262  ldp      x24, x23, [sp, #0xd0]
L0263  ldp      x26, x25, [sp, #0xc0]
L0264  ldp      x28, x27, [sp, #0xb0]
L0265  add      sp, sp, #0x110
L0266  ret
L0267  bl       ext_00011

; 98108  ActorEntityMgr::GetNearestTarget(ownActor, maxDistance)
L0000  sub      sp, sp, #0xf0
L0001  str      x28, [sp, #0x90]
L0002  stp      x27, x26, [sp, #0xa0]
L0003  stp      x25, x24, [sp, #0xb0]
L0004  stp      x23, x22, [sp, #0xc0]
L0005  stp      x21, x20, [sp, #0xd0]
L0006  stp      x19, x30, [sp, #0xe0]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x70b]
L0009  mov      x20, x2
L0010  mov      x19, x1
L0011  mov      x22, x0
L0012  tbnz     w8, #0, L0033
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xf28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xf60]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xf68]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xf80]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x698]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x688]
L0030  bl       ext_00002
L0031  mov      w8, #1
L0032  strb     w8, [x21, #0x70b]
L0033  ldr      x0, [x22, #0x78]
L0034  cbz      x0, L0182
L0035  adrp     x8, ext_00001
L0036  ldr      x8, [x8, #0xf28]
L0037  ldr      x1, [x8]
L0038  bl       ext_00118
L0039  ldr      x21, [x22, #0x78]
L0040  mov      x0, x22
L0041  mov      x1, xzr
L0042  bl       BattleSystem::get_Context
L0043  cbz      x0, L0182
L0044  ldr      x22, [x0, #0x40]
L0045  mov      x0, x19
L0046  mov      x1, xzr
L0047  bl       ActorEntityHelper::GetEnemySide
L0048  cbz      x22, L0182
L0049  mov      x3, x0
L0050  and      x2, x1, #0xffffffff
L0051  mov      x0, x22
L0052  mov      x1, x3
L0053  mov      x3, x21
L0054  bl       ActorEntityMgr::GetAllActorsBySide
L0055  cbz      x21, L0182
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xf80]
L0058  mov      x0, x21
L0059  ldr      x1, [x8]
L0060  bl       ext_00125
L0061  tbz      w0, #0, L0064
L0062  mov      x22, xzr
L0063  b        L0173
L0064  adrp     x26, ext_00001
L0065  ldr      x26, [x26, #0x698]
L0066  ldr      x0, [x26]
L0067  ldr      w8, [x0, #0xe0]
L0068  cbnz     w8, L0070
L0069  bl       ext_00016
L0070  mov      w0, wzr
L0071  mov      x1, xzr
L0072  bl       FP::op_Implicit
L0073  mov      x1, x0
L0074  mov      x0, x20
L0075  mov      x2, xzr
L0076  bl       FP::op_GreaterThanOrEqual
L0077  tbz      w0, #0, L0102
L0078  ldr      x0, [x26]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0083
L0081  bl       ext_00016
L0082  ldr      x0, [x26]
L0083  ldr      x8, [x0, #0xb8]
L0084  mov      x2, xzr
L0085  ldr      x0, [x8, #8]
L0086  ldr      x1, [x8, #0x28]
L0087  bl       FP::op_Multiply
L0088  mov      x1, x0
L0089  mov      x0, x20
L0090  mov      x2, xzr
L0091  bl       FP::op_LessThan
L0092  tbz      w0, #0, L0102
L0093  ldr      x0, [x26]
L0094  ldr      w8, [x0, #0xe0]
L0095  cbnz     w8, L0097
L0096  bl       ext_00016
L0097  mov      x0, x20
L0098  mov      x1, x20
L0099  mov      x2, xzr
L0100  bl       FP::op_Multiply
L0101  mov      x20, x0
L0102  adrp     x27, ext_00001
L0103  adrp     x28, ext_00001
L0104  ldr      x27, [x27, #0xf60]
L0105  ldr      x28, [x28, #0x688]
L0106  mov      x22, xzr
L0107  ldr      x1, [x27]
L0108  mov      x0, x21
L0109  bl       ext_00122
L0110  tbz      w0, #0, L0173
L0111  ldr      x23, [x21, #0x20]
L0112  mov      x1, xzr
L0113  mov      x0, x23
L0114  bl       ActorEntityHelper::CanBeSelectAsTarget
L0115  tbz      w0, #0, L0107
L0116  cbz      x23, L0182
L0117  add      x8, sp, #0x50
L0118  mov      x0, x23
L0119  mov      x1, xzr
L0120  bl       ActorEntity::get_Position
L0121  ldr      q0, [sp, #0x50]
L0122  ldr      x8, [sp, #0x60]
L0123  str      q0, [sp, #0x70]
L0124  str      x8, [sp, #0x80]
L0125  cbz      x19, L0182
L0126  add      x8, sp, #0x38
L0127  mov      x0, x19
L0128  mov      x1, xzr
L0129  bl       ActorEntity::get_Position
L0130  ldur     q0, [sp, #0x38]
L0131  ldr      x8, [sp, #0x48]
L0132  ldr      x0, [x28]
L0133  str      q0, [sp, #0x50]
L0134  str      x8, [sp, #0x60]
L0135  ldr      w8, [x0, #0xe0]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  ldr      q0, [sp, #0x70]
L0139  ldr      x8, [sp, #0x80]
L0140  ldr      q1, [sp, #0x50]
L0141  ldr      x9, [sp, #0x60]
L0142  add      x0, sp, #0x20
L0143  mov      x1, sp
L0144  mov      x2, xzr
L0145  str      q0, [sp, #0x20]
L0146  str      x8, [sp, #0x30]
L0147  str      q1, [sp]
L0148  str      x9, [sp, #0x10]
L0149  bl       TSVector::DistanceSquare
L0150  ldr      x8, [x23, #0x190]
L0151  cbz      x8, L0182
L0152  mov      x24, x0
L0153  ldr      x0, [x26]
L0154  ldr      x25, [x8, #0x18]
L0155  ldr      w9, [x0, #0xe0]
L0156  cbnz     w9, L0158
L0157  bl       ext_00016
L0158  mov      x0, x25
L0159  mov      x1, x25
L0160  mov      x2, xzr
L0161  bl       FP::op_Multiply
L0162  mov      x1, x0
L0163  mov      x0, x24
L0164  mov      x2, xzr
L0165  bl       FP::op_Subtraction
L0166  mov      x1, x20
L0167  mov      x2, xzr
L0168  bl       FP::op_LessThan
L0169  tst      w0, #1
L0170  csel     x22, x23, x22, ne
L0171  csel     x20, x24, x20, ne
L0172  b        L0107
L0173  mov      x0, x22
L0174  ldp      x19, x30, [sp, #0xe0]
L0175  ldp      x21, x20, [sp, #0xd0]
L0176  ldp      x23, x22, [sp, #0xc0]
L0177  ldp      x25, x24, [sp, #0xb0]
L0178  ldp      x27, x26, [sp, #0xa0]
L0179  ldr      x28, [sp, #0x90]
L0180  add      sp, sp, #0xf0
L0181  ret
L0182  bl       ext_00011

; 98109  ActorEntityMgr::GetDistanceTarget(ownActor, maxDistance, side)
L0000  sub      sp, sp, #0xf0
L0001  stp      x28, x27, [sp, #0x90]
L0002  stp      x26, x25, [sp, #0xa0]
L0003  stp      x24, x23, [sp, #0xb0]
L0004  stp      x22, x21, [sp, #0xc0]
L0005  stp      x20, x19, [sp, #0xd0]
L0006  stp      x29, x30, [sp, #0xe0]
L0007  adrp     x22, ext_00000
L0008  adrp     x26, ext_00001
L0009  adrp     x21, ext_00001
L0010  ldrb     w8, [x22, #0x70c]
L0011  ldr      x26, [x26, #0xea8]
L0012  ldr      x21, [x21, #0xea0]
L0013  mov      x24, x4
L0014  mov      x23, x3
L0015  mov      x20, x2
L0016  mov      x19, x1
L0017  mov      x25, x0
L0018  tbnz     w8, #0, L0048
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xf28]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xf60]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xf68]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xf80]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0x698]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00001
L0035  ldr      x0, [x0, #0xf00]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xea0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00001
L0041  ldr      x0, [x0, #0xea8]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00001
L0044  ldr      x0, [x0, #0x688]
L0045  bl       ext_00002
L0046  mov      w8, #1
L0047  strb     w8, [x22, #0x70c]
L0048  ldr      x0, [x26]
L0049  bl       ext_00004
L0050  ldr      x1, [x21]
L0051  mov      x21, x0
L0052  bl       ext_00055
L0053  ldr      x0, [x25, #0x78]
L0054  cbz      x0, L0219
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xf28]
L0057  ldr      x1, [x8]
L0058  bl       ext_00118
L0059  ldr      x22, [x25, #0x78]
L0060  mov      x0, x25
L0061  mov      x1, xzr
L0062  bl       BattleSystem::get_Context
L0063  cbz      x0, L0219
L0064  ldr      x0, [x0, #0x40]
L0065  cbz      x0, L0219
L0066  and      x2, x24, #0xffffffff
L0067  mov      x1, x23
L0068  mov      x3, x22
L0069  bl       ActorEntityMgr::GetAllActorsBySide
L0070  cbz      x22, L0219
L0071  adrp     x8, ext_00001
L0072  ldr      x8, [x8, #0xf80]
L0073  mov      x0, x22
L0074  ldr      x1, [x8]
L0075  bl       ext_00125
L0076  tbnz     w0, #0, L0210
L0077  adrp     x26, ext_00001
L0078  ldr      x26, [x26, #0x698]
L0079  ldr      x0, [x26]
L0080  ldr      w8, [x0, #0xe0]
L0081  cbnz     w8, L0083
L0082  bl       ext_00016
L0083  adrp     x27, ext_00001
L0084  ldr      x27, [x27, #0xf60]
L0085  mov      w0, wzr
L0086  mov      x1, xzr
L0087  bl       FP::op_Implicit
L0088  mov      x1, x0
L0089  mov      x0, x20
L0090  mov      x2, xzr
L0091  bl       FP::op_GreaterThanOrEqual
L0092  tbz      w0, #0, L0117
L0093  ldr      x0, [x26]
L0094  ldr      w8, [x0, #0xe0]
L0095  cbnz     w8, L0098
L0096  bl       ext_00016
L0097  ldr      x0, [x26]
L0098  ldr      x8, [x0, #0xb8]
L0099  mov      x2, xzr
L0100  ldr      x0, [x8, #8]
L0101  ldr      x1, [x8, #0x28]
L0102  bl       FP::op_Multiply
L0103  mov      x1, x0
L0104  mov      x0, x20
L0105  mov      x2, xzr
L0106  bl       FP::op_LessThan
L0107  tbz      w0, #0, L0117
L0108  ldr      x0, [x26]
L0109  ldr      w8, [x0, #0xe0]
L0110  cbnz     w8, L0112
L0111  bl       ext_00016
L0112  mov      x0, x20
L0113  mov      x1, x20
L0114  mov      x2, xzr
L0115  bl       FP::op_Multiply
L0116  mov      x20, x0
L0117  ldr      x1, [x27]
L0118  mov      x0, x22
L0119  bl       ext_00122
L0120  tbz      w0, #0, L0210
L0121  adrp     x28, ext_00001
L0122  adrp     x29, ext_00001
L0123  ldr      x28, [x28, #0x688]
L0124  ldr      x29, [x29, #0xf00]
L0125  ldr      x23, [x22, #0x20]
L0126  mov      x1, xzr
L0127  mov      x0, x23
L0128  bl       ActorEntityHelper::CanBeSelectAsTarget
L0129  tbz      w0, #0, L0206
L0130  cbz      x23, L0219
L0131  add      x8, sp, #0x50
L0132  mov      x0, x23
L0133  mov      x1, xzr
L0134  bl       ActorEntity::get_Position
L0135  ldr      q0, [sp, #0x50]
L0136  ldr      x8, [sp, #0x60]
L0137  str      q0, [sp, #0x70]
L0138  str      x8, [sp, #0x80]
L0139  cbz      x19, L0219
L0140  add      x8, sp, #0x38
L0141  mov      x0, x19
L0142  mov      x1, xzr
L0143  bl       ActorEntity::get_Position
L0144  ldur     q0, [sp, #0x38]
L0145  ldr      x8, [sp, #0x48]
L0146  ldr      x0, [x28]
L0147  str      q0, [sp, #0x50]
L0148  str      x8, [sp, #0x60]
L0149  ldr      w8, [x0, #0xe0]
L0150  cbnz     w8, L0152
L0151  bl       ext_00016
L0152  ldr      q0, [sp, #0x70]
L0153  ldr      x8, [sp, #0x80]
L0154  ldr      q1, [sp, #0x50]
L0155  ldr      x9, [sp, #0x60]
L0156  add      x0, sp, #0x20
L0157  mov      x1, sp
L0158  mov      x2, xzr
L0159  str      q0, [sp, #0x20]
L0160  str      x8, [sp, #0x30]
L0161  str      q1, [sp]
L0162  str      x9, [sp, #0x10]
L0163  bl       TSVector::DistanceSquare
L0164  ldr      x8, [x23, #0x190]
L0165  cbz      x8, L0219
L0166  mov      x24, x0
L0167  ldr      x0, [x26]
L0168  ldr      x25, [x8, #0x18]
L0169  ldr      w9, [x0, #0xe0]
L0170  cbnz     w9, L0172
L0171  bl       ext_00016
L0172  mov      x0, x25
L0173  mov      x1, x25
L0174  mov      x2, xzr
L0175  bl       FP::op_Multiply
L0176  mov      x1, x0
L0177  mov      x0, x24
L0178  mov      x2, xzr
L0179  bl       FP::op_Subtraction
L0180  mov      x1, x20
L0181  mov      x2, xzr
L0182  bl       FP::op_LessThan
L0183  tbz      w0, #0, L0206
L0184  cbz      x21, L0219
L0185  ldr      w10, [x21, #0x1c]
L0186  ldr      x8, [x21, #0x10]
L0187  ldr      x9, [x29]
L0188  add      w10, w10, #1
L0189  str      w10, [x21, #0x1c]
L0190  cbz      x8, L0219
L0191  ldrsw    x10, [x21, #0x18]
L0192  ldr      w11, [x8, #0x18]
L0193  cmp      w10, w11
L0194  b.hs     L0200
L0195  add      w9, w10, #1
L0196  add      x8, x8, x10, lsl #3
L0197  str      w9, [x21, #0x18]
L0198  str      x23, [x8, #0x20]
L0199  b        L0206
L0200  ldr      x8, [x9, #0x20]
L0201  mov      x0, x21
L0202  mov      x1, x23
L0203  ldr      x8, [x8, #0xc0]
L0204  ldr      x2, [x8, #0x70]
L0205  bl       ext_00075
L0206  ldr      x1, [x27]
L0207  mov      x0, x22
L0208  bl       ext_00122
L0209  tbnz     w0, #0, L0125
L0210  mov      x0, x21
L0211  ldp      x29, x30, [sp, #0xe0]
L0212  ldp      x20, x19, [sp, #0xd0]
L0213  ldp      x22, x21, [sp, #0xc0]
L0214  ldp      x24, x23, [sp, #0xb0]
L0215  ldp      x26, x25, [sp, #0xa0]
L0216  ldp      x28, x27, [sp, #0x90]
L0217  add      sp, sp, #0xf0
L0218  ret
L0219  bl       ext_00011

; 98110  ActorEntityMgr::GetAllTarget(ownActor, maxDistance)
L0000  sub      sp, sp, #0x120
L0001  stp      x28, x27, [sp, #0xc0]
L0002  stp      x26, x25, [sp, #0xd0]
L0003  stp      x24, x23, [sp, #0xe0]
L0004  stp      x22, x21, [sp, #0xf0]
L0005  stp      x20, x19, [sp, #0x100]
L0006  stp      x29, x30, [sp, #0x110]
L0007  adrp     x24, ext_00000
L0008  adrp     x23, ext_00001
L0009  adrp     x19, ext_00001
L0010  ldrb     w8, [x24, #0x70d]
L0011  ldr      x23, [x23, #0xea8]
L0012  ldr      x19, [x19, #0xea0]
L0013  mov      x21, x2
L0014  mov      x20, x1
L0015  mov      x22, x0
L0016  tbnz     w8, #0, L0049
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xf88]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xf90]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xf98]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xf28]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0x698]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xf00]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xfa0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0xea0]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0xea8]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00001
L0045  ldr      x0, [x0, #0x688]
L0046  bl       ext_00002
L0047  mov      w8, #1
L0048  strb     w8, [x24, #0x70d]
L0049  ldr      x0, [x23]
L0050  stp      xzr, xzr, [sp, #0xa8]
L0051  str      xzr, [sp, #0xa0]
L0052  bl       ext_00004
L0053  ldr      x1, [x19]
L0054  mov      x19, x0
L0055  bl       ext_00055
L0056  ldr      x0, [x22, #0x78]
L0057  cbz      x0, L0231
L0058  adrp     x8, ext_00001
L0059  ldr      x8, [x8, #0xf28]
L0060  ldr      x1, [x8]
L0061  bl       ext_00118
L0062  mov      x0, x22
L0063  mov      x1, xzr
L0064  bl       BattleSystem::get_Context
L0065  cbz      x0, L0231
L0066  ldr      x8, [x0, #0x40]
L0067  cbz      x8, L0231
L0068  ldr      x22, [x8, #0x20]
L0069  cbz      x22, L0216
L0070  adrp     x26, ext_00001
L0071  ldr      x26, [x26, #0x698]
L0072  ldr      x0, [x26]
L0073  ldr      w8, [x0, #0xe0]
L0074  cbnz     w8, L0076
L0075  bl       ext_00016
L0076  adrp     x23, ext_00001
L0077  ldr      x23, [x23, #0xfa0]
L0078  mov      w0, wzr
L0079  mov      x1, xzr
L0080  bl       FP::op_Implicit
L0081  mov      x1, x0
L0082  mov      x0, x21
L0083  mov      x2, xzr
L0084  bl       FP::op_GreaterThanOrEqual
L0085  tbz      w0, #0, L0110
L0086  ldr      x0, [x26]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0091
L0089  bl       ext_00016
L0090  ldr      x0, [x26]
L0091  ldr      x8, [x0, #0xb8]
L0092  mov      x2, xzr
L0093  ldr      x0, [x8, #8]
L0094  ldr      x1, [x8, #0x28]
L0095  bl       FP::op_Multiply
L0096  mov      x1, x0
L0097  mov      x0, x21
L0098  mov      x2, xzr
L0099  bl       FP::op_LessThan
L0100  tbz      w0, #0, L0110
L0101  ldr      x0, [x26]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0105
L0104  bl       ext_00016
L0105  mov      x0, x21
L0106  mov      x1, x21
L0107  mov      x2, xzr
L0108  bl       FP::op_Multiply
L0109  mov      x21, x0
L0110  adrp     x27, ext_00001
L0111  ldr      x27, [x27, #0xf90]
L0112  ldr      x1, [x23]
L0113  adrp     x28, ext_00001
L0114  adrp     x29, ext_00001
L0115  adrp     x25, ext_00001
L0116  ldr      x28, [x28, #0x688]
L0117  ldr      x29, [x29, #0xf00]
L0118  ldr      x25, [x25, #0xf88]
L0119  add      x8, sp, #0x80
L0120  mov      x0, x22
L0121  bl       ext_00126
L0122  ldr      q0, [sp, #0x80]
L0123  ldr      x8, [sp, #0x90]
L0124  str      q0, [sp, #0xa0]
L0125  str      x8, [sp, #0xb0]
L0126  ldr      x1, [x27]
L0127  add      x0, sp, #0xa0
L0128  bl       ext_00127
L0129  tbz      w0, #0, L0212
L0130  ldr      x22, [sp, #0xb0]
L0131  mov      x0, x22
L0132  mov      x1, xzr
L0133  bl       ActorEntityHelper::CanBeSelectAsTarget
L0134  tbz      w0, #0, L0126
L0135  cbz      x22, L0226
L0136  add      x8, sp, #0x60
L0137  mov      x0, x22
L0138  mov      x1, xzr
L0139  bl       ActorEntity::get_Position
L0140  ldr      q0, [sp, #0x60]
L0141  ldr      x8, [sp, #0x70]
L0142  str      q0, [sp, #0x80]
L0143  str      x8, [sp, #0x90]
L0144  cbz      x20, L0227
L0145  add      x8, sp, #0x48
L0146  mov      x0, x20
L0147  mov      x1, xzr
L0148  bl       ActorEntity::get_Position
L0149  ldur     q0, [sp, #0x48]
L0150  ldr      x8, [sp, #0x58]
L0151  ldr      x0, [x28]
L0152  str      q0, [sp, #0x60]
L0153  str      x8, [sp, #0x70]
L0154  ldr      w8, [x0, #0xe0]
L0155  cbnz     w8, L0157
L0156  bl       ext_00016
L0157  ldr      q0, [sp, #0x80]
L0158  ldr      x8, [sp, #0x90]
L0159  ldr      q1, [sp, #0x60]
L0160  ldr      x9, [sp, #0x70]
L0161  str      q0, [sp, #0x30]
L0162  str      x8, [sp, #0x40]
L0163  str      q1, [sp, #0x10]
L0164  str      x9, [sp, #0x20]
L0165  add      x0, sp, #0x30
L0166  add      x1, sp, #0x10
L0167  mov      x2, xzr
L0168  bl       TSVector::DistanceSquare
L0169  ldr      x8, [x22, #0x190]
L0170  cbz      x8, L0228
L0171  mov      x23, x0
L0172  ldr      x0, [x26]
L0173  ldr      x24, [x8, #0x18]
L0174  ldr      w9, [x0, #0xe0]
L0175  cbnz     w9, L0177
L0176  bl       ext_00016
L0177  mov      x0, x24
L0178  mov      x1, x24
L0179  mov      x2, xzr
L0180  bl       FP::op_Multiply
L0181  mov      x1, x0
L0182  mov      x0, x23
L0183  mov      x2, xzr
L0184  bl       FP::op_Subtraction
L0185  mov      x1, x21
L0186  mov      x2, xzr
L0187  bl       FP::op_LessThan
L0188  tbz      w0, #0, L0126
L0189  cbz      x19, L0229
L0190  ldr      w10, [x19, #0x1c]
L0191  ldr      x8, [x19, #0x10]
L0192  ldr      x9, [x29]
L0193  add      w10, w10, #1
L0194  str      w10, [x19, #0x1c]
L0195  cbz      x8, L0230
L0196  ldrsw    x10, [x19, #0x18]
L0197  ldr      w11, [x8, #0x18]
L0198  cmp      w10, w11
L0199  b.hs     L0205
L0200  add      w9, w10, #1
L0201  add      x8, x8, x10, lsl #3
L0202  str      w9, [x19, #0x18]
L0203  str      x22, [x8, #0x20]
L0204  b        L0126
L0205  ldr      x8, [x9, #0x20]
L0206  ldr      x8, [x8, #0xc0]
L0207  ldr      x2, [x8, #0x70]
L0208  mov      x0, x19
L0209  mov      x1, x22
L0210  bl       ext_00075
L0211  b        L0126
L0212  ldr      x1, [x25]
L0213  add      x0, sp, #0xa0
L0214  bl       ext_00128
L0215  b        L0217
L0216  mov      x19, xzr
L0217  mov      x0, x19
L0218  ldp      x29, x30, [sp, #0x110]
L0219  ldp      x20, x19, [sp, #0x100]
L0220  ldp      x22, x21, [sp, #0xf0]
L0221  ldp      x24, x23, [sp, #0xe0]
L0222  ldp      x26, x25, [sp, #0xd0]
L0223  ldp      x28, x27, [sp, #0xc0]
L0224  add      sp, sp, #0x120
L0225  ret
L0226  bl       ext_00011
L0227  bl       ext_00011
L0228  bl       ext_00011
L0229  bl       ext_00011
L0230  bl       ext_00011
L0231  bl       ext_00011
L0232  b        L0246
L0233  b        L0246
L0234  b        L0246
L0235  b        L0246
L0236  b        L0246
L0237  b        L0246
L0238  b        L0246
L0239  b        L0246
L0240  b        L0246
L0241  b        L0246
L0242  b        L0246
L0243  b        L0246
L0244  b        L0246
L0245  b        L0246
L0246  mov      x8, x1
L0247  mov      x20, x0
L0248  cmp      w8, #1
L0249  b.ne     L0260
L0250  mov      x0, x20
L0251  bl       ext_00129
L0252  ldr      x21, [x0]
L0253  bl       ext_00130
L0254  ldr      x1, [x25]
L0255  add      x0, sp, #0xa0
L0256  bl       ext_00128
L0257  cbz      x21, L0217
L0258  mov      x0, x21
L0259  bl       ext_00131
L0260  mov      x21, xzr
L0261  b        L0263
L0262  mov      x20, x0
L0263  ldr      x1, [x25]
L0264  add      x0, sp, #0xa0
L0265  bl       ext_00128
L0266  cbnz     x21, L0269
L0267  mov      x0, x20
L0268  bl       ext_00132
L0269  mov      x0, x21
L0270  bl       ext_00131
L0271  bl       ext_00133

; 98111  ActorEntityMgr::SortActorEntityByNearestEnd(a, b)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x70e]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x70e]
L0014  cbz      x20, L0072
L0015  add      x8, sp, #8
L0016  mov      x0, x20
L0017  mov      x1, xzr
L0018  bl       ActorEntity::get_Position
L0019  cbz      x19, L0072
L0020  adrp     x23, ext_00001
L0021  ldr      x21, [sp, #0x18]
L0022  ldr      x23, [x23, #0x698]
L0023  add      x8, sp, #8
L0024  mov      x0, x19
L0025  mov      x1, xzr
L0026  bl       ActorEntity::get_Position
L0027  ldr      x0, [x23]
L0028  ldr      x22, [sp, #0x18]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  mov      x0, x21
L0033  mov      x1, x22
L0034  mov      x2, xzr
L0035  bl       FP::op_Equality
L0036  tbz      w0, #0, L0046
L0037  mov      x0, x20
L0038  mov      x1, xzr
L0039  bl       ActorEntity::get_ActorID
L0040  mov      w20, w0
L0041  mov      x0, x19
L0042  mov      x1, xzr
L0043  bl       ActorEntity::get_ActorID
L0044  sub      w0, w20, w0
L0045  b        L0067
L0046  add      x8, sp, #8
L0047  mov      x0, x20
L0048  mov      x1, xzr
L0049  bl       ActorEntity::get_Position
L0050  ldr      x20, [sp, #0x18]
L0051  add      x8, sp, #8
L0052  mov      x0, x19
L0053  mov      x1, xzr
L0054  bl       ActorEntity::get_Position
L0055  ldr      x0, [x23]
L0056  ldr      x19, [sp, #0x18]
L0057  ldr      w8, [x0, #0xe0]
L0058  cbnz     w8, L0060
L0059  bl       ext_00016
L0060  mov      x0, x20
L0061  mov      x1, x19
L0062  mov      x2, xzr
L0063  bl       FP::op_GreaterThan
L0064  tst      w0, #1
L0065  mov      w8, #1
L0066  cneg     w0, w8, eq
L0067  ldp      x19, x30, [sp, #0x40]
L0068  ldp      x21, x20, [sp, #0x30]
L0069  ldp      x23, x22, [sp, #0x20]
L0070  add      sp, sp, #0x50
L0071  ret
L0072  bl       ext_00011

; 98112  ActorEntityMgr::SortActorEntityByFindNearest(sortList, centerPos)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  adrp     x22, ext_00001
L0007  ldrb     w8, [x24, #0x70f]
L0008  ldr      x23, [x23, #0xf58]
L0009  ldr      x22, [x22, #0xf78]
L0010  mov      x21, x2
L0011  mov      x19, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf78]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xf58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xf70]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x24, #0x70f]
L0025  ldr      x8, [x21, #0x10]
L0026  ldr      q0, [x21]
L0027  str      x8, [x20, #0x98]
L0028  stur     q0, [x20, #0x88]
L0029  ldr      x0, [x23]
L0030  bl       ext_00004
L0031  ldr      x2, [x22]
L0032  mov      x1, x20
L0033  mov      x3, xzr
L0034  mov      x21, x0
L0035  bl       ext_00123
L0036  cbz      x19, L0047
L0037  adrp     x8, ext_00001
L0038  ldr      x8, [x8, #0xf70]
L0039  mov      x0, x19
L0040  mov      x1, x21
L0041  ldp      x19, x30, [sp, #0x30]
L0042  ldr      x2, [x8]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  ldr      x24, [sp], #0x40
L0046  b        ext_00124
L0047  bl       ext_00011

; 98113  ActorEntityMgr::SortActorEntityByFindNearest(a, b)
L0000  sub      sp, sp, #0x110
L0001  str      x28, [sp, #0xd0]
L0002  stp      x23, x22, [sp, #0xe0]
L0003  stp      x21, x20, [sp, #0xf0]
L0004  stp      x19, x30, [sp, #0x100]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x710]
L0007  mov      x19, x2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x710]
L0019  cbz      x20, L0108
L0020  adrp     x22, ext_00001
L0021  ldr      x22, [x22, #0x688]
L0022  add      x8, sp, #0x90
L0023  mov      x0, x20
L0024  mov      x1, xzr
L0025  bl       ActorEntity::get_Position
L0026  ldr      q0, [sp, #0x90]
L0027  ldr      x8, [sp, #0xa0]
L0028  ldr      x0, [x22]
L0029  str      q0, [sp, #0xb0]
L0030  str      x8, [sp, #0xc0]
L0031  ldr      x8, [x21, #0x98]
L0032  ldur     q0, [x21, #0x88]
L0033  str      x8, [sp, #0xa0]
L0034  str      q0, [sp, #0x90]
L0035  ldr      w8, [x0, #0xe0]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  ldr      q0, [sp, #0xb0]
L0039  ldr      x8, [sp, #0xc0]
L0040  ldr      q1, [sp, #0x90]
L0041  ldr      x9, [sp, #0xa0]
L0042  add      x0, sp, #0x70
L0043  add      x1, sp, #0x50
L0044  mov      x2, xzr
L0045  str      q0, [sp, #0x70]
L0046  str      x8, [sp, #0x80]
L0047  str      q1, [sp, #0x50]
L0048  str      x9, [sp, #0x60]
L0049  bl       TSVector::DistanceSquare
L0050  cbz      x19, L0108
L0051  adrp     x23, ext_00001
L0052  ldr      x23, [x23, #0x698]
L0053  mov      x22, x0
L0054  add      x8, sp, #0x38
L0055  mov      x0, x19
L0056  mov      x1, xzr
L0057  add      x21, x21, #0x88
L0058  bl       ActorEntity::get_Position
L0059  ldur     q0, [sp, #0x38]
L0060  ldr      x8, [sp, #0x48]
L0061  add      x0, sp, #0x20
L0062  mov      x1, sp
L0063  str      q0, [sp, #0x20]
L0064  str      x8, [sp, #0x30]
L0065  ldr      x8, [x21, #0x10]
L0066  ldr      q0, [x21]
L0067  mov      x2, xzr
L0068  str      x8, [sp, #0x10]
L0069  str      q0, [sp]
L0070  bl       TSVector::DistanceSquare
L0071  ldr      x8, [x23]
L0072  mov      x21, x0
L0073  ldr      w9, [x8, #0xe0]
L0074  cbnz     w9, L0077
L0075  mov      x0, x8
L0076  bl       ext_00016
L0077  mov      x0, x22
L0078  mov      x1, x21
L0079  mov      x2, xzr
L0080  bl       FP::op_Equality
L0081  tbz      w0, #0, L0091
L0082  mov      x0, x20
L0083  mov      x1, xzr
L0084  bl       ActorEntity::get_ActorID
L0085  mov      w20, w0
L0086  mov      x0, x19
L0087  mov      x1, xzr
L0088  bl       ActorEntity::get_ActorID
L0089  sub      w0, w20, w0
L0090  b        L0102
L0091  ldr      x0, [x23]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0095
L0094  bl       ext_00016
L0095  mov      x0, x22
L0096  mov      x1, x21
L0097  mov      x2, xzr
L0098  bl       FP::op_GreaterThan
L0099  tst      w0, #1
L0100  mov      w8, #1
L0101  cneg     w0, w8, eq
L0102  ldp      x19, x30, [sp, #0x100]
L0103  ldp      x21, x20, [sp, #0xf0]
L0104  ldp      x23, x22, [sp, #0xe0]
L0105  ldr      x28, [sp, #0xd0]
L0106  add      sp, sp, #0x110
L0107  ret
L0108  bl       ext_00011

; 98114  ActorEntityMgr::IsNeedSkipFrame(entity, frameId, deltaTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x23, ext_00000
L0004  ldrb     w8, [x23, #0x711]
L0005  mov      x19, x3
L0006  mov      w21, w2
L0007  mov      x22, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x23, #0x711]
L0015  mov      x0, x20
L0016  mov      x1, xzr
L0017  bl       BattleSystem::get_Context
L0018  cbz      x0, L0063
L0019  ldr      x8, [x0, #0x10]
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  str      x8, [x19]
L0023  bl       BattleSystem::get_Context
L0024  cbz      x0, L0063
L0025  cbz      x22, L0063
L0026  ldrb     w23, [x0, #0xc0]
L0027  mov      x0, x22
L0028  mov      x1, xzr
L0029  bl       ActorEntity::get_ActorID
L0030  cmp      w23, #2
L0031  eor      w8, w0, w21
L0032  b.ne     L0037
L0033  tst      w8, #3
L0034  cset     w21, ne
L0035  cbnz     w21, L0058
L0036  b        L0040
L0037  mvn      w8, w8
L0038  and      w21, w8, #1
L0039  cbnz     w21, L0058
L0040  ldr      x22, [x19]
L0041  mov      x0, x20
L0042  mov      x1, xzr
L0043  bl       BattleSystem::get_Context
L0044  cbz      x0, L0063
L0045  adrp     x8, ext_00001
L0046  ldr      x8, [x8, #0x698]
L0047  ldr      x20, [x0, #0xc8]
L0048  ldr      x8, [x8]
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_00016
L0053  mov      x0, x22
L0054  mov      x1, x20
L0055  mov      x2, xzr
L0056  bl       FP::op_Multiply
L0057  str      x0, [x19]
L0058  mov      w0, w21
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  ret
L0063  bl       ext_00011

; 98115  ActorEntityMgr::OnActorRelive(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x712]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xee8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x712]
L0012  ldr      x0, [x20, #0x30]
L0013  cbz      x0, L0031
L0014  adrp     x8, ext_00001
L0015  ldr      x8, [x8, #0xee8]
L0016  mov      x1, x19
L0017  ldr      x2, [x8]
L0018  bl       ext_00115
L0019  ldr      x8, [x20, #0x68]
L0020  cbz      x8, L0028
L0021  ldr      x3, [x8, #0x18]
L0022  ldr      x0, [x8, #0x40]
L0023  ldr      x2, [x8, #0x28]
L0024  mov      x1, x19
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldp      x21, x20, [sp], #0x20
L0027  br       x3
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011

; 98116  ActorEntityMgr::.ctor()
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x26, ext_00000
L0006  adrp     x27, ext_00001
L0007  adrp     x20, ext_00001
L0008  adrp     x22, ext_00001
L0009  adrp     x21, ext_00001
L0010  adrp     x25, ext_00001
L0011  adrp     x24, ext_00001
L0012  adrp     x23, ext_00001
L0013  ldr      x27, [x27, #0xb68]
L0014  ldr      x20, [x20, #0xb50]
L0015  ldrb     w8, [x26, #0x713]
L0016  ldr      x22, [x22, #0xea8]
L0017  ldr      x21, [x21, #0xea0]
L0018  ldr      x25, [x25, #0xfa8]
L0019  ldr      x24, [x24, #0xfb0]
L0020  ldr      x23, [x23, #0xfb8]
L0021  mov      x19, x0
L0022  tbnz     w8, #0, L0046
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xb50]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xb68]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xfb8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xfb0]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xfa8]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0xea0]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0xea8]
L0043  bl       ext_00002
L0044  mov      w8, #1
L0045  strb     w8, [x26, #0x713]
L0046  ldr      x0, [x27]
L0047  bl       ext_00004
L0048  ldr      x1, [x20]
L0049  mov      x20, x0
L0050  bl       ext_00027
L0051  str      x20, [x19, #0x18]
L0052  ldr      x0, [x22]
L0053  bl       ext_00004
L0054  ldr      x1, [x21]
L0055  mov      x20, x0
L0056  bl       ext_00055
L0057  str      x20, [x19, #0x20]
L0058  ldr      x0, [x25]
L0059  mov      w1, #3
L0060  bl       ext_00007
L0061  str      x0, [x19, #0x28]
L0062  ldr      x0, [x22]
L0063  bl       ext_00004
L0064  ldr      x1, [x21]
L0065  mov      x20, x0
L0066  bl       ext_00055
L0067  str      x20, [x19, #0x30]
L0068  ldr      x0, [x22]
L0069  bl       ext_00004
L0070  ldr      x1, [x21]
L0071  mov      x20, x0
L0072  bl       ext_00055
L0073  str      x20, [x19, #0x38]
L0074  ldr      x0, [x24]
L0075  bl       ext_00004
L0076  ldr      x1, [x23]
L0077  mov      x20, x0
L0078  bl       ext_00134
L0079  str      x20, [x19, #0x78]
L0080  ldr      x0, [x22]
L0081  bl       ext_00004
L0082  ldr      x1, [x21]
L0083  mov      x20, x0
L0084  bl       ext_00055
L0085  str      x20, [x19, #0x80]
L0086  mov      x0, x19
L0087  ldp      x19, x30, [sp, #0x40]
L0088  ldp      x21, x20, [sp, #0x30]
L0089  ldp      x23, x22, [sp, #0x20]
L0090  ldp      x25, x24, [sp, #0x10]
L0091  mov      x1, xzr
L0092  ldp      x27, x26, [sp], #0x50
L0093  b        BattleSystem::.ctor
