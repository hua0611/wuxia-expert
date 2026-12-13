; 102216  TeachLevelHelper::get_LastFinishTargetID()
L0000  ldr      w0, [x0, #0x3c]
L0001  ret

; 102217  TeachLevelHelper::.ctor(logic)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x25, ext_00202
L0006  adrp     x21, ext_00202
L0007  adrp     x23, ext_00202
L0008  adrp     x22, ext_00202
L0009  ldrb     w8, [x24, #0xb19]
L0010  ldr      x25, [x25, #0xeb8]
L0011  ldr      x21, [x21, #0xec0]
L0012  ldr      x23, [x23, #0x248]
L0013  ldr      x22, [x22, #0x200]
L0014  mov      x20, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0031
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xec0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xeb8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x200]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x248]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x24, #0xb19]
L0031  ldr      x0, [x25]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x21, x0
L0035  bl       ext_00057
L0036  str      x21, [x19, #0x28]
L0037  ldr      x0, [x23]
L0038  bl       ext_00004
L0039  ldr      x1, [x22]
L0040  mov      x21, x0
L0041  bl       ext_00055
L0042  mov      x0, x19
L0043  mov      x1, xzr
L0044  str      x21, [x19, #0x30]
L0045  bl       ext_00015
L0046  str      x20, [x19, #0x10]
L0047  strb     wzr, [x19, #0x38]
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldp      x23, x22, [sp, #0x10]
L0051  ldp      x25, x24, [sp], #0x40
L0052  ret

; 102218  TeachLevelHelper::Init(levelID)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  adrp     x22, ext_00191
L0008  ldrb     w8, [x21, #0xb1a]
L0009  ldr      x22, [x22, #0xf00]
L0010  mov      w20, w1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0036
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xec8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xed0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xed8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xf00]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xee0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0xee8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0xef0]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0xb1a]
L0036  str      xzr, [sp, #8]
L0037  str      w20, [x19, #0x18]
L0038  str      wzr, [x19, #0x3c]
L0039  ldr      x0, [x22]
L0040  bl       ext_00030
L0041  cbz      x0, L0153
L0042  mov      w1, w20
L0043  mov      x2, xzr
L0044  bl       LevelCfgMgr::GetTeachLevelCfg
L0045  str      x0, [x19, #0x20]
L0046  cbz      x0, L0156
L0047  ldr      x0, [x19, #0x28]
L0048  cbz      x0, L0153
L0049  adrp     x8, ext_00202
L0050  ldr      x8, [x8, #0xec8]
L0051  ldr      x1, [x8]
L0052  bl       ext_00507
L0053  ldr      x8, [x19, #0x20]
L0054  cbz      x8, L0153
L0055  adrp     x24, ext_00202
L0056  adrp     x25, ext_00202
L0057  adrp     x26, ext_00202
L0058  adrp     x27, ext_00202
L0059  adrp     x28, ext_00202
L0060  ldr      x24, [x24, #0xed0]
L0061  ldr      x25, [x25, #0xee0]
L0062  ldr      x26, [x26, #0xef0]
L0063  ldr      x27, [x27, #0xee8]
L0064  ldr      x28, [x28, #0xed8]
L0065  mov      x23, xzr
L0066  ldr      x8, [x8, #0x18]
L0067  cbz      x8, L0153
L0068  ldrsw    x8, [x8, #0x18]
L0069  cmp      x23, x8
L0070  b.ge     L0154
L0071  ldr      x0, [x22]
L0072  bl       ext_00030
L0073  ldr      x8, [x19, #0x20]
L0074  cbz      x8, L0153
L0075  ldr      x8, [x8, #0x18]
L0076  cbz      x8, L0153
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      x23, x9
L0079  b.hs     L0163
L0080  cbz      x0, L0153
L0081  add      x8, x8, x23, lsl #2
L0082  ldr      w1, [x8, #0x20]
L0083  mov      x2, xzr
L0084  bl       LevelCfgMgr::GetTeachLevelTargetCfg
L0085  cbz      x0, L0150
L0086  mov      x20, x0
L0087  ldr      x0, [x19, #0x28]
L0088  cbz      x0, L0153
L0089  ldr      x3, [x24]
L0090  ldrb     w1, [x20, #0x14]
L0091  add      x2, sp, #8
L0092  bl       ext_00071
L0093  tbz      w0, #0, L0111
L0094  ldr      x0, [sp, #8]
L0095  cbz      x0, L0153
L0096  ldr      w10, [x0, #0x1c]
L0097  ldr      x8, [x0, #0x10]
L0098  ldr      x9, [x25]
L0099  add      w10, w10, #1
L0100  str      w10, [x0, #0x1c]
L0101  cbz      x8, L0153
L0102  ldrsw    x10, [x0, #0x18]
L0103  ldr      w11, [x8, #0x18]
L0104  cmp      w10, w11
L0105  b.hs     L0132
L0106  add      w9, w10, #1
L0107  add      x8, x8, x10, lsl #3
L0108  str      w9, [x0, #0x18]
L0109  str      x20, [x8, #0x20]
L0110  b        L0150
L0111  ldr      x0, [x26]
L0112  bl       ext_00004
L0113  ldr      x1, [x27]
L0114  mov      x21, x0
L0115  bl       ext_00055
L0116  cbz      x21, L0153
L0117  ldr      w10, [x21, #0x1c]
L0118  ldr      x8, [x21, #0x10]
L0119  ldr      x9, [x25]
L0120  add      w10, w10, #1
L0121  str      w10, [x21, #0x1c]
L0122  cbz      x8, L0153
L0123  ldrsw    x10, [x21, #0x18]
L0124  ldr      w11, [x8, #0x18]
L0125  cmp      w10, w11
L0126  b.hs     L0138
L0127  add      w9, w10, #1
L0128  add      x8, x8, x10, lsl #3
L0129  str      w9, [x21, #0x18]
L0130  str      x20, [x8, #0x20]
L0131  b        L0144
L0132  ldr      x8, [x9, #0x20]
L0133  mov      x1, x20
L0134  ldr      x8, [x8, #0xc0]
L0135  ldr      x2, [x8, #0x70]
L0136  bl       ext_00075
L0137  b        L0150
L0138  ldr      x8, [x9, #0x20]
L0139  mov      x0, x21
L0140  mov      x1, x20
L0141  ldr      x8, [x8, #0xc0]
L0142  ldr      x2, [x8, #0x70]
L0143  bl       ext_00075
L0144  ldr      x0, [x19, #0x28]
L0145  cbz      x0, L0153
L0146  ldr      x3, [x28]
L0147  ldrb     w1, [x20, #0x14]
L0148  mov      x2, x21
L0149  bl       ext_00514
L0150  ldr      x8, [x19, #0x20]
L0151  add      x23, x23, #1
L0152  cbnz     x8, L0066
L0153  bl       ext_00011
L0154  mov      w8, #1
L0155  strb     w8, [x19, #0x38]
L0156  ldp      x19, x30, [sp, #0x50]
L0157  ldp      x21, x20, [sp, #0x40]
L0158  ldp      x23, x22, [sp, #0x30]
L0159  ldp      x25, x24, [sp, #0x20]
L0160  ldp      x27, x26, [sp, #0x10]
L0161  ldr      x28, [sp], #0x60
L0162  ret
L0163  bl       ext_00012

; 102219  TeachLevelHelper::FinishTarget(targetID)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00137
L0005  ldrb     w8, [x22, #0xb1b]
L0006  ldr      x21, [x21, #0x148]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x148]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xb1b]
L0015  str      w20, [x19, #0x3c]
L0016  ldr      x0, [x21]
L0017  ldr      x19, [x19, #0x10]
L0018  add      x1, sp, #0xc
L0019  str      w20, [sp, #0xc]
L0020  bl       ext_00040
L0021  cbz      x19, L0033
L0022  mov      x2, x0
L0023  mov      w1, #0x429
L0024  mov      x0, x19
L0025  mov      w3, wzr
L0026  mov      w4, wzr
L0027  mov      x5, xzr
L0028  bl       Entity::SendVisualEvent
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011

; 102220  TeachLevelHelper::CheckHeroUpLevelTeachTask(heroID, curLevel)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0xb1c]
L0007  mov      w21, w2
L0008  mov      w20, w1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xef8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xed0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xf00]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xf08]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xf10]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0xf18]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x22, #0xb1c]
L0031  str      xzr, [sp, #8]
L0032  ldr      x0, [x19, #0x28]
L0033  cbz      x0, L0101
L0034  ldrb     w8, [x19, #0x38]
L0035  cbz      w8, L0101
L0036  adrp     x8, ext_00202
L0037  ldr      x8, [x8, #0xf00]
L0038  ldr      x1, [x8]
L0039  bl       ext_00515
L0040  cmp      w0, #1
L0041  b.lt     L0101
L0042  ldr      x0, [x19, #0x28]
L0043  cbz      x0, L0083
L0044  adrp     x8, ext_00202
L0045  ldr      x8, [x8, #0xed0]
L0046  add      x2, sp, #8
L0047  mov      w1, #1
L0048  ldr      x3, [x8]
L0049  bl       ext_00071
L0050  tbz      w0, #0, L0101
L0051  ldr      x0, [sp, #8]
L0052  cbz      x0, L0083
L0053  adrp     x25, ext_00202
L0054  adrp     x23, ext_00202
L0055  adrp     x24, ext_00202
L0056  ldr      x25, [x25, #0xf18]
L0057  ldr      x23, [x23, #0xef8]
L0058  ldr      x24, [x24, #0xf08]
L0059  mov      w22, wzr
L0060  sxtw     x26, w21
L0061  ldr      w8, [x0, #0x18]
L0062  cmp      w22, w8
L0063  b.ge     L0101
L0064  ldr      x2, [x25]
L0065  mov      w1, w22
L0066  bl       ext_00039
L0067  cbz      x0, L0080
L0068  ldr      x8, [x0, #0x18]
L0069  mov      x21, x0
L0070  cbz      x8, L0080
L0071  ldr      w9, [x8, #0x18]
L0072  cmp      w9, #2
L0073  b.lt     L0080
L0074  ldr      w9, [x8, #0x20]
L0075  cmp      w9, w20
L0076  b.ne     L0080
L0077  ldr      w8, [x8, #0x24]
L0078  cmp      x8, x26
L0079  b.le     L0084
L0080  ldr      x0, [sp, #8]
L0081  add      w22, w22, #1
L0082  cbnz     x0, L0061
L0083  bl       ext_00011
L0084  ldr      w1, [x21, #0x10]
L0085  mov      x0, x19
L0086  bl       TeachLevelHelper::FinishTarget
L0087  ldr      x0, [sp, #8]
L0088  cbz      x0, L0083
L0089  ldr      w8, [x0, #0x18]
L0090  cmp      w8, #1
L0091  b.le     L0096
L0092  ldr      x2, [x24]
L0093  mov      w1, w22
L0094  bl       ext_00086
L0095  b        L0101
L0096  ldr      x0, [x19, #0x28]
L0097  cbz      x0, L0083
L0098  ldr      x2, [x23]
L0099  ldrb     w1, [x21, #0x14]
L0100  bl       ext_00516
L0101  ldp      x19, x30, [sp, #0x40]
L0102  ldp      x21, x20, [sp, #0x30]
L0103  ldp      x23, x22, [sp, #0x20]
L0104  ldp      x25, x24, [sp, #0x10]
L0105  ldr      x26, [sp], #0x50
L0106  ret

; 102221  TeachLevelHelper::CheckGetSkillTeachTask(SkillID)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xb1d]
L0007  mov      w20, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xef8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0xed0]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00202
L0017  ldr      x0, [x0, #0xf00]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xf08]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0xf10]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00202
L0026  ldr      x0, [x0, #0xf18]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x21, #0xb1d]
L0030  str      xzr, [sp, #8]
L0031  ldr      x0, [x19, #0x28]
L0032  cbz      x0, L0096
L0033  ldrb     w8, [x19, #0x38]
L0034  cbz      w8, L0096
L0035  adrp     x8, ext_00202
L0036  ldr      x8, [x8, #0xf00]
L0037  ldr      x1, [x8]
L0038  bl       ext_00515
L0039  cmp      w0, #1
L0040  b.lt     L0096
L0041  ldr      x0, [x19, #0x28]
L0042  cbz      x0, L0078
L0043  adrp     x8, ext_00202
L0044  ldr      x8, [x8, #0xed0]
L0045  add      x2, sp, #8
L0046  mov      w1, #2
L0047  ldr      x3, [x8]
L0048  bl       ext_00071
L0049  tbz      w0, #0, L0096
L0050  ldr      x0, [sp, #8]
L0051  cbz      x0, L0078
L0052  adrp     x25, ext_00202
L0053  adrp     x23, ext_00202
L0054  adrp     x24, ext_00202
L0055  ldr      x25, [x25, #0xf18]
L0056  ldr      x23, [x23, #0xef8]
L0057  ldr      x24, [x24, #0xf08]
L0058  mov      w21, wzr
L0059  ldr      w8, [x0, #0x18]
L0060  cmp      w21, w8
L0061  b.ge     L0096
L0062  ldr      x2, [x25]
L0063  mov      w1, w21
L0064  bl       ext_00039
L0065  cbz      x0, L0075
L0066  ldr      x8, [x0, #0x18]
L0067  mov      x22, x0
L0068  cbz      x8, L0075
L0069  ldr      w9, [x8, #0x18]
L0070  cmp      w9, #1
L0071  b.lt     L0075
L0072  ldr      w8, [x8, #0x20]
L0073  cmp      w8, w20
L0074  b.eq     L0079
L0075  ldr      x0, [sp, #8]
L0076  add      w21, w21, #1
L0077  cbnz     x0, L0059
L0078  bl       ext_00011
L0079  ldr      w1, [x22, #0x10]
L0080  mov      x0, x19
L0081  bl       TeachLevelHelper::FinishTarget
L0082  ldr      x0, [sp, #8]
L0083  cbz      x0, L0078
L0084  ldr      w8, [x0, #0x18]
L0085  cmp      w8, #1
L0086  b.le     L0091
L0087  ldr      x2, [x24]
L0088  mov      w1, w21
L0089  bl       ext_00086
L0090  b        L0096
L0091  ldr      x0, [x19, #0x28]
L0092  cbz      x0, L0078
L0093  ldr      x2, [x23]
L0094  ldrb     w1, [x22, #0x14]
L0095  bl       ext_00516
L0096  ldp      x19, x30, [sp, #0x40]
L0097  ldp      x21, x20, [sp, #0x30]
L0098  ldp      x23, x22, [sp, #0x20]
L0099  ldp      x25, x24, [sp, #0x10]
L0100  add      sp, sp, #0x50
L0101  ret

; 102222  TeachLevelHelper::CheckKillAllMonster()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xb1e]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0028
L0008  adrp     x0, ext_00202
L0009  ldr      x0, [x0, #0xef8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0xf08]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0xf10]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0xf18]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xb1e]
L0028  str      xzr, [sp, #8]
L0029  ldr      x0, [x19, #0x28]
L0030  cbz      x0, L0086
L0031  ldrb     w8, [x19, #0x38]
L0032  cbz      w8, L0086
L0033  adrp     x8, ext_00202
L0034  ldr      x8, [x8, #0xf00]
L0035  ldr      x1, [x8]
L0036  bl       ext_00515
L0037  cmp      w0, #1
L0038  b.lt     L0086
L0039  ldr      x0, [x19, #0x28]
L0040  cbz      x0, L0067
L0041  adrp     x8, ext_00202
L0042  ldr      x8, [x8, #0xed0]
L0043  add      x2, sp, #8
L0044  mov      w1, #3
L0045  ldr      x3, [x8]
L0046  bl       ext_00071
L0047  tbz      w0, #0, L0086
L0048  ldr      x0, [sp, #8]
L0049  cbz      x0, L0067
L0050  adrp     x24, ext_00202
L0051  adrp     x22, ext_00202
L0052  adrp     x23, ext_00202
L0053  ldr      x24, [x24, #0xf18]
L0054  ldr      x22, [x22, #0xef8]
L0055  ldr      x23, [x23, #0xf08]
L0056  mov      w20, wzr
L0057  ldr      w8, [x0, #0x18]
L0058  cmp      w20, w8
L0059  b.ge     L0086
L0060  ldr      x2, [x24]
L0061  mov      w1, w20
L0062  bl       ext_00039
L0063  cbnz     x0, L0068
L0064  ldr      x0, [sp, #8]
L0065  add      w20, w20, #1
L0066  cbnz     x0, L0057
L0067  bl       ext_00011
L0068  ldr      w1, [x0, #0x10]
L0069  mov      x21, x0
L0070  mov      x0, x19
L0071  bl       TeachLevelHelper::FinishTarget
L0072  ldr      x0, [sp, #8]
L0073  cbz      x0, L0067
L0074  ldr      w8, [x0, #0x18]
L0075  cmp      w8, #1
L0076  b.le     L0081
L0077  ldr      x2, [x23]
L0078  mov      w1, w20
L0079  bl       ext_00086
L0080  b        L0086
L0081  ldr      x0, [x19, #0x28]
L0082  cbz      x0, L0067
L0083  ldr      x2, [x22]
L0084  ldrb     w1, [x21, #0x14]
L0085  bl       ext_00516
L0086  ldp      x19, x30, [sp, #0x30]
L0087  ldp      x21, x20, [sp, #0x20]
L0088  ldp      x23, x22, [sp, #0x10]
L0089  ldr      x24, [sp], #0x40
L0090  ret

; 102223  TeachLevelHelper::CheckRecoveredTargetState()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xb1f]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00202
L0011  ldr      x0, [x0, #0xf00]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x380]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xd60]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00202
L0020  ldr      x0, [x0, #0xbd0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00202
L0023  ldr      x0, [x0, #0x298]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xe68]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00202
L0029  ldr      x0, [x0, #0xbd8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00202
L0032  ldr      x0, [x0, #0x2a0]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xb1f]
L0036  ldr      x0, [x19, #0x28]
L0037  cbz      x0, L0132
L0038  ldrb     w8, [x19, #0x38]
L0039  cbz      w8, L0132
L0040  adrp     x8, ext_00202
L0041  ldr      x8, [x8, #0xf00]
L0042  ldr      x1, [x8]
L0043  bl       ext_00515
L0044  cmp      w0, #1
L0045  b.lt     L0132
L0046  ldr      x0, [x19, #0x10]
L0047  cbz      x0, L0132
L0048  mov      x1, xzr
L0049  bl       BattleLevelLogic::GetAllBattlePlayer
L0050  cbz      x0, L0139
L0051  ldr      w8, [x0, #0x18]
L0052  mov      x20, x0
L0053  cmp      w8, #1
L0054  b.lt     L0132
L0055  adrp     x26, ext_00202
L0056  adrp     x27, ext_00191
L0057  adrp     x28, ext_00202
L0058  ldr      x26, [x26, #0xbd8]
L0059  ldr      x27, [x27, #0xe68]
L0060  ldr      x28, [x28, #0x2a0]
L0061  mov      w21, wzr
L0062  ldr      x2, [x26]
L0063  mov      x0, x20
L0064  mov      w1, w21
L0065  bl       ext_00039
L0066  cbz      x0, L0128
L0067  mov      x1, xzr
L0068  mov      x22, x0
L0069  bl       BattlePlayer::GetHeroList
L0070  cbz      x0, L0139
L0071  ldr      w8, [x0, #0x18]
L0072  mov      x23, x0
L0073  cmp      w8, #1
L0074  b.lt     L0098
L0075  mov      w24, wzr
L0076  ldr      x2, [x27]
L0077  mov      x0, x23
L0078  mov      w1, w24
L0079  bl       ext_00039
L0080  mov      x1, xzr
L0081  mov      x2, xzr
L0082  mov      x25, x0
L0083  bl       ActorEntity::op_Inequality
L0084  tbz      w0, #0, L0094
L0085  cbz      x25, L0139
L0086  ldr      x8, [x25]
L0087  mov      x0, x25
L0088  ldp      x9, x1, [x8, #0x1a8]
L0089  blr      x9
L0090  ldr      w2, [x25, #0x29c]
L0091  mov      w1, w0
L0092  mov      x0, x19
L0093  bl       TeachLevelHelper::CheckHeroUpLevelTeachTask
L0094  ldr      w8, [x23, #0x18]
L0095  add      w24, w24, #1
L0096  cmp      w24, w8
L0097  b.lt     L0076
L0098  ldr      x1, [x19, #0x30]
L0099  mov      x0, x22
L0100  mov      x2, xzr
L0101  bl       BattlePlayer::GetAllSelectSkillId
L0102  ldr      x0, [x19, #0x30]
L0103  cbz      x0, L0139
L0104  mov      w22, wzr
L0105  ldr      w2, [x0, #0x18]
L0106  cmp      w22, w2
L0107  b.ge     L0119
L0108  ldr      x2, [x28]
L0109  mov      w1, w22
L0110  bl       ext_00039
L0111  cbz      x0, L0139
L0112  ldr      w1, [x0, #0x14]
L0113  mov      x0, x19
L0114  bl       TeachLevelHelper::CheckGetSkillTeachTask
L0115  ldr      x0, [x19, #0x30]
L0116  add      w22, w22, #1
L0117  cbnz     x0, L0105
L0118  b        L0139
L0119  ldr      w8, [x0, #0x1c]
L0120  cmp      w2, #1
L0121  add      w8, w8, #1
L0122  stp      wzr, w8, [x0, #0x18]
L0123  b.lt     L0128
L0124  ldr      x0, [x0, #0x10]
L0125  mov      w1, wzr
L0126  mov      x3, xzr
L0127  bl       ext_00059
L0128  ldr      w8, [x20, #0x18]
L0129  add      w21, w21, #1
L0130  cmp      w21, w8
L0131  b.lt     L0062
L0132  ldp      x19, x30, [sp, #0x50]
L0133  ldp      x21, x20, [sp, #0x40]
L0134  ldp      x23, x22, [sp, #0x30]
L0135  ldp      x25, x24, [sp, #0x20]
L0136  ldp      x27, x26, [sp, #0x10]
L0137  ldr      x28, [sp], #0x60
L0138  ret
L0139  bl       ext_00011

; 102224  TeachLevelHelper::CheckFinsihTargetTask()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb20]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xf00]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xb20]
L0011  ldr      x0, [x19, #0x28]
L0012  cbz      x0, L0020
L0013  adrp     x8, ext_00202
L0014  ldr      x8, [x8, #0xf00]
L0015  ldr      x1, [x8]
L0016  bl       ext_00515
L0017  cmp      w0, #1
L0018  cset     w0, lt
L0019  b        L0021
L0020  mov      w0, #1
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret

; 102225  TeachLevelHelper::DestoryAll()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xb21]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00202
L0007  ldr      x0, [x0, #0xec8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00202
L0010  ldr      x0, [x0, #0x380]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xb21]
L0014  ldr      x0, [x19, #0x28]
L0015  str      xzr, [x19, #0x20]
L0016  strb     wzr, [x19, #0x38]
L0017  str      wzr, [x19, #0x3c]
L0018  cbz      x0, L0039
L0019  adrp     x8, ext_00202
L0020  ldr      x8, [x8, #0xec8]
L0021  ldr      x1, [x8]
L0022  bl       ext_00507
L0023  ldr      x8, [x19, #0x30]
L0024  cbz      x8, L0039
L0025  ldp      w2, w9, [x8, #0x18]
L0026  add      w9, w9, #1
L0027  cmp      w2, #1
L0028  stp      wzr, w9, [x8, #0x18]
L0029  b.lt     L0036
L0030  ldr      x0, [x8, #0x10]
L0031  ldp      x19, x30, [sp, #0x10]
L0032  mov      w1, wzr
L0033  mov      x3, xzr
L0034  ldr      x20, [sp], #0x20
L0035  b        ext_00059
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011
