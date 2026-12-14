; 36668  C4Game.TotalSignInStateItem::OnClickBoxBtn
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xcd8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xbb8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcd8]
L0011  ldr      x8, [x19, #0xb0]
L0012  cbz      x8, L0024
L0013  adrp     x8, ext_0001
L0014  ldr      x8, [x8, #0xbb8]
L0015  ldr      x0, [x8]
L0016  bl       ext_0003
L0017  cbz      x0, L0031
L0018  mov      x1, xzr
L0019  bl       WelfareDataMgr::IsSignInEnd@M14208
L0020  tbnz     w0, #0, L0024
L0021  mov      x0, x19
L0022  bl       TotalSignInStateItem::SendSignInReq@M36671
L0023  tbz      w0, #0, L0027
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x20, [sp], #0x20
L0026  ret
L0027  mov      x0, x19
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldr      x20, [sp], #0x20
L0030  b        TotalSignInStateItem::ShowItemTip@M36672
L0031  bl       ext_0004

; 36671  C4Game.TotalSignInStateItem::SendSignInReq
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  ldrb     w8, [x20, #0xcd9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_0001
L0007  ldr      x0, [x0, #0xae8]
L0008  bl       ext_0002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xcd9]
L0011  ldr      x8, [x19, #0xb0]
L0012  cbz      x8, L0028
L0013  ldrb     w8, [x8, #0x12]
L0014  cmp      w8, #2
L0015  b.ne     L0028
L0016  adrp     x8, ext_0001
L0017  ldr      x8, [x8, #0xae8]
L0018  ldr      x0, [x8]
L0019  bl       ext_0003
L0020  ldr      x8, [x19, #0xb0]
L0021  cbz      x8, L0032
L0022  cbz      x0, L0032
L0023  ldrsh    w1, [x8, #0x10]
L0024  mov      x2, xzr
L0025  bl       WelfareNetMgr::SignInTotalReq@M14576
L0026  mov      w0, #1
L0027  b        L0029
L0028  mov      w0, wzr
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  ret
L0032  bl       ext_0004
