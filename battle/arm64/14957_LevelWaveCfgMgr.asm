; 100822  LevelWaveCfgMgr::.ctor()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x24, ext_00191
L0006  adrp     x20, ext_00191
L0007  adrp     x21, ext_00191
L0008  adrp     x23, ext_00191
L0009  ldrb     w8, [x22, #0x827]
L0010  ldr      x24, [x24, #0x88]
L0011  ldr      x20, [x20, #0x90]
L0012  ldr      x21, [x21, #0x98]
L0013  ldr      x23, [x23, #0xa0]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0042
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xa8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0x98]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xb0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xb8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0x90]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0x88]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0xc0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0xa0]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x22, #0x827]
L0042  ldr      x0, [x24]
L0043  bl       ext_00004
L0044  ldr      x1, [x20]
L0045  mov      x20, x0
L0046  bl       ext_00415
L0047  str      x20, [x19, #0x10]
L0048  ldr      x1, [x21]
L0049  mov      x0, x19
L0050  bl       ext_00416
L0051  ldr      x0, [x23]
L0052  ldr      x20, [x19, #0x10]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0057
L0055  bl       ext_00016
L0056  ldr      x0, [x23]
L0057  ldr      x8, [x0, #0xb8]
L0058  ldr      x21, [x8, #8]
L0059  cbnz     x21, L0080
L0060  adrp     x24, ext_00191
L0061  adrp     x21, ext_00191
L0062  ldr      w8, [x0, #0xe0]
L0063  ldr      x24, [x24, #0xb0]
L0064  ldr      x21, [x21, #0xc0]
L0065  cbnz     w8, L0068
L0066  bl       ext_00016
L0067  ldr      x0, [x23]
L0068  ldr      x8, [x0, #0xb8]
L0069  ldr      x0, [x24]
L0070  ldr      x22, [x8]
L0071  bl       ext_00004
L0072  ldr      x2, [x21]
L0073  mov      x1, x22
L0074  mov      x3, xzr
L0075  mov      x21, x0
L0076  bl       ext_00376
L0077  ldr      x8, [x23]
L0078  ldr      x8, [x8, #0xb8]
L0079  str      x21, [x8, #8]
L0080  cbz      x20, L0097
L0081  adrp     x8, ext_00191
L0082  ldr      x8, [x8, #0xb8]
L0083  adrp     x22, ext_00191
L0084  mov      w2, #1
L0085  mov      x0, x20
L0086  ldr      x3, [x8]
L0087  ldr      x22, [x22, #0xa8]
L0088  mov      x1, x21
L0089  bl       ext_00417
L0090  ldr      x1, [x22]
L0091  mov      x0, x19
L0092  ldp      x19, x30, [sp, #0x30]
L0093  ldp      x21, x20, [sp, #0x20]
L0094  ldp      x23, x22, [sp, #0x10]
L0095  ldr      x24, [sp], #0x40
L0096  b        ext_00418
L0097  bl       ext_00011

; 100823  LevelWaveCfgMgr::GetLevelWaves(levelID)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x828]
L0005  mov      w19, w1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xc8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xd0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x828]
L0019  stp      xzr, xzr, [sp]
L0020  ldr      x0, [x20, #0x10]
L0021  cbz      x0, L0051
L0022  adrp     x8, ext_00191
L0023  ldr      x8, [x8, #0xd0]
L0024  add      x2, sp, #8
L0025  mov      w1, w19
L0026  ldr      x3, [x8]
L0027  bl       ext_00419
L0028  tbz      w0, #0, L0046
L0029  ldr      x0, [sp, #8]
L0030  cbz      x0, L0051
L0031  adrp     x8, ext_00191
L0032  ldr      x8, [x8, #0xd8]
L0033  ldr      x1, [x8]
L0034  bl       ext_00378
L0035  cbz      x0, L0051
L0036  adrp     x8, ext_00191
L0037  ldr      x8, [x8, #0xc8]
L0038  mov      x2, sp
L0039  mov      w1, w19
L0040  ldr      x3, [x8]
L0041  bl       ext_00032
L0042  ldr      x8, [sp]
L0043  tst      w0, #1
L0044  csel     x0, x8, xzr, ne
L0045  b        L0047
L0046  mov      x0, xzr
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  add      sp, sp, #0x30
L0050  ret
L0051  bl       ext_00011
