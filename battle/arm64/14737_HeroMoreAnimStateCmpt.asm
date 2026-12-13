; 99359  HeroMoreAnimStateCmpt::get_CurStageEnum()
L0000  ldr      w0, [x0, #0x1c]
L0001  ret

; 99360  HeroMoreAnimStateCmpt::ResetData()
L0000  str      wzr, [x0, #0x20]
L0001  ret

; 99361  HeroMoreAnimStateCmpt::Awake()
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0xe5b]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0045
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa40]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xa88]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0xb28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x600]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x608]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xef8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0x9c8]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x610]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0x618]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0x620]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00241
L0041  ldr      x0, [x0, #0x628]
L0042  bl       ext_00002
L0043  mov      w8, #1
L0044  strb     w8, [x20, #0xe5b]
L0045  ldr      x0, [x19, #0x10]
L0046  cbz      x0, L0195
L0047  mov      x1, xzr
L0048  bl       ActorEntity::get_IsHero
L0049  ldr      x8, [x19, #0x10]
L0050  tbz      w0, #0, L0062
L0051  cbz      x8, L0060
L0052  adrp     x9, ext_00001
L0053  ldr      x9, [x9, #0x9c8]
L0054  ldr      x10, [x8]
L0055  ldr      x9, [x9]
L0056  ldrb     w12, [x10, #0x130]
L0057  ldrb     w11, [x9, #0x130]
L0058  cmp      w12, w11
L0059  b.hs     L0079
L0060  mov      x20, xzr
L0061  b        L0084
L0062  cbz      x8, L0195
L0063  mov      x0, x8
L0064  mov      x1, xzr
L0065  bl       ActorEntity::get_IsDoor
L0066  tbz      w0, #0, L0188
L0067  ldr      x8, [x19, #0x10]
L0068  cbz      x8, L0077
L0069  adrp     x9, ext_00001
L0070  ldr      x9, [x9, #0xef8]
L0071  ldr      x10, [x8]
L0072  ldr      x9, [x9]
L0073  ldrb     w12, [x10, #0x130]
L0074  ldrb     w11, [x9, #0x130]
L0075  cmp      w12, w11
L0076  b.hs     L0094
L0077  mov      x20, xzr
L0078  b        L0099
L0079  ldr      x10, [x10, #0xc8]
L0080  add      x10, x10, x11, lsl #3
L0081  ldur     x10, [x10, #-8]
L0082  cmp      x10, x9
L0083  csel     x20, x8, xzr, eq
L0084  mov      x0, x20
L0085  mov      x1, xzr
L0086  mov      x2, xzr
L0087  bl       ActorEntity::op_Equality
L0088  tbnz     w0, #0, L0188
L0089  cbz      x20, L0195
L0090  ldr      x8, [x20, #0x268]
L0091  cbz      x8, L0188
L0092  add      x8, x8, #0x50
L0093  b        L0108
L0094  ldr      x10, [x10, #0xc8]
L0095  add      x10, x10, x11, lsl #3
L0096  ldur     x10, [x10, #-8]
L0097  cmp      x10, x9
L0098  csel     x20, x8, xzr, eq
L0099  mov      x0, x20
L0100  mov      x1, xzr
L0101  mov      x2, xzr
L0102  bl       ActorEntity::op_Equality
L0103  tbnz     w0, #0, L0188
L0104  cbz      x20, L0195
L0105  ldr      x8, [x20, #0x258]
L0106  cbz      x8, L0188
L0107  add      x8, x8, #0x18
L0108  ldr      x8, [x8]
L0109  str      x8, [x19, #0x30]
L0110  cbz      x8, L0188
L0111  adrp     x24, ext_00023
L0112  adrp     x20, ext_00241
L0113  adrp     x25, ext_00184
L0114  adrp     x26, ext_00241
L0115  adrp     x27, ext_00241
L0116  adrp     x28, ext_00241
L0117  adrp     x23, ext_00184
L0118  adrp     x22, ext_00241
L0119  adrp     x21, ext_00241
L0120  ldr      x24, [x24, #0xb28]
L0121  ldr      x20, [x20, #0x628]
L0122  ldr      x25, [x25, #0xa88]
L0123  ldr      x26, [x26, #0x618]
L0124  ldr      x27, [x27, #0x600]
L0125  ldr      x28, [x28, #0x620]
L0126  ldr      x23, [x23, #0xa40]
L0127  ldr      x22, [x22, #0x610]
L0128  ldr      x21, [x21, #0x608]
L0129  mov      x0, x19
L0130  str      wzr, [x19, #0x1c]
L0131  bl       HeroMoreAnimStateCmpt::TryInitRandomAnimStage
L0132  ldr      x0, [x24]
L0133  bl       ext_00004
L0134  ldr      x2, [x20]
L0135  mov      x1, x19
L0136  mov      x3, xzr
L0137  mov      x20, x0
L0138  bl       ext_00024
L0139  mov      w1, #8
L0140  mov      x0, x19
L0141  mov      x2, x20
L0142  mov      x3, xzr
L0143  bl       ActorEntityCmpt::AddEventListener
L0144  ldr      x0, [x25]
L0145  bl       ext_00004
L0146  ldr      x2, [x26]
L0147  mov      x1, x19
L0148  mov      x3, xzr
L0149  mov      x20, x0
L0150  bl       ext_00028
L0151  ldr      x3, [x27]
L0152  mov      w1, #0x14
L0153  mov      x0, x19
L0154  mov      x2, x20
L0155  bl       ext_00285
L0156  ldr      x0, [x24]
L0157  bl       ext_00004
L0158  ldr      x2, [x28]
L0159  mov      x1, x19
L0160  mov      x3, xzr
L0161  mov      x20, x0
L0162  bl       ext_00024
L0163  mov      w1, #0x10
L0164  mov      x0, x19
L0165  mov      x2, x20
L0166  mov      x3, xzr
L0167  bl       ActorEntityCmpt::AddEventListener
L0168  ldr      x0, [x23]
L0169  bl       ext_00004
L0170  ldr      x2, [x22]
L0171  mov      x1, x19
L0172  mov      x3, xzr
L0173  mov      x20, x0
L0174  bl       ext_00206
L0175  ldr      x3, [x21]
L0176  mov      w1, #6
L0177  mov      x0, x19
L0178  mov      x2, x20
L0179  bl       ext_00286
L0180  mov      x0, x19
L0181  ldp      x19, x30, [sp, #0x50]
L0182  ldp      x21, x20, [sp, #0x40]
L0183  ldp      x23, x22, [sp, #0x30]
L0184  ldp      x25, x24, [sp, #0x20]
L0185  ldp      x27, x26, [sp, #0x10]
L0186  ldr      x28, [sp], #0x60
L0187  b        HeroMoreAnimStateCmpt::CheckTimeTryMoreAnimStateChange
L0188  ldp      x19, x30, [sp, #0x50]
L0189  ldp      x21, x20, [sp, #0x40]
L0190  ldp      x23, x22, [sp, #0x30]
L0191  ldp      x25, x24, [sp, #0x20]
L0192  ldp      x27, x26, [sp, #0x10]
L0193  ldr      x28, [sp], #0x60
L0194  ret
L0195  bl       ext_00011

; 99362  HeroMoreAnimStateCmpt::TryInitRandomAnimStage()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe5c]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x9c8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00018
L0014  ldr      x0, [x0, #0xc70]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xe5c]
L0018  ldr      x8, [x19, #0x10]
L0019  cbz      x8, L0119
L0020  adrp     x9, ext_00001
L0021  ldr      x9, [x9, #0x9c8]
L0022  ldr      x10, [x8]
L0023  ldr      x9, [x9]
L0024  ldrb     w12, [x10, #0x130]
L0025  ldrb     w11, [x9, #0x130]
L0026  cmp      w12, w11
L0027  b.lo     L0119
L0028  ldr      x10, [x10, #0xc8]
L0029  add      x10, x10, x11, lsl #3
L0030  ldur     x10, [x10, #-8]
L0031  cmp      x10, x9
L0032  csel     x8, x8, xzr, eq
L0033  b.ne     L0119
L0034  cbz      x8, L0123
L0035  ldr      x8, [x8, #0x268]
L0036  cbz      x8, L0123
L0037  ldrb     w8, [x8, #0x48]
L0038  cmp      w8, #2
L0039  b.ne     L0119
L0040  ldr      x11, [x19, #0x30]
L0041  cbz      x11, L0123
L0042  ldr      w9, [x11, #0x18]
L0043  adrp     x21, ext_00001
L0044  adrp     x22, ext_00018
L0045  ldr      x21, [x21, #0x698]
L0046  ldr      x22, [x22, #0xc70]
L0047  mov      x8, xzr
L0048  mov      w20, wzr
L0049  sxtw     x10, w9
L0050  add      x11, x11, #0x20
L0051  cmp      x8, x10
L0052  b.ge     L0063
L0053  cmp      x8, x9
L0054  b.hs     L0124
L0055  ldr      x12, [x11, x8, lsl #3]
L0056  cbz      x12, L0123
L0057  ldrb     w12, [x12, #0x10]
L0058  add      x8, x8, #1
L0059  cmp      w12, #0
L0060  cinc     w20, w20, ne
L0061  cmp      x8, #5
L0062  b.ne     L0051
L0063  cmp      w20, #1
L0064  b.lt     L0119
L0065  mov      x0, x19
L0066  mov      x1, xzr
L0067  bl       ActorEntityCmpt::get_Context
L0068  cbz      x0, L0123
L0069  ldr      x0, [x0, #0x30]
L0070  cbz      x0, L0123
L0071  mov      w1, wzr
L0072  mov      w2, w20
L0073  mov      x3, xzr
L0074  bl       TSRandom::Next
L0075  str      w0, [x19, #0x1c]
L0076  mov      w20, w0
L0077  ldr      x0, [x21]
L0078  ldr      x23, [x19, #0x28]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  cbz      x23, L0123
L0083  ldr      x8, [x21]
L0084  ldr      x8, [x8, #0xb8]
L0085  ldr      x8, [x8, #0x30]
L0086  str      x8, [x23, #0x18]
L0087  ldr      x2, [x19, #0x28]
L0088  cbz      x2, L0123
L0089  ldr      x8, [x22]
L0090  strb     wzr, [x2, #0x14]
L0091  str      x8, [x2, #0x20]
L0092  ldr      w8, [x19, #0x1c]
L0093  str      xzr, [x2, #0x28]
L0094  str      w8, [x2, #0x10]
L0095  ldr      x0, [x19, #0x10]
L0096  cbz      x0, L0123
L0097  mov      w1, #0x69
L0098  mov      w3, #1
L0099  mov      w4, wzr
L0100  mov      x5, xzr
L0101  bl       Entity::SendVisualEvent
L0102  ldr      x8, [x19, #0x30]
L0103  cbz      x8, L0123
L0104  ldr      w9, [x8, #0x18]
L0105  cmp      w20, w9
L0106  b.hs     L0124
L0107  add      x8, x8, w20, sxtw #3
L0108  ldr      x8, [x8, #0x20]
L0109  cbz      x8, L0123
L0110  ldr      x9, [x21]
L0111  ldr      w1, [x8, #0x30]
L0112  mov      x0, x19
L0113  ldp      x19, x30, [sp, #0x20]
L0114  ldr      x9, [x9, #0xb8]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  ldr      x2, [x9, #0x30]
L0117  ldp      x23, x22, [sp], #0x30
L0118  b        HeroMoreAnimStateCmpt::AddBuff
L0119  ldp      x19, x30, [sp, #0x20]
L0120  ldp      x21, x20, [sp, #0x10]
L0121  ldp      x23, x22, [sp], #0x30
L0122  ret
L0123  bl       ext_00011
L0124  bl       ext_00012

; 99363  HeroMoreAnimStateCmpt::OnDestroy()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe5d]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0036
L0007  adrp     x0, ext_00184
L0008  ldr      x0, [x0, #0xa40]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xa88]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00023
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xaa8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xa58]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x610]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x618]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x620]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x628]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xe5d]
L0036  ldr      x8, [x19, #0x10]
L0037  cbz      x8, L0157
L0038  adrp     x22, ext_00023
L0039  ldr      x22, [x22, #0xb28]
L0040  adrp     x21, ext_00241
L0041  ldr      x20, [x8, #0x200]
L0042  ldr      x0, [x22]
L0043  ldr      x21, [x21, #0x628]
L0044  bl       ext_00004
L0045  ldr      x2, [x21]
L0046  mov      x1, x19
L0047  mov      x3, xzr
L0048  mov      x21, x0
L0049  bl       ext_00024
L0050  cbz      x20, L0157
L0051  mov      w1, #8
L0052  mov      x0, x20
L0053  mov      x2, x21
L0054  mov      x3, xzr
L0055  bl       ActorEntityEventDispatcher::RemoveEventListener
L0056  ldr      x8, [x19, #0x10]
L0057  cbz      x8, L0157
L0058  adrp     x9, ext_00184
L0059  ldr      x9, [x9, #0xa88]
L0060  adrp     x21, ext_00241
L0061  ldr      x20, [x8, #0x200]
L0062  ldr      x0, [x9]
L0063  ldr      x21, [x21, #0x618]
L0064  bl       ext_00004
L0065  ldr      x2, [x21]
L0066  mov      x1, x19
L0067  mov      x3, xzr
L0068  mov      x21, x0
L0069  bl       ext_00028
L0070  cbz      x20, L0157
L0071  adrp     x8, ext_00184
L0072  ldr      x8, [x8, #0xaa8]
L0073  mov      w1, #0x14
L0074  mov      x0, x20
L0075  mov      x2, x21
L0076  ldr      x3, [x8]
L0077  bl       ext_00212
L0078  ldr      x8, [x19, #0x10]
L0079  cbz      x8, L0157
L0080  ldr      x0, [x22]
L0081  adrp     x21, ext_00241
L0082  ldr      x20, [x8, #0x200]
L0083  ldr      x21, [x21, #0x620]
L0084  bl       ext_00004
L0085  ldr      x2, [x21]
L0086  mov      x1, x19
L0087  mov      x3, xzr
L0088  mov      x21, x0
L0089  bl       ext_00024
L0090  cbz      x20, L0157
L0091  mov      w1, #0x10
L0092  mov      x0, x20
L0093  mov      x2, x21
L0094  mov      x3, xzr
L0095  bl       ActorEntityEventDispatcher::RemoveEventListener
L0096  ldr      x8, [x19, #0x10]
L0097  cbz      x8, L0157
L0098  adrp     x9, ext_00184
L0099  ldr      x9, [x9, #0xa40]
L0100  adrp     x21, ext_00241
L0101  ldr      x20, [x8, #0x200]
L0102  ldr      x0, [x9]
L0103  ldr      x21, [x21, #0x610]
L0104  bl       ext_00004
L0105  ldr      x2, [x21]
L0106  mov      x1, x19
L0107  mov      x3, xzr
L0108  mov      x21, x0
L0109  bl       ext_00206
L0110  cbz      x20, L0157
L0111  adrp     x8, ext_00184
L0112  ldr      x8, [x8, #0xa58]
L0113  mov      w1, #6
L0114  mov      x0, x20
L0115  mov      x2, x21
L0116  ldr      x3, [x8]
L0117  bl       ext_00208
L0118  mov      x0, x19
L0119  mov      x1, xzr
L0120  bl       ActorEntityCmpt::get_Context
L0121  cbz      x0, L0157
L0122  ldr      x0, [x0, #0x58]
L0123  cbz      x0, L0157
L0124  add      x1, x19, #0x38
L0125  mov      x2, xzr
L0126  bl       FTimerMgr::DestroyTimer
L0127  mov      x0, x19
L0128  mov      x1, xzr
L0129  bl       ActorEntityCmpt::get_Context
L0130  cbz      x0, L0157
L0131  ldr      x0, [x0, #0x58]
L0132  cbz      x0, L0157
L0133  add      x1, x19, #0x40
L0134  mov      x2, xzr
L0135  bl       FTimerMgr::DestroyTimer
L0136  mov      x0, x19
L0137  mov      x1, xzr
L0138  bl       ActorEntityCmpt::get_Context
L0139  cbz      x0, L0157
L0140  ldr      x0, [x0, #0x58]
L0141  cbz      x0, L0157
L0142  add      x1, x19, #0x48
L0143  mov      x2, xzr
L0144  bl       FTimerMgr::DestroyTimer
L0145  mov      x0, x19
L0146  mov      x1, xzr
L0147  bl       ActorEntityCmpt::get_Context
L0148  cbz      x0, L0157
L0149  ldr      x0, [x0, #0x58]
L0150  cbz      x0, L0157
L0151  add      x1, x19, #0x50
L0152  ldp      x19, x30, [sp, #0x20]
L0153  ldp      x21, x20, [sp, #0x10]
L0154  mov      x2, xzr
L0155  ldr      x22, [sp], #0x30
L0156  b        FTimerMgr::DestroyTimer
L0157  bl       ext_00011

; 99364  HeroMoreAnimStateCmpt::OnActorHpChanged(changeHpValue)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe5e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe5e]
L0011  ldr      x8, [x19, #0x30]
L0012  cbz      x8, L0056
L0013  ldrsw    x9, [x19, #0x1c]
L0014  cmp      w9, #4
L0015  b.gt     L0056
L0016  ldr      w10, [x8, #0x18]
L0017  cmp      w9, w10
L0018  b.hs     L0060
L0019  add      x8, x8, x9, lsl #3
L0020  ldr      x8, [x8, #0x20]
L0021  cbz      x8, L0059
L0022  ldrb     w9, [x8, #0x10]
L0023  cmp      w9, #4
L0024  b.ne     L0056
L0025  adrp     x9, ext_00001
L0026  ldr      x9, [x9, #0x698]
L0027  ldr      w20, [x8, #0x18]
L0028  ldr      x0, [x9]
L0029  ldr      w9, [x0, #0xe0]
L0030  cbnz     w9, L0032
L0031  bl       ext_00016
L0032  mov      w0, w20
L0033  mov      x1, xzr
L0034  bl       FP::op_Implicit
L0035  mov      x20, x0
L0036  mov      w0, #0x2710
L0037  mov      x1, xzr
L0038  bl       FP::op_Implicit
L0039  mov      x1, x0
L0040  mov      x0, x20
L0041  mov      x2, xzr
L0042  bl       FP::op_Division
L0043  ldr      x8, [x19, #0x10]
L0044  cbz      x8, L0059
L0045  ldr      x8, [x8, #0x188]
L0046  cbz      x8, L0059
L0047  mov      x1, x0
L0048  ldr      x0, [x8, #0x50]
L0049  mov      x2, xzr
L0050  bl       FP::op_LessThanOrEqual
L0051  tbz      w0, #0, L0056
L0052  mov      x0, x19
L0053  ldp      x19, x30, [sp, #0x10]
L0054  ldr      x20, [sp], #0x20
L0055  b        HeroMoreAnimStateCmpt::TryChangeToAnimState
L0056  ldp      x19, x30, [sp, #0x10]
L0057  ldr      x20, [sp], #0x20
L0058  ret
L0059  bl       ext_00011
L0060  bl       ext_00012

; 99365  HeroMoreAnimStateCmpt::OnHeroUpgrade()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe5f]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe5f]
L0011  ldr      x0, [x19, #0x10]
L0012  cbz      x0, L0046
L0013  mov      x1, xzr
L0014  bl       ActorEntity::get_IsHero
L0015  tbz      w0, #0, L0043
L0016  ldr      x8, [x19, #0x10]
L0017  cbz      x8, L0026
L0018  adrp     x9, ext_00001
L0019  ldr      x9, [x9, #0x9c8]
L0020  ldr      x10, [x8]
L0021  ldr      x9, [x9]
L0022  ldrb     w12, [x10, #0x130]
L0023  ldrb     w11, [x9, #0x130]
L0024  cmp      w12, w11
L0025  b.hs     L0028
L0026  mov      x20, xzr
L0027  b        L0033
L0028  ldr      x10, [x10, #0xc8]
L0029  add      x10, x10, x11, lsl #3
L0030  ldur     x10, [x10, #-8]
L0031  cmp      x10, x9
L0032  csel     x20, x8, xzr, eq
L0033  mov      x0, x20
L0034  mov      x1, xzr
L0035  mov      x2, xzr
L0036  bl       ActorEntity::op_Equality
L0037  tbnz     w0, #0, L0043
L0038  cbz      x20, L0046
L0039  ldr      x8, [x20, #0x268]
L0040  cbz      x8, L0043
L0041  ldr      x8, [x8, #0x50]
L0042  str      x8, [x19, #0x30]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldr      x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 99366  HeroMoreAnimStateCmpt::OnBuffAdd(buffItem)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x30]
L0002  cbz      x8, L0022
L0003  ldrsw    x9, [x0, #0x1c]
L0004  cmp      w9, #4
L0005  b.gt     L0022
L0006  ldr      w10, [x8, #0x18]
L0007  cmp      w9, w10
L0008  b.hs     L0025
L0009  add      x8, x8, x9, lsl #3
L0010  ldr      x8, [x8, #0x20]
L0011  cbz      x8, L0024
L0012  ldrb     w9, [x8, #0x10]
L0013  cmp      w9, #1
L0014  b.ne     L0022
L0015  cbz      x1, L0024
L0016  ldr      w9, [x1, #0x14]
L0017  ldr      w8, [x8, #0x18]
L0018  cmp      w9, w8
L0019  b.ne     L0022
L0020  ldr      x30, [sp], #0x10
L0021  b        HeroMoreAnimStateCmpt::TryChangeToAnimState
L0022  ldr      x30, [sp], #0x10
L0023  ret
L0024  bl       ext_00011
L0025  bl       ext_00012

; 99367  HeroMoreAnimStateCmpt::OnHeroAttackSuccess()
L0000  b        HeroMoreAnimStateCmpt::OnPlaySkillTryMoreAnimStateChange

; 99368  HeroMoreAnimStateCmpt::CheckTimeTryMoreAnimStateChange()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe60]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x630]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x638]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0xe60]
L0021  ldr      x8, [x19, #0x30]
L0022  cbz      x8, L0098
L0023  ldrsw    x9, [x19, #0x1c]
L0024  cmp      w9, #4
L0025  b.gt     L0098
L0026  ldr      w10, [x8, #0x18]
L0027  cmp      w9, w10
L0028  b.hs     L0108
L0029  add      x8, x8, x9, lsl #3
L0030  ldr      x8, [x8, #0x20]
L0031  cbz      x8, L0107
L0032  ldrb     w9, [x8, #0x10]
L0033  cmp      w9, #3
L0034  b.ne     L0098
L0035  adrp     x9, ext_00001
L0036  ldr      x9, [x9, #0x698]
L0037  ldr      w20, [x8, #0x18]
L0038  ldr      x0, [x9]
L0039  ldr      w9, [x0, #0xe0]
L0040  cbnz     w9, L0042
L0041  bl       ext_00016
L0042  mov      w0, w20
L0043  mov      x1, xzr
L0044  bl       FP::op_Implicit
L0045  mov      x20, x0
L0046  mov      w0, #0x2710
L0047  mov      x1, xzr
L0048  bl       FP::op_Implicit
L0049  mov      x1, x0
L0050  mov      x0, x20
L0051  mov      x2, xzr
L0052  bl       FP::op_Division
L0053  mov      x20, x0
L0054  mov      w0, wzr
L0055  mov      x1, xzr
L0056  bl       FP::op_Implicit
L0057  mov      x1, x0
L0058  mov      x0, x20
L0059  mov      x2, xzr
L0060  bl       FP::op_GreaterThan
L0061  tbz      w0, #0, L0102
L0062  mov      x0, x19
L0063  mov      x1, xzr
L0064  bl       ActorEntityCmpt::get_Context
L0065  cbz      x0, L0107
L0066  ldr      x0, [x0, #0x58]
L0067  cbz      x0, L0107
L0068  add      x21, x19, #0x50
L0069  mov      x1, x21
L0070  mov      x2, xzr
L0071  bl       FTimerMgr::DestroyTimer
L0072  mov      x0, x19
L0073  mov      x1, xzr
L0074  bl       ActorEntityCmpt::get_Context
L0075  cbz      x0, L0107
L0076  adrp     x8, ext_00023
L0077  ldr      x8, [x8, #0xb28]
L0078  ldr      x22, [x0, #0x58]
L0079  adrp     x23, ext_00241
L0080  ldr      x0, [x8]
L0081  ldr      x23, [x23, #0x630]
L0082  bl       ext_00004
L0083  ldr      x2, [x23]
L0084  mov      x1, x19
L0085  mov      x3, xzr
L0086  mov      x23, x0
L0087  bl       ext_00024
L0088  cbz      x22, L0107
L0089  adrp     x8, ext_00241
L0090  ldr      x8, [x8, #0x638]
L0091  mov      x0, x22
L0092  mov      x2, x20
L0093  mov      x3, x23
L0094  ldr      x1, [x8]
L0095  mov      x4, xzr
L0096  bl       FTimerMgr::CreateOnceTimer
L0097  str      x0, [x21]
L0098  ldp      x19, x30, [sp, #0x20]
L0099  ldp      x21, x20, [sp, #0x10]
L0100  ldp      x23, x22, [sp], #0x30
L0101  ret
L0102  mov      x0, x19
L0103  ldp      x19, x30, [sp, #0x20]
L0104  ldp      x21, x20, [sp, #0x10]
L0105  ldp      x23, x22, [sp], #0x30
L0106  b        HeroMoreAnimStateCmpt::ChangeAnim
L0107  bl       ext_00011
L0108  bl       ext_00012

; 99369  HeroMoreAnimStateCmpt::OnPlaySkillTryMoreAnimStateChange()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe61]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe61]
L0011  ldr      x8, [x19, #0x30]
L0012  cbz      x8, L0046
L0013  ldrsw    x9, [x19, #0x1c]
L0014  cmp      w9, #4
L0015  b.gt     L0046
L0016  ldr      w10, [x8, #0x18]
L0017  cmp      w9, w10
L0018  b.hs     L0063
L0019  add      x8, x8, x9, lsl #3
L0020  ldr      x8, [x8, #0x20]
L0021  cbz      x8, L0064
L0022  ldrb     w9, [x8, #0x10]
L0023  cmp      w9, #2
L0024  b.ne     L0046
L0025  ldr      x9, [x19, #0x10]
L0026  cbz      x9, L0040
L0027  adrp     x10, ext_00001
L0028  ldr      x10, [x10, #0x9c8]
L0029  ldr      x11, [x9]
L0030  ldr      x10, [x10]
L0031  ldrb     w13, [x11, #0x130]
L0032  ldrb     w12, [x10, #0x130]
L0033  cmp      w13, w12
L0034  b.lo     L0040
L0035  ldr      x11, [x11, #0xc8]
L0036  add      x11, x11, x12, lsl #3
L0037  ldur     x11, [x11, #-8]
L0038  cmp      x11, x10
L0039  b.eq     L0054
L0040  ldr      w9, [x19, #0x20]
L0041  add      w9, w9, #1
L0042  str      w9, [x19, #0x20]
L0043  ldr      w8, [x8, #0x18]
L0044  cmp      w9, w8
L0045  b.ge     L0049
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x20, [sp], #0x20
L0048  ret
L0049  str      wzr, [x19, #0x20]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldr      x20, [sp], #0x20
L0053  b        HeroMoreAnimStateCmpt::TryChangeToAnimState
L0054  ldr      x9, [x9, #0x248]
L0055  cbz      x9, L0040
L0056  ldr      x9, [x9, #0x20]
L0057  cbz      x9, L0064
L0058  ldr      x9, [x9, #0x10]
L0059  cbz      x9, L0040
L0060  ldr      x9, [x9, #0xf0]
L0061  cbnz     x9, L0046
L0062  b        L0040
L0063  bl       ext_00012
L0064  bl       ext_00011

; 99370  HeroMoreAnimStateCmpt::TryChangeToAnimState()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xe62]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xb28]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x9c8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #0x630]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x658]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xe62]
L0024  ldr      x21, [x19, #0x10]
L0025  cbz      x21, L0039
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0x9c8]
L0028  ldr      x9, [x21]
L0029  ldr      x8, [x8]
L0030  ldrb     w11, [x9, #0x130]
L0031  ldrb     w10, [x8, #0x130]
L0032  cmp      w11, w10
L0033  b.lo     L0039
L0034  ldr      x9, [x9, #0xc8]
L0035  add      x9, x9, x10, lsl #3
L0036  ldur     x9, [x9, #-8]
L0037  cmp      x9, x8
L0038  b.eq     L0044
L0039  mov      x0, x19
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldr      x22, [sp], #0x30
L0043  b        HeroMoreAnimStateCmpt::ChangeAnim
L0044  ldr      x8, [x21, #0x248]
L0045  cbz      x8, L0068
L0046  mov      x0, x19
L0047  mov      x1, xzr
L0048  bl       ActorEntityCmpt::get_Context
L0049  cbz      x0, L0124
L0050  ldr      x0, [x0, #0x58]
L0051  cbz      x0, L0124
L0052  adrp     x22, ext_00001
L0053  ldr      x22, [x22, #0x698]
L0054  add      x1, x19, #0x40
L0055  mov      x2, xzr
L0056  bl       FTimerMgr::DestroyTimer
L0057  ldr      x0, [x22]
L0058  ldr      w8, [x0, #0xe0]
L0059  cbnz     w8, L0062
L0060  bl       ext_00016
L0061  ldr      x0, [x22]
L0062  ldr      x8, [x21, #0x2f0]
L0063  cbz      x8, L0072
L0064  mov      x0, x8
L0065  bl       HeroSuperSkillCmpt::GetSuperSkillIntervalTime
L0066  mov      x20, x0
L0067  b        L0074
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  ldr      x22, [sp], #0x30
L0071  ret
L0072  ldr      x8, [x0, #0xb8]
L0073  ldr      x20, [x8, #0x30]
L0074  ldr      x8, [x21, #0x248]
L0075  cbz      x8, L0124
L0076  ldr      x0, [x8, #0x20]
L0077  cbz      x0, L0124
L0078  bl       HeroSkill::get_LeftCd
L0079  ldr      x8, [x22]
L0080  mov      x21, x0
L0081  ldr      w9, [x8, #0xe0]
L0082  cbnz     w9, L0085
L0083  mov      x0, x8
L0084  bl       ext_00016
L0085  mov      x0, x21
L0086  mov      x1, x20
L0087  mov      x2, xzr
L0088  bl       FP::op_Addition
L0089  ldr      x8, [x22]
L0090  mov      x2, xzr
L0091  mov      x20, x0
L0092  ldr      x8, [x8, #0xb8]
L0093  ldr      x1, [x8, #0x30]
L0094  bl       FP::op_LessThanOrEqual
L0095  tbnz     w0, #0, L0039
L0096  mov      x0, x19
L0097  mov      x1, xzr
L0098  bl       ActorEntityCmpt::get_Context
L0099  cbz      x0, L0124
L0100  adrp     x8, ext_00023
L0101  ldr      x8, [x8, #0xb28]
L0102  ldr      x21, [x0, #0x58]
L0103  adrp     x22, ext_00241
L0104  ldr      x0, [x8]
L0105  ldr      x22, [x22, #0x630]
L0106  bl       ext_00004
L0107  ldr      x2, [x22]
L0108  mov      x1, x19
L0109  mov      x3, xzr
L0110  mov      x22, x0
L0111  bl       ext_00024
L0112  cbz      x21, L0124
L0113  adrp     x8, ext_00241
L0114  ldr      x8, [x8, #0x658]
L0115  mov      x0, x21
L0116  mov      x2, x20
L0117  ldp      x19, x30, [sp, #0x20]
L0118  ldr      x1, [x8]
L0119  ldp      x21, x20, [sp, #0x10]
L0120  mov      x3, x22
L0121  mov      x4, xzr
L0122  ldr      x22, [sp], #0x30
L0123  b        FTimerMgr::CreateOnceTimer
L0124  bl       ext_00011

; 99371  HeroMoreAnimStateCmpt::ChangeAnim()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x9, [x0, #0x30]
L0002  cbz      x9, L0020
L0003  ldrsw    x8, [x0, #0x1c]
L0004  cmp      w8, #4
L0005  b.gt     L0020
L0006  ldr      w10, [x9, #0x18]
L0007  cmp      w8, w10
L0008  b.hs     L0029
L0009  add      x9, x9, x8, lsl #3
L0010  ldr      x1, [x9, #0x20]
L0011  cbz      x1, L0030
L0012  ldr      w9, [x1, #0x14]
L0013  cbz      w9, L0022
L0014  cmp      w9, #1
L0015  b.ne     L0026
L0016  cmp      w8, #1
L0017  b.lt     L0026
L0018  sub      w8, w8, #1
L0019  b        L0025
L0020  ldr      x30, [sp], #0x10
L0021  ret
L0022  cmp      w8, #3
L0023  b.gt     L0026
L0024  add      w8, w8, #1
L0025  str      w8, [x0, #0x1c]
L0026  str      wzr, [x0, #0x20]
L0027  ldr      x30, [sp], #0x10
L0028  b        HeroMoreAnimStateCmpt::TriggerMoreState
L0029  bl       ext_00012
L0030  bl       ext_00011

; 99372  HeroMoreAnimStateCmpt::TriggerMoreState(animChangeTypeInfo)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xe63]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0xb28]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x9c8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x660]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0x668]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00018
L0026  ldr      x0, [x0, #0xc70]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x670]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x678]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0xe63]
L0036  ldr      w8, [x19, #0x1c]
L0037  cmp      w8, #4
L0038  b.gt     L0067
L0039  ldr      x0, [x19, #0x10]
L0040  cbz      x0, L0216
L0041  adrp     x25, ext_00001
L0042  ldr      x25, [x25, #0x698]
L0043  mov      x1, xzr
L0044  bl       ActorEntity::get_IsDied
L0045  tbz      w0, #0, L0073
L0046  ldr      x0, [x25]
L0047  ldr      x21, [x19, #0x28]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  cbz      x21, L0216
L0052  ldr      x8, [x25]
L0053  ldr      x8, [x8, #0xb8]
L0054  ldr      x8, [x8, #0x30]
L0055  str      x8, [x21, #0x18]
L0056  ldr      x2, [x19, #0x28]
L0057  cbz      x2, L0216
L0058  adrp     x8, ext_00018
L0059  ldr      x8, [x8, #0xc70]
L0060  ldr      x8, [x8]
L0061  strb     wzr, [x2, #0x14]
L0062  str      x8, [x2, #0x20]
L0063  ldr      w8, [x19, #0x1c]
L0064  str      w8, [x2, #0x10]
L0065  cbnz     x20, L0110
L0066  b        L0216
L0067  ldp      x19, x30, [sp, #0x40]
L0068  ldp      x21, x20, [sp, #0x30]
L0069  ldp      x23, x22, [sp, #0x20]
L0070  ldp      x25, x24, [sp, #0x10]
L0071  ldp      x27, x26, [sp], #0x50
L0072  ret
L0073  ldr      x22, [x19, #0x10]
L0074  cbz      x22, L0088
L0075  adrp     x8, ext_00001
L0076  ldr      x8, [x8, #0x9c8]
L0077  ldr      x9, [x22]
L0078  ldr      x8, [x8]
L0079  ldrb     w11, [x9, #0x130]
L0080  ldrb     w10, [x8, #0x130]
L0081  cmp      w11, w10
L0082  b.lo     L0088
L0083  ldr      x9, [x9, #0xc8]
L0084  add      x9, x9, x10, lsl #3
L0085  ldur     x9, [x9, #-8]
L0086  cmp      x9, x8
L0087  b.eq     L0143
L0088  cbz      x20, L0216
L0089  ldr      x8, [x19, #0x28]
L0090  cbz      x8, L0216
L0091  ldr      x9, [x20, #0x20]
L0092  str      x9, [x8, #0x18]
L0093  ldr      x2, [x19, #0x28]
L0094  cbz      x2, L0216
L0095  ldr      w8, [x20, #0x14]
L0096  adrp     x9, ext_00241
L0097  adrp     x10, ext_00241
L0098  ldr      x9, [x9, #0x668]
L0099  ldr      x10, [x10, #0x670]
L0100  cmp      w8, #0
L0101  csel     x8, x9, x10, eq
L0102  ldr      x8, [x8]
L0103  str      x8, [x2, #0x20]
L0104  ldrb     w8, [x20, #0x28]
L0105  cmp      w8, #1
L0106  cset     w8, eq
L0107  strb     w8, [x2, #0x14]
L0108  ldr      w8, [x19, #0x1c]
L0109  str      w8, [x2, #0x10]
L0110  ldur     x8, [x20, #0x34]
L0111  str      x8, [x2, #0x28]
L0112  ldr      x0, [x19, #0x10]
L0113  cbz      x0, L0216
L0114  mov      w1, #0x69
L0115  mov      w3, #1
L0116  mov      w4, wzr
L0117  mov      x5, xzr
L0118  bl       Entity::SendVisualEvent
L0119  ldr      x0, [x25]
L0120  ldr      w21, [x20, #0x2c]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0125
L0123  bl       ext_00016
L0124  ldr      x0, [x25]
L0125  ldr      x8, [x0, #0xb8]
L0126  mov      x0, x19
L0127  mov      w1, w21
L0128  ldr      x2, [x8, #0x30]
L0129  bl       HeroMoreAnimStateCmpt::AddBuff
L0130  ldr      x8, [x19, #0x28]
L0131  cbz      x8, L0216
L0132  ldr      w1, [x20, #0x30]
L0133  ldr      x2, [x8, #0x18]
L0134  mov      x0, x19
L0135  bl       HeroMoreAnimStateCmpt::AddBuff
L0136  mov      x0, x19
L0137  ldp      x19, x30, [sp, #0x40]
L0138  ldp      x21, x20, [sp, #0x30]
L0139  ldp      x23, x22, [sp, #0x20]
L0140  ldp      x25, x24, [sp, #0x10]
L0141  ldp      x27, x26, [sp], #0x50
L0142  b        HeroMoreAnimStateCmpt::CheckTimeTryMoreAnimStateChange
L0143  ldr      x8, [x22, #0x248]
L0144  cbz      x8, L0088
L0145  cbz      x20, L0216
L0146  ldr      x0, [x25]
L0147  ldr      x21, [x20, #0x20]
L0148  ldr      w8, [x0, #0xe0]
L0149  cbnz     w8, L0152
L0150  bl       ext_00016
L0151  ldr      x0, [x25]
L0152  ldr      x8, [x0, #0xb8]
L0153  mov      x0, x21
L0154  mov      x2, xzr
L0155  ldr      x1, [x8, #0x30]
L0156  bl       FP::op_GreaterThan
L0157  tbz      w0, #0, L0089
L0158  ldr      x8, [x22, #0x248]
L0159  cbz      x8, L0216
L0160  mov      w9, #1
L0161  mov      x0, x19
L0162  mov      x1, xzr
L0163  strb     w9, [x8, #0x32]
L0164  bl       ActorEntityCmpt::get_Context
L0165  cbz      x0, L0216
L0166  ldr      x0, [x0, #0x58]
L0167  cbz      x0, L0216
L0168  add      x21, x19, #0x38
L0169  mov      x1, x21
L0170  mov      x2, xzr
L0171  bl       FTimerMgr::DestroyTimer
L0172  mov      x0, x19
L0173  mov      x1, xzr
L0174  bl       ActorEntityCmpt::get_Context
L0175  cbz      x0, L0216
L0176  ldr      x22, [x0, #0x58]
L0177  ldr      x23, [x20, #0x20]
L0178  mov      x0, x19
L0179  mov      x1, xzr
L0180  bl       ActorEntityCmpt::get_Context
L0181  cbz      x0, L0216
L0182  ldr      x8, [x25]
L0183  adrp     x27, ext_00023
L0184  adrp     x26, ext_00241
L0185  ldr      x24, [x0, #0x10]
L0186  ldr      w9, [x8, #0xe0]
L0187  ldr      x27, [x27, #0xb28]
L0188  ldr      x26, [x26, #0x660]
L0189  cbnz     w9, L0192
L0190  mov      x0, x8
L0191  bl       ext_00016
L0192  mov      x0, x23
L0193  mov      x1, x24
L0194  mov      x2, xzr
L0195  bl       FP::op_Addition
L0196  ldr      x8, [x27]
L0197  mov      x23, x0
L0198  mov      x0, x8
L0199  bl       ext_00004
L0200  ldr      x2, [x26]
L0201  mov      x1, x19
L0202  mov      x3, xzr
L0203  mov      x24, x0
L0204  bl       ext_00024
L0205  cbz      x22, L0216
L0206  adrp     x8, ext_00241
L0207  ldr      x8, [x8, #0x678]
L0208  mov      x0, x22
L0209  mov      x2, x23
L0210  mov      x3, x24
L0211  ldr      x1, [x8]
L0212  mov      x4, xzr
L0213  bl       FTimerMgr::CreateOnceTimer
L0214  str      x0, [x21]
L0215  b        L0089
L0216  bl       ext_00011

; 99373  HeroMoreAnimStateCmpt::AddBuff(buffId, delayTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00241
L0005  ldrb     w8, [x21, #0xe64]
L0006  ldr      x23, [x23, #0x640]
L0007  mov      x19, x2
L0008  mov      w22, w1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0xb28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x648]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x640]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x650]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xe64]
L0028  ldr      x0, [x23]
L0029  bl       ext_00004
L0030  mov      x1, xzr
L0031  mov      x21, x0
L0032  bl       ext_00015
L0033  cbz      x21, L0105
L0034  cmp      w22, #1
L0035  str      x20, [x21, #0x10]
L0036  str      w22, [x21, #0x18]
L0037  b.lt     L0101
L0038  adrp     x22, ext_00001
L0039  ldr      x22, [x22, #0x698]
L0040  ldr      x0, [x22]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0045
L0043  bl       ext_00016
L0044  ldr      x0, [x22]
L0045  ldr      x8, [x0, #0xb8]
L0046  mov      x0, x19
L0047  mov      x2, xzr
L0048  ldr      x1, [x8, #0x30]
L0049  bl       FP::op_LessThanOrEqual
L0050  tbz      w0, #0, L0065
L0051  ldr      x2, [x20, #0x10]
L0052  cbz      x2, L0105
L0053  ldr      x0, [x2, #0xa0]
L0054  cbz      x0, L0105
L0055  ldr      w1, [x21, #0x18]
L0056  ldp      x19, x30, [sp, #0x20]
L0057  ldp      x21, x20, [sp, #0x10]
L0058  mov      w3, wzr
L0059  mov      w4, wzr
L0060  mov      w5, wzr
L0061  mov      w6, wzr
L0062  mov      x7, xzr
L0063  ldp      x23, x22, [sp], #0x30
L0064  b        BuffManger::AddBuff
L0065  mov      x0, x20
L0066  mov      x1, xzr
L0067  bl       ActorEntityCmpt::get_Context
L0068  cbz      x0, L0105
L0069  ldr      x0, [x0, #0x58]
L0070  cbz      x0, L0105
L0071  add      x22, x20, #0x48
L0072  mov      x1, x22
L0073  mov      x2, xzr
L0074  bl       FTimerMgr::DestroyTimer
L0075  mov      x0, x20
L0076  mov      x1, xzr
L0077  bl       ActorEntityCmpt::get_Context
L0078  cbz      x0, L0105
L0079  adrp     x8, ext_00023
L0080  ldr      x8, [x8, #0xb28]
L0081  ldr      x20, [x0, #0x58]
L0082  adrp     x23, ext_00241
L0083  ldr      x0, [x8]
L0084  ldr      x23, [x23, #0x648]
L0085  bl       ext_00004
L0086  ldr      x2, [x23]
L0087  mov      x1, x21
L0088  mov      x3, xzr
L0089  mov      x23, x0
L0090  bl       ext_00024
L0091  cbz      x20, L0105
L0092  adrp     x8, ext_00241
L0093  ldr      x8, [x8, #0x650]
L0094  mov      x0, x20
L0095  mov      x2, x19
L0096  mov      x3, x23
L0097  ldr      x1, [x8]
L0098  mov      x4, xzr
L0099  bl       FTimerMgr::CreateOnceTimer
L0100  str      x0, [x22]
L0101  ldp      x19, x30, [sp, #0x20]
L0102  ldp      x21, x20, [sp, #0x10]
L0103  ldp      x23, x22, [sp], #0x30
L0104  ret
L0105  bl       ext_00011

; 99374  HeroMoreAnimStateCmpt::TriggerCanFire()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe65]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x9c8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe65]
L0011  ldr      x8, [x19, #0x10]
L0012  cbz      x8, L0029
L0013  adrp     x9, ext_00001
L0014  ldr      x9, [x9, #0x9c8]
L0015  ldr      x10, [x8]
L0016  ldr      x9, [x9]
L0017  ldrb     w12, [x10, #0x130]
L0018  ldrb     w11, [x9, #0x130]
L0019  cmp      w12, w11
L0020  b.lo     L0029
L0021  ldr      x10, [x10, #0xc8]
L0022  add      x10, x10, x11, lsl #3
L0023  ldur     x10, [x10, #-8]
L0024  cmp      x10, x9
L0025  b.ne     L0029
L0026  ldr      x8, [x8, #0x248]
L0027  cbz      x8, L0029
L0028  strb     wzr, [x8, #0x32]
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldr      x20, [sp], #0x20
L0031  ret

; 99375  HeroMoreAnimStateCmpt::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xe66]
L0005  ldr      x21, [x21, #0x680]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x680]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe66]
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
