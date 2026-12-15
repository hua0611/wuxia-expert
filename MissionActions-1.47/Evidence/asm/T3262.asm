; 30390  C4Game.PowerDisplayData::GetMaxStma
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0x5df]
L0005  ldr      x20, [x20, #0xd8]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xd8]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0003
L0011  ldr      x0, [x0, #0xb60]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0003
L0014  ldr      x0, [x0, #0x160]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x5df]
L0018  ldr      x0, [x20]
L0019  bl       ext_0004
L0020  cbz      x0, L0055
L0021  ldr      x19, [x0, #0x48]
L0022  cbz      x19, L0051
L0023  adrp     x20, ext_0003
L0024  ldr      x20, [x20, #0x160]
L0025  ldr      x0, [x20]
L0026  bl       ext_0005
L0027  cbz      x0, L0055
L0028  ldr      w1, [x19, #0x30]
L0029  mov      x2, xzr
L0030  bl       PlayerExpConfigMgr::GetPlayerExpConfig@M5220
L0031  cbnz     x0, L0040
L0032  ldr      x0, [x20]
L0033  bl       ext_0005
L0034  cbz      x0, L0055
L0035  ldr      w8, [x19, #0x30]
L0036  mov      x2, xzr
L0037  sub      w1, w8, #1
L0038  bl       PlayerExpConfigMgr::GetPlayerExpConfig@M5220
L0039  cbz      x0, L0051
L0040  adrp     x8, ext_0003
L0041  ldr      x8, [x8, #0xb60]
L0042  ldr      w19, [x0, #0x18]
L0043  ldr      x0, [x8]
L0044  bl       ext_0006
L0045  cbz      x0, L0055
L0046  mov      w1, #6
L0047  mov      x2, xzr
L0048  bl       PrivilegeDataMgr::GetPrivilegeUIntVal@M9531
L0049  add      w0, w0, w19
L0050  b        L0052
L0051  mov      w0, #0x14
L0052  ldp      x19, x30, [sp, #0x10]
L0053  ldr      x20, [sp], #0x20
L0054  ret
L0055  bl       ext_0007

; 30391  C4Game.PowerDisplayData::GetNumStr
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_0000
L0004  adrp     x20, ext_0001
L0005  ldrb     w8, [x19, #0x5e0]
L0006  ldr      x20, [x20, #0xd8]
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0xd8]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0001
L0012  ldr      x0, [x0, #0x640]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0003
L0015  ldr      x0, [x0, #0xf98]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0004
L0018  ldr      x0, [x0, #0x148]
L0019  bl       ext_0002
L0020  adrp     x0, ext_0005
L0021  ldr      x0, [x0, #0x158]
L0022  bl       ext_0002
L0023  adrp     x0, ext_0006
L0024  ldr      x0, [x0, #0xaf0]
L0025  bl       ext_0002
L0026  mov      w8, #1
L0027  strb     w8, [x19, #0x5e0]
L0028  ldr      x0, [x20]
L0029  bl       ext_0007
L0030  cbz      x0, L0072
L0031  ldr      x19, [x0, #0x48]
L0032  cbz      x19, L0063
L0033  adrp     x8, ext_0001
L0034  ldr      x8, [x8, #0x640]
L0035  ldr      x0, [x8]
L0036  bl       ext_0008
L0037  cbz      x0, L0072
L0038  adrp     x8, ext_0005
L0039  ldr      x8, [x8, #0x158]
L0040  ldr      w1, [x19, #0x44]
L0041  adrp     x20, ext_0004
L0042  adrp     x21, ext_0006
L0043  ldr      x2, [x8]
L0044  ldr      x20, [x20, #0x148]
L0045  ldr      x21, [x21, #0xaf0]
L0046  mov      w3, wzr
L0047  mov      x4, xzr
L0048  bl       TextConfigMgr::CurrencyNumdispose@M19674
L0049  mov      x19, x0
L0050  bl       PowerDisplayData::GetMaxStma@M30390
L0051  ldr      x8, [x20]
L0052  str      w0, [sp, #0xc]
L0053  add      x1, sp, #0xc
L0054  mov      x0, x8
L0055  bl       ext_0009
L0056  ldr      x8, [x21]
L0057  mov      x2, x0
L0058  mov      x1, x19
L0059  mov      x3, xzr
L0060  mov      x0, x8
L0061  bl       ext_0010
L0062  b        L0068
L0063  adrp     x8, ext_0003
L0064  ldr      x8, [x8, #0xf98]
L0065  ldr      x8, [x8]
L0066  ldr      x8, [x8, #0xb8]
L0067  ldr      x0, [x8]
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  add      sp, sp, #0x30
L0071  ret
L0072  bl       ext_0011

; 30392  C4Game.PowerDisplayData::GetRecoverTime
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0x5e1]
L0005  ldr      x20, [x20, #0x160]
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_0002
L0008  ldr      x0, [x0, #0xd8]
L0009  bl       ext_0003
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x160]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0x108]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0002
L0017  ldr      x0, [x0, #0xff0]
L0018  bl       ext_0003
L0019  mov      w8, #1
L0020  strb     w8, [x19, #0x5e1]
L0021  ldr      x0, [x20]
L0022  bl       ext_0004
L0023  cbz      x0, L0062
L0024  mov      x1, xzr
L0025  bl       PlayerExpConfigMgr::IsHeroStmaMax@M5222
L0026  tbz      w0, #0, L0029
L0027  mov      w0, #-1
L0028  b        L0059
L0029  adrp     x8, ext_0002
L0030  ldr      x8, [x8, #0xd8]
L0031  ldr      x0, [x8]
L0032  bl       ext_0005
L0033  cbz      x0, L0062
L0034  ldr      x19, [x0, #0x48]
L0035  cbz      x19, L0058
L0036  adrp     x8, ext_0002
L0037  ldr      x8, [x8, #0x108]
L0038  ldr      x0, [x8]
L0039  bl       ext_0004
L0040  cbz      x0, L0062
L0041  adrp     x20, ext_0002
L0042  ldr      x20, [x20, #0xff0]
L0043  mov      w1, #0x6a
L0044  mov      x2, xzr
L0045  bl       ParamConfigMgr::GetIntParam@M5216
L0046  ldr      x8, [x20]
L0047  ldr      w20, [x19, #0x1ac]
L0048  mov      w19, w0
L0049  ldr      w9, [x8, #0xe0]
L0050  cbnz     w9, L0053
L0051  mov      x0, x8
L0052  bl       ext_0006
L0053  mov      x0, xzr
L0054  bl       TimeUtil::GetServerSeconds@M2622
L0055  add      w8, w20, w19
L0056  sub      w0, w8, w0
L0057  b        L0059
L0058  mov      w0, wzr
L0059  ldp      x19, x30, [sp, #0x10]
L0060  ldr      x20, [sp], #0x20
L0061  ret
L0062  bl       ext_0007

; 30394  C4Game.PowerDisplayData::DoItemClick
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x19, ext_0000
L0002  ldrb     w8, [x19, #0x5e3]
L0003  tbnz     w8, #0, L0009
L0004  adrp     x0, ext_0001
L0005  ldr      x0, [x0, #0xe08]
L0006  bl       ext_0002
L0007  mov      w8, #1
L0008  strb     w8, [x19, #0x5e3]
L0009  mov      x0, xzr
L0010  bl       UISys::get_Mgr@M26000
L0011  cbz      x0, L0020
L0012  adrp     x8, ext_0001
L0013  ldr      x8, [x8, #0xe08]
L0014  mov      w3, #1
L0015  mov      x1, xzr
L0016  mov      w2, wzr
L0017  ldr      x4, [x8]
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        ext_0003
L0020  bl       ext_0004
