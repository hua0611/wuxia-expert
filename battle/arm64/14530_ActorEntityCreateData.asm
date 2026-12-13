; 98063  ActorEntityCreateData::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0x6e2]
L0005  b        ext_00108
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xe80]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe88]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x6e2]
L0019  str      wzr, [x19, #0x10]
L0020  str      wzr, [x19, #0x20]
L0021  str      xzr, [x19, #0x70]
L0022  str      xzr, [x19, #0x88]
L0023  str      xzr, [x19, #0x98]
L0024  strb     wzr, [x19, #0x24]
L0025  str      wzr, [x19, #0x78]
L0026  ldr      x0, [x20]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0031
L0029  bl       ext_00016
L0030  ldr      x0, [x20]
L0031  ldr      x8, [x0, #0xb8]
L0032  ldr      x9, [x8, #0x48]
L0033  ldur     q0, [x8, #0x38]
L0034  str      x9, [x19, #0x38]
L0035  stur     q0, [x19, #0x28]
L0036  ldr      x8, [x0, #0xb8]
L0037  ldr      x9, [x19, #0x80]
L0038  ldur     q0, [x8, #0x38]
L0039  ldr      x8, [x8, #0x48]
L0040  str      xzr, [x19, #0xa0]
L0041  strb     wzr, [x19, #0xa8]
L0042  str      xzr, [x19, #0x18]
L0043  str      x8, [x19, #0x50]
L0044  str      q0, [x19, #0x40]
L0045  ldr      x8, [x0, #0xb8]
L0046  ldur     q0, [x8, #0x38]
L0047  ldr      x8, [x8, #0x48]
L0048  stur     q0, [x19, #0x58]
L0049  str      x8, [x19, #0x68]
L0050  cbz      x9, L0062
L0051  adrp     x8, ext_00001
L0052  ldr      x8, [x8, #0xe88]
L0053  ldr      x0, [x8]
L0054  bl       ext_00030
L0055  cbz      x0, L0066
L0056  adrp     x8, ext_00001
L0057  ldr      x8, [x8, #0xe80]
L0058  ldr      x1, [x19, #0x80]
L0059  ldr      x2, [x8]
L0060  bl       ext_00065
L0061  str      xzr, [x19, #0x80]
L0062  str      xzr, [x19, #0x90]
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldp      x21, x20, [sp], #0x20
L0065  ret
L0066  bl       ext_00011

; 98064  ActorEntityCreateData::Destroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x6e3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xe80]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xe88]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0x6e3]
L0017  ldr      x8, [x19, #0x80]
L0018  cbz      x8, L0030
L0019  adrp     x8, ext_00001
L0020  ldr      x8, [x8, #0xe88]
L0021  ldr      x0, [x8]
L0022  bl       ext_00030
L0023  cbz      x0, L0066
L0024  adrp     x8, ext_00001
L0025  ldr      x8, [x8, #0xe80]
L0026  ldr      x1, [x19, #0x80]
L0027  ldr      x2, [x8]
L0028  bl       ext_00065
L0029  str      xzr, [x19, #0x80]
L0030  adrp     x20, ext_00001
L0031  ldr      x20, [x20, #0x688]
L0032  str      wzr, [x19, #0x10]
L0033  str      wzr, [x19, #0x20]
L0034  str      xzr, [x19, #0x70]
L0035  str      xzr, [x19, #0x88]
L0036  str      xzr, [x19, #0x98]
L0037  strb     wzr, [x19, #0x24]
L0038  str      wzr, [x19, #0x78]
L0039  ldr      x0, [x20]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x20]
L0044  ldr      x8, [x0, #0xb8]
L0045  ldr      x9, [x8, #0x48]
L0046  ldur     q0, [x8, #0x38]
L0047  str      x9, [x19, #0x38]
L0048  stur     q0, [x19, #0x28]
L0049  ldr      x8, [x0, #0xb8]
L0050  ldur     q0, [x8, #0x38]
L0051  ldr      x8, [x8, #0x48]
L0052  str      xzr, [x19, #0xa0]
L0053  strb     wzr, [x19, #0xa8]
L0054  str      xzr, [x19, #0x18]
L0055  str      x8, [x19, #0x50]
L0056  str      q0, [x19, #0x40]
L0057  ldr      x8, [x0, #0xb8]
L0058  ldr      x9, [x8, #0x48]
L0059  ldur     q0, [x8, #0x38]
L0060  str      xzr, [x19, #0x90]
L0061  str      x9, [x19, #0x68]
L0062  stur     q0, [x19, #0x58]
L0063  ldp      x19, x30, [sp, #0x10]
L0064  ldr      x20, [sp], #0x20
L0065  ret
L0066  bl       ext_00011

; 98065  ActorEntityCreateData::SetBornPos(bornPos, forward)
L0000  ldr      x8, [x1, #0x10]
L0001  ldr      q0, [x1]
L0002  str      x8, [x0, #0x38]
L0003  stur     q0, [x0, #0x28]
L0004  ldr      x8, [x2, #0x10]
L0005  ldr      q0, [x2]
L0006  str      x8, [x0, #0x50]
L0007  str      q0, [x0, #0x40]
L0008  ret

; 98066  ActorEntityCreateData::GetEndTargetPos()
L0000  ldr      x9, [x0, #0x68]
L0001  ldur     q0, [x0, #0x58]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 98067  ActorEntityCreateData::CreateMonsterCreateData(monsterID, side, ownplayer, summoner, isDieBySummoner)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x25, ext_00001
L0006  ldrb     w8, [x24, #0x6e4]
L0007  ldr      x25, [x25, #0xc28]
L0008  mov      w23, w4
L0009  mov      x19, x3
L0010  mov      x20, x2
L0011  mov      w22, w1
L0012  mov      w21, w0
L0013  tbnz     w8, #0, L0022
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xe90]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xc28]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x24, #0x6e4]
L0022  ldr      x0, [x25]
L0023  bl       ext_00030
L0024  cbz      x0, L0043
L0025  adrp     x8, ext_00001
L0026  ldr      x8, [x8, #0xe90]
L0027  ldr      x1, [x8]
L0028  bl       ext_00058
L0029  cbz      x0, L0043
L0030  and      w8, w23, #1
L0031  mov      w9, #2
L0032  str      w22, [x0, #0x10]
L0033  str      w21, [x0, #0x78]
L0034  str      x20, [x0, #0x18]
L0035  str      x19, [x0, #0xa0]
L0036  str      w9, [x0, #0x20]
L0037  strb     w8, [x0, #0xa8]
L0038  ldp      x19, x30, [sp, #0x30]
L0039  ldp      x21, x20, [sp, #0x20]
L0040  ldp      x23, x22, [sp, #0x10]
L0041  ldp      x25, x24, [sp], #0x40
L0042  ret
L0043  bl       ext_00011

; 98068  ActorEntityCreateData::CreateMonsterCreateData(param, side)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x6e5]
L0006  ldr      x22, [x22, #0xc28]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xe90]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xc28]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0x6e5]
L0018  ldr      x0, [x22]
L0019  bl       ext_00030
L0020  cbz      x0, L0037
L0021  adrp     x8, ext_00001
L0022  ldr      x8, [x8, #0xe90]
L0023  ldr      x1, [x8]
L0024  bl       ext_00058
L0025  cbz      x0, L0037
L0026  mov      w8, #2
L0027  str      w8, [x0, #0x20]
L0028  str      w20, [x0, #0x10]
L0029  cbz      x19, L0037
L0030  ldr      w8, [x19, #0x14]
L0031  str      x19, [x0, #0x80]
L0032  str      w8, [x0, #0x78]
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  ldr      x22, [sp], #0x30
L0036  ret
L0037  bl       ext_00011

; 98069  ActorEntityCreateData::CreateHeroCreateData(param, ownPlayer, side)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0x6e6]
L0006  ldr      x23, [x23, #0xc28]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc28]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x6e6]
L0019  ldr      x0, [x23]
L0020  bl       ext_00030
L0021  cbz      x0, L0039
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xe90]
L0024  ldr      x1, [x8]
L0025  bl       ext_00058
L0026  cbz      x0, L0039
L0027  mov      w8, #1
L0028  str      x20, [x0, #0x18]
L0029  str      w8, [x0, #0x20]
L0030  str      x21, [x0, #0x70]
L0031  cbnz     w19, L0034
L0032  cbz      x20, L0039
L0033  ldr      w19, [x20, #0x24]
L0034  str      w19, [x0, #0x10]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 98070  ActorEntityCreateData::CreateWarSoulCreateData(warSoulData, ownPlayer, side)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0x6e7]
L0006  ldr      x23, [x23, #0xc28]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc28]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x6e7]
L0019  ldr      x0, [x23]
L0020  bl       ext_00030
L0021  cbz      x0, L0039
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xe90]
L0024  ldr      x1, [x8]
L0025  bl       ext_00058
L0026  cbz      x0, L0039
L0027  mov      w8, #4
L0028  str      x20, [x0, #0x18]
L0029  str      w8, [x0, #0x20]
L0030  str      x21, [x0, #0x88]
L0031  cbnz     w19, L0034
L0032  cbz      x20, L0039
L0033  ldr      w19, [x20, #0x24]
L0034  str      w19, [x0, #0x10]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 98071  ActorEntityCreateData::CreateWarPartnerCreateData(warPartnerData, ownPlayer, side)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0x6e8]
L0006  ldr      x23, [x23, #0xc28]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc28]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x6e8]
L0019  ldr      x0, [x23]
L0020  bl       ext_00030
L0021  cbz      x0, L0039
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xe90]
L0024  ldr      x1, [x8]
L0025  bl       ext_00058
L0026  cbz      x0, L0039
L0027  mov      w8, #5
L0028  str      x20, [x0, #0x18]
L0029  str      w8, [x0, #0x20]
L0030  str      x21, [x0, #0x98]
L0031  cbnz     w19, L0034
L0032  cbz      x20, L0039
L0033  ldr      w19, [x20, #0x24]
L0034  str      w19, [x0, #0x10]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 98072  ActorEntityCreateData::CreateDoorCreateData(doorData, ownPlayer, side)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0x6e9]
L0006  ldr      x23, [x23, #0xc28]
L0007  mov      w19, w2
L0008  mov      x20, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xe90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xc28]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x6e9]
L0019  ldr      x0, [x23]
L0020  bl       ext_00030
L0021  cbz      x0, L0039
L0022  adrp     x8, ext_00001
L0023  ldr      x8, [x8, #0xe90]
L0024  ldr      x1, [x8]
L0025  bl       ext_00058
L0026  cbz      x0, L0039
L0027  mov      w8, #6
L0028  str      x20, [x0, #0x18]
L0029  str      w8, [x0, #0x20]
L0030  str      x21, [x0, #0x90]
L0031  cbnz     w19, L0034
L0032  cbz      x20, L0039
L0033  ldr      w19, [x20, #0x24]
L0034  str      w19, [x0, #0x10]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 98073  ActorEntityCreateData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
