; 101670  GPSkillAddFeatherWhenStart::OnInit()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9cd]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0x538]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x540]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x9cd]
L0018  ldr      x8, [x19, #0x18]
L0019  cbz      x8, L0210
L0020  ldr      x8, [x8, #0x18]
L0021  cbz      x8, L0210
L0022  ldr      w9, [x8, #0x18]
L0023  cbz      w9, L0211
L0024  adrp     x21, ext_00001
L0025  ldr      x21, [x21, #0x698]
L0026  ldr      x20, [x8, #0x20]
L0027  ldr      x0, [x21]
L0028  ldr      w9, [x0, #0xe0]
L0029  cbnz     w9, L0031
L0030  bl       ext_00016
L0031  mov      x0, x20
L0032  mov      x1, xzr
L0033  bl       FP::op_Explicit
L0034  ldr      x8, [x19, #0x18]
L0035  strb     w0, [x19, #0x20]
L0036  cbz      x8, L0210
L0037  ldr      x8, [x8, #0x18]
L0038  cbz      x8, L0210
L0039  ldr      w9, [x8, #0x18]
L0040  cmp      w9, #1
L0041  b.ls     L0211
L0042  ldr      x0, [x8, #0x28]
L0043  mov      x1, xzr
L0044  bl       FP::op_Explicit
L0045  ldr      x8, [x19, #0x18]
L0046  str      w0, [x19, #0x24]
L0047  cbz      x8, L0210
L0048  ldr      x8, [x8, #0x18]
L0049  cbz      x8, L0210
L0050  ldr      w9, [x8, #0x18]
L0051  cmp      w9, #2
L0052  b.ls     L0211
L0053  ldr      x0, [x8, #0x30]
L0054  mov      x1, xzr
L0055  bl       FP::op_Explicit
L0056  ldr      x20, [x19, #0x30]
L0057  and      x8, x0, #0xff
L0058  cmp      x8, #1
L0059  cset     w9, eq
L0060  strb     w9, [x19, #0x28]
L0061  cbz      x20, L0210
L0062  ldr      w9, [x20, #0x1c]
L0063  cmp      x8, #1
L0064  add      w8, w9, #1
L0065  stp      wzr, w8, [x20, #0x18]
L0066  b.ne     L0198
L0067  ldr      x8, [x19, #0x18]
L0068  cbz      x8, L0210
L0069  ldr      x8, [x8, #0x18]
L0070  cbz      x8, L0210
L0071  ldr      w9, [x8, #0x18]
L0072  cmp      w9, #3
L0073  b.ls     L0211
L0074  ldr      x0, [x21]
L0075  adrp     x22, ext_00202
L0076  ldr      x21, [x8, #0x38]
L0077  ldr      w9, [x0, #0xe0]
L0078  ldr      x22, [x22, #0x538]
L0079  cbnz     w9, L0081
L0080  bl       ext_00016
L0081  mov      x0, x21
L0082  mov      x1, xzr
L0083  bl       FP::op_Explicit
L0084  ldr      w10, [x20, #0x1c]
L0085  ldr      x8, [x20, #0x10]
L0086  ldr      x9, [x22]
L0087  add      w10, w10, #1
L0088  str      w10, [x20, #0x1c]
L0089  cbz      x8, L0210
L0090  ldrsw    x10, [x20, #0x18]
L0091  ldr      w11, [x8, #0x18]
L0092  mov      x1, x0
L0093  cmp      w10, w11
L0094  b.hs     L0100
L0095  add      w9, w10, #1
L0096  add      x8, x8, x10
L0097  str      w9, [x20, #0x18]
L0098  strb     w1, [x8, #0x20]
L0099  b        L0105
L0100  ldr      x8, [x9, #0x20]
L0101  mov      x0, x20
L0102  ldr      x8, [x8, #0xc0]
L0103  ldr      x2, [x8, #0x70]
L0104  bl       ext_00477
L0105  ldr      x8, [x19, #0x18]
L0106  cbz      x8, L0210
L0107  ldr      x8, [x8, #0x18]
L0108  cbz      x8, L0210
L0109  ldr      w9, [x8, #0x18]
L0110  cmp      w9, #4
L0111  b.ls     L0211
L0112  ldr      x0, [x8, #0x40]
L0113  ldr      x20, [x19, #0x30]
L0114  mov      x1, xzr
L0115  bl       FP::op_Explicit
L0116  cbz      x20, L0210
L0117  ldr      w10, [x20, #0x1c]
L0118  ldr      x8, [x20, #0x10]
L0119  ldr      x9, [x22]
L0120  add      w10, w10, #1
L0121  str      w10, [x20, #0x1c]
L0122  cbz      x8, L0210
L0123  ldrsw    x10, [x20, #0x18]
L0124  ldr      w11, [x8, #0x18]
L0125  mov      x1, x0
L0126  cmp      w10, w11
L0127  b.hs     L0133
L0128  add      w9, w10, #1
L0129  add      x8, x8, x10
L0130  str      w9, [x20, #0x18]
L0131  strb     w1, [x8, #0x20]
L0132  b        L0138
L0133  ldr      x8, [x9, #0x20]
L0134  mov      x0, x20
L0135  ldr      x8, [x8, #0xc0]
L0136  ldr      x2, [x8, #0x70]
L0137  bl       ext_00477
L0138  ldr      x8, [x19, #0x18]
L0139  cbz      x8, L0210
L0140  ldr      x8, [x8, #0x18]
L0141  cbz      x8, L0210
L0142  ldr      w9, [x8, #0x18]
L0143  cmp      w9, #5
L0144  b.ls     L0211
L0145  ldr      x0, [x8, #0x48]
L0146  ldr      x20, [x19, #0x30]
L0147  mov      x1, xzr
L0148  bl       FP::op_Explicit
L0149  cbz      x20, L0210
L0150  ldr      w10, [x20, #0x1c]
L0151  ldr      x8, [x20, #0x10]
L0152  ldr      x9, [x22]
L0153  add      w10, w10, #1
L0154  str      w10, [x20, #0x1c]
L0155  cbz      x8, L0210
L0156  ldrsw    x10, [x20, #0x18]
L0157  ldr      w11, [x8, #0x18]
L0158  mov      x1, x0
L0159  cmp      w10, w11
L0160  b.hs     L0166
L0161  add      w9, w10, #1
L0162  add      x8, x8, x10
L0163  str      w9, [x20, #0x18]
L0164  strb     w1, [x8, #0x20]
L0165  b        L0171
L0166  ldr      x8, [x9, #0x20]
L0167  mov      x0, x20
L0168  ldr      x8, [x8, #0xc0]
L0169  ldr      x2, [x8, #0x70]
L0170  bl       ext_00477
L0171  ldr      x8, [x19, #0x18]
L0172  cbz      x8, L0210
L0173  ldr      x8, [x8, #0x18]
L0174  cbz      x8, L0210
L0175  ldr      w9, [x8, #0x18]
L0176  cmp      w9, #6
L0177  b.ls     L0211
L0178  ldr      x0, [x8, #0x50]
L0179  ldr      x19, [x19, #0x30]
L0180  mov      x1, xzr
L0181  bl       FP::op_Explicit
L0182  cbz      x19, L0210
L0183  ldr      w10, [x19, #0x1c]
L0184  ldr      x8, [x19, #0x10]
L0185  ldr      x9, [x22]
L0186  add      w10, w10, #1
L0187  str      w10, [x19, #0x1c]
L0188  cbz      x8, L0210
L0189  ldrsw    x10, [x19, #0x18]
L0190  ldr      w11, [x8, #0x18]
L0191  mov      x1, x0
L0192  cmp      w10, w11
L0193  b.hs     L0202
L0194  add      w9, w10, #1
L0195  add      x8, x8, x10
L0196  str      w9, [x19, #0x18]
L0197  strb     w1, [x8, #0x20]
L0198  ldp      x19, x30, [sp, #0x20]
L0199  ldp      x21, x20, [sp, #0x10]
L0200  ldr      x22, [sp], #0x30
L0201  ret
L0202  ldr      x8, [x9, #0x20]
L0203  mov      x0, x19
L0204  ldp      x19, x30, [sp, #0x20]
L0205  ldp      x21, x20, [sp, #0x10]
L0206  ldr      x8, [x8, #0xc0]
L0207  ldr      x2, [x8, #0x70]
L0208  ldr      x22, [sp], #0x30
L0209  b        ext_00477
L0210  bl       ext_00011
L0211  bl       ext_00012

; 101671  GPSkillAddFeatherWhenStart::OnStart()
L0000  sub      sp, sp, #0x90
L0001  stp      x25, x24, [sp, #0x50]
L0002  stp      x23, x22, [sp, #0x60]
L0003  stp      x21, x20, [sp, #0x70]
L0004  stp      x19, x30, [sp, #0x80]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x9ce]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0xb0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x548]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x9ce]
L0023  stp      xzr, xzr, [sp, #0x40]
L0024  str      xzr, [sp, #0x38]
L0025  ldr      x8, [x19, #0x10]
L0026  cbz      x8, L0156
L0027  ldr      x8, [x8, #0x10]
L0028  cbz      x8, L0156
L0029  ldr      x0, [x8, #0x10]
L0030  cbz      x0, L0156
L0031  mov      x1, xzr
L0032  bl       BattleContext::GetLogicType
L0033  cmp      w0, #4
L0034  b.eq     L0150
L0035  ldr      x8, [x19, #0x10]
L0036  cbz      x8, L0156
L0037  ldr      x8, [x8, #0x10]
L0038  cbz      x8, L0156
L0039  ldr      x8, [x8, #0x10]
L0040  cbz      x8, L0156
L0041  ldr      x8, [x8, #0x78]
L0042  cbz      x8, L0156
L0043  ldr      x8, [x8, #0x60]
L0044  cbz      x8, L0064
L0045  ldrb     w9, [x8, #0x20]
L0046  cmp      w9, #0x1c
L0047  b.hi     L0053
L0048  mov      w10, #1
L0049  lsl      w9, w10, w9
L0050  mov      w10, #0x15f10000
L0051  tst      w9, w10
L0052  b.ne     L0150
L0053  cbz      x8, L0064
L0054  ldrb     w9, [x19, #0x28]
L0055  cbz      w9, L0064
L0056  ldr      x0, [x19, #0x30]
L0057  cbz      x0, L0156
L0058  adrp     x9, ext_00202
L0059  ldr      x9, [x9, #0x548]
L0060  ldrb     w1, [x8, #0x20]
L0061  ldr      x2, [x9]
L0062  bl       ext_00478
L0063  tbnz     w0, #0x1f, L0150
L0064  adrp     x8, ext_00202
L0065  ldr      x8, [x8, #0xb0]
L0066  ldr      x0, [x8]
L0067  bl       ext_00030
L0068  cbz      x0, L0156
L0069  ldr      w1, [x19, #0x24]
L0070  mov      x2, xzr
L0071  bl       DropItemConfigMgr::GetDropItemCfg
L0072  cbz      x0, L0150
L0073  ldrb     w8, [x19, #0x20]
L0074  cbz      w8, L0150
L0075  adrp     x24, ext_00001
L0076  adrp     x25, ext_00001
L0077  ldr      x24, [x24, #0x688]
L0078  ldr      x25, [x25, #0x698]
L0079  mov      x20, x0
L0080  mov      w23, wzr
L0081  ldr      x8, [x19, #0x10]
L0082  cbz      x8, L0156
L0083  ldr      x8, [x8, #0x10]
L0084  cbz      x8, L0156
L0085  ldr      x8, [x8, #0x10]
L0086  cbz      x8, L0156
L0087  ldr      x0, [x8, #0x30]
L0088  cbz      x0, L0156
L0089  mov      w2, #4
L0090  mov      w1, wzr
L0091  mov      x3, xzr
L0092  bl       TSRandom::Next
L0093  ldr      x8, [x19, #0x10]
L0094  cbz      x8, L0156
L0095  ldr      x8, [x8, #0x10]
L0096  cbz      x8, L0156
L0097  ldr      x8, [x8, #0x10]
L0098  cbz      x8, L0156
L0099  ldr      x8, [x8, #0x30]
L0100  cbz      x8, L0156
L0101  neg      w21, w0
L0102  mov      w1, #-2
L0103  mov      w2, #2
L0104  mov      x0, x8
L0105  mov      x3, xzr
L0106  bl       TSRandom::Next
L0107  ldr      x8, [x24]
L0108  mov      w22, w0
L0109  ldr      w9, [x8, #0xe0]
L0110  cbnz     w9, L0113
L0111  mov      x0, x8
L0112  bl       ext_00016
L0113  add      x0, sp, #0x38
L0114  mov      w1, w21
L0115  mov      w2, wzr
L0116  mov      w3, w22
L0117  mov      x4, xzr
L0118  bl       TSVector::.ctor
L0119  ldr      x8, [x19, #0x10]
L0120  cbz      x8, L0156
L0121  ldur     q0, [sp, #0x38]
L0122  ldr      x9, [sp, #0x48]
L0123  ldr      x0, [x25]
L0124  ldr      x21, [x8, #0x48]
L0125  str      q0, [sp, #0x20]
L0126  str      x9, [sp, #0x30]
L0127  ldr      w9, [x0, #0xe0]
L0128  cbnz     w9, L0133
L0129  bl       ext_00016
L0130  ldr      x8, [x19, #0x10]
L0131  cbz      x8, L0156
L0132  ldr      x0, [x25]
L0133  cbz      x21, L0156
L0134  ldr      x9, [x0, #0xb8]
L0135  ldr      q0, [sp, #0x20]
L0136  ldr      x10, [sp, #0x30]
L0137  ldr      x4, [x8, #0x18]
L0138  ldr      x3, [x9, #0x30]
L0139  mov      x2, sp
L0140  mov      x0, x21
L0141  mov      x1, x20
L0142  mov      x5, xzr
L0143  str      q0, [sp]
L0144  str      x10, [sp, #0x10]
L0145  bl       BattleDropItemMgr::InstanceDropClickItemEntity
L0146  ldrb     w8, [x19, #0x20]
L0147  add      w23, w23, #1
L0148  cmp      w23, w8
L0149  b.lo     L0081
L0150  ldp      x19, x30, [sp, #0x80]
L0151  ldp      x21, x20, [sp, #0x70]
L0152  ldp      x23, x22, [sp, #0x60]
L0153  ldp      x25, x24, [sp, #0x50]
L0154  add      sp, sp, #0x90
L0155  ret
L0156  bl       ext_00011

; 101672  GPSkillAddFeatherWhenStart::.ctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00202
L0005  adrp     x20, ext_00202
L0006  ldrb     w8, [x21, #0x9cf]
L0007  ldr      x22, [x22, #0x508]
L0008  ldr      x20, [x20, #0x510]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x510]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x508]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x21, #0x9cf]
L0019  ldr      x0, [x22]
L0020  bl       ext_00004
L0021  ldr      x1, [x20]
L0022  mov      x20, x0
L0023  bl       ext_00479
L0024  str      x20, [x19, #0x30]
L0025  mov      x0, x19
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  mov      x1, xzr
L0029  ldr      x22, [sp], #0x30
L0030  b        ext_00015
