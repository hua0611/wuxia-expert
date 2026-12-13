; 102002  LevelBronHelp::.ctor(logic)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00202
L0005  adrp     x21, ext_00202
L0006  ldrb     w8, [x22, #0xa95]
L0007  ldr      x23, [x23, #0xb08]
L0008  ldr      x21, [x21, #0xb10]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xb10]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0xb08]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xa95]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_00293
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  str      x21, [x20, #0x20]
L0028  bl       ext_00015
L0029  str      x19, [x20, #0x10]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret

; 102003  LevelBronHelp::Init(bornAreaCfg, monsterNum)
L0000  sub      sp, sp, #0x50
L0001  str      x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0xa96]
L0006  mov      x21, x2
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xb18]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0xa96]
L0018  ldr      x8, [x19, #0x20]
L0019  str      x21, [x19, #0x28]
L0020  str      x20, [x19, #0x18]
L0021  cbz      x8, L0072
L0022  ldr      w9, [x8, #0x1c]
L0023  add      w9, w9, #1
L0024  stp      wzr, w9, [x8, #0x18]
L0025  cbz      x20, L0072
L0026  ldrb     w8, [x20, #0x14]
L0027  str      wzr, [x19, #0x50]
L0028  str      w8, [x19, #0x30]
L0029  ldr      x8, [x20, #0x18]
L0030  cbz      x8, L0072
L0031  adrp     x9, ext_00001
L0032  ldr      x9, [x9, #0x698]
L0033  ldr      x20, [x8, #0x10]
L0034  ldr      x0, [x9]
L0035  ldr      w9, [x0, #0xe0]
L0036  cbnz     w9, L0038
L0037  bl       ext_00016
L0038  mov      w0, wzr
L0039  mov      x1, xzr
L0040  bl       FP::op_Implicit
L0041  ldr      x8, [x19, #0x18]
L0042  cbz      x8, L0072
L0043  ldr      x8, [x8, #0x18]
L0044  cbz      x8, L0072
L0045  ldr      x3, [x8, #0x18]
L0046  mov      x2, x0
L0047  add      x0, sp, #8
L0048  mov      x1, x20
L0049  mov      x4, xzr
L0050  stp      xzr, xzr, [sp, #0x10]
L0051  str      xzr, [sp, #8]
L0052  bl       TSVector::.ctor
L0053  ldur     q0, [sp, #8]
L0054  ldr      x9, [sp, #0x18]
L0055  ldr      x8, [x19, #0x18]
L0056  stur     q0, [x19, #0x38]
L0057  str      x9, [x19, #0x48]
L0058  cbz      x8, L0072
L0059  ldr      x9, [x8, #0x20]
L0060  cbz      x9, L0072
L0061  ldr      x9, [x9, #0x10]
L0062  str      x9, [x19, #0x58]
L0063  ldr      x8, [x8, #0x20]
L0064  cbz      x8, L0072
L0065  ldr      x8, [x8, #0x18]
L0066  ldr      x22, [sp, #0x20]
L0067  str      x8, [x19, #0x60]
L0068  ldp      x19, x30, [sp, #0x40]
L0069  ldp      x21, x20, [sp, #0x30]
L0070  add      sp, sp, #0x50
L0071  ret
L0072  bl       ext_00011

; 102004  LevelBronHelp::GetClampPos(inputPos)
L0000  sub      sp, sp, #0x70
L0001  stp      x27, x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x22, ext_00000
L0007  ldrb     w9, [x22, #0xa97]
L0008  mov      x21, x1
L0009  mov      x20, x0
L0010  mov      x19, x8
L0011  tbnz     w9, #0, L0023
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xaa0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0xa97]
L0023  stp      xzr, xzr, [sp, #8]
L0024  str      xzr, [sp]
L0025  ldr      w8, [x20, #0x30]
L0026  cmp      w8, #2
L0027  b.eq     L0033
L0028  cmp      w8, #1
L0029  b.ne     L0133
L0030  ldr      x8, [x20, #0x48]
L0031  ldur     q0, [x20, #0x38]
L0032  b        L0135
L0033  adrp     x8, ext_00001
L0034  ldr      x8, [x8, #0x698]
L0035  adrp     x27, ext_00001
L0036  ldr      x22, [x21]
L0037  ldr      x23, [x20, #0x38]
L0038  ldr      x0, [x8]
L0039  ldr      x24, [x20, #0x58]
L0040  ldr      w8, [x0, #0xe0]
L0041  ldr      x27, [x27, #0xaa0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  adrp     x26, ext_00001
L0045  ldr      x26, [x26, #0x688]
L0046  mov      w0, #2
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  mov      x1, x0
L0050  mov      x0, x24
L0051  mov      x2, xzr
L0052  bl       FP::op_Division
L0053  mov      x1, x0
L0054  mov      x0, x23
L0055  mov      x2, xzr
L0056  bl       FP::op_Subtraction
L0057  ldr      x24, [x20, #0x38]
L0058  ldr      x25, [x20, #0x58]
L0059  mov      x23, x0
L0060  mov      w0, #2
L0061  mov      x1, xzr
L0062  bl       FP::op_Implicit
L0063  mov      x1, x0
L0064  mov      x0, x25
L0065  mov      x2, xzr
L0066  bl       FP::op_Division
L0067  mov      x1, x0
L0068  mov      x0, x24
L0069  mov      x2, xzr
L0070  bl       FP::op_Addition
L0071  ldr      x8, [x27]
L0072  mov      x24, x0
L0073  ldr      w9, [x8, #0xe0]
L0074  cbnz     w9, L0077
L0075  mov      x0, x8
L0076  bl       ext_00016
L0077  mov      x0, x22
L0078  mov      x1, x23
L0079  mov      x2, x24
L0080  mov      x3, xzr
L0081  bl       TSMath::Clamp
L0082  ldr      x22, [x21, #0x10]
L0083  ldr      x23, [x20, #0x48]
L0084  ldr      x24, [x20, #0x60]
L0085  mov      x21, x0
L0086  mov      w0, #2
L0087  mov      x1, xzr
L0088  bl       FP::op_Implicit
L0089  mov      x1, x0
L0090  mov      x0, x24
L0091  mov      x2, xzr
L0092  bl       FP::op_Division
L0093  mov      x1, x0
L0094  mov      x0, x23
L0095  mov      x2, xzr
L0096  bl       FP::op_Subtraction
L0097  ldr      x23, [x20, #0x48]
L0098  ldr      x20, [x20, #0x60]
L0099  mov      x24, x0
L0100  mov      w0, #2
L0101  mov      x1, xzr
L0102  bl       FP::op_Implicit
L0103  mov      x1, x0
L0104  mov      x0, x20
L0105  mov      x2, xzr
L0106  bl       FP::op_Division
L0107  mov      x1, x0
L0108  mov      x0, x23
L0109  mov      x2, xzr
L0110  bl       FP::op_Addition
L0111  mov      x2, x0
L0112  mov      x0, x22
L0113  mov      x1, x24
L0114  mov      x3, xzr
L0115  bl       TSMath::Clamp
L0116  mov      x20, x0
L0117  mov      w0, wzr
L0118  mov      x1, xzr
L0119  bl       FP::op_Implicit
L0120  ldr      x8, [x26]
L0121  mov      x22, x0
L0122  ldr      w9, [x8, #0xe0]
L0123  cbnz     w9, L0126
L0124  mov      x0, x8
L0125  bl       ext_00016
L0126  mov      x0, sp
L0127  mov      x1, x21
L0128  mov      x2, x22
L0129  mov      x3, x20
L0130  mov      x4, xzr
L0131  bl       TSVector::.ctor
L0132  b        L0137
L0133  ldr      x8, [x21, #0x10]
L0134  ldr      q0, [x21]
L0135  str      x8, [sp, #0x10]
L0136  str      q0, [sp]
L0137  ldr      x8, [sp, #0x10]
L0138  ldr      q0, [sp]
L0139  ldp      x21, x20, [sp, #0x50]
L0140  ldp      x23, x22, [sp, #0x40]
L0141  str      x8, [x19, #0x10]
L0142  str      q0, [x19]
L0143  ldp      x19, x30, [sp, #0x60]
L0144  ldp      x25, x24, [sp, #0x30]
L0145  ldp      x27, x26, [sp, #0x20]
L0146  add      sp, sp, #0x70
L0147  ret

; 102005  LevelBronHelp::Init(center, Num, areaType, radiusX, radiusY)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x25, ext_00000
L0005  ldrb     w8, [x25, #0xa98]
L0006  mov      x19, x5
L0007  mov      x20, x4
L0008  mov      w23, w3
L0009  mov      x24, x2
L0010  mov      x22, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xb18]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x25, #0xa98]
L0021  ldr      x8, [x21, #0x20]
L0022  str      x24, [x21, #0x28]
L0023  cbz      x8, L0065
L0024  ldr      w9, [x8, #0x1c]
L0025  adrp     x24, ext_00001
L0026  ldr      x24, [x24, #0x698]
L0027  add      w9, w9, #1
L0028  stp      wzr, w9, [x8, #0x18]
L0029  str      w23, [x21, #0x30]
L0030  ldr      x0, [x24]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x24]
L0035  ldr      x8, [x0, #0xb8]
L0036  mov      x0, x20
L0037  mov      x2, xzr
L0038  ldr      x1, [x8, #0x30]
L0039  bl       FP::op_Equality
L0040  tbz      w0, #0, L0054
L0041  ldr      x0, [x24]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0046
L0044  bl       ext_00016
L0045  ldr      x0, [x24]
L0046  ldr      x8, [x0, #0xb8]
L0047  mov      x0, x19
L0048  mov      x2, xzr
L0049  ldr      x1, [x8, #0x30]
L0050  bl       FP::op_Equality
L0051  tbz      w0, #0, L0054
L0052  mov      w8, #1
L0053  str      w8, [x21, #0x30]
L0054  str      wzr, [x21, #0x50]
L0055  ldr      x8, [x22, #0x10]
L0056  ldr      q0, [x22]
L0057  stp      x20, x19, [x21, #0x58]
L0058  str      x8, [x21, #0x48]
L0059  stur     q0, [x21, #0x38]
L0060  ldp      x19, x30, [sp, #0x30]
L0061  ldp      x21, x20, [sp, #0x20]
L0062  ldp      x23, x22, [sp, #0x10]
L0063  ldp      x25, x24, [sp], #0x40
L0064  ret
L0065  bl       ext_00011

; 102006  LevelBronHelp::GetBronVector(Pos, CheckIsBox)
L0000  sub      sp, sp, #0x60
L0001  stp      x21, x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xa99]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xb20]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xa99]
L0016  ldr      x0, [x20, #0x20]
L0017  cbz      x0, L0051
L0018  ldr      w8, [x0, #0x18]
L0019  cbnz     w8, L0024
L0020  mov      x0, x20
L0021  bl       LevelBronHelp::CalculateAllPos
L0022  ldr      x0, [x20, #0x20]
L0023  cbz      x0, L0051
L0024  ldr      w8, [x0, #0x18]
L0025  cmp      w8, #1
L0026  b.lt     L0046
L0027  ldr      w1, [x20, #0x50]
L0028  cmp      w1, w8
L0029  adrp     x8, ext_00202
L0030  ldr      x8, [x8, #0xb28]
L0031  b.lt     L0034
L0032  mov      w1, wzr
L0033  str      wzr, [x20, #0x50]
L0034  ldr      x2, [x8]
L0035  add      x8, sp, #8
L0036  bl       ext_00290
L0037  ldr      x8, [sp, #0x18]
L0038  ldur     q0, [sp, #8]
L0039  str      x8, [sp, #0x30]
L0040  str      q0, [sp, #0x20]
L0041  str      x8, [x19, #0x10]
L0042  str      q0, [x19]
L0043  ldr      w8, [x20, #0x50]
L0044  add      w8, w8, #1
L0045  str      w8, [x20, #0x50]
L0046  ldp      x19, x30, [sp, #0x50]
L0047  ldp      x21, x20, [sp, #0x40]
L0048  mov      w0, #1
L0049  add      sp, sp, #0x60
L0050  ret
L0051  bl       ext_00011

; 102007  LevelBronHelp::CalculateAllPos()
L0000  ldr      w8, [x0, #0x30]
L0001  cmp      w8, #3
L0002  b.eq     L0008
L0003  cmp      w8, #2
L0004  b.eq     L0009
L0005  cmp      w8, #1
L0006  b.ne     L0010
L0007  b        LevelBronHelp::CalculatePoint
L0008  b        LevelBronHelp::CalculateCircle
L0009  b        LevelBronHelp::CalculateBox
L0010  ret

; 102008  LevelBronHelp::CalculatePoint()
L0000  sub      sp, sp, #0x80
L0001  str      x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa9a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xb30]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xa9a]
L0012  ldr      x0, [x19, #0x20]
L0013  ldr      x8, [x19, #0x48]
L0014  ldur     q0, [x19, #0x38]
L0015  str      x8, [sp, #0x10]
L0016  str      q0, [sp]
L0017  cbz      x0, L0056
L0018  ldr      q0, [sp]
L0019  ldr      x8, [sp, #0x10]
L0020  adrp     x9, ext_00202
L0021  ldr      x9, [x9, #0xb30]
L0022  str      q0, [sp, #0x20]
L0023  str      x8, [sp, #0x30]
L0024  ldr      w11, [x0, #0x1c]
L0025  ldr      x8, [x0, #0x10]
L0026  ldr      x10, [x9]
L0027  add      w9, w11, #1
L0028  str      w9, [x0, #0x1c]
L0029  cbz      x8, L0056
L0030  ldrsw    x9, [x0, #0x18]
L0031  ldr      w11, [x8, #0x18]
L0032  cmp      w9, w11
L0033  b.hs     L0043
L0034  add      w10, w9, #1
L0035  str      w10, [x0, #0x18]
L0036  ldr      x10, [sp, #0x30]
L0037  ldr      q0, [sp, #0x20]
L0038  mov      w11, #0x18
L0039  madd     x8, x9, x11, x8
L0040  str      x10, [x8, #0x30]
L0041  str      q0, [x8, #0x20]
L0042  b        L0052
L0043  ldr      x8, [x10, #0x20]
L0044  ldr      q0, [sp, #0x20]
L0045  ldr      x9, [sp, #0x30]
L0046  add      x1, sp, #0x40
L0047  ldr      x8, [x8, #0xc0]
L0048  ldr      x2, [x8, #0x70]
L0049  str      q0, [sp, #0x40]
L0050  str      x9, [sp, #0x50]
L0051  bl       ext_00289
L0052  ldp      x19, x30, [sp, #0x70]
L0053  ldr      x20, [sp, #0x60]
L0054  add      sp, sp, #0x80
L0055  ret
L0056  bl       ext_00011

; 102009  LevelBronHelp::CalculateBox()
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  adrp     x20, ext_00000
L0008  adrp     x27, ext_00001
L0009  ldrb     w8, [x20, #0xa9b]
L0010  ldr      x27, [x27, #0x698]
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xb30]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xa9b]
L0021  ldr      x0, [x27]
L0022  ldr      x20, [x19, #0x58]
L0023  ldr      w8, [x0, #0xe0]
L0024  cbnz     w8, L0026
L0025  bl       ext_00016
L0026  adrp     x28, ext_00202
L0027  ldr      x28, [x28, #0xb30]
L0028  mov      w0, #2
L0029  mov      x1, xzr
L0030  bl       FP::op_Implicit
L0031  mov      x1, x0
L0032  mov      x0, x20
L0033  mov      x2, xzr
L0034  bl       FP::op_Division
L0035  ldr      x21, [x19, #0x60]
L0036  mov      x20, x0
L0037  mov      w0, #2
L0038  mov      x1, xzr
L0039  bl       FP::op_Implicit
L0040  mov      x1, x0
L0041  mov      x0, x21
L0042  mov      x2, xzr
L0043  bl       FP::op_Division
L0044  mov      x21, x0
L0045  mov      w22, wzr
L0046  mov      w29, #0x18
L0047  ldr      x0, [x27]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      w0, w22
L0052  mov      x1, xzr
L0053  bl       FP::op_Implicit
L0054  ldr      x1, [x19, #0x28]
L0055  mov      x2, xzr
L0056  bl       FP::op_LessThan
L0057  tbz      w0, #0, L0152
L0058  ldr      x8, [x19, #0x10]
L0059  cbz      x8, L0160
L0060  ldr      x8, [x8, #0x10]
L0061  cbz      x8, L0160
L0062  ldr      x0, [x27]
L0063  ldr      x23, [x8, #0x30]
L0064  ldr      w9, [x0, #0xe0]
L0065  cbnz     w9, L0067
L0066  bl       ext_00016
L0067  mov      x0, x20
L0068  mov      x1, xzr
L0069  bl       FP::op_UnaryNegation
L0070  cbz      x23, L0160
L0071  mov      x1, x0
L0072  mov      x0, x23
L0073  mov      x2, x20
L0074  mov      x3, xzr
L0075  bl       TSRandom::Next
L0076  ldr      x8, [x19, #0x10]
L0077  cbz      x8, L0160
L0078  ldr      x8, [x8, #0x10]
L0079  cbz      x8, L0160
L0080  ldr      x23, [x8, #0x30]
L0081  mov      x24, x0
L0082  mov      x0, x21
L0083  mov      x1, xzr
L0084  bl       FP::op_UnaryNegation
L0085  cbz      x23, L0160
L0086  mov      x1, x0
L0087  mov      x0, x23
L0088  mov      x2, x21
L0089  mov      x3, xzr
L0090  bl       TSRandom::Next
L0091  ldr      x8, [x19, #0x38]
L0092  ldr      x23, [x19, #0x20]
L0093  mov      x25, x0
L0094  mov      x1, x24
L0095  mov      x0, x8
L0096  mov      x2, xzr
L0097  bl       FP::op_Addition
L0098  mov      x24, x0
L0099  mov      w0, wzr
L0100  mov      x1, xzr
L0101  bl       FP::op_Implicit
L0102  ldr      x8, [x19, #0x48]
L0103  mov      x26, x0
L0104  mov      x1, x25
L0105  mov      x2, xzr
L0106  mov      x0, x8
L0107  bl       FP::op_Addition
L0108  mov      x3, x0
L0109  add      x0, sp, #8
L0110  mov      x1, x24
L0111  mov      x2, x26
L0112  mov      x4, xzr
L0113  stp      xzr, xzr, [sp, #0x10]
L0114  str      xzr, [sp, #8]
L0115  bl       TSVector::.ctor
L0116  cbz      x23, L0160
L0117  ldur     q0, [sp, #8]
L0118  ldr      x8, [sp, #0x18]
L0119  ldr      x10, [x28]
L0120  str      q0, [sp, #0x20]
L0121  str      x8, [sp, #0x30]
L0122  ldr      w9, [x23, #0x1c]
L0123  ldr      x8, [x23, #0x10]
L0124  add      w9, w9, #1
L0125  str      w9, [x23, #0x1c]
L0126  cbz      x8, L0160
L0127  ldrsw    x9, [x23, #0x18]
L0128  ldr      w11, [x8, #0x18]
L0129  cmp      w9, w11
L0130  b.hs     L0140
L0131  add      w10, w9, #1
L0132  str      w10, [x23, #0x18]
L0133  ldr      x10, [sp, #0x30]
L0134  ldr      q0, [sp, #0x20]
L0135  nop
L0136  madd     x8, x9, x29, x8
L0137  str      x10, [x8, #0x30]
L0138  str      q0, [x8, #0x20]
L0139  b        L0150
L0140  ldr      x8, [x10, #0x20]
L0141  ldr      q0, [sp, #0x20]
L0142  ldr      x9, [sp, #0x30]
L0143  add      x1, sp, #0x40
L0144  ldr      x8, [x8, #0xc0]
L0145  mov      x0, x23
L0146  ldr      x2, [x8, #0x70]
L0147  str      q0, [sp, #0x40]
L0148  str      x9, [sp, #0x50]
L0149  bl       ext_00289
L0150  add      w22, w22, #1
L0151  b        L0047
L0152  ldp      x29, x30, [sp, #0xb0]
L0153  ldp      x20, x19, [sp, #0xa0]
L0154  ldp      x22, x21, [sp, #0x90]
L0155  ldp      x24, x23, [sp, #0x80]
L0156  ldp      x26, x25, [sp, #0x70]
L0157  ldp      x28, x27, [sp, #0x60]
L0158  add      sp, sp, #0xc0
L0159  ret
L0160  bl       ext_00011

; 102010  LevelBronHelp::CalculateCircle()
L0000  sub      sp, sp, #0xc0
L0001  stp      x28, x27, [sp, #0x60]
L0002  stp      x26, x25, [sp, #0x70]
L0003  stp      x24, x23, [sp, #0x80]
L0004  stp      x22, x21, [sp, #0x90]
L0005  stp      x20, x19, [sp, #0xa0]
L0006  stp      x29, x30, [sp, #0xb0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xa9c]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xb30]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xa9c]
L0022  adrp     x26, ext_00001
L0023  adrp     x27, ext_00001
L0024  adrp     x28, ext_00202
L0025  ldr      x26, [x26, #0x698]
L0026  ldr      x21, [x19, #0x58]
L0027  ldr      x27, [x27, #0xaa0]
L0028  ldr      x28, [x28, #0xb30]
L0029  mov      w20, wzr
L0030  mov      w29, #0x18
L0031  ldr      x0, [x26]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, w20
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  ldr      x1, [x19, #0x28]
L0039  mov      x2, xzr
L0040  bl       FP::op_LessThan
L0041  tbz      w0, #0, L0167
L0042  ldr      x8, [x19, #0x10]
L0043  cbz      x8, L0175
L0044  ldr      x8, [x8, #0x10]
L0045  cbz      x8, L0175
L0046  ldr      x0, [x26]
L0047  ldr      x22, [x8, #0x30]
L0048  ldr      w9, [x0, #0xe0]
L0049  cbnz     w9, L0051
L0050  bl       ext_00016
L0051  mov      x0, x21
L0052  mov      x1, xzr
L0053  bl       FP::op_UnaryNegation
L0054  cbz      x22, L0175
L0055  mov      x1, x0
L0056  mov      x0, x22
L0057  mov      x2, x21
L0058  mov      x3, xzr
L0059  bl       TSRandom::Next
L0060  ldr      x8, [x19, #0x10]
L0061  cbz      x8, L0175
L0062  ldr      x8, [x8, #0x10]
L0063  cbz      x8, L0175
L0064  mov      x22, x0
L0065  ldr      x0, [x8, #0x30]
L0066  cbz      x0, L0175
L0067  mov      w2, #0xb4
L0068  mov      w1, wzr
L0069  mov      x3, xzr
L0070  bl       TSRandom::Next
L0071  mov      x1, xzr
L0072  bl       FP::op_Implicit
L0073  ldr      x8, [x27]
L0074  mov      x23, x0
L0075  ldr      w9, [x8, #0xe0]
L0076  cbnz     w9, L0080
L0077  mov      x0, x8
L0078  bl       ext_00016
L0079  ldr      x8, [x27]
L0080  ldr      x8, [x8, #0xb8]
L0081  mov      x0, x23
L0082  mov      x2, xzr
L0083  ldr      x1, [x8]
L0084  bl       FP::op_Multiply
L0085  mov      x23, x0
L0086  mov      w0, #0xb4
L0087  mov      x1, xzr
L0088  bl       FP::op_Implicit
L0089  mov      x1, x0
L0090  mov      x0, x23
L0091  mov      x2, xzr
L0092  bl       FP::op_Division
L0093  ldr      x23, [x19, #0x38]
L0094  mov      x1, xzr
L0095  mov      x24, x0
L0096  bl       TSMath::Cos
L0097  mov      x1, x0
L0098  mov      x0, x22
L0099  mov      x2, xzr
L0100  bl       FP::op_Multiply
L0101  mov      x1, x0
L0102  mov      x0, x23
L0103  mov      x2, xzr
L0104  bl       FP::op_Addition
L0105  ldr      x23, [x19, #0x48]
L0106  mov      x25, x0
L0107  mov      x0, x24
L0108  mov      x1, xzr
L0109  bl       TSMath::Sin
L0110  mov      x1, x0
L0111  mov      x0, x22
L0112  mov      x2, xzr
L0113  bl       FP::op_Multiply
L0114  mov      x1, x0
L0115  mov      x0, x23
L0116  mov      x2, xzr
L0117  bl       FP::op_Addition
L0118  ldr      x22, [x19, #0x20]
L0119  mov      x23, x0
L0120  mov      w0, wzr
L0121  mov      x1, xzr
L0122  bl       FP::op_Implicit
L0123  mov      x2, x0
L0124  add      x0, sp, #8
L0125  mov      x1, x25
L0126  mov      x3, x23
L0127  mov      x4, xzr
L0128  stp      xzr, xzr, [sp, #0x10]
L0129  str      xzr, [sp, #8]
L0130  bl       TSVector::.ctor
L0131  cbz      x22, L0175
L0132  ldur     q0, [sp, #8]
L0133  ldr      x8, [sp, #0x18]
L0134  ldr      x10, [x28]
L0135  str      q0, [sp, #0x20]
L0136  str      x8, [sp, #0x30]
L0137  ldr      w9, [x22, #0x1c]
L0138  ldr      x8, [x22, #0x10]
L0139  add      w9, w9, #1
L0140  str      w9, [x22, #0x1c]
L0141  cbz      x8, L0175
L0142  ldrsw    x9, [x22, #0x18]
L0143  ldr      w11, [x8, #0x18]
L0144  cmp      w9, w11
L0145  b.hs     L0155
L0146  add      w10, w9, #1
L0147  str      w10, [x22, #0x18]
L0148  ldr      x10, [sp, #0x30]
L0149  ldr      q0, [sp, #0x20]
L0150  nop
L0151  madd     x8, x9, x29, x8
L0152  str      x10, [x8, #0x30]
L0153  str      q0, [x8, #0x20]
L0154  b        L0165
L0155  ldr      x8, [x10, #0x20]
L0156  ldr      q0, [sp, #0x20]
L0157  ldr      x9, [sp, #0x30]
L0158  add      x1, sp, #0x40
L0159  ldr      x8, [x8, #0xc0]
L0160  mov      x0, x22
L0161  ldr      x2, [x8, #0x70]
L0162  str      q0, [sp, #0x40]
L0163  str      x9, [sp, #0x50]
L0164  bl       ext_00289
L0165  add      w20, w20, #1
L0166  b        L0031
L0167  ldp      x29, x30, [sp, #0xb0]
L0168  ldp      x20, x19, [sp, #0xa0]
L0169  ldp      x22, x21, [sp, #0x90]
L0170  ldp      x24, x23, [sp, #0x80]
L0171  ldp      x26, x25, [sp, #0x70]
L0172  ldp      x28, x27, [sp, #0x60]
L0173  add      sp, sp, #0xc0
L0174  ret
L0175  bl       ext_00011

; 102011  LevelBronHelp::DetermineTheSafetyZone(Pos)
L0000  mov      w0, #1
L0001  ret

; 102012  LevelBronHelp::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa9d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0017
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0xb18]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x688]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x20, #0xa9d]
L0017  ldr      x8, [x19, #0x20]
L0018  cbz      x8, L0052
L0019  ldr      w9, [x8, #0x1c]
L0020  adrp     x21, ext_00001
L0021  ldr      x21, [x21, #0x688]
L0022  adrp     x20, ext_00001
L0023  add      w9, w9, #1
L0024  stp      wzr, w9, [x8, #0x18]
L0025  str      wzr, [x19, #0x50]
L0026  str      xzr, [x19, #0x18]
L0027  ldr      x0, [x21]
L0028  ldr      w8, [x0, #0xe0]
L0029  ldr      x20, [x20, #0x698]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x21]
L0033  ldr      x8, [x0, #0xb8]
L0034  ldr      x9, [x8, #0x48]
L0035  ldur     q0, [x8, #0x38]
L0036  str      x9, [x19, #0x48]
L0037  stur     q0, [x19, #0x38]
L0038  ldr      x0, [x20]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x20]
L0043  ldr      x8, [x0, #0xb8]
L0044  ldr      x8, [x8, #0x30]
L0045  str      x8, [x19, #0x58]
L0046  ldr      x8, [x0, #0xb8]
L0047  ldr      x8, [x8, #0x30]
L0048  str      x8, [x19, #0x60]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldp      x21, x20, [sp], #0x20
L0051  ret
L0052  bl       ext_00011
