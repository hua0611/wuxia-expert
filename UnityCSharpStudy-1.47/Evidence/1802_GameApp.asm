; 18430  GameApp::AddLogicSys
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, api_006
L0004  ldrb     w8, [x21, #0x53b]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0031
L0008  adrp     x0, api_001
L0009  ldr      x0, [x0, #0x4a0]
L0010  bl       api_002
L0011  adrp     x0, api_007
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       api_002
L0014  adrp     x0, api_007
L0015  ldr      x0, [x0, #0xed8]
L0016  bl       api_002
L0017  adrp     x0, api_007
L0018  ldr      x0, [x0, #0xee0]
L0019  bl       api_002
L0020  adrp     x0, api_008
L0021  ldr      x0, [x0, #0xb58]
L0022  bl       api_002
L0023  adrp     x0, api_007
L0024  ldr      x0, [x0, #0xee8]
L0025  bl       api_002
L0026  adrp     x0, api_007
L0027  ldr      x0, [x0, #0xef0]
L0028  bl       api_002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0x53b]
L0031  ldr      x0, [x20, #0x10]
L0032  cbz      x0, L0166
L0033  adrp     x8, api_007
L0034  ldr      x8, [x8, #0xee0]
L0035  adrp     x22, api_008
L0036  adrp     x21, api_001
L0037  mov      x1, x19
L0038  ldr      x2, [x8]
L0039  ldr      x22, [x22, #0xb58]
L0040  ldr      x21, [x21, #0x4a0]
L0041  bl       api_009
L0042  tbz      w0, #0, L0077
L0043  ldr      x0, [x22]
L0044  mov      w1, #1
L0045  bl       api_010
L0046  cbz      x19, L0166
L0047  mov      x20, x0
L0048  mov      x0, x19
L0049  mov      x1, xzr
L0050  bl       api_011
L0051  cbz      x0, L0166
L0052  ldr      x8, [x0]
L0053  ldp      x9, x1, [x8, #0x1a8]
L0054  blr      x9
L0055  cbz      x20, L0166
L0056  mov      x19, x0
L0057  cbz      x0, L0063
L0058  ldr      x8, [x20]
L0059  mov      x0, x19
L0060  ldr      x1, [x8, #0x40]
L0061  bl       api_012
L0062  cbz      x0, L0168
L0063  ldr      w8, [x20, #0x18]
L0064  cbz      w8, L0167
L0065  str      x19, [x20, #0x20]
L0066  ldr      x0, [x21]
L0067  adrp     x19, api_007
L0068  ldr      w8, [x0, #0xe0]
L0069  ldr      x19, [x19, #0xee8]
L0070  cbnz     w8, L0072
L0071  bl       api_013
L0072  ldr      x0, [x19]
L0073  mov      x1, x20
L0074  mov      x2, xzr
L0075  bl       api_014
L0076  b        L0154
L0077  cbz      x19, L0166
L0078  adrp     x10, api_007
L0079  ldr      x8, [x19]
L0080  ldr      x10, [x10, #0xed0]
L0081  ldrh     w9, [x8, #0x12e]
L0082  ldr      x1, [x10]
L0083  cbz      x9, L0092
L0084  ldr      x10, [x8, #0xb0]
L0085  add      x10, x10, #8
L0086  ldur     x11, [x10, #-8]
L0087  cmp      x11, x1
L0088  b.eq     L0096
L0089  subs     x9, x9, #1
L0090  add      x10, x10, #0x10
L0091  b.ne     L0086
L0092  mov      x0, x19
L0093  mov      w2, wzr
L0094  bl       api_015
L0095  b        L0099
L0096  ldrsw    x9, [x10]
L0097  add      x8, x8, x9, lsl #4
L0098  add      x0, x8, #0x138
L0099  ldp      x8, x1, [x0]
L0100  mov      x0, x19
L0101  blr      x8
L0102  tbz      w0, #0, L0122
L0103  ldr      x0, [x20, #0x10]
L0104  cbz      x0, L0166
L0105  adrp     x9, api_007
L0106  ldr      x9, [x9, #0xed8]
L0107  ldr      w10, [x0, #0x1c]
L0108  ldr      x8, [x0, #0x10]
L0109  ldr      x9, [x9]
L0110  add      w10, w10, #1
L0111  str      w10, [x0, #0x1c]
L0112  cbz      x8, L0166
L0113  ldrsw    x10, [x0, #0x18]
L0114  ldr      w11, [x8, #0x18]
L0115  cmp      w10, w11
L0116  b.hs     L0156
L0117  add      w9, w10, #1
L0118  add      x8, x8, x10, lsl #3
L0119  str      w9, [x0, #0x18]
L0120  str      x19, [x8, #0x20]
L0121  b        L0161
L0122  ldr      x0, [x22]
L0123  mov      w1, #1
L0124  bl       api_010
L0125  mov      x20, x0
L0126  mov      x0, x19
L0127  mov      x1, xzr
L0128  bl       api_011
L0129  cbz      x0, L0166
L0130  ldr      x8, [x0]
L0131  ldp      x9, x1, [x8, #0x1a8]
L0132  blr      x9
L0133  cbz      x20, L0166
L0134  mov      x19, x0
L0135  cbz      x0, L0141
L0136  ldr      x8, [x20]
L0137  mov      x0, x19
L0138  ldr      x1, [x8, #0x40]
L0139  bl       api_012
L0140  cbz      x0, L0168
L0141  ldr      w8, [x20, #0x18]
L0142  cbz      w8, L0167
L0143  str      x19, [x20, #0x20]
L0144  ldr      x0, [x21]
L0145  adrp     x19, api_007
L0146  ldr      w8, [x0, #0xe0]
L0147  ldr      x19, [x19, #0xef0]
L0148  cbnz     w8, L0150
L0149  bl       api_013
L0150  ldr      x0, [x19]
L0151  mov      x1, x20
L0152  mov      x2, xzr
L0153  bl       api_016
L0154  mov      w0, wzr
L0155  b        L0162
L0156  ldr      x8, [x9, #0x20]
L0157  mov      x1, x19
L0158  ldr      x8, [x8, #0xc0]
L0159  ldr      x2, [x8, #0x70]
L0160  bl       api_017
L0161  mov      w0, #1
L0162  ldp      x19, x30, [sp, #0x20]
L0163  ldp      x21, x20, [sp, #0x10]
L0164  ldr      x22, [sp], #0x30
L0165  ret
L0166  bl       api_005
L0167  bl       api_018
L0168  bl       api_019
L0169  mov      x1, xzr
L0170  bl       api_020

; 18431  GameApp::Start
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, api_006
L0005  ldrb     w8, [x20, #0x53c]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, api_007
L0009  ldr      x0, [x0, #0xed0]
L0010  bl       api_002
L0011  adrp     x0, api_007
L0012  ldr      x0, [x0, #0xef8]
L0013  bl       api_002
L0014  adrp     x0, api_007
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       api_002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x53c]
L0019  ldr      x19, [x19, #0x10]
L0020  cbz      x19, L0066
L0021  ldr      w22, [x19, #0x18]
L0022  cmp      w22, #1
L0023  b.lt     L0061
L0024  adrp     x23, api_007
L0025  adrp     x24, api_007
L0026  ldr      x23, [x23, #0xf00]
L0027  ldr      x24, [x24, #0xed0]
L0028  mov      w20, wzr
L0029  ldr      x2, [x23]
L0030  mov      x0, x19
L0031  mov      w1, w20
L0032  bl       api_021
L0033  cbz      x0, L0066
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x24]
L0036  mov      x21, x0
L0037  ldrh     w9, [x8, #0x12e]
L0038  cbz      x9, L0047
L0039  ldr      x10, [x8, #0xb0]
L0040  add      x10, x10, #8
L0041  ldur     x11, [x10, #-8]
L0042  cmp      x11, x1
L0043  b.eq     L0051
L0044  subs     x9, x9, #1
L0045  add      x10, x10, #0x10
L0046  b.ne     L0041
L0047  mov      w2, #2
L0048  mov      x0, x21
L0049  bl       api_015
L0050  b        L0055
L0051  ldr      w9, [x10]
L0052  add      w9, w9, #2
L0053  add      x8, x8, w9, sxtw #4
L0054  add      x0, x8, #0x138
L0055  ldp      x8, x1, [x0]
L0056  mov      x0, x21
L0057  blr      x8
L0058  add      w20, w20, #1
L0059  cmp      w20, w22
L0060  b.ne     L0029
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       api_005

; 18432  GameApp::Update
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, api_006
L0005  ldrb     w8, [x20, #0x53d]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, api_007
L0009  ldr      x0, [x0, #0xed0]
L0010  bl       api_002
L0011  adrp     x0, api_007
L0012  ldr      x0, [x0, #0xef8]
L0013  bl       api_002
L0014  adrp     x0, api_007
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       api_002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x53d]
L0019  ldr      x19, [x19, #0x10]
L0020  cbz      x19, L0066
L0021  ldr      w22, [x19, #0x18]
L0022  cmp      w22, #1
L0023  b.lt     L0061
L0024  adrp     x23, api_007
L0025  adrp     x24, api_007
L0026  ldr      x23, [x23, #0xf00]
L0027  ldr      x24, [x24, #0xed0]
L0028  mov      w20, wzr
L0029  ldr      x2, [x23]
L0030  mov      x0, x19
L0031  mov      w1, w20
L0032  bl       api_021
L0033  cbz      x0, L0066
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x24]
L0036  mov      x21, x0
L0037  ldrh     w9, [x8, #0x12e]
L0038  cbz      x9, L0047
L0039  ldr      x10, [x8, #0xb0]
L0040  add      x10, x10, #8
L0041  ldur     x11, [x10, #-8]
L0042  cmp      x11, x1
L0043  b.eq     L0051
L0044  subs     x9, x9, #1
L0045  add      x10, x10, #0x10
L0046  b.ne     L0041
L0047  mov      w2, #3
L0048  mov      x0, x21
L0049  bl       api_015
L0050  b        L0055
L0051  ldr      w9, [x10]
L0052  add      w9, w9, #3
L0053  add      x8, x8, w9, sxtw #4
L0054  add      x0, x8, #0x138
L0055  ldp      x8, x1, [x0]
L0056  mov      x0, x21
L0057  blr      x8
L0058  add      w20, w20, #1
L0059  cmp      w20, w22
L0060  b.ne     L0029
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       api_005

; 18433  GameApp::LateUpdate
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, api_006
L0005  ldrb     w8, [x20, #0x53e]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, api_007
L0009  ldr      x0, [x0, #0xed0]
L0010  bl       api_002
L0011  adrp     x0, api_007
L0012  ldr      x0, [x0, #0xef8]
L0013  bl       api_002
L0014  adrp     x0, api_007
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       api_002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x53e]
L0019  ldr      x19, [x19, #0x10]
L0020  cbz      x19, L0066
L0021  ldr      w22, [x19, #0x18]
L0022  cmp      w22, #1
L0023  b.lt     L0061
L0024  adrp     x23, api_007
L0025  adrp     x24, api_007
L0026  ldr      x23, [x23, #0xf00]
L0027  ldr      x24, [x24, #0xed0]
L0028  mov      w20, wzr
L0029  ldr      x2, [x23]
L0030  mov      x0, x19
L0031  mov      w1, w20
L0032  bl       api_021
L0033  cbz      x0, L0066
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x24]
L0036  mov      x21, x0
L0037  ldrh     w9, [x8, #0x12e]
L0038  cbz      x9, L0047
L0039  ldr      x10, [x8, #0xb0]
L0040  add      x10, x10, #8
L0041  ldur     x11, [x10, #-8]
L0042  cmp      x11, x1
L0043  b.eq     L0051
L0044  subs     x9, x9, #1
L0045  add      x10, x10, #0x10
L0046  b.ne     L0041
L0047  mov      w2, #4
L0048  mov      x0, x21
L0049  bl       api_015
L0050  b        L0055
L0051  ldr      w9, [x10]
L0052  add      w9, w9, #4
L0053  add      x8, x8, w9, sxtw #4
L0054  add      x0, x8, #0x138
L0055  ldp      x8, x1, [x0]
L0056  mov      x0, x21
L0057  blr      x8
L0058  add      w20, w20, #1
L0059  cmp      w20, w22
L0060  b.ne     L0029
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       api_005

; 18434  GameApp::FixedUpdate
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, api_006
L0005  ldrb     w8, [x20, #0x53f]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, api_007
L0009  ldr      x0, [x0, #0xed0]
L0010  bl       api_002
L0011  adrp     x0, api_007
L0012  ldr      x0, [x0, #0xef8]
L0013  bl       api_002
L0014  adrp     x0, api_007
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       api_002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x53f]
L0019  ldr      x19, [x19, #0x10]
L0020  cbz      x19, L0066
L0021  ldr      w22, [x19, #0x18]
L0022  cmp      w22, #1
L0023  b.lt     L0061
L0024  adrp     x23, api_007
L0025  adrp     x24, api_007
L0026  ldr      x23, [x23, #0xf00]
L0027  ldr      x24, [x24, #0xed0]
L0028  mov      w20, wzr
L0029  ldr      x2, [x23]
L0030  mov      x0, x19
L0031  mov      w1, w20
L0032  bl       api_021
L0033  cbz      x0, L0066
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x24]
L0036  mov      x21, x0
L0037  ldrh     w9, [x8, #0x12e]
L0038  cbz      x9, L0047
L0039  ldr      x10, [x8, #0xb0]
L0040  add      x10, x10, #8
L0041  ldur     x11, [x10, #-8]
L0042  cmp      x11, x1
L0043  b.eq     L0051
L0044  subs     x9, x9, #1
L0045  add      x10, x10, #0x10
L0046  b.ne     L0041
L0047  mov      w2, #5
L0048  mov      x0, x21
L0049  bl       api_015
L0050  b        L0055
L0051  ldr      w9, [x10]
L0052  add      w9, w9, #5
L0053  add      x8, x8, w9, sxtw #4
L0054  add      x0, x8, #0x138
L0055  ldp      x8, x1, [x0]
L0056  mov      x0, x21
L0057  blr      x8
L0058  add      w20, w20, #1
L0059  cmp      w20, w22
L0060  b.ne     L0029
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       api_005

; 18437  GameApp::Destroy
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, api_006
L0005  ldrb     w8, [x20, #0x542]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, api_007
L0009  ldr      x0, [x0, #0xed0]
L0010  bl       api_002
L0011  adrp     x0, api_007
L0012  ldr      x0, [x0, #0xef8]
L0013  bl       api_002
L0014  adrp     x0, api_007
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       api_002
L0017  mov      w8, #1
L0018  strb     w8, [x20, #0x542]
L0019  ldr      x19, [x19, #0x10]
L0020  cbz      x19, L0066
L0021  ldr      w22, [x19, #0x18]
L0022  cmp      w22, #1
L0023  b.lt     L0061
L0024  adrp     x23, api_007
L0025  adrp     x24, api_007
L0026  ldr      x23, [x23, #0xf00]
L0027  ldr      x24, [x24, #0xed0]
L0028  mov      w20, wzr
L0029  ldr      x2, [x23]
L0030  mov      x0, x19
L0031  mov      w1, w20
L0032  bl       api_021
L0033  cbz      x0, L0066
L0034  ldr      x8, [x0]
L0035  ldr      x1, [x24]
L0036  mov      x21, x0
L0037  ldrh     w9, [x8, #0x12e]
L0038  cbz      x9, L0047
L0039  ldr      x10, [x8, #0xb0]
L0040  add      x10, x10, #8
L0041  ldur     x11, [x10, #-8]
L0042  cmp      x11, x1
L0043  b.eq     L0051
L0044  subs     x9, x9, #1
L0045  add      x10, x10, #0x10
L0046  b.ne     L0041
L0047  mov      w2, #1
L0048  mov      x0, x21
L0049  bl       api_015
L0050  b        L0055
L0051  ldr      w9, [x10]
L0052  add      w9, w9, #1
L0053  add      x8, x8, w9, sxtw #4
L0054  add      x0, x8, #0x138
L0055  ldp      x8, x1, [x0]
L0056  mov      x0, x21
L0057  blr      x8
L0058  add      w20, w20, #1
L0059  cmp      w20, w22
L0060  b.ne     L0029
L0061  ldp      x19, x30, [sp, #0x30]
L0062  ldp      x21, x20, [sp, #0x20]
L0063  ldp      x23, x22, [sp, #0x10]
L0064  ldr      x24, [sp], #0x40
L0065  ret
L0066  bl       api_005

; 18438  GameApp::OnApplicationPause
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, api_006
L0005  ldrb     w8, [x20, #0x543]
L0006  mov      w21, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, api_007
L0010  ldr      x0, [x0, #0xed0]
L0011  bl       api_002
L0012  adrp     x0, api_007
L0013  ldr      x0, [x0, #0xef8]
L0014  bl       api_002
L0015  adrp     x0, api_007
L0016  ldr      x0, [x0, #0xf00]
L0017  bl       api_002
L0018  adrp     x0, api_022
L0019  ldr      x0, [x0, #0x948]
L0020  bl       api_002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x543]
L0023  ldr      x19, [x19, #0x10]
L0024  cbz      x19, L0079
L0025  ldr      w23, [x19, #0x18]
L0026  cmp      w23, #1
L0027  b.lt     L0067
L0028  adrp     x24, api_007
L0029  adrp     x25, api_007
L0030  ldr      x24, [x24, #0xf00]
L0031  ldr      x25, [x25, #0xed0]
L0032  mov      w20, wzr
L0033  and      w21, w21, #1
L0034  ldr      x2, [x24]
L0035  mov      x0, x19
L0036  mov      w1, w20
L0037  bl       api_021
L0038  cbz      x0, L0079
L0039  ldr      x8, [x0]
L0040  ldr      x1, [x25]
L0041  mov      x22, x0
L0042  ldrh     w9, [x8, #0x12e]
L0043  cbz      x9, L0052
L0044  ldr      x10, [x8, #0xb0]
L0045  add      x10, x10, #8
L0046  ldur     x11, [x10, #-8]
L0047  cmp      x11, x1
L0048  b.eq     L0056
L0049  subs     x9, x9, #1
L0050  add      x10, x10, #0x10
L0051  b.ne     L0046
L0052  mov      w2, #8
L0053  mov      x0, x22
L0054  bl       api_015
L0055  b        L0060
L0056  ldr      w9, [x10]
L0057  add      w9, w9, #8
L0058  add      x8, x8, w9, sxtw #4
L0059  add      x0, x8, #0x138
L0060  ldp      x8, x2, [x0]
L0061  mov      x0, x22
L0062  mov      w1, w21
L0063  blr      x8
L0064  add      w20, w20, #1
L0065  cmp      w20, w23
L0066  b.ne     L0034
L0067  adrp     x8, api_022
L0068  ldr      x8, [x8, #0x948]
L0069  ldr      x0, [x8]
L0070  bl       api_004
L0071  cbz      x0, L0079
L0072  ldp      x19, x30, [sp, #0x30]
L0073  ldp      x21, x20, [sp, #0x20]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  mov      w1, wzr
L0076  mov      x2, xzr
L0077  ldp      x25, x24, [sp], #0x40
L0078  b        api_023
L0079  bl       api_005
