; 35907  C4Game.GameMainUIController::RegUIMessage
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x20, ext_0000
L0007  adrp     x22, ext_0001
L0008  ldrb     w8, [x20, #0xaea]
L0009  ldr      x22, [x22, #0x7d0]
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0053
L0012  adrp     x0, ext_0002
L0013  ldr      x0, [x0, #0xe90]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0002
L0016  ldr      x0, [x0, #0xe98]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0002
L0019  ldr      x0, [x0, #0xea0]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0004
L0022  ldr      x0, [x0, #0xb28]
L0023  bl       ext_0003
L0024  adrp     x0, ext_0002
L0025  ldr      x0, [x0, #0xea8]
L0026  bl       ext_0003
L0027  adrp     x0, ext_0002
L0028  ldr      x0, [x0, #0xeb0]
L0029  bl       ext_0003
L0030  adrp     x0, ext_0002
L0031  ldr      x0, [x0, #0xeb8]
L0032  bl       ext_0003
L0033  adrp     x0, ext_0005
L0034  ldr      x0, [x0, #0x5e0]
L0035  bl       ext_0003
L0036  adrp     x0, ext_0002
L0037  ldr      x0, [x0, #0xec0]
L0038  bl       ext_0003
L0039  adrp     x0, ext_0002
L0040  ldr      x0, [x0, #0xec8]
L0041  bl       ext_0003
L0042  adrp     x0, ext_0002
L0043  ldr      x0, [x0, #0xed0]
L0044  bl       ext_0003
L0045  adrp     x0, ext_0002
L0046  ldr      x0, [x0, #0xed8]
L0047  bl       ext_0003
L0048  adrp     x0, ext_0001
L0049  ldr      x0, [x0, #0x7d0]
L0050  bl       ext_0003
L0051  mov      w8, #1
L0052  strb     w8, [x20, #0xaea]
L0053  ldr      x0, [x22]
L0054  adrp     x26, ext_0002
L0055  adrp     x21, ext_0002
L0056  adrp     x24, ext_0005
L0057  ldr      w8, [x0, #0xe0]
L0058  ldr      x26, [x26, #0xe98]
L0059  ldr      x21, [x21, #0xed0]
L0060  ldr      x24, [x24, #0x5e0]
L0061  cbnz     w8, L0064
L0062  bl       ext_0006
L0063  ldr      x0, [x22]
L0064  adrp     x25, ext_0002
L0065  adrp     x23, ext_0004
L0066  adrp     x29, ext_0002
L0067  ldr      x25, [x25, #0xea8]
L0068  ldr      x23, [x23, #0xb28]
L0069  ldr      x29, [x29, #0xec0]
L0070  ldr      x8, [x0, #0xb8]
L0071  adrp     x28, ext_0002
L0072  adrp     x27, ext_0002
L0073  ldr      x28, [x28, #0xea0]
L0074  ldr      x27, [x27, #0xed8]
L0075  ldr      x0, [x26]
L0076  adrp     x26, ext_0002
L0077  ldr      w20, [x8, #0x20]
L0078  ldr      x26, [x26, #0xe90]
L0079  bl       ext_0007
L0080  ldr      x2, [x21]
L0081  mov      x1, x19
L0082  mov      x3, xzr
L0083  mov      x21, x0
L0084  bl       ext_0008
L0085  ldr      x0, [x24]
L0086  ldr      w8, [x0, #0xe0]
L0087  cbnz     w8, L0089
L0088  bl       ext_0006
L0089  ldr      x2, [x25]
L0090  mov      w0, w20
L0091  mov      x1, x21
L0092  bl       ext_0009
L0093  ldr      x8, [x22]
L0094  ldr      x0, [x23]
L0095  ldr      x8, [x8, #0xb8]
L0096  ldr      w20, [x8, #0x24]
L0097  bl       ext_0007
L0098  ldr      x2, [x29]
L0099  mov      x1, x19
L0100  mov      x3, xzr
L0101  mov      x21, x0
L0102  bl       ext_0010
L0103  mov      w0, w20
L0104  mov      x1, x21
L0105  mov      x2, xzr
L0106  bl       GameEvent::AddListener@M15992
L0107  ldr      x8, [x22]
L0108  ldr      x0, [x28]
L0109  ldr      x8, [x8, #0xb8]
L0110  ldr      w20, [x8, #0x70]
L0111  bl       ext_0007
L0112  ldr      x2, [x27]
L0113  mov      x1, x19
L0114  mov      x3, xzr
L0115  mov      x21, x0
L0116  bl       ext_0011
L0117  adrp     x8, ext_0002
L0118  ldr      x8, [x8, #0xeb8]
L0119  mov      w0, w20
L0120  mov      x1, x21
L0121  ldr      x2, [x8]
L0122  bl       ext_0012
L0123  ldr      x8, [x22]
L0124  ldr      x0, [x26]
L0125  ldr      x8, [x8, #0xb8]
L0126  ldr      w20, [x8, #0xfc]
L0127  bl       ext_0007
L0128  adrp     x8, ext_0002
L0129  ldr      x8, [x8, #0xec8]
L0130  mov      x1, x19
L0131  mov      x3, xzr
L0132  mov      x21, x0
L0133  ldr      x2, [x8]
L0134  bl       ext_0013
L0135  adrp     x8, ext_0002
L0136  ldr      x8, [x8, #0xeb0]
L0137  mov      w0, w20
L0138  mov      x1, x21
L0139  ldp      x29, x30, [sp, #0x50]
L0140  ldr      x2, [x8]
L0141  ldp      x20, x19, [sp, #0x40]
L0142  ldp      x22, x21, [sp, #0x30]
L0143  ldp      x24, x23, [sp, #0x20]
L0144  ldp      x26, x25, [sp, #0x10]
L0145  ldp      x28, x27, [sp], #0x60
L0146  b        ext_0014

; 35909  C4Game.GameMainUIController::ShowGameMainUI
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0xaec]
L0006  ldr      x21, [x21, #0xee8]
L0007  mov      x19, x1
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_0001
L0010  ldr      x0, [x0, #0xef0]
L0011  bl       ext_0002
L0012  adrp     x0, ext_0001
L0013  ldr      x0, [x0, #0xef8]
L0014  bl       ext_0002
L0015  adrp     x0, ext_0001
L0016  ldr      x0, [x0, #0xee8]
L0017  bl       ext_0002
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0xf00]
L0020  bl       ext_0002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xaec]
L0023  ldr      x0, [x21]
L0024  bl       ext_0003
L0025  mov      x1, xzr
L0026  mov      x20, x0
L0027  bl       ext_0004
L0028  cbz      x20, L0057
L0029  adrp     x21, ext_0001
L0030  adrp     x22, ext_0001
L0031  ldr      x21, [x21, #0xef0]
L0032  ldr      x22, [x22, #0xef8]
L0033  mov      x0, xzr
L0034  str      x19, [x20, #0x10]
L0035  bl       UISys::get_Mgr@M26000
L0036  ldr      x8, [x21]
L0037  mov      x19, x0
L0038  mov      x0, x8
L0039  bl       ext_0003
L0040  ldr      x2, [x22]
L0041  mov      x1, x20
L0042  mov      x3, xzr
L0043  mov      x21, x0
L0044  bl       ext_0005
L0045  cbz      x19, L0057
L0046  adrp     x8, ext_0001
L0047  ldr      x8, [x8, #0xf00]
L0048  mov      x0, x19
L0049  mov      x1, x21
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldr      x4, [x8]
L0052  ldp      x21, x20, [sp, #0x10]
L0053  mov      w2, wzr
L0054  mov      w3, wzr
L0055  ldr      x22, [sp], #0x30
L0056  b        ext_0006
L0057  bl       ext_0007
