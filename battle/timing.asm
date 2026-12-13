; Build 47. Selected instructions only. L numbers start at method entry.

; BattleCoreSys::InitBattle entry 0x2600dc4
L0010  mov      x24, x6
L0011  mov      x23, x5
L0012  mov      x20, x4
L0013  mov      w21, w3
L0014  mov      x25, x2
L0015  mov      x22, x1
L0016  mov      x19, x0

; BattleCoreSys::InitBattle entry 0x2600dc4
L0074  cbz      x20, #0x2600f00
L0075  ldrb     w8, [x20, #0x20]
L0076  cmp      w8, #0
L0077  cset     w28, ne
L0078  b        #0x2600f18
L0079  cbz      x23, #0x2600f14
L0080  ldr      w8, [x23, #0x24]
L0081  cmp      w8, #0x10
L0082  cset     w28, lt
L0083  b        #0x2600f18
L0084  mov      w28, wzr
L0085  adrp     x29, #0x42ab000
L0086  adrp     x26, #0x3f02000
L0087  ldrb     w8, [x29, #0x163]
L0088  ldr      x26, [x26, #0x438]
L0089  tbnz     w8, #0, #0x2600f40
L0090  adrp     x0, #0x3f02000
L0091  ldr      x0, [x0, #0x438]
L0092  bl       #0x1903d70
L0093  mov      w8, #1
L0094  strb     w8, [x29, #0x163]
L0095  ldr      x8, [x26]
L0096  cmp      w28, #0
L0097  mov      w9, #0x1e
L0098  mov      w10, #0xf
L0099  ldr      x8, [x8, #0xb8]
L0100  csel     w0, w10, w9, ne
L0101  fmov     s0, #1.00000000
L0102  scvtf    s1, w0
L0103  fdiv     s0, s0, s1
L0104  str      w0, [x8, #8]
L0105  str      s0, [x8, #0xc]
L0106  cbz      x25, #0x2601264
L0107  ldr      w1, [x25, #0x10]
L0108  ldrb     w2, [x25, #0x14]
L0109  mov      x3, xzr
L0110  bl       #0x1b92cfc

; FP::.cctor entry 0x1c7b6c4
L0016  ldr      x8, [x20]
L0017  adrp     x10, #0xc18000
L0018  adrp     x9, #0xc18000
L0019  ldr      q1, [x10, #0xa90]
L0020  adrp     x10, #0xc18000
L0021  ldr      q0, [x9, #0xea0]
L0022  ldr      x9, [x8, #0xb8]
L0023  ldr      q2, [x10, #0xb30]
L0024  mov      x1, #0xa00000000
L0025  stp      q0, q1, [x9]
L0026  str      q2, [x9, #0x20]
L0027  str      xzr, [x9, #0x30]
L0028  ldr      x8, [x8, #0xb8]
L0029  adrp     x9, #0xc18000
L0030  ldr      q0, [x9, #0xeb0]
L0031  mov      x9, #-0x8000000000000000
L0032  ldr      x0, [x8, #0x18]
L0033  str      x9, [x8, #0x48]
L0034  stur     q0, [x8, #0x38]
L0035  bl       #0x1c7a1e8
L0036  ldr      x8, [x20]
L0037  mov      x1, #0x6400000000
L0038  ldr      x9, [x8, #0xb8]
L0039  str      x0, [x9, #0x50]
L0040  ldr      x8, [x8, #0xb8]
L0041  ldr      x0, [x8, #0x18]
L0042  bl       #0x1c7a1e8
L0043  ldr      x8, [x20]
L0044  mov      x1, #0x3e800000000
L0045  ldr      x9, [x8, #0xb8]
L0046  str      x0, [x9, #0x58]
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x0, [x8, #0x18]
L0049  bl       #0x1c7a1e8
L0050  ldr      x8, [x20]
L0051  mov      x1, #0x271000000000
L0052  ldr      x9, [x8, #0xb8]
L0053  str      x0, [x9, #0x60]
L0054  ldr      x8, [x8, #0xb8]
L0055  ldr      x0, [x8, #0x18]
L0056  bl       #0x1c7a1e8
L0057  ldr      x8, [x20]
L0058  mov      x1, #0x86a000000000
L0059  movk     x1, #1, lsl #48
L0060  ldr      x9, [x8, #0xb8]

; FP division helper entry 0x1c7a24c
L0019  cneg     x23, x19, mi
L0020  cmp      x20, #0
L0021  cneg     x22, x20, mi
L0022  mov      w24, #0x21
L0023  tst      x22, #0xf
L0024  b.ne     #0x1c7a2d0
L0025  mov      x8, x22
L0026  sub      w24, w24, #4
L0027  cmp      w24, #4
L0028  lsr      x22, x8, #4
L0029  b.lo     #0x1c7a2d0
L0030  and      x9, x8, #0xf0
L0031  mov      x8, x22
L0032  cbz      x9, #0x1c7a2b4
L0033  mov      x8, xzr
L0034  tbnz     w24, #0x1f, #0x1c7a37c
L0035  cbz      x23, #0x1c7a37c
L0036  mov      x25, xzr
L0037  mov      x26, #-1
L0038  ldr      x0, [x21]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, #0x1c7a2f4
L0041  bl       #0x1903ea4
L0042  lsr      x8, x23, #0x3c
L0043  cbz      x8, #0x1c7a30c
L0044  mov      w8, wzr
L0045  mov      x9, x23
L0046  tbz      x9, #0x3f, #0x1c7a328
L0047  b        #0x1c7a334
L0048  mov      x10, x23
L0049  lsl      x9, x10, #4
L0050  ubfx     x11, x10, #0x38, #4
L0051  add      w8, w8, #4
L0052  mov      x10, x9
L0053  cbz      x11, #0x1c7a310
L0054  tbnz     x9, #0x3f, #0x1c7a334
L0055  lsl      x9, x9, #1
L0056  add      w8, w8, #1
L0057  tbz      x9, #0x3f, #0x1c7a328
L0058  cmp      w8, w24
L0059  csel     w9, w24, w8, gt
L0060  lsl      x8, x23, x9
L0061  sub      w10, w24, w9
L0062  udiv     x9, x8, x22
L0063  lsr      x11, x26, x10
L0064  bics     xzr, x9, x11
L0065  b.ne     #0x1c7a3ac
L0066  and      w11, w10, #0x3f
L0067  lsl      x11, x9, x11
L0068  subs     w24, w10, #1
L0069  add      x25, x11, x25
L0070  b.mi     #0x1c7a374
L0071  msub     x8, x9, x22, x8
L0072  lsl      x23, x8, #1
L0073  cbnz     x23, #0x1c7a2e4
L0074  add      x8, x25, #1
L0075  lsr      x8, x8, #1
L0076  eor      x9, x20, x19
L0077  cmp      x9, #0
L0078  cneg     x0, x8, lt
L0079  b        #0x1c7a404

; FP::AsLong entry 0x1c7b388
L0018  asr      x0, x19, #0x20
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldp      x21, x20, [sp], #0x20
L0021  ret
; 0xc18ea0 = (1, 9223372036854775806)
; 0xc18a90 = (-9223372036854775806, 4294967296)
; 0xc18b30 = (42949672960, 2147483648)
