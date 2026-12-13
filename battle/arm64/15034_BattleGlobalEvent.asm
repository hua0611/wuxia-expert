; 101145  BattleGlobalEvent::AddBeAttackEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8df]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8df]
L0013  ldr      x0, [x19, #0x10]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x980]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x10]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x10]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101146  BattleGlobalEvent::RemoveBeAttackEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e0]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e0]
L0013  ldr      x0, [x19, #0x10]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x980]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x10]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x10]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101147  BattleGlobalEvent::TriggerBeAttackEvent(beAttackActor)
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0006
L0002  ldr      x3, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x2, [x8, #0x28]
L0005  br       x3
L0006  ret

; 101148  BattleGlobalEvent::AddHpChangeEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e1]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e1]
L0013  ldr      x0, [x19, #0x18]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x980]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x18]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x18]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101149  BattleGlobalEvent::RemoveHpChangeEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e2]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e2]
L0013  ldr      x0, [x19, #0x18]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x980]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x18]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x18]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101150  BattleGlobalEvent::TriggerHpChangeEvent(actor)
L0000  ldr      x8, [x0, #0x18]
L0001  cbz      x8, L0006
L0002  ldr      x3, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x2, [x8, #0x28]
L0005  br       x3
L0006  ret

; 101151  BattleGlobalEvent::AddUpLevelEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e3]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e3]
L0013  ldr      x0, [x19, #0x20]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x980]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x20]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x20]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101152  BattleGlobalEvent::RemoveUpLevelEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e4]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e4]
L0013  ldr      x0, [x19, #0x20]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x980]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x20]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x20]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101153  BattleGlobalEvent::TriggerUpLevelEvent(upLevelActor)
L0000  ldr      x8, [x0, #0x20]
L0001  cbz      x8, L0006
L0002  ldr      x3, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x2, [x8, #0x28]
L0005  br       x3
L0006  ret

; 101154  BattleGlobalEvent::AddChangeHeroEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e5]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x988]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e5]
L0013  ldr      x0, [x19, #0x28]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x988]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x28]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x28]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101155  BattleGlobalEvent::RemoveChangeHeroEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e6]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x988]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e6]
L0013  ldr      x0, [x19, #0x28]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x988]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x28]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x28]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101156  BattleGlobalEvent::TriggerChangeHeroEvent(sourceEntity, targetEntity)
L0000  ldr      x8, [x0, #0x28]
L0001  cbz      x8, L0006
L0002  ldr      x4, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x3, [x8, #0x28]
L0005  br       x4
L0006  ret

; 101157  BattleGlobalEvent::AddMonsterCountChangeEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e7]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xcf0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e7]
L0013  ldr      x0, [x19, #0x30]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xcf0]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x30]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x30]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101158  BattleGlobalEvent::RemoveMonsterCountChangeEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e8]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xcf0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e8]
L0013  ldr      x0, [x19, #0x30]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xcf0]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x30]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x30]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101159  BattleGlobalEvent::TriggerMonsterCountChangeEvent(isCreateMonster, actor)
L0000  ldr      x8, [x0, #0x30]
L0001  cbz      x8, L0007
L0002  ldr      x4, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x3, [x8, #0x28]
L0005  and      w1, w1, #1
L0006  br       x4
L0007  ret

; 101160  BattleGlobalEvent::AddShieldChangeEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8e9]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xcf8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8e9]
L0013  ldr      x0, [x19, #0x38]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xcf8]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x38]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x38]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101161  BattleGlobalEvent::RemoveShieldChangeListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8ea]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xcf8]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8ea]
L0013  ldr      x0, [x19, #0x38]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xcf8]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x38]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x38]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101162  BattleGlobalEvent::TriggerShieldChangeEvent(changeShieldActor, nowValue)
L0000  ldr      x8, [x0, #0x38]
L0001  cbz      x8, L0006
L0002  ldr      x5, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x4, [x8, #0x28]
L0005  br       x5
L0006  ret

; 101163  BattleGlobalEvent::AddBuffStackAddEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8eb]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd00]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8eb]
L0013  ldr      x0, [x19, #0x40]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00109
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xd00]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x40]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x40]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101164  BattleGlobalEvent::RemoveBuffStackAddEventListener(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x8ec]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xd00]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x8ec]
L0013  ldr      x0, [x19, #0x40]
L0014  mov      x1, x20
L0015  mov      x2, xzr
L0016  bl       ext_00112
L0017  cbz      x0, L0034
L0018  adrp     x22, ext_00191
L0019  ldr      x22, [x22, #0xd00]
L0020  mov      x20, x0
L0021  ldr      x21, [x22]
L0022  mov      x1, x21
L0023  bl       ext_00019
L0024  cbz      x0, L0039
L0025  str      x0, [x19, #0x40]
L0026  ldr      x19, [x22]
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  bl       ext_00019
L0030  cbnz     x0, L0035
L0031  mov      x0, x20
L0032  mov      x1, x19
L0033  bl       ext_00111
L0034  str      xzr, [x19, #0x40]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  bl       ext_00111

; 101165  BattleGlobalEvent::TriggerBuffStackAddEvent(targetActor, buffId, addedStackNum)
L0000  ldr      x8, [x0, #0x40]
L0001  cbz      x8, L0006
L0002  ldr      x5, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x4, [x8, #0x28]
L0005  br       x5
L0006  ret

; 101166  BattleGlobalEvent::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
