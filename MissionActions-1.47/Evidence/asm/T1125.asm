; 12011  C4Game.UIJumpMgr.<>c::<.ctor>b__3_6
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0x3a1]
L0005  ldr      x19, [x19, #0x5e0]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0002
L0008  ldr      x0, [x0, #0xf0]
L0009  bl       ext_0003
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5e0]
L0012  bl       ext_0003
L0013  adrp     x0, ext_0002
L0014  ldr      x0, [x0, #0xf8]
L0015  bl       ext_0003
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x3a1]
L0018  ldr      x0, [x19]
L0019  adrp     x19, ext_0002
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x19, [x19, #0xf0]
L0022  cbnz     w8, L0024
L0023  bl       ext_0004
L0024  ldr      x0, [x19]
L0025  bl       ext_0005
L0026  cbz      x0, L0055
L0027  adrp     x10, ext_0002
L0028  ldr      x8, [x0]
L0029  ldr      x10, [x10, #0xf8]
L0030  mov      x19, x0
L0031  ldrh     w9, [x8, #0x12e]
L0032  ldr      x1, [x10]
L0033  cbz      x9, L0042
L0034  ldr      x10, [x8, #0xb0]
L0035  add      x10, x10, #8
L0036  ldur     x11, [x10, #-8]
L0037  cmp      x11, x1
L0038  b.eq     L0046
L0039  subs     x9, x9, #1
L0040  add      x10, x10, #0x10
L0041  b.ne     L0036
L0042  mov      x0, x19
L0043  mov      w2, wzr
L0044  bl       ext_0006
L0045  b        L0049
L0046  ldrsw    x9, [x10]
L0047  add      x8, x8, x9, lsl #4
L0048  add      x0, x8, #0x138
L0049  ldp      x3, x2, [x0]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x10]
L0052  mov      w1, wzr
L0053  ldr      x20, [sp], #0x20
L0054  br       x3
L0055  bl       ext_0007

; 12012  C4Game.UIJumpMgr.<>c::<.ctor>b__3_7
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x19, ext_0000
L0002  ldrb     w8, [x19, #0x3a2]
L0003  tbnz     w8, #0, L0009
L0004  adrp     x0, ext_0001
L0005  ldr      x0, [x0, #0xe00]
L0006  bl       ext_0002
L0007  mov      w8, #1
L0008  strb     w8, [x19, #0x3a2]
L0009  mov      x0, xzr
L0010  bl       UISys::get_Mgr@M26000
L0011  cbz      x0, L0020
L0012  adrp     x8, ext_0001
L0013  ldr      x8, [x8, #0xe00]
L0014  mov      w3, #1
L0015  mov      x1, xzr
L0016  mov      w2, wzr
L0017  ldr      x4, [x8]
L0018  ldp      x19, x30, [sp], #0x10
L0019  b        ext_0003
L0020  bl       ext_0004

; 12018  C4Game.UIJumpMgr.<>c::<.ctor>b__3_11
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_0000
L0004  ldrb     w8, [x19, #0x3a7]
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0x888]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x338]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0xeb8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0x8a0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x8a8]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x19, #0x3a7]
L0023  mov      x0, xzr
L0024  bl       UISys::get_Mgr@M26000
L0025  cbz      x0, L0082
L0026  adrp     x8, ext_0001
L0027  ldr      x8, [x8, #0x8a0]
L0028  ldr      x1, [x8]
L0029  bl       ext_0005
L0030  cbz      x0, L0078
L0031  adrp     x22, ext_0004
L0032  ldr      x22, [x22, #0xeb8]
L0033  mov      x0, xzr
L0034  bl       UISys::get_Mgr@M26000
L0035  ldr      x8, [x22]
L0036  mov      x19, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0042
L0039  mov      x0, x8
L0040  bl       ext_0006
L0041  ldr      x8, [x22]
L0042  ldr      x9, [x8, #0xb8]
L0043  ldr      x20, [x9, #0x78]
L0044  cbnz     x20, L0066
L0045  adrp     x23, ext_0001
L0046  adrp     x20, ext_0003
L0047  ldr      w9, [x8, #0xe0]
L0048  ldr      x23, [x23, #0x888]
L0049  ldr      x20, [x20, #0x338]
L0050  cbnz     w9, L0054
L0051  mov      x0, x8
L0052  bl       ext_0006
L0053  ldr      x8, [x22]
L0054  ldr      x8, [x8, #0xb8]
L0055  ldr      x0, [x23]
L0056  ldr      x21, [x8]
L0057  bl       ext_0007
L0058  ldr      x2, [x20]
L0059  mov      x1, x21
L0060  mov      x3, xzr
L0061  mov      x20, x0
L0062  bl       ext_0008
L0063  ldr      x8, [x22]
L0064  ldr      x8, [x8, #0xb8]
L0065  str      x20, [x8, #0x78]
L0066  cbz      x19, L0082
L0067  adrp     x8, ext_0001
L0068  ldr      x8, [x8, #0x8a8]
L0069  mov      x0, x19
L0070  mov      x1, x20
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldr      x4, [x8]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  mov      w2, #1
L0075  mov      w3, wzr
L0076  ldp      x23, x22, [sp], #0x30
L0077  b        ext_0009
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldp      x23, x22, [sp], #0x30
L0081  ret
L0082  bl       ext_0010

; 12019  C4Game.UIJumpMgr.<>c::<.ctor>b__3_133
L0000  ret

; 12020  C4Game.UIJumpMgr.<>c::<.ctor>b__3_12
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_0000
L0004  ldrb     w8, [x19, #0x3a8]
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xe08]
L0008  bl       ext_0002
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x340]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0xeb8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0x8a0]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xe20]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x19, #0x3a8]
L0023  mov      x0, xzr
L0024  bl       UISys::get_Mgr@M26000
L0025  cbz      x0, L0082
L0026  adrp     x8, ext_0005
L0027  ldr      x8, [x8, #0x8a0]
L0028  ldr      x1, [x8]
L0029  bl       ext_0006
L0030  cbz      x0, L0078
L0031  adrp     x22, ext_0004
L0032  ldr      x22, [x22, #0xeb8]
L0033  mov      x0, xzr
L0034  bl       UISys::get_Mgr@M26000
L0035  ldr      x8, [x22]
L0036  mov      x19, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0042
L0039  mov      x0, x8
L0040  bl       ext_0007
L0041  ldr      x8, [x22]
L0042  ldr      x9, [x8, #0xb8]
L0043  ldr      x20, [x9, #0x88]
L0044  cbnz     x20, L0066
L0045  adrp     x23, ext_0001
L0046  adrp     x20, ext_0003
L0047  ldr      w9, [x8, #0xe0]
L0048  ldr      x23, [x23, #0xe08]
L0049  ldr      x20, [x20, #0x340]
L0050  cbnz     w9, L0054
L0051  mov      x0, x8
L0052  bl       ext_0007
L0053  ldr      x8, [x22]
L0054  ldr      x8, [x8, #0xb8]
L0055  ldr      x0, [x23]
L0056  ldr      x21, [x8]
L0057  bl       ext_0008
L0058  ldr      x2, [x20]
L0059  mov      x1, x21
L0060  mov      x3, xzr
L0061  mov      x20, x0
L0062  bl       ext_0009
L0063  ldr      x8, [x22]
L0064  ldr      x8, [x8, #0xb8]
L0065  str      x20, [x8, #0x88]
L0066  cbz      x19, L0082
L0067  adrp     x8, ext_0001
L0068  ldr      x8, [x8, #0xe20]
L0069  mov      x0, x19
L0070  mov      x1, x20
L0071  ldp      x19, x30, [sp, #0x20]
L0072  ldr      x4, [x8]
L0073  ldp      x21, x20, [sp, #0x10]
L0074  mov      w2, #1
L0075  mov      w3, wzr
L0076  ldp      x23, x22, [sp], #0x30
L0077  b        ext_0010
L0078  ldp      x19, x30, [sp, #0x20]
L0079  ldp      x21, x20, [sp, #0x10]
L0080  ldp      x23, x22, [sp], #0x30
L0081  ret
L0082  bl       ext_0011

; 12021  C4Game.UIJumpMgr.<>c::<.ctor>b__3_134
L0000  cbz      x1, L0005
L0001  mov      x0, x1
L0002  mov      w1, #2
L0003  mov      x2, xzr
L0004  b        FaBaoMainUI::ChangeType@M34581
L0005  str      x30, [sp, #-0x10]!
L0006  bl       ext_0000

; 12029  C4Game.UIJumpMgr.<>c::<.ctor>b__3_19
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_0000
L0004  adrp     x22, ext_0001
L0005  ldrb     w8, [x19, #0x3af]
L0006  ldr      x22, [x22, #0xeb8]
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x400]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0004
L0012  ldr      x0, [x0, #0x370]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0xeb8]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0002
L0018  ldr      x0, [x0, #0x410]
L0019  bl       ext_0003
L0020  mov      w8, #1
L0021  strb     w8, [x19, #0x3af]
L0022  mov      x0, xzr
L0023  bl       UISys::get_Mgr@M26000
L0024  ldr      x8, [x22]
L0025  mov      x19, x0
L0026  ldr      w9, [x8, #0xe0]
L0027  cbnz     w9, L0031
L0028  mov      x0, x8
L0029  bl       ext_0005
L0030  ldr      x8, [x22]
L0031  ldr      x9, [x8, #0xb8]
L0032  ldr      x20, [x9, #0xd0]
L0033  cbnz     x20, L0055
L0034  adrp     x23, ext_0002
L0035  adrp     x20, ext_0004
L0036  ldr      w9, [x8, #0xe0]
L0037  ldr      x23, [x23, #0x400]
L0038  ldr      x20, [x20, #0x370]
L0039  cbnz     w9, L0043
L0040  mov      x0, x8
L0041  bl       ext_0005
L0042  ldr      x8, [x22]
L0043  ldr      x8, [x8, #0xb8]
L0044  ldr      x0, [x23]
L0045  ldr      x21, [x8]
L0046  bl       ext_0006
L0047  ldr      x2, [x20]
L0048  mov      x1, x21
L0049  mov      x3, xzr
L0050  mov      x20, x0
L0051  bl       ext_0007
L0052  ldr      x8, [x22]
L0053  ldr      x8, [x8, #0xb8]
L0054  str      x20, [x8, #0xd0]
L0055  cbz      x19, L0067
L0056  adrp     x8, ext_0002
L0057  ldr      x8, [x8, #0x410]
L0058  mov      x0, x19
L0059  mov      x1, x20
L0060  ldp      x19, x30, [sp, #0x20]
L0061  ldr      x4, [x8]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  mov      w2, wzr
L0064  mov      w3, wzr
L0065  ldp      x23, x22, [sp], #0x30
L0066  b        ext_0008
L0067  bl       ext_0009

; 12030  C4Game.UIJumpMgr.<>c::<.ctor>b__3_137
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x3b0]
L0005  ldr      x21, [x21, #0x640]
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x640]
L0010  bl       ext_0002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0x3b0]
L0013  ldr      x0, [x21]
L0014  bl       ext_0003
L0015  cbz      x0, L0029
L0016  mov      w1, #0x3e7d
L0017  movk     w1, #0x132, lsl #16
L0018  mov      x2, xzr
L0019  bl       TextConfigMgr::GetText@M19652
L0020  cbz      x19, L0029
L0021  mov      x2, x0
L0022  mov      x0, x19
L0023  ldp      x19, x30, [sp, #0x10]
L0024  mov      w3, #4
L0025  mov      x1, xzr
L0026  mov      x4, xzr
L0027  ldp      x21, x20, [sp], #0x20
L0028  b        ChatUI::Init@M29596
L0029  bl       ext_0004

; 12031  C4Game.UIJumpMgr.<>c::<.ctor>b__3_20
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  adrp     x19, ext_0000
L0002  ldrb     w8, [x19, #0x3b1]
L0003  tbnz     w8, #0, L0018
L0004  adrp     x0, ext_0001
L0005  ldr      x0, [x0, #0xd78]
L0006  bl       ext_0002
L0007  adrp     x0, ext_0003
L0008  ldr      x0, [x0, #0x5e0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0xd80]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0004
L0014  ldr      x0, [x0, #0x378]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x3b1]
L0018  mov      x0, xzr
L0019  bl       UISys::get_Mgr@M26000
L0020  cbz      x0, L0065
L0021  adrp     x8, ext_0004
L0022  ldr      x8, [x8, #0x378]
L0023  ldr      x1, [x8]
L0024  bl       ext_0005
L0025  cbz      x0, L0028
L0026  ldp      x19, x30, [sp], #0x10
L0027  ret
L0028  adrp     x8, ext_0003
L0029  ldr      x8, [x8, #0x5e0]
L0030  adrp     x19, ext_0001
L0031  ldr      x0, [x8]
L0032  ldr      w8, [x0, #0xe0]
L0033  ldr      x19, [x19, #0xd78]
L0034  cbnz     w8, L0036
L0035  bl       ext_0006
L0036  ldr      x0, [x19]
L0037  bl       ext_0007
L0038  cbz      x0, L0065
L0039  adrp     x10, ext_0001
L0040  ldr      x8, [x0]
L0041  ldr      x10, [x10, #0xd80]
L0042  mov      x19, x0
L0043  ldrh     w9, [x8, #0x12e]
L0044  ldr      x1, [x10]
L0045  cbz      x9, L0054
L0046  ldr      x10, [x8, #0xb0]
L0047  add      x10, x10, #8
L0048  ldur     x11, [x10, #-8]
L0049  cmp      x11, x1
L0050  b.eq     L0058
L0051  subs     x9, x9, #1
L0052  add      x10, x10, #0x10
L0053  b.ne     L0048
L0054  mov      x0, x19
L0055  mov      w2, wzr
L0056  bl       ext_0008
L0057  b        L0061
L0058  ldrsw    x9, [x10]
L0059  add      x8, x8, x9, lsl #4
L0060  add      x0, x8, #0x138
L0061  ldp      x2, x1, [x0]
L0062  mov      x0, x19
L0063  ldp      x19, x30, [sp], #0x10
L0064  br       x2
L0065  bl       ext_0009

; 12032  C4Game.UIJumpMgr.<>c::<.ctor>b__3_21
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x19, #0x3b2]
L0005  ldr      x21, [x21, #0x380]
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_0002
L0009  ldr      x0, [x0, #0x768]
L0010  bl       ext_0003
L0011  adrp     x0, ext_0004
L0012  ldr      x0, [x0, #0x178]
L0013  bl       ext_0003
L0014  adrp     x0, ext_0005
L0015  ldr      x0, [x0, #0xb30]
L0016  bl       ext_0003
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x388]
L0019  bl       ext_0003
L0020  adrp     x0, ext_0001
L0021  ldr      x0, [x0, #0x380]
L0022  bl       ext_0003
L0023  adrp     x0, ext_0002
L0024  ldr      x0, [x0, #0x778]
L0025  bl       ext_0003
L0026  mov      w8, #1
L0027  strb     w8, [x19, #0x3b2]
L0028  ldr      x0, [x21]
L0029  bl       ext_0006
L0030  mov      x1, xzr
L0031  mov      x19, x0
L0032  bl       <>c__DisplayClass3_2::.ctor@M12185
L0033  cbz      x19, L0154
L0034  str      wzr, [x19, #0x10]
L0035  cbz      x20, L0154
L0036  ldr      w8, [x20, #0x18]
L0037  cmp      w8, #1
L0038  b.ls     L0155
L0039  ldr      w9, [x20, #0x24]
L0040  adrp     x8, ext_0004
L0041  adrp     x20, ext_0005
L0042  ldr      x8, [x8, #0x178]
L0043  ldr      x20, [x20, #0xb30]
L0044  cmp      w9, #3
L0045  b.eq     L0084
L0046  cmp      w9, #2
L0047  b.eq     L0067
L0048  cmp      w9, #1
L0049  b.ne     L0123
L0050  ldr      x0, [x8]
L0051  bl       ext_0007
L0052  cbz      x0, L0154
L0053  mov      w1, #0x165
L0054  mov      w2, wzr
L0055  mov      x3, xzr
L0056  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0057  tbz      w0, #0, L0116
L0058  ldr      x0, [x20]
L0059  bl       ext_0008
L0060  cbz      x0, L0154
L0061  mov      w1, #8
L0062  mov      x2, xzr
L0063  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0064  tbz      w0, #0, L0116
L0065  mov      w8, #1
L0066  b        L0100
L0067  ldr      x0, [x8]
L0068  bl       ext_0007
L0069  cbz      x0, L0154
L0070  mov      w1, #0x173
L0071  mov      w2, wzr
L0072  mov      x3, xzr
L0073  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0074  tbz      w0, #0, L0102
L0075  ldr      x0, [x20]
L0076  bl       ext_0008
L0077  cbz      x0, L0154
L0078  mov      w1, #0x29
L0079  mov      x2, xzr
L0080  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0081  tbz      w0, #0, L0102
L0082  mov      w8, #2
L0083  b        L0100
L0084  ldr      x0, [x8]
L0085  bl       ext_0007
L0086  cbz      x0, L0154
L0087  mov      w1, #0x174
L0088  mov      w2, wzr
L0089  mov      x3, xzr
L0090  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0091  tbz      w0, #0, L0109
L0092  ldr      x0, [x20]
L0093  bl       ext_0008
L0094  cbz      x0, L0154
L0095  mov      w1, #0x2a
L0096  mov      x2, xzr
L0097  bl       ActivityDataMgr::IsActivtyOpen@M2701
L0098  tbz      w0, #0, L0109
L0099  mov      w8, #3
L0100  str      w8, [x19, #0x10]
L0101  b        L0125
L0102  mov      x0, xzr
L0103  bl       UISys::get_Mgr@M26000
L0104  cbz      x0, L0154
L0105  mov      w8, #0x1677
L0106  movk     w8, #0x141, lsl #16
L0107  add      w1, w8, #1
L0108  b        L0121
L0109  mov      x0, xzr
L0110  bl       UISys::get_Mgr@M26000
L0111  cbz      x0, L0154
L0112  mov      w8, #0x1677
L0113  movk     w8, #0x141, lsl #16
L0114  add      w1, w8, #2
L0115  b        L0121
L0116  mov      x0, xzr
L0117  bl       UISys::get_Mgr@M26000
L0118  cbz      x0, L0154
L0119  mov      w1, #0x1677
L0120  movk     w1, #0x141, lsl #16
L0121  mov      x2, xzr
L0122  bl       UIManager::ShowTipMsg@M307
L0123  ldr      w8, [x19, #0x10]
L0124  cbz      w8, L0151
L0125  adrp     x20, ext_0002
L0126  adrp     x21, ext_0001
L0127  ldr      x20, [x20, #0x768]
L0128  ldr      x21, [x21, #0x388]
L0129  mov      x0, xzr
L0130  bl       UISys::get_Mgr@M26000
L0131  ldr      x8, [x20]
L0132  mov      x20, x0
L0133  mov      x0, x8
L0134  bl       ext_0006
L0135  ldr      x2, [x21]
L0136  mov      x1, x19
L0137  mov      x3, xzr
L0138  mov      x21, x0
L0139  bl       ext_0009
L0140  cbz      x20, L0154
L0141  adrp     x8, ext_0002
L0142  ldr      x8, [x8, #0x778]
L0143  ldp      x19, x30, [sp, #0x10]
L0144  mov      x0, x20
L0145  mov      x1, x21
L0146  ldr      x4, [x8]
L0147  mov      w2, wzr
L0148  mov      w3, wzr
L0149  ldp      x21, x20, [sp], #0x20
L0150  b        ext_0010
L0151  ldp      x19, x30, [sp, #0x10]
L0152  ldp      x21, x20, [sp], #0x20
L0153  ret
L0154  bl       ext_0011
L0155  bl       ext_0012

; 12038  C4Game.UIJumpMgr.<>c::<.ctor>b__3_26
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x19, ext_0001
L0004  ldrb     w8, [x20, #0x3b7]
L0005  ldr      x19, [x19, #0x5e0]
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0x9d0]
L0009  bl       ext_0002
L0010  adrp     x0, ext_0001
L0011  ldr      x0, [x0, #0x5e0]
L0012  bl       ext_0002
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0x9d8]
L0015  bl       ext_0002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x3b7]
L0018  ldr      x0, [x19]
L0019  adrp     x19, ext_0001
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x19, [x19, #0x9d0]
L0022  cbnz     w8, L0024
L0023  bl       ext_0003
L0024  ldr      x0, [x19]
L0025  bl       ext_0004
L0026  cbz      x0, L0056
L0027  adrp     x10, ext_0001
L0028  ldr      x8, [x0]
L0029  ldr      x10, [x10, #0x9d8]
L0030  mov      x19, x0
L0031  ldrh     w9, [x8, #0x12e]
L0032  ldr      x1, [x10]
L0033  cbz      x9, L0042
L0034  ldr      x10, [x8, #0xb0]
L0035  add      x10, x10, #8
L0036  ldur     x11, [x10, #-8]
L0037  cmp      x11, x1
L0038  b.eq     L0046
L0039  subs     x9, x9, #1
L0040  add      x10, x10, #0x10
L0041  b.ne     L0036
L0042  mov      w2, #0x26
L0043  mov      x0, x19
L0044  bl       ext_0005
L0045  b        L0050
L0046  ldr      w9, [x10]
L0047  add      w9, w9, #0x26
L0048  add      x8, x8, w9, sxtw #4
L0049  add      x0, x8, #0x138
L0050  ldp      x3, x2, [x0]
L0051  mov      x0, x19
L0052  ldp      x19, x30, [sp, #0x10]
L0053  mov      w1, #7
L0054  ldr      x20, [sp], #0x20
L0055  br       x3
L0056  bl       ext_0006

; 12044  C4Game.UIJumpMgr.<>c::<.ctor>b__3_31
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x21, ext_0001
L0004  adrp     x20, ext_0002
L0005  ldrb     w8, [x19, #0x3bc]
L0006  ldr      x21, [x21, #0x3d8]
L0007  ldr      x20, [x20, #0x178]
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_0003
L0010  ldr      x0, [x0, #0x18]
L0011  bl       ext_0004
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0x178]
L0014  bl       ext_0004
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xea0]
L0017  bl       ext_0004
L0018  adrp     x0, ext_0005
L0019  ldr      x0, [x0, #0xea8]
L0020  bl       ext_0004
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0x140]
L0023  bl       ext_0004
L0024  adrp     x0, ext_0001
L0025  ldr      x0, [x0, #0x3e0]
L0026  bl       ext_0004
L0027  adrp     x0, ext_0001
L0028  ldr      x0, [x0, #0x3d8]
L0029  bl       ext_0004
L0030  adrp     x0, ext_0003
L0031  ldr      x0, [x0, #0x28]
L0032  bl       ext_0004
L0033  mov      w8, #1
L0034  strb     w8, [x19, #0x3bc]
L0035  ldr      x0, [x21]
L0036  bl       ext_0007
L0037  mov      x1, xzr
L0038  mov      x19, x0
L0039  bl       <>c__DisplayClass3_3::.ctor@M12187
L0040  ldr      x0, [x20]
L0041  bl       ext_0008
L0042  cbz      x0, L0107
L0043  mov      w1, #9
L0044  mov      w2, #1
L0045  mov      x3, xzr
L0046  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0047  tbz      w0, #0, L0104
L0048  adrp     x21, ext_0006
L0049  ldr      x21, [x21, #0x140]
L0050  ldr      x0, [x21]
L0051  bl       ext_0009
L0052  cbz      x0, L0107
L0053  mov      w1, wzr
L0054  mov      w2, wzr
L0055  mov      x3, xzr
L0056  bl       FaBaoNewConfigMgr::GetFaBaoBaseConfigListByProfession@M4903
L0057  cbz      x0, L0104
L0058  mov      x20, x0
L0059  ldr      x0, [x21]
L0060  bl       ext_0009
L0061  cbz      x0, L0107
L0062  mov      x1, x20
L0063  mov      x2, xzr
L0064  bl       FaBaoNewConfigMgr::SortFaBao@M4900
L0065  cbz      x0, L0104
L0066  ldr      w8, [x0, #0x18]
L0067  cmp      w8, #1
L0068  b.lt     L0104
L0069  adrp     x8, ext_0005
L0070  ldr      x8, [x8, #0xea8]
L0071  mov      w1, wzr
L0072  ldr      x2, [x8]
L0073  bl       ext_0010
L0074  cbz      x0, L0107
L0075  cbz      x19, L0107
L0076  ldr      w8, [x0, #0x10]
L0077  adrp     x20, ext_0003
L0078  adrp     x21, ext_0001
L0079  ldr      x20, [x20, #0x18]
L0080  ldr      x21, [x21, #0x3e0]
L0081  mov      x0, xzr
L0082  str      w8, [x19, #0x10]
L0083  bl       UISys::get_Mgr@M26000
L0084  ldr      x8, [x20]
L0085  mov      x20, x0
L0086  mov      x0, x8
L0087  bl       ext_0007
L0088  ldr      x2, [x21]
L0089  mov      x1, x19
L0090  mov      x3, xzr
L0091  mov      x21, x0
L0092  bl       ext_0011
L0093  cbz      x20, L0107
L0094  adrp     x8, ext_0003
L0095  ldr      x8, [x8, #0x28]
L0096  ldp      x19, x30, [sp, #0x10]
L0097  mov      w3, #1
L0098  mov      x0, x20
L0099  ldr      x4, [x8]
L0100  mov      x1, x21
L0101  mov      w2, wzr
L0102  ldp      x21, x20, [sp], #0x20
L0103  b        ext_0012
L0104  ldp      x19, x30, [sp, #0x10]
L0105  ldp      x21, x20, [sp], #0x20
L0106  ret
L0107  bl       ext_0013
