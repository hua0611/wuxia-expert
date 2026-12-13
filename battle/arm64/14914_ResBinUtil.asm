; 100604  ResBinUtil::Make64Key(key1, key2)
L0000  mov      w8, w1
L0001  bfi      x8, x0, #0x20, #0x20
L0002  mov      x0, x8
L0003  ret

; 100605  ResBinUtil::Make64Key(key1, key2)
L0000  mov      w8, w1
L0001  bfi      x8, x0, #0x20, #0x20
L0002  mov      x0, x8
L0003  ret

; 100606  ResBinUtil::Make64Key(key1, key2, key3)
L0000  lsl      x8, x1, #0x30
L0001  orr      x8, x8, x0, lsl #32
L0002  mov      w9, w2
L0003  orr      x0, x8, x9
L0004  ret

; 100607  ResBinUtil::MakeStringKey(key1, key2, key3)
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  stp      w1, w0, [sp, #0x18]
L0005  str      w2, [sp, #0xc]
L0006  adrp     x20, ext_00023
L0007  ldrb     w8, [x19, #0x7c6]
L0008  ldr      x20, [x20, #0xa68]
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xa68]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00371
L0014  ldr      x0, [x0, #0x830]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x7c6]
L0018  ldr      x0, [x20]
L0019  mov      w1, #5
L0020  bl       ext_00007
L0021  mov      x19, x0
L0022  add      x0, sp, #0x1c
L0023  mov      x1, xzr
L0024  bl       ext_00066
L0025  cbz      x19, L0061
L0026  ldr      w8, [x19, #0x18]
L0027  cbz      w8, L0060
L0028  cmp      w8, #1
L0029  str      x0, [x19, #0x20]
L0030  b.eq     L0060
L0031  adrp     x20, ext_00371
L0032  ldr      x20, [x20, #0x830]
L0033  add      x0, sp, #0x18
L0034  mov      x1, xzr
L0035  ldr      x8, [x20]
L0036  str      x8, [x19, #0x28]
L0037  bl       ext_00066
L0038  ldr      w8, [x19, #0x18]
L0039  cmp      w8, #2
L0040  b.ls     L0060
L0041  cmp      w8, #3
L0042  str      x0, [x19, #0x30]
L0043  b.eq     L0060
L0044  ldr      x8, [x20]
L0045  add      x0, sp, #0xc
L0046  mov      x1, xzr
L0047  str      x8, [x19, #0x38]
L0048  bl       ext_00066
L0049  ldr      w8, [x19, #0x18]
L0050  cmp      w8, #4
L0051  b.ls     L0060
L0052  str      x0, [x19, #0x40]
L0053  mov      x0, x19
L0054  mov      x1, xzr
L0055  bl       ext_00272
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldr      x20, [sp, #0x10]
L0058  add      sp, sp, #0x30
L0059  ret
L0060  bl       ext_00012
L0061  bl       ext_00011

; 100608  ResBinUtil::MakeStringKey(key1, key2, key3)
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  stp      w1, w0, [sp, #0x18]
L0005  str      w2, [sp, #0xc]
L0006  adrp     x20, ext_00023
L0007  ldrb     w8, [x19, #0x7c7]
L0008  ldr      x20, [x20, #0xa68]
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xa68]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00371
L0014  ldr      x0, [x0, #0x830]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x19, #0x7c7]
L0018  ldr      x0, [x20]
L0019  mov      w1, #5
L0020  bl       ext_00007
L0021  mov      x19, x0
L0022  add      x0, sp, #0x1c
L0023  mov      x1, xzr
L0024  bl       ext_00271
L0025  cbz      x19, L0061
L0026  ldr      w8, [x19, #0x18]
L0027  cbz      w8, L0060
L0028  cmp      w8, #1
L0029  str      x0, [x19, #0x20]
L0030  b.eq     L0060
L0031  adrp     x20, ext_00371
L0032  ldr      x20, [x20, #0x830]
L0033  add      x0, sp, #0x18
L0034  mov      x1, xzr
L0035  ldr      x8, [x20]
L0036  str      x8, [x19, #0x28]
L0037  bl       ext_00271
L0038  ldr      w8, [x19, #0x18]
L0039  cmp      w8, #2
L0040  b.ls     L0060
L0041  cmp      w8, #3
L0042  str      x0, [x19, #0x30]
L0043  b.eq     L0060
L0044  ldr      x8, [x20]
L0045  add      x0, sp, #0xc
L0046  mov      x1, xzr
L0047  str      x8, [x19, #0x38]
L0048  bl       ext_00271
L0049  ldr      w8, [x19, #0x18]
L0050  cmp      w8, #4
L0051  b.ls     L0060
L0052  str      x0, [x19, #0x40]
L0053  mov      x0, x19
L0054  mov      x1, xzr
L0055  bl       ext_00272
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldr      x20, [sp, #0x10]
L0058  add      sp, sp, #0x30
L0059  ret
L0060  bl       ext_00012
L0061  bl       ext_00011

; 100615  ResBinUtil::ParseHead(readBuf)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x7c8]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00137
L0007  ldr      x0, [x0, #0x460]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x7c8]
L0011  cbz      x19, L0054
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       ext_00372
L0015  cmp      w0, #0x14
L0016  b.lt     L0050
L0017  adrp     x8, ext_00137
L0018  ldr      x8, [x8, #0x460]
L0019  ldr      x0, [x8]
L0020  bl       ext_00004
L0021  mov      x1, xzr
L0022  mov      x20, x0
L0023  bl       ext_00015
L0024  cbz      x20, L0054
L0025  add      x1, x20, #0x10
L0026  mov      x0, x19
L0027  mov      x2, xzr
L0028  bl       ext_00373
L0029  add      x1, x20, #0x14
L0030  mov      x0, x19
L0031  mov      x2, xzr
L0032  bl       ext_00373
L0033  add      x1, x20, #0x18
L0034  mov      x0, x19
L0035  mov      x2, xzr
L0036  bl       ext_00373
L0037  add      x1, x20, #0x1c
L0038  mov      x0, x19
L0039  mov      x2, xzr
L0040  bl       ext_00373
L0041  add      x1, x20, #0x20
L0042  mov      x0, x19
L0043  mov      x2, xzr
L0044  bl       ext_00373
L0045  ldr      w8, [x20, #0x10]
L0046  mov      w9, #0x2def
L0047  cmp      w8, w9
L0048  csel     x0, x20, xzr, eq
L0049  b        L0051
L0050  mov      x0, xzr
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldr      x20, [sp], #0x20
L0053  ret
L0054  bl       ext_00011

; 100616  ResBinUtil::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x19, ext_00137
L0005  adrp     x20, ext_00018
L0006  ldrb     w8, [x21, #0x7c9]
L0007  ldr      x19, [x19, #0x468]
L0008  ldr      x20, [x20, #0xe08]
L0009  tbnz     w8, #0, L0027
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x470]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x478]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x480]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00018
L0020  ldr      x0, [x0, #0xe08]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x468]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x21, #0x7c9]
L0027  ldr      x0, [x20]
L0028  adrp     x20, ext_00137
L0029  adrp     x22, ext_00137
L0030  adrp     x21, ext_00137
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x19, [x19]
L0033  ldr      x20, [x20, #0x480]
L0034  ldr      x22, [x22, #0x478]
L0035  ldr      x21, [x21, #0x470]
L0036  cbnz     w8, L0038
L0037  bl       ext_00016
L0038  mov      x0, x19
L0039  mov      x1, xzr
L0040  bl       ext_00304
L0041  ldr      x8, [x20]
L0042  ldr      x8, [x8, #0xb8]
L0043  str      x0, [x8]
L0044  ldr      x8, [x20]
L0045  ldr      x8, [x8, #0xb8]
L0046  str      xzr, [x8, #8]
L0047  str      wzr, [x8, #0x10]
L0048  ldr      x0, [x22]
L0049  bl       ext_00004
L0050  ldr      x1, [x21]
L0051  mov      x19, x0
L0052  bl       ext_00374
L0053  ldr      x8, [x20]
L0054  ldr      x8, [x8, #0xb8]
L0055  str      x19, [x8, #0x18]
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  ldr      x22, [sp], #0x30
L0059  ret
