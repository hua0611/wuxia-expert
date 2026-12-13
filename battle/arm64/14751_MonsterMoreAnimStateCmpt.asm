; 99457  MonsterMoreAnimStateCmpt::InitData()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x11, [x0, #0x48]
L0002  str      xzr, [x0, #0x20]
L0003  cbz      x11, L0017
L0004  ldr      x9, [x11, #0x18]
L0005  cmp      w9, #1
L0006  b.lt     L0017
L0007  and      x9, x9, #0xffffffff
L0008  mov      x8, xzr
L0009  sxtw     x10, w9
L0010  add      x11, x11, #0x20
L0011  cmp      x8, x9
L0012  b.hs     L0019
L0013  str      wzr, [x11, x8, lsl #2]
L0014  add      x8, x8, #1
L0015  cmp      x8, x10
L0016  b.lt     L0011
L0017  ldr      x30, [sp], #0x10
L0018  ret
L0019  bl       ext_00012

; 99458  MonsterMoreAnimStateCmpt::Awake()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00137
L0005  ldrb     w8, [x20, #0xe99]
L0006  ldr      x21, [x21, #0x140]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0050
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x980]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x318]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x130]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0xb40]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00184
L0022  ldr      x0, [x0, #0xa60]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00137
L0025  ldr      x0, [x0, #0x320]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x140]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00018
L0031  ldr      x0, [x0, #0xea8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00241
L0034  ldr      x0, [x0, #0x7b0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00241
L0037  ldr      x0, [x0, #0x7b8]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00241
L0040  ldr      x0, [x0, #0x7c0]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00241
L0043  ldr      x0, [x0, #0x7c8]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00241
L0046  ldr      x0, [x0, #0x7d0]
L0047  bl       ext_00002
L0048  mov      w8, #1
L0049  strb     w8, [x20, #0xe99]
L0050  ldr      x0, [x21]
L0051  bl       ext_00030
L0052  ldr      x8, [x19, #0x10]
L0053  cbz      x8, L0194
L0054  ldr      x9, [x8]
L0055  mov      x20, x0
L0056  mov      x0, x8
L0057  ldp      x10, x1, [x9, #0x1a8]
L0058  blr      x10
L0059  cbz      x20, L0194
L0060  mov      w1, w0
L0061  mov      x0, x20
L0062  mov      x2, xzr
L0063  bl       MonsterConfigMgr::GetMonsterCfg
L0064  str      x0, [x19, #0x30]
L0065  mov      x0, x19
L0066  str      wzr, [x19, #0x1c]
L0067  bl       MonsterMoreAnimStateCmpt::InitData
L0068  ldr      x8, [x19, #0x10]
L0069  cbz      x8, L0194
L0070  adrp     x9, ext_00001
L0071  ldr      x9, [x9, #0x980]
L0072  adrp     x21, ext_00241
L0073  ldr      x20, [x8, #0x200]
L0074  ldr      x0, [x9]
L0075  ldr      x21, [x21, #0x7b8]
L0076  bl       ext_00004
L0077  ldr      x2, [x21]
L0078  mov      x1, x19
L0079  mov      x3, xzr
L0080  mov      x21, x0
L0081  bl       ext_00028
L0082  cbz      x20, L0194
L0083  adrp     x8, ext_00184
L0084  ldr      x8, [x8, #0xb40]
L0085  mov      w1, #0x18
L0086  mov      x0, x20
L0087  mov      x2, x21
L0088  ldr      x4, [x8]
L0089  mov      x3, x19
L0090  bl       ext_00211
L0091  ldr      x8, [x19, #0x10]
L0092  cbz      x8, L0194
L0093  adrp     x22, ext_00137
L0094  ldr      x22, [x22, #0x318]
L0095  adrp     x21, ext_00241
L0096  ldr      x20, [x8, #0x200]
L0097  ldr      x0, [x22]
L0098  ldr      x21, [x21, #0x7c8]
L0099  bl       ext_00004
L0100  ldr      x2, [x21]
L0101  mov      x1, x19
L0102  mov      x3, xzr
L0103  mov      x21, x0
L0104  bl       ext_00177
L0105  cbz      x20, L0194
L0106  adrp     x23, ext_00137
L0107  ldr      x23, [x23, #0x320]
L0108  mov      w1, #0xe
L0109  mov      x0, x20
L0110  mov      x2, x21
L0111  ldr      x4, [x23]
L0112  mov      x3, x19
L0113  bl       ext_00178
L0114  ldr      x8, [x19, #0x10]
L0115  cbz      x8, L0194
L0116  ldr      x0, [x22]
L0117  adrp     x21, ext_00241
L0118  ldr      x20, [x8, #0x200]
L0119  ldr      x21, [x21, #0x7c0]
L0120  bl       ext_00004
L0121  ldr      x2, [x21]
L0122  mov      x1, x19
L0123  mov      x3, xzr
L0124  mov      x21, x0
L0125  bl       ext_00177
L0126  cbz      x20, L0194
L0127  ldr      x4, [x23]
L0128  mov      w1, #0xf
L0129  mov      x0, x20
L0130  mov      x2, x21
L0131  mov      x3, x19
L0132  bl       ext_00178
L0133  ldr      x8, [x19, #0x10]
L0134  cbz      x8, L0194
L0135  adrp     x9, ext_00137
L0136  ldr      x9, [x9, #0x130]
L0137  adrp     x21, ext_00241
L0138  ldr      x20, [x8, #0x200]
L0139  ldr      x0, [x9]
L0140  ldr      x21, [x21, #0x7b0]
L0141  bl       ext_00004
L0142  ldr      x2, [x21]
L0143  mov      x1, x19
L0144  mov      x3, xzr
L0145  mov      x21, x0
L0146  bl       ext_00170
L0147  cbz      x20, L0194
L0148  adrp     x8, ext_00184
L0149  ldr      x8, [x8, #0xa60]
L0150  mov      w1, #0xa
L0151  mov      x0, x20
L0152  mov      x2, x21
L0153  ldr      x4, [x8]
L0154  mov      x3, x19
L0155  bl       ext_00209
L0156  ldr      x8, [x19, #0x10]
L0157  cbz      x8, L0194
L0158  ldr      x0, [x8, #0x78]
L0159  mov      x1, xzr
L0160  mov      x2, xzr
L0161  str      x0, [x19, #0x40]
L0162  bl       ActorEntity::op_Inequality
L0163  tbz      w0, #0, L0189
L0164  ldr      x8, [x19, #0x40]
L0165  cbz      x8, L0194
L0166  ldr      x0, [x22]
L0167  adrp     x21, ext_00241
L0168  ldr      x20, [x8, #0x200]
L0169  ldr      x21, [x21, #0x7d0]
L0170  bl       ext_00004
L0171  ldr      x2, [x21]
L0172  mov      x1, x19
L0173  mov      x3, xzr
L0174  mov      x21, x0
L0175  bl       ext_00177
L0176  cbz      x20, L0194
L0177  ldr      x4, [x23]
L0178  adrp     x22, ext_00018
L0179  ldr      x22, [x22, #0xea8]
L0180  mov      w1, #0xe
L0181  mov      x0, x20
L0182  mov      x2, x21
L0183  mov      x3, x19
L0184  bl       ext_00178
L0185  ldr      x0, [x22]
L0186  mov      w1, #0xa
L0187  bl       ext_00007
L0188  str      x0, [x19, #0x48]
L0189  mov      x0, x19
L0190  ldp      x19, x30, [sp, #0x20]
L0191  ldp      x21, x20, [sp, #0x10]
L0192  ldp      x23, x22, [sp], #0x30
L0193  b        MonsterMoreAnimStateCmpt::CheckTimeToNextState
L0194  bl       ext_00011

; 99459  MonsterMoreAnimStateCmpt::FixedUpdate(deltaTime)
L0000  b        MonsterMoreAnimStateCmpt::CheckDisTargetNearly

; 99460  MonsterMoreAnimStateCmpt::OnDestroy()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe9a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0042
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x318]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x130]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xc00]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xa80]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x338]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x7b0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x7b8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x7c0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0x7c8]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0x7d0]
L0039  bl       ext_00002
L0040  mov      w8, #1
L0041  strb     w8, [x20, #0xe9a]
L0042  mov      x0, x19
L0043  mov      x1, xzr
L0044  bl       ActorEntityCmpt::get_Context
L0045  cbz      x0, L0174
L0046  ldr      x0, [x0, #0x58]
L0047  cbz      x0, L0174
L0048  add      x1, x19, #0x38
L0049  mov      x2, xzr
L0050  bl       FTimerMgr::DestroyTimer
L0051  mov      x0, x19
L0052  mov      x1, xzr
L0053  bl       ActorEntityCmpt::get_Context
L0054  cbz      x0, L0174
L0055  ldr      x0, [x0, #0x58]
L0056  cbz      x0, L0174
L0057  add      x1, x19, #0x50
L0058  mov      x2, xzr
L0059  bl       FTimerMgr::DestroyTimer
L0060  ldr      x8, [x19, #0x10]
L0061  cbz      x8, L0174
L0062  adrp     x9, ext_00001
L0063  ldr      x9, [x9, #0x980]
L0064  adrp     x21, ext_00241
L0065  ldr      x20, [x8, #0x200]
L0066  ldr      x0, [x9]
L0067  ldr      x21, [x21, #0x7b8]
L0068  bl       ext_00004
L0069  ldr      x2, [x21]
L0070  mov      x1, x19
L0071  mov      x3, xzr
L0072  mov      x21, x0
L0073  bl       ext_00028
L0074  cbz      x20, L0174
L0075  adrp     x8, ext_00184
L0076  ldr      x8, [x8, #0xc00]
L0077  mov      w1, #0x18
L0078  mov      x0, x20
L0079  mov      x2, x21
L0080  ldr      x3, [x8]
L0081  bl       ext_00212
L0082  ldr      x8, [x19, #0x10]
L0083  cbz      x8, L0174
L0084  adrp     x22, ext_00137
L0085  ldr      x22, [x22, #0x318]
L0086  adrp     x21, ext_00241
L0087  ldr      x20, [x8, #0x200]
L0088  ldr      x0, [x22]
L0089  ldr      x21, [x21, #0x7c8]
L0090  bl       ext_00004
L0091  ldr      x2, [x21]
L0092  mov      x1, x19
L0093  mov      x3, xzr
L0094  mov      x21, x0
L0095  bl       ext_00177
L0096  cbz      x20, L0174
L0097  adrp     x23, ext_00137
L0098  ldr      x23, [x23, #0x338]
L0099  mov      w1, #0xe
L0100  mov      x0, x20
L0101  mov      x2, x21
L0102  ldr      x3, [x23]
L0103  bl       ext_00179
L0104  ldr      x8, [x19, #0x10]
L0105  cbz      x8, L0174
L0106  ldr      x0, [x22]
L0107  adrp     x21, ext_00241
L0108  ldr      x20, [x8, #0x200]
L0109  ldr      x21, [x21, #0x7c0]
L0110  bl       ext_00004
L0111  ldr      x2, [x21]
L0112  mov      x1, x19
L0113  mov      x3, xzr
L0114  mov      x21, x0
L0115  bl       ext_00177
L0116  cbz      x20, L0174
L0117  ldr      x3, [x23]
L0118  mov      w1, #0xf
L0119  mov      x0, x20
L0120  mov      x2, x21
L0121  bl       ext_00179
L0122  ldr      x8, [x19, #0x10]
L0123  cbz      x8, L0174
L0124  adrp     x9, ext_00137
L0125  ldr      x9, [x9, #0x130]
L0126  adrp     x21, ext_00241
L0127  ldr      x20, [x8, #0x200]
L0128  ldr      x0, [x9]
L0129  ldr      x21, [x21, #0x7b0]
L0130  bl       ext_00004
L0131  ldr      x2, [x21]
L0132  mov      x1, x19
L0133  mov      x3, xzr
L0134  mov      x21, x0
L0135  bl       ext_00170
L0136  cbz      x20, L0174
L0137  adrp     x8, ext_00184
L0138  ldr      x8, [x8, #0xa80]
L0139  mov      w1, #0xa
L0140  mov      x0, x20
L0141  mov      x2, x21
L0142  ldr      x3, [x8]
L0143  bl       ext_00210
L0144  ldr      x0, [x19, #0x40]
L0145  mov      x1, xzr
L0146  mov      x2, xzr
L0147  bl       ActorEntity::op_Inequality
L0148  tbz      w0, #0, L0170
L0149  ldr      x8, [x19, #0x40]
L0150  cbz      x8, L0174
L0151  ldr      x0, [x22]
L0152  adrp     x21, ext_00241
L0153  ldr      x20, [x8, #0x200]
L0154  ldr      x21, [x21, #0x7d0]
L0155  bl       ext_00004
L0156  ldr      x2, [x21]
L0157  mov      x1, x19
L0158  mov      x3, xzr
L0159  mov      x21, x0
L0160  bl       ext_00177
L0161  cbz      x20, L0174
L0162  ldr      x3, [x23]
L0163  mov      x0, x20
L0164  mov      x2, x21
L0165  ldp      x19, x30, [sp, #0x20]
L0166  ldp      x21, x20, [sp, #0x10]
L0167  mov      w1, #0xe
L0168  ldp      x23, x22, [sp], #0x30
L0169  b        ext_00179
L0170  ldp      x19, x30, [sp, #0x20]
L0171  ldp      x21, x20, [sp, #0x10]
L0172  ldp      x23, x22, [sp], #0x30
L0173  ret
L0174  bl       ext_00011

; 99461  MonsterMoreAnimStateCmpt::CheckDisTargetNearly()
L0000  sub      sp, sp, #0x90
L0001  str      x26, [sp, #0x40]
L0002  stp      x25, x24, [sp, #0x50]
L0003  stp      x23, x22, [sp, #0x60]
L0004  stp      x21, x20, [sp, #0x70]
L0005  stp      x19, x30, [sp, #0x80]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xe9b]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0051
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf88]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xf90]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xf98]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x698]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xfa0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xcb0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00017
L0029  ldr      x0, [x0, #0x958]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xed0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00017
L0035  ldr      x0, [x0, #0x980]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0xed8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00191
L0041  ldr      x0, [x0, #0xee0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00017
L0044  ldr      x0, [x0, #0x960]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00018
L0047  ldr      x0, [x0, #0xc70]
L0048  bl       ext_00002
L0049  mov      w8, #1
L0050  strb     w8, [x20, #0xe9b]
L0051  stp      xzr, xzr, [sp, #0x28]
L0052  str      xzr, [sp, #0x20]
L0053  ldr      x9, [x19, #0x30]
L0054  cbz      x9, L0152
L0055  ldrb     w8, [x9, #0xa1]
L0056  cbz      w8, L0152
L0057  ldrsw    x8, [x19, #0x1c]
L0058  cmp      w8, #4
L0059  b.gt     L0152
L0060  ldr      x9, [x9, #0xa8]
L0061  cbz      x9, L0159
L0062  ldr      w10, [x9, #0x18]
L0063  cmp      w8, w10
L0064  b.hs     L0160
L0065  add      x8, x9, x8, lsl #3
L0066  ldr      x20, [x8, #0x20]
L0067  cbz      x20, L0152
L0068  adrp     x8, ext_00191
L0069  ldr      x8, [x8, #0xed8]
L0070  ldrb     w1, [x20, #0x10]
L0071  add      x0, sp, #8
L0072  strh     wzr, [sp, #8]
L0073  ldr      x2, [x8]
L0074  bl       ext_00256
L0075  ldrh     w8, [sp, #8]
L0076  tst      w8, #0xff
L0077  b.eq     L0152
L0078  adrp     x9, ext_00017
L0079  ldr      x9, [x9, #0x980]
L0080  lsr      w1, w8, #8
L0081  add      x0, sp, #8
L0082  str      xzr, [sp, #8]
L0083  ldr      x2, [x9]
L0084  bl       ext_00227
L0085  ldr      x8, [sp, #8]
L0086  lsr      x9, x8, #0x20
L0087  cmp      x9, #6
L0088  b.ne     L0152
L0089  tst      w8, #0xff
L0090  b.eq     L0152
L0091  ldr      x8, [x19, #0x10]
L0092  cbz      x8, L0159
L0093  ldr      x9, [x8, #0x10]
L0094  cbz      x9, L0159
L0095  ldr      x0, [x9, #0x40]
L0096  cbz      x0, L0159
L0097  ldr      w1, [x8, #0x58]
L0098  mov      x2, xzr
L0099  bl       ActorEntityMgr::GetAllEnemyActors
L0100  cbz      x0, L0159
L0101  ldr      w8, [x0, #0x18]
L0102  cmp      w8, #1
L0103  b.lt     L0152
L0104  adrp     x8, ext_00001
L0105  ldr      x8, [x8, #0xfa0]
L0106  adrp     x24, ext_00001
L0107  ldr      x24, [x24, #0xf90]
L0108  adrp     x26, ext_00001
L0109  ldr      x1, [x8]
L0110  adrp     x23, ext_00001
L0111  adrp     x25, ext_00018
L0112  ldr      x26, [x26, #0x698]
L0113  ldr      x23, [x23, #0xf88]
L0114  ldr      x25, [x25, #0xc70]
L0115  add      x8, sp, #8
L0116  bl       ext_00126
L0117  ldur     q0, [sp, #8]
L0118  ldr      x8, [sp, #0x18]
L0119  str      q0, [sp, #0x20]
L0120  str      x8, [sp, #0x30]
L0121  ldr      x1, [x24]
L0122  add      x0, sp, #0x20
L0123  bl       ext_00127
L0124  tbz      w0, #0, L0149
L0125  ldr      x1, [x19, #0x10]
L0126  ldr      x2, [sp, #0x30]
L0127  bl       MonsterMoreAnimStateCmpt::GetDistance
L0128  mov      x21, x0
L0129  ldr      x0, [x26]
L0130  ldr      w22, [x20, #0x14]
L0131  ldr      w8, [x0, #0xe0]
L0132  cbnz     w8, L0134
L0133  bl       ext_00016
L0134  mov      w0, w22
L0135  mov      x1, xzr
L0136  bl       FP::op_Implicit
L0137  mov      x1, x0
L0138  mov      x0, x21
L0139  mov      x2, xzr
L0140  bl       FP::op_LessThanOrEqual
L0141  tbz      w0, #0, L0121
L0142  ldr      w8, [x19, #0x1c]
L0143  add      w8, w8, #1
L0144  str      w8, [x19, #0x1c]
L0145  ldr      x2, [x25]
L0146  mov      x0, x19
L0147  mov      x1, x20
L0148  bl       MonsterMoreAnimStateCmpt::TriggerMoreState
L0149  ldr      x1, [x23]
L0150  add      x0, sp, #0x20
L0151  bl       ext_00128
L0152  ldp      x19, x30, [sp, #0x80]
L0153  ldp      x21, x20, [sp, #0x70]
L0154  ldp      x23, x22, [sp, #0x60]
L0155  ldp      x25, x24, [sp, #0x50]
L0156  ldr      x26, [sp, #0x40]
L0157  add      sp, sp, #0x90
L0158  ret
L0159  bl       ext_00011
L0160  bl       ext_00012
L0161  b        L0166
L0162  b        L0166
L0163  b        L0166
L0164  b        L0166
L0165  b        L0166
L0166  mov      x19, x0
L0167  cmp      w1, #1
L0168  b.ne     L0179
L0169  mov      x0, x19
L0170  bl       ext_00129
L0171  ldr      x20, [x0]
L0172  bl       ext_00130
L0173  ldr      x1, [x23]
L0174  add      x0, sp, #0x20
L0175  bl       ext_00128
L0176  cbz      x20, L0152
L0177  mov      x0, x20
L0178  bl       ext_00131
L0179  mov      x20, xzr
L0180  b        L0182
L0181  mov      x19, x0
L0182  ldr      x1, [x23]
L0183  add      x0, sp, #0x20
L0184  bl       ext_00128
L0185  cbnz     x20, L0188
L0186  mov      x0, x19
L0187  bl       ext_00132
L0188  mov      x0, x20
L0189  bl       ext_00131
L0190  bl       ext_00133

; 99462  MonsterMoreAnimStateCmpt::GetDistance(actorEntity1, actorEntity2)
L0000  sub      sp, sp, #0xb0
L0001  stp      x21, x20, [sp, #0x90]
L0002  stp      x19, x30, [sp, #0xa0]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe9c]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x688]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xe9c]
L0013  cbz      x20, L0053
L0014  add      x8, sp, #0x50
L0015  mov      x0, x20
L0016  mov      x1, xzr
L0017  bl       ActorEntity::get_Position
L0018  ldr      q0, [sp, #0x50]
L0019  ldr      x8, [sp, #0x60]
L0020  str      q0, [sp, #0x70]
L0021  str      x8, [sp, #0x80]
L0022  cbz      x19, L0053
L0023  adrp     x20, ext_00001
L0024  ldr      x20, [x20, #0x688]
L0025  add      x8, sp, #0x38
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  bl       ActorEntity::get_Position
L0029  ldur     q0, [sp, #0x38]
L0030  ldr      x8, [sp, #0x48]
L0031  ldr      x0, [x20]
L0032  str      q0, [sp, #0x50]
L0033  str      x8, [sp, #0x60]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  ldr      q0, [sp, #0x70]
L0038  ldr      x8, [sp, #0x80]
L0039  ldr      q1, [sp, #0x50]
L0040  ldr      x9, [sp, #0x60]
L0041  add      x0, sp, #0x20
L0042  mov      x1, sp
L0043  mov      x2, xzr
L0044  str      q0, [sp, #0x20]
L0045  str      x8, [sp, #0x30]
L0046  str      q1, [sp]
L0047  str      x9, [sp, #0x10]
L0048  bl       TSVector::Distance
L0049  ldp      x19, x30, [sp, #0xa0]
L0050  ldp      x21, x20, [sp, #0x90]
L0051  add      sp, sp, #0xb0
L0052  ret
L0053  bl       ext_00011

; 99463  MonsterMoreAnimStateCmpt::OnActorStateChange(oldVal, newVal)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xe9d]
L0005  mov      w20, w2
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0031
L0008  adrp     x0, ext_00017
L0009  ldr      x0, [x0, #0x958]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00017
L0015  ldr      x0, [x0, #0x980]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xed8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xee0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00017
L0024  ldr      x0, [x0, #0x960]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00018
L0027  ldr      x0, [x0, #0xc70]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0xe9d]
L0031  cmp      w20, #0xa
L0032  b.ne     L0080
L0033  ldr      x9, [x19, #0x30]
L0034  cbz      x9, L0080
L0035  ldrb     w8, [x9, #0xa1]
L0036  cbz      w8, L0080
L0037  ldrsw    x8, [x19, #0x1c]
L0038  cmp      w8, #4
L0039  b.gt     L0080
L0040  ldr      x9, [x9, #0xa8]
L0041  cbz      x9, L0084
L0042  ldr      w10, [x9, #0x18]
L0043  cmp      w8, w10
L0044  b.hs     L0085
L0045  add      x8, x9, x8, lsl #3
L0046  ldr      x20, [x8, #0x20]
L0047  cbz      x20, L0080
L0048  adrp     x8, ext_00191
L0049  ldr      x8, [x8, #0xed8]
L0050  ldrb     w1, [x20, #0x10]
L0051  add      x0, sp, #0xc
L0052  strh     wzr, [sp, #0xc]
L0053  ldr      x2, [x8]
L0054  bl       ext_00256
L0055  ldrh     w8, [sp, #0xc]
L0056  tst      w8, #0xff
L0057  b.eq     L0080
L0058  adrp     x9, ext_00017
L0059  ldr      x9, [x9, #0x980]
L0060  lsr      w1, w8, #8
L0061  mov      x0, sp
L0062  str      xzr, [sp]
L0063  ldr      x2, [x9]
L0064  bl       ext_00227
L0065  ldr      x8, [sp]
L0066  lsr      x9, x8, #0x20
L0067  cmp      x9, #5
L0068  b.ne     L0080
L0069  tst      w8, #0xff
L0070  b.eq     L0080
L0071  ldr      w8, [x19, #0x1c]
L0072  adrp     x9, ext_00018
L0073  ldr      x9, [x9, #0xc70]
L0074  mov      x0, x19
L0075  add      w8, w8, #1
L0076  str      w8, [x19, #0x1c]
L0077  ldr      x2, [x9]
L0078  mov      x1, x20
L0079  bl       MonsterMoreAnimStateCmpt::TriggerMoreState
L0080  ldp      x19, x30, [sp, #0x20]
L0081  ldp      x21, x20, [sp, #0x10]
L0082  add      sp, sp, #0x30
L0083  ret
L0084  bl       ext_00011
L0085  bl       ext_00012

; 99464  MonsterMoreAnimStateCmpt::OnPlaySkill(skillId)
L0000  b        MonsterMoreAnimStateCmpt::OnPlaySkillTryMoreAnimStateChange

; 99465  MonsterMoreAnimStateCmpt::OnPlaySkillEnd(skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xe9e]
L0004  mov      w20, w1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x668]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x670]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xe9e]
L0015  ldr      x9, [x19, #0x30]
L0016  cbz      x9, L0053
L0017  ldrb     w8, [x9, #0xa1]
L0018  cbz      w8, L0053
L0019  ldrsw    x8, [x19, #0x1c]
L0020  cmp      w8, #4
L0021  b.gt     L0053
L0022  ldr      x9, [x9, #0xa8]
L0023  cbz      x9, L0056
L0024  ldr      w10, [x9, #0x18]
L0025  cmp      w8, w10
L0026  b.hs     L0057
L0027  add      x9, x9, x8, lsl #3
L0028  ldr      x1, [x9, #0x20]
L0029  cbz      x1, L0056
L0030  ldrb     w9, [x1, #0x10]
L0031  cmp      w9, #0xa
L0032  b.ne     L0053
L0033  ldrsw    x9, [x1, #0x18]
L0034  cmp      x9, w20, uxtw
L0035  b.ne     L0053
L0036  ldr      w9, [x1, #0x14]
L0037  adrp     x10, ext_00241
L0038  adrp     x11, ext_00241
L0039  ldr      x10, [x10, #0x668]
L0040  ldr      x11, [x11, #0x670]
L0041  cmp      w9, #0
L0042  mov      x0, x19
L0043  csel     x10, x10, x11, eq
L0044  cmp      w9, #1
L0045  mov      w9, #1
L0046  cneg     w9, w9, ge
L0047  add      w8, w9, w8
L0048  ldr      x2, [x10]
L0049  str      w8, [x19, #0x1c]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  b        MonsterMoreAnimStateCmpt::TriggerMoreState
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldp      x21, x20, [sp], #0x20
L0055  ret
L0056  bl       ext_00011
L0057  bl       ext_00012

; 99466  MonsterMoreAnimStateCmpt::OnSummonPlaySkill(skillId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe9f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xe20]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00018
L0010  ldr      x0, [x0, #0xc70]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xe9f]
L0014  ldr      x0, [x19, #0x40]
L0015  mov      x1, xzr
L0016  bl       ActorEntityHelper::IsDied
L0017  tbnz     w0, #0, L0051
L0018  ldr      x9, [x19, #0x30]
L0019  cbz      x9, L0051
L0020  ldrb     w8, [x9, #0xa1]
L0021  cbz      w8, L0051
L0022  ldrsw    x8, [x19, #0x1c]
L0023  cmp      w8, #4
L0024  b.gt     L0051
L0025  ldr      x9, [x9, #0xa8]
L0026  cbz      x9, L0111
L0027  ldr      w10, [x9, #0x18]
L0028  cmp      w8, w10
L0029  b.hs     L0112
L0030  add      x8, x9, x8, lsl #3
L0031  ldr      x20, [x8, #0x20]
L0032  cbz      x20, L0111
L0033  ldrb     w8, [x20, #0x10]
L0034  cbz      w8, L0051
L0035  ldr      x8, [x19, #0x40]
L0036  cbz      x8, L0051
L0037  adrp     x9, ext_00001
L0038  ldr      x9, [x9, #0xe20]
L0039  ldr      x10, [x8]
L0040  ldr      x9, [x9]
L0041  ldrb     w12, [x10, #0x130]
L0042  ldrb     w11, [x9, #0x130]
L0043  cmp      w12, w11
L0044  b.lo     L0051
L0045  ldr      x10, [x10, #0xc8]
L0046  add      x10, x10, x11, lsl #3
L0047  ldur     x10, [x10, #-8]
L0048  cmp      x10, x9
L0049  csel     x0, x8, xzr, eq
L0050  b.eq     L0054
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldr      x20, [sp], #0x20
L0053  ret
L0054  cbz      x0, L0111
L0055  bl       MonsterEntity::GetCurPlaySkillIndex
L0056  tbnz     w0, #0x1f, L0051
L0057  ldr      x9, [x19, #0x48]
L0058  cbz      x9, L0111
L0059  ldr      w10, [x9, #0x18]
L0060  cmp      w0, w10
L0061  b.hs     L0112
L0062  add      x8, x9, w0, sxtw #2
L0063  ldr      w11, [x8, #0x20]
L0064  add      w11, w11, #1
L0065  str      w11, [x8, #0x20]
L0066  ldrb     w11, [x20, #0x10]
L0067  adrp     x8, ext_00018
L0068  ldr      x8, [x8, #0xc70]
L0069  cmp      w11, #8
L0070  b.eq     L0091
L0071  cmp      w11, #7
L0072  b.ne     L0051
L0073  ldr      w11, [x20, #0x14]
L0074  sub      w11, w11, #1
L0075  cmp      w11, w10
L0076  b.hs     L0112
L0077  add      x9, x9, w11, sxtw #2
L0078  ldr      w9, [x9, #0x20]
L0079  ldr      w10, [x20, #0x18]
L0080  cmp      w9, w10
L0081  b.lt     L0051
L0082  ldr      w9, [x19, #0x1c]
L0083  mov      x0, x19
L0084  mov      x1, x20
L0085  add      w9, w9, #1
L0086  str      w9, [x19, #0x1c]
L0087  ldr      x2, [x8]
L0088  ldp      x19, x30, [sp, #0x10]
L0089  ldr      x20, [sp], #0x20
L0090  b        MonsterMoreAnimStateCmpt::TriggerMoreState
L0091  ldr      w11, [x20, #0x14]
L0092  sub      w11, w11, #1
L0093  cmp      w11, w10
L0094  b.hs     L0112
L0095  add      x9, x9, w11, sxtw #2
L0096  ldr      w9, [x9, #0x20]
L0097  ldr      w10, [x20, #0x18]
L0098  cmp      w9, w10
L0099  b.lt     L0051
L0100  ldr      w9, [x19, #0x1c]
L0101  mov      x0, x19
L0102  mov      x1, x20
L0103  sub      w9, w9, #1
L0104  str      w9, [x19, #0x1c]
L0105  ldr      x2, [x8]
L0106  bl       MonsterMoreAnimStateCmpt::TriggerMoreState
L0107  mov      x0, x19
L0108  ldp      x19, x30, [sp, #0x10]
L0109  ldr      x20, [sp], #0x20
L0110  b        MonsterMoreAnimStateCmpt::InitData
L0111  bl       ext_00011
L0112  bl       ext_00012

; 99467  MonsterMoreAnimStateCmpt::OnBeAttack(target)
L0000  b        MonsterMoreAnimStateCmpt::OnBeAttackTryMoreAnimStateChange

; 99468  MonsterMoreAnimStateCmpt::OnBeAttackTryMoreAnimStateChange()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xea0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00018
L0012  ldr      x0, [x0, #0xc70]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xea0]
L0016  ldr      x9, [x19, #0x30]
L0017  cbz      x9, L0120
L0018  ldrb     w8, [x9, #0xa1]
L0019  cbz      w8, L0120
L0020  ldrsw    x8, [x19, #0x1c]
L0021  cmp      w8, #4
L0022  b.gt     L0120
L0023  ldr      x9, [x9, #0xa8]
L0024  cbz      x9, L0150
L0025  ldr      w10, [x9, #0x18]
L0026  cmp      w8, w10
L0027  b.hs     L0151
L0028  add      x11, x9, x8, lsl #3
L0029  ldr      x20, [x11, #0x20]
L0030  cbz      x20, L0150
L0031  ldrb     w11, [x20, #0x10]
L0032  adrp     x23, ext_00018
L0033  ldr      x23, [x23, #0xc70]
L0034  cmp      w11, #2
L0035  b.eq     L0114
L0036  cmp      w11, #1
L0037  b.ne     L0120
L0038  ldr      x8, [x19, #0x10]
L0039  cbz      x8, L0150
L0040  ldr      x8, [x8, #0x188]
L0041  cbz      x8, L0150
L0042  adrp     x24, ext_00001
L0043  ldr      x24, [x24, #0x698]
L0044  ldr      x21, [x8, #0x50]
L0045  ldr      w22, [x20, #0x14]
L0046  ldr      x0, [x24]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  mov      w0, w22
L0051  mov      x1, xzr
L0052  bl       FP::op_Implicit
L0053  mov      x22, x0
L0054  mov      w0, #0x2710
L0055  mov      x1, xzr
L0056  bl       FP::op_Implicit
L0057  mov      x1, x0
L0058  mov      x0, x22
L0059  mov      x2, xzr
L0060  bl       FP::op_Division
L0061  mov      x1, x0
L0062  mov      x0, x21
L0063  mov      x2, xzr
L0064  bl       FP::op_LessThan
L0065  tbz      w0, #0, L0120
L0066  ldr      w8, [x19, #0x1c]
L0067  add      w8, w8, #1
L0068  cmp      w8, #4
L0069  str      w8, [x19, #0x1c]
L0070  b.gt     L0142
L0071  ldr      x9, [x19, #0x30]
L0072  cbz      x9, L0150
L0073  ldr      x9, [x9, #0xa8]
L0074  cbz      x9, L0150
L0075  ldr      w10, [x9, #0x18]
L0076  cmp      w8, w10
L0077  b.hs     L0151
L0078  add      x8, x9, w8, sxtw #3
L0079  ldr      x25, [x8, #0x20]
L0080  cbz      x25, L0150
L0081  ldr      x0, [x24]
L0082  ldr      w22, [x25, #0x14]
L0083  ldr      w8, [x0, #0xe0]
L0084  cbnz     w8, L0086
L0085  bl       ext_00016
L0086  mov      w0, w22
L0087  mov      x1, xzr
L0088  bl       FP::op_Implicit
L0089  mov      x22, x0
L0090  mov      w0, #0x2710
L0091  mov      x1, xzr
L0092  bl       FP::op_Implicit
L0093  mov      x1, x0
L0094  mov      x0, x22
L0095  mov      x2, xzr
L0096  bl       FP::op_Division
L0097  ldrb     w8, [x25, #0x10]
L0098  cbz      w8, L0142
L0099  mov      x22, x0
L0100  ldr      x0, [x24]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  mov      x0, x21
L0105  mov      x1, x22
L0106  mov      x2, xzr
L0107  bl       FP::op_LessThan
L0108  tbz      w0, #0, L0142
L0109  ldr      w8, [x19, #0x1c]
L0110  mov      x20, x25
L0111  add      w8, w8, #1
L0112  str      w8, [x19, #0x1c]
L0113  b        L0142
L0114  ldr      w11, [x19, #0x20]
L0115  add      w11, w11, #1
L0116  str      w11, [x19, #0x20]
L0117  ldr      w12, [x20, #0x14]
L0118  cmp      w11, w12
L0119  b.ge     L0125
L0120  ldp      x19, x30, [sp, #0x30]
L0121  ldp      x21, x20, [sp, #0x20]
L0122  ldp      x23, x22, [sp, #0x10]
L0123  ldp      x25, x24, [sp], #0x40
L0124  ret
L0125  add      x12, x8, #1
L0126  cmp      w8, #3
L0127  str      w12, [x19, #0x1c]
L0128  b.gt     L0142
L0129  cmp      w12, w10
L0130  b.hs     L0151
L0131  add      x9, x9, x12, lsl #3
L0132  ldr      x9, [x9, #0x20]
L0133  cbz      x9, L0150
L0134  ldrb     w10, [x9, #0x10]
L0135  cbz      w10, L0142
L0136  ldr      w10, [x9, #0x14]
L0137  cmp      w11, w10
L0138  b.lt     L0142
L0139  add      w8, w8, #2
L0140  str      w8, [x19, #0x1c]
L0141  mov      x20, x9
L0142  ldr      x2, [x23]
L0143  mov      x0, x19
L0144  mov      x1, x20
L0145  ldp      x19, x30, [sp, #0x30]
L0146  ldp      x21, x20, [sp, #0x20]
L0147  ldp      x23, x22, [sp, #0x10]
L0148  ldp      x25, x24, [sp], #0x40
L0149  b        MonsterMoreAnimStateCmpt::TriggerMoreState
L0150  bl       ext_00011
L0151  bl       ext_00012

; 99469  MonsterMoreAnimStateCmpt::OnPlaySkillTryMoreAnimStateChange(skillId)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xea1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00018
L0007  ldr      x0, [x0, #0xc70]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xea1]
L0011  ldr      x9, [x19, #0x30]
L0012  cbz      x9, L0035
L0013  ldrb     w8, [x9, #0xa1]
L0014  cbz      w8, L0035
L0015  ldrsw    x8, [x19, #0x1c]
L0016  cmp      w8, #4
L0017  b.gt     L0035
L0018  ldr      x9, [x9, #0xa8]
L0019  cbz      x9, L0047
L0020  ldr      w10, [x9, #0x18]
L0021  cmp      w8, w10
L0022  b.hs     L0048
L0023  add      x9, x9, x8, lsl #3
L0024  ldr      x1, [x9, #0x20]
L0025  cbz      x1, L0047
L0026  ldrb     w9, [x1, #0x10]
L0027  cmp      w9, #3
L0028  b.ne     L0035
L0029  ldr      w9, [x19, #0x24]
L0030  add      w9, w9, #1
L0031  str      w9, [x19, #0x24]
L0032  ldr      w10, [x1, #0x14]
L0033  cmp      w9, w10
L0034  b.ge     L0038
L0035  ldp      x19, x30, [sp, #0x10]
L0036  ldr      x20, [sp], #0x20
L0037  ret
L0038  adrp     x9, ext_00018
L0039  ldr      x9, [x9, #0xc70]
L0040  add      w8, w8, #1
L0041  str      w8, [x19, #0x1c]
L0042  mov      x0, x19
L0043  ldr      x2, [x9]
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldr      x20, [sp], #0x20
L0046  b        MonsterMoreAnimStateCmpt::TriggerMoreState
L0047  bl       ext_00011
L0048  bl       ext_00012

; 99470  MonsterMoreAnimStateCmpt::ChangeToNextAnimState()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xea2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00018
L0007  ldr      x0, [x0, #0xc70]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xea2]
L0011  ldr      x9, [x19, #0x30]
L0012  cbz      x9, L0034
L0013  ldrb     w8, [x9, #0xa1]
L0014  cbz      w8, L0034
L0015  ldrsw    x8, [x19, #0x1c]
L0016  cmp      w8, #4
L0017  b.gt     L0034
L0018  ldr      x9, [x9, #0xa8]
L0019  cbz      x9, L0037
L0020  ldr      w10, [x9, #0x18]
L0021  cmp      w8, w10
L0022  b.hs     L0038
L0023  adrp     x10, ext_00018
L0024  ldr      x10, [x10, #0xc70]
L0025  add      x9, x9, x8, lsl #3
L0026  add      w8, w8, #1
L0027  ldr      x1, [x9, #0x20]
L0028  str      w8, [x19, #0x1c]
L0029  ldr      x2, [x10]
L0030  mov      x0, x19
L0031  ldp      x19, x30, [sp, #0x10]
L0032  ldr      x20, [sp], #0x20
L0033  b        MonsterMoreAnimStateCmpt::TriggerMoreState
L0034  ldp      x19, x30, [sp, #0x10]
L0035  ldr      x20, [sp], #0x20
L0036  ret
L0037  bl       ext_00011
L0038  bl       ext_00012

; 99471  MonsterMoreAnimStateCmpt::CheckTimeToNextState()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xea3]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00023
L0009  ldr      x0, [x0, #0xb28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x7d8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x7e0]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xea3]
L0022  ldr      x9, [x19, #0x30]
L0023  cbz      x9, L0097
L0024  ldrb     w8, [x9, #0xa1]
L0025  cbz      w8, L0097
L0026  ldrsw    x8, [x19, #0x1c]
L0027  cmp      w8, #4
L0028  b.gt     L0097
L0029  ldr      x9, [x9, #0xa8]
L0030  cbz      x9, L0102
L0031  ldr      w10, [x9, #0x18]
L0032  cmp      w8, w10
L0033  b.hs     L0103
L0034  add      x8, x9, x8, lsl #3
L0035  ldr      x22, [x8, #0x20]
L0036  cbz      x22, L0102
L0037  ldrb     w8, [x22, #0x10]
L0038  cmp      w8, #9
L0039  b.ne     L0097
L0040  mov      x0, x19
L0041  mov      x1, xzr
L0042  bl       ActorEntityCmpt::get_Context
L0043  cbz      x0, L0102
L0044  ldr      x0, [x0, #0x58]
L0045  cbz      x0, L0102
L0046  add      x20, x19, #0x50
L0047  mov      x1, x20
L0048  mov      x2, xzr
L0049  bl       FTimerMgr::DestroyTimer
L0050  mov      x0, x19
L0051  mov      x1, xzr
L0052  bl       ActorEntityCmpt::get_Context
L0053  cbz      x0, L0102
L0054  adrp     x8, ext_00001
L0055  ldr      x8, [x8, #0x698]
L0056  adrp     x24, ext_00023
L0057  adrp     x23, ext_00241
L0058  ldr      x21, [x0, #0x58]
L0059  ldr      x8, [x8]
L0060  ldr      w22, [x22, #0x14]
L0061  ldr      w9, [x8, #0xe0]
L0062  ldr      x24, [x24, #0xb28]
L0063  ldr      x23, [x23, #0x7d8]
L0064  cbnz     w9, L0067
L0065  mov      x0, x8
L0066  bl       ext_00016
L0067  mov      w0, w22
L0068  mov      x1, xzr
L0069  bl       FP::op_Implicit
L0070  mov      x22, x0
L0071  mov      w0, #0x2710
L0072  mov      x1, xzr
L0073  bl       FP::op_Implicit
L0074  mov      x1, x0
L0075  mov      x0, x22
L0076  mov      x2, xzr
L0077  bl       FP::op_Division
L0078  ldr      x8, [x24]
L0079  mov      x22, x0
L0080  mov      x0, x8
L0081  bl       ext_00004
L0082  ldr      x2, [x23]
L0083  mov      x1, x19
L0084  mov      x3, xzr
L0085  mov      x23, x0
L0086  bl       ext_00024
L0087  cbz      x21, L0102
L0088  adrp     x8, ext_00241
L0089  ldr      x8, [x8, #0x7e0]
L0090  mov      x0, x21
L0091  mov      x2, x22
L0092  mov      x3, x23
L0093  ldr      x1, [x8]
L0094  mov      x4, xzr
L0095  bl       FTimerMgr::CreateOnceTimer
L0096  str      x0, [x20]
L0097  ldp      x19, x30, [sp, #0x30]
L0098  ldp      x21, x20, [sp, #0x20]
L0099  ldp      x23, x22, [sp, #0x10]
L0100  ldr      x24, [sp], #0x40
L0101  ret
L0102  bl       ext_00011
L0103  bl       ext_00012

; 99472  MonsterMoreAnimStateCmpt::TriggerMoreState(animChangeTypeInfo, stateName)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  adrp     x23, ext_00241
L0007  ldrb     w8, [x20, #0xea4]
L0008  ldr      x23, [x23, #0x7e8]
L0009  mov      x21, x2
L0010  mov      x22, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0048
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00017
L0020  ldr      x0, [x0, #0x958]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xed0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00017
L0026  ldr      x0, [x0, #0x980]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xed8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xee0]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00017
L0035  ldr      x0, [x0, #0x960]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0x7f0]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00241
L0041  ldr      x0, [x0, #0x7e8]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00241
L0044  ldr      x0, [x0, #0x7f8]
L0045  bl       ext_00002
L0046  mov      w8, #1
L0047  strb     w8, [x20, #0xea4]
L0048  ldr      x0, [x23]
L0049  bl       ext_00004
L0050  mov      x1, xzr
L0051  mov      x20, x0
L0052  bl       <>c__DisplayClass24_0::.ctor
L0053  cbz      x20, L0198
L0054  stp      x19, x22, [x20, #0x10]
L0055  ldr      x8, [x19, #0x28]
L0056  cbz      x8, L0198
L0057  ldr      w9, [x19, #0x1c]
L0058  str      w9, [x8, #0x10]
L0059  cbz      x22, L0198
L0060  ldr      x9, [x22, #0x20]
L0061  str      x9, [x8, #0x18]
L0062  ldr      x2, [x19, #0x28]
L0063  cbz      x2, L0198
L0064  str      x21, [x2, #0x20]
L0065  ldr      x8, [x20, #0x18]
L0066  cbz      x8, L0198
L0067  ldrb     w9, [x8, #0x28]
L0068  cmp      w9, #1
L0069  cset     w9, eq
L0070  strb     w9, [x2, #0x14]
L0071  ldr      w8, [x8, #0x30]
L0072  str      w8, [x2, #0x28]
L0073  ldr      x0, [x19, #0x10]
L0074  cbz      x0, L0198
L0075  mov      w1, #0x69
L0076  mov      w3, #1
L0077  mov      w4, wzr
L0078  mov      x5, xzr
L0079  bl       Entity::SendVisualEvent
L0080  ldr      x8, [x20, #0x18]
L0081  cbz      x8, L0198
L0082  ldr      w1, [x8, #0x2c]
L0083  cbz      w1, L0094
L0084  ldr      x2, [x19, #0x10]
L0085  cbz      x2, L0198
L0086  ldr      x0, [x2, #0xa0]
L0087  cbz      x0, L0198
L0088  mov      w3, wzr
L0089  mov      w4, wzr
L0090  mov      w5, wzr
L0091  mov      w6, wzr
L0092  mov      x7, xzr
L0093  bl       BuffManger::AddBuff
L0094  ldrsw    x8, [x19, #0x1c]
L0095  cmp      w8, #4
L0096  b.gt     L0192
L0097  ldr      x9, [x19, #0x30]
L0098  cbz      x9, L0198
L0099  ldr      x9, [x9, #0xa8]
L0100  cbz      x9, L0198
L0101  ldr      w10, [x9, #0x18]
L0102  cmp      w8, w10
L0103  b.hs     L0199
L0104  add      x8, x9, x8, lsl #3
L0105  ldr      x8, [x8, #0x20]
L0106  str      x8, [x20, #0x18]
L0107  cbz      x8, L0190
L0108  adrp     x9, ext_00191
L0109  ldr      x9, [x9, #0xed8]
L0110  ldrb     w1, [x8, #0x10]
L0111  add      x0, sp, #0xc
L0112  strh     wzr, [sp, #0xc]
L0113  ldr      x2, [x9]
L0114  bl       ext_00256
L0115  ldrh     w8, [sp, #0xc]
L0116  tst      w8, #0xff
L0117  b.eq     L0190
L0118  adrp     x9, ext_00017
L0119  ldr      x9, [x9, #0x980]
L0120  lsr      w1, w8, #8
L0121  mov      x0, sp
L0122  str      xzr, [sp]
L0123  ldr      x2, [x9]
L0124  bl       ext_00227
L0125  ldr      x8, [sp]
L0126  lsr      x9, x8, #0x20
L0127  cmp      x9, #4
L0128  b.ne     L0190
L0129  tst      w8, #0xff
L0130  b.eq     L0190
L0131  mov      x0, x19
L0132  mov      x1, xzr
L0133  bl       ActorEntityCmpt::get_Context
L0134  cbz      x0, L0198
L0135  ldr      x0, [x0, #0x58]
L0136  cbz      x0, L0198
L0137  add      x21, x19, #0x38
L0138  mov      x1, x21
L0139  mov      x2, xzr
L0140  bl       FTimerMgr::DestroyTimer
L0141  mov      x0, x19
L0142  mov      x1, xzr
L0143  bl       ActorEntityCmpt::get_Context
L0144  cbz      x0, L0198
L0145  ldr      x9, [x20, #0x18]
L0146  cbz      x9, L0198
L0147  adrp     x8, ext_00001
L0148  ldr      x8, [x8, #0x698]
L0149  adrp     x25, ext_00023
L0150  adrp     x24, ext_00241
L0151  ldr      x22, [x0, #0x58]
L0152  ldr      x8, [x8]
L0153  ldr      w23, [x9, #0x14]
L0154  ldr      w10, [x8, #0xe0]
L0155  ldr      x25, [x25, #0xb28]
L0156  ldr      x24, [x24, #0x7f0]
L0157  cbnz     w10, L0160
L0158  mov      x0, x8
L0159  bl       ext_00016
L0160  mov      w0, w23
L0161  mov      x1, xzr
L0162  bl       FP::op_Implicit
L0163  mov      x23, x0
L0164  mov      w0, #0x2710
L0165  mov      x1, xzr
L0166  bl       FP::op_Implicit
L0167  mov      x1, x0
L0168  mov      x0, x23
L0169  mov      x2, xzr
L0170  bl       FP::op_Division
L0171  ldr      x8, [x25]
L0172  mov      x23, x0
L0173  mov      x0, x8
L0174  bl       ext_00004
L0175  ldr      x2, [x24]
L0176  mov      x1, x20
L0177  mov      x3, xzr
L0178  mov      x24, x0
L0179  bl       ext_00024
L0180  cbz      x22, L0198
L0181  adrp     x8, ext_00241
L0182  ldr      x8, [x8, #0x7f8]
L0183  mov      x0, x22
L0184  mov      x2, x23
L0185  mov      x3, x24
L0186  ldr      x1, [x8]
L0187  mov      x4, xzr
L0188  bl       FTimerMgr::CreateOnceTimer
L0189  str      x0, [x21]
L0190  mov      x0, x19
L0191  bl       MonsterMoreAnimStateCmpt::CheckTimeToNextState
L0192  ldp      x19, x30, [sp, #0x40]
L0193  ldp      x21, x20, [sp, #0x30]
L0194  ldp      x23, x22, [sp, #0x20]
L0195  ldp      x25, x24, [sp, #0x10]
L0196  add      sp, sp, #0x50
L0197  ret
L0198  bl       ext_00011
L0199  bl       ext_00012

; 99473  MonsterMoreAnimStateCmpt::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xea5]
L0005  ldr      x21, [x21, #0x680]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x680]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xea5]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  str      x20, [x19, #0x28]
L0019  mov      x0, x19
L0020  ldp      x19, x30, [sp, #0x10]
L0021  mov      x1, xzr
L0022  ldp      x21, x20, [sp], #0x20
L0023  b        ActorEntityCmpt::.ctor
