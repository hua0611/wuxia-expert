; 99192  DoorEntity::get_ActorConfigId()
L0000  ldr      w0, [x0, #0x248]
L0001  ret

; 99193  DoorEntity::get_BaseConfig()
L0000  ldr      x0, [x0, #0x250]
L0001  ret

; 99194  DoorEntity::get_MoreAnimConfig()
L0000  ldr      x0, [x0, #0x258]
L0001  ret

; 99195  DoorEntity::get_IsDieDestroy()
L0000  mov      w0, wzr
L0001  ret

; 99196  DoorEntity::.ctor(context)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00241
L0005  adrp     x21, ext_00241
L0006  ldrb     w8, [x22, #0xe14]
L0007  ldr      x23, [x23, #0x370]
L0008  ldr      x21, [x21, #0x378]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #0x380]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x378]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0x370]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x22, #0xe14]
L0029  ldr      x0, [x23]
L0030  bl       ext_00004
L0031  ldr      x1, [x21]
L0032  mov      x21, x0
L0033  bl       ext_00277
L0034  cbz      x21, L0280
L0035  adrp     x22, ext_00241
L0036  ldr      x22, [x22, #0x380]
L0037  ldr      w10, [x21, #0x1c]
L0038  ldr      x9, [x21, #0x10]
L0039  ldr      x8, [x22]
L0040  add      w10, w10, #1
L0041  str      w10, [x21, #0x1c]
L0042  cbz      x9, L0280
L0043  ldrsw    x10, [x21, #0x18]
L0044  ldr      w11, [x9, #0x18]
L0045  cmp      w10, w11
L0046  b.hs     L0056
L0047  add      w11, w10, #1
L0048  add      x10, x9, x10, lsl #2
L0049  mov      w12, #1
L0050  str      w11, [x21, #0x18]
L0051  str      w12, [x10, #0x20]
L0052  ldr      w10, [x21, #0x1c]
L0053  add      w10, w10, #1
L0054  str      w10, [x21, #0x1c]
L0055  b        L0068
L0056  ldr      x8, [x8, #0x20]
L0057  mov      w1, #1
L0058  mov      x0, x21
L0059  ldr      x8, [x8, #0xc0]
L0060  ldr      x2, [x8, #0x70]
L0061  bl       ext_00278
L0062  ldr      w10, [x21, #0x1c]
L0063  ldr      x9, [x21, #0x10]
L0064  ldr      x8, [x22]
L0065  add      w10, w10, #1
L0066  str      w10, [x21, #0x1c]
L0067  cbz      x9, L0280
L0068  ldrsw    x10, [x21, #0x18]
L0069  ldr      w11, [x9, #0x18]
L0070  cmp      w10, w11
L0071  b.hs     L0081
L0072  add      w11, w10, #1
L0073  add      x10, x9, x10, lsl #2
L0074  mov      w12, #2
L0075  str      w11, [x21, #0x18]
L0076  str      w12, [x10, #0x20]
L0077  ldr      w10, [x21, #0x1c]
L0078  add      w10, w10, #1
L0079  str      w10, [x21, #0x1c]
L0080  b        L0093
L0081  ldr      x8, [x8, #0x20]
L0082  mov      w1, #2
L0083  mov      x0, x21
L0084  ldr      x8, [x8, #0xc0]
L0085  ldr      x2, [x8, #0x70]
L0086  bl       ext_00278
L0087  ldr      w10, [x21, #0x1c]
L0088  ldr      x9, [x21, #0x10]
L0089  ldr      x8, [x22]
L0090  add      w10, w10, #1
L0091  str      w10, [x21, #0x1c]
L0092  cbz      x9, L0280
L0093  ldrsw    x10, [x21, #0x18]
L0094  ldr      w11, [x9, #0x18]
L0095  cmp      w10, w11
L0096  b.hs     L0106
L0097  add      w11, w10, #1
L0098  add      x10, x9, x10, lsl #2
L0099  mov      w12, #3
L0100  str      w11, [x21, #0x18]
L0101  str      w12, [x10, #0x20]
L0102  ldr      w10, [x21, #0x1c]
L0103  add      w10, w10, #1
L0104  str      w10, [x21, #0x1c]
L0105  b        L0118
L0106  ldr      x8, [x8, #0x20]
L0107  mov      w1, #3
L0108  mov      x0, x21
L0109  ldr      x8, [x8, #0xc0]
L0110  ldr      x2, [x8, #0x70]
L0111  bl       ext_00278
L0112  ldr      w10, [x21, #0x1c]
L0113  ldr      x9, [x21, #0x10]
L0114  ldr      x8, [x22]
L0115  add      w10, w10, #1
L0116  str      w10, [x21, #0x1c]
L0117  cbz      x9, L0280
L0118  ldrsw    x10, [x21, #0x18]
L0119  ldr      w11, [x9, #0x18]
L0120  cmp      w10, w11
L0121  b.hs     L0131
L0122  add      w11, w10, #1
L0123  add      x10, x9, x10, lsl #2
L0124  mov      w12, #4
L0125  str      w11, [x21, #0x18]
L0126  str      w12, [x10, #0x20]
L0127  ldr      w10, [x21, #0x1c]
L0128  add      w10, w10, #1
L0129  str      w10, [x21, #0x1c]
L0130  b        L0143
L0131  ldr      x8, [x8, #0x20]
L0132  mov      w1, #4
L0133  mov      x0, x21
L0134  ldr      x8, [x8, #0xc0]
L0135  ldr      x2, [x8, #0x70]
L0136  bl       ext_00278
L0137  ldr      w10, [x21, #0x1c]
L0138  ldr      x9, [x21, #0x10]
L0139  ldr      x8, [x22]
L0140  add      w10, w10, #1
L0141  str      w10, [x21, #0x1c]
L0142  cbz      x9, L0280
L0143  ldrsw    x10, [x21, #0x18]
L0144  ldr      w11, [x9, #0x18]
L0145  cmp      w10, w11
L0146  b.hs     L0156
L0147  add      w11, w10, #1
L0148  add      x10, x9, x10, lsl #2
L0149  mov      w12, #0x12
L0150  str      w11, [x21, #0x18]
L0151  str      w12, [x10, #0x20]
L0152  ldr      w10, [x21, #0x1c]
L0153  add      w10, w10, #1
L0154  str      w10, [x21, #0x1c]
L0155  b        L0168
L0156  ldr      x8, [x8, #0x20]
L0157  mov      w1, #0x12
L0158  mov      x0, x21
L0159  ldr      x8, [x8, #0xc0]
L0160  ldr      x2, [x8, #0x70]
L0161  bl       ext_00278
L0162  ldr      w10, [x21, #0x1c]
L0163  ldr      x9, [x21, #0x10]
L0164  ldr      x8, [x22]
L0165  add      w10, w10, #1
L0166  str      w10, [x21, #0x1c]
L0167  cbz      x9, L0280
L0168  ldrsw    x10, [x21, #0x18]
L0169  ldr      w11, [x9, #0x18]
L0170  cmp      w10, w11
L0171  b.hs     L0181
L0172  add      w11, w10, #1
L0173  add      x10, x9, x10, lsl #2
L0174  mov      w12, #0x38
L0175  str      w11, [x21, #0x18]
L0176  str      w12, [x10, #0x20]
L0177  ldr      w10, [x21, #0x1c]
L0178  add      w10, w10, #1
L0179  str      w10, [x21, #0x1c]
L0180  b        L0193
L0181  ldr      x8, [x8, #0x20]
L0182  mov      w1, #0x38
L0183  mov      x0, x21
L0184  ldr      x8, [x8, #0xc0]
L0185  ldr      x2, [x8, #0x70]
L0186  bl       ext_00278
L0187  ldr      w10, [x21, #0x1c]
L0188  ldr      x9, [x21, #0x10]
L0189  ldr      x8, [x22]
L0190  add      w10, w10, #1
L0191  str      w10, [x21, #0x1c]
L0192  cbz      x9, L0280
L0193  ldrsw    x10, [x21, #0x18]
L0194  ldr      w11, [x9, #0x18]
L0195  adrp     x22, ext_00001
L0196  ldr      x22, [x22, #0xa50]
L0197  cmp      w10, w11
L0198  b.hs     L0205
L0199  add      w8, w10, #1
L0200  add      x9, x9, x10, lsl #2
L0201  mov      w10, #0x39
L0202  str      w8, [x21, #0x18]
L0203  str      w10, [x9, #0x20]
L0204  b        L0211
L0205  ldr      x8, [x8, #0x20]
L0206  mov      w1, #0x39
L0207  mov      x0, x21
L0208  ldr      x8, [x8, #0xc0]
L0209  ldr      x2, [x8, #0x70]
L0210  bl       ext_00278
L0211  str      x21, [x20, #0x260]
L0212  ldr      x0, [x22]
L0213  adrp     x21, ext_00001
L0214  ldr      w8, [x0, #0xe0]
L0215  ldr      x21, [x21, #0x698]
L0216  cbnz     w8, L0218
L0217  bl       ext_00016
L0218  mov      w0, wzr
L0219  mov      x1, xzr
L0220  bl       Int128::op_Implicit
L0221  str      x0, [x20, #0x268]
L0222  str      x1, [x20, #0x270]
L0223  mov      w0, wzr
L0224  mov      x1, xzr
L0225  bl       Int128::op_Implicit
L0226  str      x0, [x20, #0x278]
L0227  str      x1, [x20, #0x280]
L0228  mov      w0, wzr
L0229  mov      x1, xzr
L0230  bl       Int128::op_Implicit
L0231  str      x0, [x20, #0x288]
L0232  str      x1, [x20, #0x290]
L0233  ldr      x0, [x21]
L0234  ldr      w8, [x0, #0xe0]
L0235  cbnz     w8, L0238
L0236  bl       ext_00016
L0237  ldr      x0, [x21]
L0238  ldr      x8, [x0, #0xb8]
L0239  mov      x1, xzr
L0240  ldr      x8, [x8, #0x30]
L0241  str      x8, [x20, #0x298]
L0242  ldr      x8, [x0, #0xb8]
L0243  ldr      x8, [x8, #0x30]
L0244  str      x8, [x20, #0x2a0]
L0245  ldr      x8, [x0, #0xb8]
L0246  ldr      x8, [x8, #0x30]
L0247  str      x8, [x20, #0x2a8]
L0248  ldr      x8, [x0, #0xb8]
L0249  ldr      x8, [x8, #0x30]
L0250  str      x8, [x20, #0x2b0]
L0251  ldr      x8, [x0, #0xb8]
L0252  mov      w0, wzr
L0253  ldr      x8, [x8, #0x30]
L0254  str      x8, [x20, #0x2b8]
L0255  bl       FP::op_Implicit
L0256  str      x0, [x20, #0x2c0]
L0257  ldr      x8, [x21]
L0258  mov      x0, x20
L0259  mov      x1, x19
L0260  mov      x2, xzr
L0261  ldr      x9, [x8, #0xb8]
L0262  ldr      x9, [x9, #0x30]
L0263  str      x9, [x20, #0x2c8]
L0264  ldr      x9, [x8, #0xb8]
L0265  ldr      x9, [x9, #0x30]
L0266  str      x9, [x20, #0x2d0]
L0267  ldr      x9, [x8, #0xb8]
L0268  ldr      x9, [x9, #0x30]
L0269  str      x9, [x20, #0x2d8]
L0270  ldr      x9, [x8, #0xb8]
L0271  ldr      x9, [x9, #0x30]
L0272  str      x9, [x20, #0x2e0]
L0273  ldr      x8, [x8, #0xb8]
L0274  ldr      x8, [x8, #0x30]
L0275  str      x8, [x20, #0x2e8]
L0276  ldp      x19, x30, [sp, #0x20]
L0277  ldp      x21, x20, [sp, #0x10]
L0278  ldp      x23, x22, [sp], #0x30
L0279  b        ActorEntity::.ctor
L0280  bl       ext_00011

; 99197  DoorEntity::OnCreate(createData)
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xe15]
L0006  mov      x20, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00023
L0010  ldr      x0, [x0, #0x498]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xc70]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00018
L0016  ldr      x0, [x0, #0xb58]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x688]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x148]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00241
L0025  ldr      x0, [x0, #0x388]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x21, #0xe15]
L0029  ldr      x8, [x19, #0x90]
L0030  cbz      x8, L0114
L0031  adrp     x21, ext_00001
L0032  ldr      x21, [x21, #0x688]
L0033  ldr      w22, [x8, #0x24]
L0034  ldr      x0, [x21]
L0035  ldr      w9, [x0, #0xe0]
L0036  cbnz     w9, L0038
L0037  bl       ext_00016
L0038  ldr      x8, [x21]
L0039  cmp      w22, #2
L0040  mov      w9, #0x68
L0041  mov      w10, #0x50
L0042  ldr      x8, [x8, #0xb8]
L0043  csel     x9, x10, x9, eq
L0044  mov      x11, sp
L0045  mov      x0, x19
L0046  add      x8, x8, x9
L0047  ldr      x9, [x8, #0x10]
L0048  ldr      q0, [x8]
L0049  add      x8, sp, #0x18
L0050  csel     x1, x8, x11, eq
L0051  mov      x2, xzr
L0052  str      x9, [x1, #0x10]
L0053  str      q0, [x1]
L0054  bl       ActorEntity::set_Forward
L0055  cbz      x20, L0114
L0056  ldr      x8, [x20, #0x90]
L0057  cbz      x8, L0114
L0058  ldr      w8, [x8, #0x10]
L0059  adrp     x9, ext_00191
L0060  ldr      x9, [x9, #0xc70]
L0061  str      w8, [x19, #0x248]
L0062  ldr      x0, [x9]
L0063  bl       ext_00030
L0064  cbz      x0, L0114
L0065  ldr      w1, [x19, #0x248]
L0066  mov      x2, xzr
L0067  bl       FenceConfigMgr::GetFenceBasicConfig
L0068  str      x0, [x19, #0x250]
L0069  cbz      x0, L0072
L0070  mov      w0, #1
L0071  b        L0109
L0072  adrp     x8, ext_00018
L0073  ldr      x8, [x8, #0xb58]
L0074  adrp     x21, ext_00137
L0075  mov      w1, #1
L0076  ldr      x0, [x8]
L0077  ldr      x21, [x21, #0x148]
L0078  bl       ext_00007
L0079  mov      x20, x0
L0080  ldr      w8, [x19, #0x248]
L0081  ldr      x0, [x21]
L0082  add      x1, sp, #0x3c
L0083  str      w8, [sp, #0x3c]
L0084  bl       ext_00040
L0085  cbz      x20, L0114
L0086  mov      x19, x0
L0087  cbz      x0, L0093
L0088  ldr      x8, [x20]
L0089  mov      x0, x19
L0090  ldr      x1, [x8, #0x40]
L0091  bl       ext_00019
L0092  cbz      x0, L0116
L0093  ldr      w8, [x20, #0x18]
L0094  cbz      w8, L0115
L0095  adrp     x8, ext_00023
L0096  ldr      x8, [x8, #0x498]
L0097  str      x19, [x20, #0x20]
L0098  adrp     x19, ext_00241
L0099  ldr      x0, [x8]
L0100  ldr      w8, [x0, #0xe0]
L0101  ldr      x19, [x19, #0x388]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  ldr      x0, [x19]
L0105  mov      x1, x20
L0106  mov      x2, xzr
L0107  bl       ext_00262
L0108  mov      w0, wzr
L0109  ldp      x19, x30, [sp, #0x50]
L0110  ldp      x21, x20, [sp, #0x40]
L0111  ldr      x22, [sp, #0x30]
L0112  add      sp, sp, #0x60
L0113  ret
L0114  bl       ext_00011
L0115  bl       ext_00012
L0116  bl       ext_00020
L0117  mov      x1, xzr
L0118  bl       ext_00021

; 99198  DoorEntity::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  mov      x1, x0
L0002  ldr      x0, [x0, #0x200]
L0003  cbz      x0, L0007
L0004  mov      x2, xzr
L0005  ldr      x30, [sp], #0x10
L0006  b        ActorEntityEventDispatcher::RemoveAllListenerByOwner
L0007  bl       ext_00011

; 99199  DoorEntity::OnEnterMap()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xe16]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00241
L0007  ldr      x0, [x0, #0x390]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xe16]
L0011  mov      x0, x19
L0012  bl       DoorEntity::AddBuff
L0013  mov      x0, x19
L0014  mov      x1, xzr
L0015  bl       ActorEntity::AddSkillCaster
L0016  mov      x0, x19
L0017  bl       DoorEntity::IsMoreAnimDoor
L0018  tbz      w0, #0, L0024
L0019  adrp     x8, ext_00241
L0020  ldr      x8, [x8, #0x390]
L0021  mov      x0, x19
L0022  ldr      x1, [x8]
L0023  bl       ext_00064
L0024  ldp      x19, x30, [sp, #0x10]
L0025  mov      w0, #1
L0026  ldr      x20, [sp], #0x20
L0027  ret

; 99200  DoorEntity::AfterCreated()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       ActorEntity::AfterCreated
L0004  mov      x0, x19
L0005  ldp      x19, x30, [sp], #0x10
L0006  b        DoorEntity::LearnBornSkillOrBuff

; 99201  DoorEntity::LearnBornSkillOrBuff()
L0000  sub      sp, sp, #0xc0
L0001  str      x28, [sp, #0x60]
L0002  stp      x27, x26, [sp, #0x70]
L0003  stp      x25, x24, [sp, #0x80]
L0004  stp      x23, x22, [sp, #0x90]
L0005  stp      x21, x20, [sp, #0xa0]
L0006  stp      x19, x30, [sp, #0xb0]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xe17]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0037
L0011  adrp     x0, ext_00202
L0012  ldr      x0, [x0, #0x4c8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00202
L0015  ldr      x0, [x0, #0x4d0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00202
L0018  ldr      x0, [x0, #0x4d8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00202
L0021  ldr      x0, [x0, #0x4e0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00202
L0024  ldr      x0, [x0, #0x4a8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00202
L0027  ldr      x0, [x0, #0x368]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x370]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00202
L0033  ldr      x0, [x0, #0x4b0]
L0034  bl       ext_00002
L0035  mov      w8, #1
L0036  strb     w8, [x20, #0xe17]
L0037  stp      xzr, xzr, [sp, #0x48]
L0038  str      xzr, [sp, #0x40]
L0039  stp      xzr, xzr, [sp, #0x28]
L0040  str      xzr, [sp, #0x20]
L0041  ldr      x8, [x19, #0x90]
L0042  cbz      x8, L0072
L0043  adrp     x21, ext_00202
L0044  adrp     x26, ext_00202
L0045  adrp     x27, ext_00202
L0046  adrp     x28, ext_00202
L0047  adrp     x25, ext_00202
L0048  ldr      x21, [x21, #0x370]
L0049  ldr      x26, [x26, #0x4b0]
L0050  ldr      x27, [x27, #0x4e0]
L0051  ldr      x28, [x28, #0x4d0]
L0052  ldr      x25, [x25, #0x4c8]
L0053  mov      w20, wzr
L0054  ldr      x8, [x8, #0x58]
L0055  cbz      x8, L0072
L0056  ldr      x0, [x8, #0x40]
L0057  cbz      x0, L0072
L0058  ldr      w9, [x0, #0x18]
L0059  cmp      w20, w9
L0060  b.ge     L0073
L0061  ldr      x2, [x21]
L0062  mov      w1, w20
L0063  bl       ext_00039
L0064  cbz      x0, L0072
L0065  ldr      x8, [x0]
L0066  mov      x1, x19
L0067  ldp      x9, x2, [x8, #0x198]
L0068  blr      x9
L0069  ldr      x8, [x19, #0x90]
L0070  add      w20, w20, #1
L0071  cbnz     x8, L0054
L0072  bl       ext_00011
L0073  ldr      x20, [x8, #0x58]
L0074  cbz      x20, L0072
L0075  ldr      w8, [x20, #0x18]
L0076  cmp      w8, #1
L0077  b.lt     L0214
L0078  mov      w21, wzr
L0079  ldr      x2, [x26]
L0080  add      x8, sp, #8
L0081  mov      x0, x20
L0082  mov      w1, w21
L0083  bl       ext_00279
L0084  ldrb     w8, [sp, #0x1c]
L0085  cmp      w8, #9
L0086  b.ne     L0194
L0087  ldr      x2, [x26]
L0088  add      x8, sp, #8
L0089  mov      x0, x20
L0090  mov      w1, w21
L0091  bl       ext_00279
L0092  ldrb     w8, [sp, #0x14]
L0093  cmp      w8, #1
L0094  b.ne     L0155
L0095  ldr      x2, [x26]
L0096  add      x8, sp, #8
L0097  mov      x0, x20
L0098  mov      w1, w21
L0099  bl       ext_00279
L0100  ldr      x0, [sp, #8]
L0101  cbz      x0, L0072
L0102  ldr      x1, [x27]
L0103  add      x8, sp, #8
L0104  bl       ext_00203
L0105  ldur     q0, [sp, #8]
L0106  ldr      x8, [sp, #0x18]
L0107  str      q0, [sp, #0x40]
L0108  str      x8, [sp, #0x50]
L0109  ldr      x1, [x28]
L0110  add      x0, sp, #0x40
L0111  bl       ext_00204
L0112  tbz      w0, #0, L0137
L0113  ldr      w22, [sp, #0x50]
L0114  ldr      x23, [x19, #0xa0]
L0115  ldr      x2, [x26]
L0116  add      x8, sp, #8
L0117  mov      x0, x20
L0118  mov      w1, w21
L0119  bl       ext_00279
L0120  ldr      w24, [sp, #0x10]
L0121  ldr      x2, [x26]
L0122  add      x8, sp, #8
L0123  mov      x0, x20
L0124  mov      w1, w21
L0125  bl       ext_00279
L0126  cbz      x23, L0140
L0127  ldr      w5, [sp, #0x10]
L0128  mov      x0, x23
L0129  mov      w1, w22
L0130  mov      x2, x19
L0131  mov      w3, wzr
L0132  mov      w4, w24
L0133  mov      w6, wzr
L0134  mov      x7, xzr
L0135  bl       BuffManger::AddBuff
L0136  b        L0109
L0137  ldr      x1, [x25]
L0138  add      x0, sp, #0x40
L0139  b        L0193
L0140  bl       ext_00011
L0141  b        L0222
L0142  b        L0146
L0143  b        L0146
L0144  b        L0146
L0145  b        L0146
L0146  cmp      w1, #1
L0147  b.ne     L0222
L0148  bl       ext_00129
L0149  ldr      x22, [x0]
L0150  bl       ext_00130
L0151  ldr      x1, [x25]
L0152  add      x0, sp, #0x40
L0153  bl       ext_00205
L0154  cbnz     x22, L0212
L0155  ldr      x2, [x26]
L0156  add      x8, sp, #8
L0157  mov      x0, x20
L0158  mov      w1, w21
L0159  bl       ext_00279
L0160  ldrb     w8, [sp, #0x14]
L0161  cmp      w8, #2
L0162  b.ne     L0194
L0163  ldr      x2, [x26]
L0164  add      x8, sp, #8
L0165  mov      x0, x20
L0166  mov      w1, w21
L0167  bl       ext_00279
L0168  ldr      x0, [sp, #8]
L0169  cbz      x0, L0072
L0170  ldr      x1, [x27]
L0171  add      x8, sp, #8
L0172  bl       ext_00203
L0173  ldur     q0, [sp, #8]
L0174  ldr      x8, [sp, #0x18]
L0175  str      q0, [sp, #0x20]
L0176  str      x8, [sp, #0x30]
L0177  ldr      x1, [x28]
L0178  add      x0, sp, #0x20
L0179  bl       ext_00204
L0180  tbz      w0, #0, L0191
L0181  ldr      x0, [x19, #0x228]
L0182  cbz      x0, L0199
L0183  ldr      w1, [sp, #0x30]
L0184  mov      w3, #1
L0185  mov      x2, xzr
L0186  mov      w4, wzr
L0187  mov      x5, xzr
L0188  mov      x6, xzr
L0189  bl       SkillCaster::PlaySkill
L0190  b        L0177
L0191  ldr      x1, [x25]
L0192  add      x0, sp, #0x20
L0193  bl       ext_00205
L0194  ldr      w8, [x20, #0x18]
L0195  add      w21, w21, #1
L0196  cmp      w21, w8
L0197  b.lt     L0079
L0198  b        L0214
L0199  bl       ext_00011
L0200  b        L0222
L0201  b        L0203
L0202  b        L0203
L0203  cmp      w1, #1
L0204  b.ne     L0225
L0205  bl       ext_00129
L0206  ldr      x22, [x0]
L0207  bl       ext_00130
L0208  ldr      x1, [x25]
L0209  add      x0, sp, #0x20
L0210  bl       ext_00205
L0211  cbz      x22, L0194
L0212  mov      x0, x22
L0213  bl       ext_00131
L0214  ldp      x19, x30, [sp, #0xb0]
L0215  ldp      x21, x20, [sp, #0xa0]
L0216  ldp      x23, x22, [sp, #0x90]
L0217  ldp      x25, x24, [sp, #0x80]
L0218  ldp      x27, x26, [sp, #0x70]
L0219  ldr      x28, [sp, #0x60]
L0220  add      sp, sp, #0xc0
L0221  ret
L0222  mov      x19, x0
L0223  mov      x22, xzr
L0224  b        L0236
L0225  mov      x19, x0
L0226  mov      x22, xzr
L0227  b        L0229
L0228  mov      x19, x0
L0229  ldr      x1, [x25]
L0230  add      x0, sp, #0x20
L0231  bl       ext_00205
L0232  cbz      x22, L0240
L0233  mov      x0, x22
L0234  bl       ext_00131
L0235  mov      x19, x0
L0236  ldr      x1, [x25]
L0237  add      x0, sp, #0x40
L0238  bl       ext_00205
L0239  cbnz     x22, L0242
L0240  mov      x0, x19
L0241  bl       ext_00132
L0242  mov      x0, x22
L0243  bl       ext_00131
L0244  bl       ext_00133

; 99202  DoorEntity::AddBuff()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xe18]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xc70]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x398]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xe18]
L0016  ldr      x8, [x19, #0x250]
L0017  cbz      x8, L0042
L0018  mov      x20, xzr
L0019  ldr      x9, [x8, #0x18]
L0020  cbz      x9, L0103
L0021  ldr      w10, [x9, #0x18]
L0022  cmp      x20, w10, sxtw
L0023  b.ge     L0042
L0024  cmp      x20, x10
L0025  b.hs     L0109
L0026  add      x9, x9, x20, lsl #2
L0027  ldr      w1, [x9, #0x20]
L0028  cbz      w1, L0039
L0029  ldr      x0, [x19, #0xa0]
L0030  cbz      x0, L0103
L0031  mov      x2, x19
L0032  mov      w3, wzr
L0033  mov      w4, wzr
L0034  mov      w5, wzr
L0035  mov      w6, wzr
L0036  mov      x7, xzr
L0037  bl       BuffManger::AddBuff
L0038  ldr      x8, [x19, #0x250]
L0039  add      x20, x20, #1
L0040  cbnz     x8, L0019
L0041  b        L0103
L0042  ldr      x8, [x19, #0x50]
L0043  cbz      x8, L0103
L0044  ldr      x9, [x8, #0x90]
L0045  cbz      x9, L0103
L0046  ldrh     w22, [x9, #0x18]
L0047  cbz      w22, L0104
L0048  ldr      x9, [x9, #0x20]
L0049  cbz      x9, L0104
L0050  adrp     x23, ext_00241
L0051  adrp     x24, ext_00191
L0052  ldr      x23, [x23, #0x398]
L0053  ldr      x24, [x24, #0xc70]
L0054  mov      w20, wzr
L0055  ldr      x8, [x8, #0x90]
L0056  cbz      x8, L0103
L0057  ldr      x0, [x8, #0x20]
L0058  cbz      x0, L0103
L0059  ldr      x2, [x23]
L0060  mov      w1, w20
L0061  bl       ext_00039
L0062  ldr      x8, [x24]
L0063  mov      x21, x0
L0064  mov      x0, x8
L0065  bl       ext_00030
L0066  cbz      x21, L0103
L0067  cbz      x0, L0103
L0068  ldrh     w2, [x21, #0x14]
L0069  ldr      w1, [x21, #0x10]
L0070  mov      x3, xzr
L0071  bl       FenceConfigMgr::GetFenceTalentConfig
L0072  cbz      x0, L0098
L0073  ldr      x8, [x0, #0x18]
L0074  mov      x21, x0
L0075  cbz      x8, L0098
L0076  mov      x25, xzr
L0077  ldr      w9, [x8, #0x18]
L0078  cmp      x25, w9, sxtw
L0079  b.ge     L0098
L0080  cmp      x25, x9
L0081  b.hs     L0109
L0082  add      x9, x8, x25, lsl #2
L0083  ldr      w1, [x9, #0x20]
L0084  cbz      w1, L0095
L0085  ldr      x0, [x19, #0xa0]
L0086  cbz      x0, L0103
L0087  mov      x2, x19
L0088  mov      w3, wzr
L0089  mov      w4, wzr
L0090  mov      w5, wzr
L0091  mov      w6, wzr
L0092  mov      x7, xzr
L0093  bl       BuffManger::AddBuff
L0094  ldr      x8, [x21, #0x18]
L0095  add      x25, x25, #1
L0096  cbnz     x8, L0077
L0097  b        L0103
L0098  add      w20, w20, #1
L0099  cmp      w20, w22
L0100  b.eq     L0104
L0101  ldr      x8, [x19, #0x50]
L0102  cbnz     x8, L0055
L0103  bl       ext_00011
L0104  ldp      x19, x30, [sp, #0x30]
L0105  ldp      x21, x20, [sp, #0x20]
L0106  ldp      x23, x22, [sp, #0x10]
L0107  ldp      x25, x24, [sp], #0x40
L0108  ret
L0109  bl       ext_00012

; 99203  DoorEntity::IsMoreAnimDoor()
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x21, ext_00191
L0005  ldrb     w8, [x20, #0xe19]
L0006  ldr      x21, [x21, #0xc70]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0029
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xc70]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00017
L0013  ldr      x0, [x0, #0x958]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xed0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00017
L0019  ldr      x0, [x0, #0x980]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xed8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xee0]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x20, #0xe19]
L0029  ldr      x0, [x21]
L0030  bl       ext_00030
L0031  ldr      x8, [x19]
L0032  mov      x20, x0
L0033  mov      x0, x19
L0034  ldp      x9, x1, [x8, #0x1a8]
L0035  blr      x9
L0036  cbz      x20, L0069
L0037  mov      w1, w0
L0038  mov      x0, x20
L0039  mov      x2, xzr
L0040  bl       FenceConfigMgr::GetFenceMoreAnimConfig
L0041  str      x0, [x19, #0x258]
L0042  cbz      x0, L0065
L0043  adrp     x8, ext_00191
L0044  ldr      x8, [x8, #0xed8]
L0045  ldrb     w1, [x0, #0x14]
L0046  add      x0, sp, #0xc
L0047  strh     wzr, [sp, #0xc]
L0048  ldr      x2, [x8]
L0049  bl       ext_00256
L0050  ldrh     w8, [sp, #0xc]
L0051  tst      w8, #0xff
L0052  b.eq     L0064
L0053  adrp     x9, ext_00017
L0054  ldr      x9, [x9, #0x980]
L0055  lsr      w1, w8, #8
L0056  mov      x0, sp
L0057  str      xzr, [sp]
L0058  ldr      x2, [x9]
L0059  bl       ext_00227
L0060  ldr      w8, [sp, #4]
L0061  cmp      x8, #1
L0062  cset     w0, eq
L0063  b        L0065
L0064  mov      w0, wzr
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  add      sp, sp, #0x30
L0068  ret
L0069  bl       ext_00011

; 99204  DoorEntity::InitModelAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00241
L0004  ldrb     w8, [x20, #0xe1a]
L0005  ldr      x21, [x21, #0x3a0]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x3a0]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xe1a]
L0013  ldr      x0, [x21]
L0014  bl       ext_00030
L0015  ldr      x8, [x19, #0x250]
L0016  cbz      x8, L0046
L0017  cbz      x0, L0046
L0018  ldr      w1, [x8, #0x14]
L0019  mov      x2, xzr
L0020  bl       ModelConfigMgr::GetModelConfig
L0021  cbz      x0, L0043
L0022  ldr      x8, [x19, #0x190]
L0023  cbz      x8, L0046
L0024  ldr      x9, [x0, #0x28]
L0025  mov      x20, x0
L0026  str      x9, [x8, #0x58]
L0027  ldr      x8, [x19, #0x190]
L0028  cbz      x8, L0046
L0029  ldr      x9, [x20, #0x30]
L0030  str      x9, [x8, #0x60]
L0031  ldr      x0, [x19, #0x190]
L0032  cbz      x0, L0046
L0033  ldr      x1, [x20, #0x18]
L0034  mov      x2, xzr
L0035  bl       ActorConfigData::set_CapusRadius
L0036  ldr      x0, [x19, #0x190]
L0037  cbz      x0, L0046
L0038  ldr      x1, [x20, #0x20]
L0039  ldp      x19, x30, [sp, #0x10]
L0040  mov      x2, xzr
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        ActorConfigData::set_CapusHeight
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 99205  DoorEntity::OnInitActorAttr()
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0xe1b]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0094
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x970]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcc8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xc70]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xe70]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xa50]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00202
L0030  ldr      x0, [x0, #0x3d8]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00191
L0033  ldr      x0, [x0, #0xea8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00137
L0036  ldr      x0, [x0, #0xe50]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0x9d8]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00191
L0042  ldr      x0, [x0, #0xdd0]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00241
L0045  ldr      x0, [x0, #0x3a8]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00202
L0048  ldr      x0, [x0, #0x3e0]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00241
L0051  ldr      x0, [x0, #0x398]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00001
L0054  ldr      x0, [x0, #0x9e0]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00137
L0057  ldr      x0, [x0, #0xe58]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00241
L0060  ldr      x0, [x0, #0x3b0]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00241
L0063  ldr      x0, [x0, #0x3b8]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00241
L0066  ldr      x0, [x0, #0x3c0]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00241
L0069  ldr      x0, [x0, #0x3c8]
L0070  bl       ext_00002
L0071  adrp     x0, ext_00241
L0072  ldr      x0, [x0, #0x3d0]
L0073  bl       ext_00002
L0074  adrp     x0, ext_00241
L0075  ldr      x0, [x0, #0x3d8]
L0076  bl       ext_00002
L0077  adrp     x0, ext_00241
L0078  ldr      x0, [x0, #0x3e0]
L0079  bl       ext_00002
L0080  adrp     x0, ext_00241
L0081  ldr      x0, [x0, #0x3e8]
L0082  bl       ext_00002
L0083  adrp     x0, ext_00241
L0084  ldr      x0, [x0, #0x3f0]
L0085  bl       ext_00002
L0086  adrp     x0, ext_00241
L0087  ldr      x0, [x0, #0x3f8]
L0088  bl       ext_00002
L0089  adrp     x0, ext_00241
L0090  ldr      x0, [x0, #0x400]
L0091  bl       ext_00002
L0092  mov      w8, #1
L0093  strb     w8, [x20, #0xe1b]
L0094  stp      xzr, xzr, [sp, #0x10]
L0095  ldr      x8, [x19, #0x90]
L0096  cbz      x8, L0980
L0097  ldr      x9, [x8, #0x28]
L0098  cbz      x9, L0980
L0099  adrp     x25, ext_00191
L0100  adrp     x27, ext_00001
L0101  adrp     x29, ext_00001
L0102  ldr      x21, [x9, #0x28]
L0103  ldr      x25, [x25, #0xdd0]
L0104  ldr      x27, [x27, #0xa50]
L0105  ldr      x29, [x29, #0x698]
L0106  cbz      x21, L0293
L0107  ldr      w9, [x21, #0x18]
L0108  cmp      w9, #1
L0109  b.lt     L0293
L0110  adrp     x26, ext_00001
L0111  adrp     x28, ext_00241
L0112  ldr      x26, [x26, #0x9e0]
L0113  ldr      x28, [x28, #0x3f8]
L0114  mov      w22, wzr
L0115  ldr      x2, [x26]
L0116  mov      x0, x21
L0117  mov      w1, w22
L0118  bl       ext_00039
L0119  cbz      x0, L0980
L0120  ldr      w8, [x0, #0x28]
L0121  mov      x20, x0
L0122  cmp      w8, #1
L0123  b.lt     L0153
L0124  mov      w23, wzr
L0125  ldr      x0, [x20, #0x30]
L0126  cbz      x0, L0980
L0127  ldr      x2, [x25]
L0128  mov      w1, w23
L0129  bl       ext_00039
L0130  cbz      x0, L0980
L0131  ldrsh    w1, [x0, #0x10]
L0132  ldrb     w2, [x0, #0x12]
L0133  ldr      x3, [x0, #0x18]
L0134  mov      x24, x0
L0135  mov      x0, x19
L0136  bl       DoorEntity::CollectAttrData
L0137  ldr      x8, [x19]
L0138  mov      x0, x19
L0139  ldp      x9, x1, [x8, #0x1a8]
L0140  blr      x9
L0141  ldrsh    w3, [x24, #0x10]
L0142  ldrb     w4, [x24, #0x12]
L0143  ldr      x5, [x24, #0x18]
L0144  ldr      x1, [x28]
L0145  mov      w2, w0
L0146  mov      x0, x19
L0147  mov      x6, xzr
L0148  bl       ActorEntity::DebugAttrData
L0149  ldr      w8, [x20, #0x28]
L0150  add      w23, w23, #1
L0151  cmp      w23, w8
L0152  b.lt     L0125
L0153  ldr      w20, [x21, #0x18]
L0154  add      w22, w22, #1
L0155  cmp      w22, w20
L0156  b.lt     L0115
L0157  ldr      x0, [x27]
L0158  ldr      x21, [x19, #0x268]
L0159  ldr      x22, [x19, #0x270]
L0160  ldr      w8, [x0, #0xe0]
L0161  cbnz     w8, L0163
L0162  bl       ext_00016
L0163  mov      x0, x21
L0164  mov      x1, x22
L0165  mov      w2, w20
L0166  mov      x3, xzr
L0167  bl       Int128::op_Division
L0168  ldr      x8, [x19, #0x278]
L0169  ldr      x9, [x19, #0x280]
L0170  str      x0, [x19, #0x268]
L0171  str      x1, [x19, #0x270]
L0172  mov      x0, x8
L0173  mov      x1, x9
L0174  mov      w2, w20
L0175  mov      x3, xzr
L0176  bl       Int128::op_Division
L0177  ldr      x8, [x19, #0x288]
L0178  ldr      x9, [x19, #0x290]
L0179  str      x0, [x19, #0x278]
L0180  str      x1, [x19, #0x280]
L0181  mov      x0, x8
L0182  mov      x1, x9
L0183  mov      w2, w20
L0184  mov      x3, xzr
L0185  bl       Int128::op_Division
L0186  str      x0, [x19, #0x288]
L0187  str      x1, [x19, #0x290]
L0188  ldr      x0, [x29]
L0189  ldr      x21, [x19, #0x298]
L0190  ldr      w8, [x0, #0xe0]
L0191  cbnz     w8, L0193
L0192  bl       ext_00016
L0193  mov      w0, w20
L0194  mov      x1, xzr
L0195  bl       FP::op_Implicit
L0196  mov      x1, x0
L0197  mov      x0, x21
L0198  mov      x2, xzr
L0199  bl       FP::op_Division
L0200  ldr      x21, [x19, #0x2a0]
L0201  str      x0, [x19, #0x298]
L0202  mov      w0, w20
L0203  mov      x1, xzr
L0204  bl       FP::op_Implicit
L0205  mov      x1, x0
L0206  mov      x0, x21
L0207  mov      x2, xzr
L0208  bl       FP::op_Division
L0209  ldr      x21, [x19, #0x2a8]
L0210  str      x0, [x19, #0x2a0]
L0211  mov      w0, w20
L0212  mov      x1, xzr
L0213  bl       FP::op_Implicit
L0214  mov      x1, x0
L0215  mov      x0, x21
L0216  mov      x2, xzr
L0217  bl       FP::op_Division
L0218  ldr      x21, [x19, #0x2b0]
L0219  str      x0, [x19, #0x2a8]
L0220  mov      w0, w20
L0221  mov      x1, xzr
L0222  bl       FP::op_Implicit
L0223  mov      x1, x0
L0224  mov      x0, x21
L0225  mov      x2, xzr
L0226  bl       FP::op_Division
L0227  ldr      x21, [x19, #0x2b8]
L0228  str      x0, [x19, #0x2b0]
L0229  mov      w0, w20
L0230  mov      x1, xzr
L0231  bl       FP::op_Implicit
L0232  mov      x1, x0
L0233  mov      x0, x21
L0234  mov      x2, xzr
L0235  bl       FP::op_Division
L0236  ldr      x21, [x19, #0x2c0]
L0237  str      x0, [x19, #0x2b8]
L0238  mov      w0, w20
L0239  mov      x1, xzr
L0240  bl       FP::op_Implicit
L0241  mov      x1, x0
L0242  mov      x0, x21
L0243  mov      x2, xzr
L0244  bl       FP::op_Division
L0245  ldr      x21, [x19, #0x2c8]
L0246  str      x0, [x19, #0x2c0]
L0247  mov      w0, w20
L0248  mov      x1, xzr
L0249  bl       FP::op_Implicit
L0250  mov      x1, x0
L0251  mov      x0, x21
L0252  mov      x2, xzr
L0253  bl       FP::op_Division
L0254  ldr      x21, [x19, #0x2d0]
L0255  str      x0, [x19, #0x2c8]
L0256  mov      w0, w20
L0257  mov      x1, xzr
L0258  bl       FP::op_Implicit
L0259  mov      x1, x0
L0260  mov      x0, x21
L0261  mov      x2, xzr
L0262  bl       FP::op_Division
L0263  ldr      x21, [x19, #0x2d8]
L0264  str      x0, [x19, #0x2d0]
L0265  mov      w0, w20
L0266  mov      x1, xzr
L0267  bl       FP::op_Implicit
L0268  mov      x1, x0
L0269  mov      x0, x21
L0270  mov      x2, xzr
L0271  bl       FP::op_Division
L0272  ldr      x21, [x19, #0x2e0]
L0273  str      x0, [x19, #0x2d8]
L0274  mov      w0, w20
L0275  mov      x1, xzr
L0276  bl       FP::op_Implicit
L0277  mov      x1, x0
L0278  mov      x0, x21
L0279  mov      x2, xzr
L0280  bl       FP::op_Division
L0281  ldr      x21, [x19, #0x2e8]
L0282  str      x0, [x19, #0x2e0]
L0283  mov      w0, w20
L0284  mov      x1, xzr
L0285  bl       FP::op_Implicit
L0286  mov      x1, x0
L0287  mov      x0, x21
L0288  mov      x2, xzr
L0289  bl       FP::op_Division
L0290  ldr      x8, [x19, #0x90]
L0291  str      x0, [x19, #0x2e8]
L0292  cbz      x8, L0980
L0293  ldr      x8, [x8, #0xd8]
L0294  cbz      x8, L0980
L0295  ldr      w9, [x8, #0xc0]
L0296  cmp      w9, #1
L0297  b.lt     L0335
L0298  ldr      x20, [x8, #0xc8]
L0299  cbz      x20, L0980
L0300  ldr      w8, [x20, #0x18]
L0301  cmp      w8, #1
L0302  b.lt     L0335
L0303  adrp     x23, ext_00241
L0304  ldr      x23, [x23, #0x3d8]
L0305  mov      w21, wzr
L0306  ldr      x2, [x25]
L0307  mov      x0, x20
L0308  mov      w1, w21
L0309  bl       ext_00039
L0310  cbz      x0, L0980
L0311  ldrsh    w1, [x0, #0x10]
L0312  mov      x22, x0
L0313  cmp      w1, #1
L0314  b.lt     L0331
L0315  ldrb     w2, [x22, #0x12]
L0316  ldr      x3, [x22, #0x18]
L0317  mov      x0, x19
L0318  bl       DoorEntity::CollectAttrData
L0319  ldr      x8, [x19]
L0320  mov      x0, x19
L0321  ldp      x9, x1, [x8, #0x1a8]
L0322  blr      x9
L0323  ldrsh    w3, [x22, #0x10]
L0324  ldrb     w4, [x22, #0x12]
L0325  ldr      x5, [x22, #0x18]
L0326  ldr      x1, [x23]
L0327  mov      w2, w0
L0328  mov      x0, x19
L0329  mov      x6, xzr
L0330  bl       ActorEntity::DebugAttrData
L0331  ldr      w8, [x20, #0x18]
L0332  add      w21, w21, #1
L0333  cmp      w21, w8
L0334  b.lt     L0306
L0335  ldr      x0, [x19, #0x10]
L0336  cbz      x0, L0980
L0337  adrp     x22, ext_00191
L0338  ldr      x22, [x22, #0xe70]
L0339  mov      x1, xzr
L0340  bl       BattleContext::IsSeasonChapterType
L0341  tbnz     w0, #0, L0407
L0342  ldr      x0, [x22]
L0343  bl       ext_00030
L0344  ldr      x8, [x19, #0x90]
L0345  cbz      x8, L0980
L0346  ldr      x8, [x8, #0xd8]
L0347  cbz      x8, L0980
L0348  ldr      x8, [x8, #0xb8]
L0349  cbz      x8, L0980
L0350  cbz      x0, L0980
L0351  ldr      w1, [x8, #0x10]
L0352  mov      x2, xzr
L0353  bl       HeroConfigMgr::GetNormalTalentConfigListByIndex
L0354  cbz      x0, L0980
L0355  ldr      w8, [x0, #0x18]
L0356  mov      x20, x0
L0357  cmp      w8, #1
L0358  b.lt     L0407
L0359  adrp     x23, ext_00137
L0360  adrp     x24, ext_00241
L0361  ldr      x23, [x23, #0xe58]
L0362  ldr      x24, [x24, #0x3c8]
L0363  mov      w21, wzr
L0364  ldr      x2, [x23]
L0365  mov      x0, x20
L0366  mov      w1, w21
L0367  bl       ext_00039
L0368  cbz      x0, L0980
L0369  ldr      x25, [x0, #0x18]
L0370  cbz      x25, L0980
L0371  ldr      w8, [x25, #0x18]
L0372  cmp      w8, #1
L0373  b.lt     L0403
L0374  mov      w26, wzr
L0375  cmp      w26, w8
L0376  b.hs     L0981
L0377  add      x8, x25, w26, sxtw #3
L0378  ldr      x28, [x8, #0x20]
L0379  cbz      x28, L0980
L0380  ldrsh    w1, [x28, #0x10]
L0381  cmp      w1, #1
L0382  b.lt     L0399
L0383  ldrb     w2, [x28, #0x12]
L0384  ldr      x3, [x28, #0x18]
L0385  mov      x0, x19
L0386  bl       DoorEntity::CollectAttrData
L0387  ldr      x8, [x19]
L0388  mov      x0, x19
L0389  ldp      x9, x1, [x8, #0x1a8]
L0390  blr      x9
L0391  ldrsh    w3, [x28, #0x10]
L0392  ldrb     w4, [x28, #0x12]
L0393  ldr      x5, [x28, #0x18]
L0394  ldr      x1, [x24]
L0395  mov      w2, w0
L0396  mov      x0, x19
L0397  mov      x6, xzr
L0398  bl       ActorEntity::DebugAttrData
L0399  ldr      w8, [x25, #0x18]
L0400  add      w26, w26, #1
L0401  cmp      w26, w8
L0402  b.lt     L0375
L0403  ldr      w8, [x20, #0x18]
L0404  add      w21, w21, #1
L0405  cmp      w21, w8
L0406  b.lt     L0364
L0407  ldr      x0, [x22]
L0408  bl       ext_00030
L0409  ldr      x8, [x19, #0x90]
L0410  cbz      x8, L0980
L0411  ldr      x8, [x8, #0xd8]
L0412  cbz      x8, L0980
L0413  cbz      x0, L0980
L0414  ldr      x1, [x8, #0xb8]
L0415  mov      x2, xzr
L0416  bl       HeroConfigMgr::GetSpecialTalentConfigs
L0417  cbz      x0, L0488
L0418  ldr      w8, [x0, #0x18]
L0419  mov      x20, x0
L0420  cmp      w8, #1
L0421  b.lt     L0488
L0422  adrp     x22, ext_00202
L0423  adrp     x23, ext_00241
L0424  ldr      x22, [x22, #0x3e0]
L0425  ldr      x23, [x23, #0x3f0]
L0426  mov      w21, wzr
L0427  ldr      x2, [x22]
L0428  mov      x0, x20
L0429  mov      w1, w21
L0430  bl       ext_00039
L0431  cbz      x0, L0980
L0432  ldr      x8, [x0, #0x18]
L0433  cbz      x8, L0484
L0434  ldr      x2, [x22]
L0435  mov      x0, x20
L0436  mov      w1, w21
L0437  bl       ext_00039
L0438  cbz      x0, L0980
L0439  mov      x24, xzr
L0440  ldr      x8, [x0, #0x18]
L0441  cbz      x8, L0980
L0442  ldr      w8, [x8, #0x18]
L0443  cmp      w24, w8
L0444  b.ge     L0484
L0445  ldr      x2, [x22]
L0446  mov      x0, x20
L0447  mov      w1, w21
L0448  bl       ext_00039
L0449  cbz      x0, L0980
L0450  ldr      x8, [x0, #0x18]
L0451  cbz      x8, L0980
L0452  ldr      w9, [x8, #0x18]
L0453  cmp      w24, w9
L0454  b.hs     L0981
L0455  add      x8, x8, x24, lsl #3
L0456  ldr      x25, [x8, #0x20]
L0457  cbz      x25, L0980
L0458  ldrsh    w1, [x25, #0x10]
L0459  cmp      w1, #1
L0460  b.lt     L0477
L0461  ldrb     w2, [x25, #0x12]
L0462  ldr      x3, [x25, #0x18]
L0463  mov      x0, x19
L0464  bl       DoorEntity::CollectAttrData
L0465  ldr      x8, [x19]
L0466  mov      x0, x19
L0467  ldp      x9, x1, [x8, #0x1a8]
L0468  blr      x9
L0469  ldrsh    w3, [x25, #0x10]
L0470  ldrb     w4, [x25, #0x12]
L0471  ldr      x5, [x25, #0x18]
L0472  ldr      x1, [x23]
L0473  mov      w2, w0
L0474  mov      x0, x19
L0475  mov      x6, xzr
L0476  bl       ActorEntity::DebugAttrData
L0477  ldr      x2, [x22]
L0478  mov      x0, x20
L0479  mov      w1, w21
L0480  bl       ext_00039
L0481  add      x24, x24, #1
L0482  cbnz     x0, L0440
L0483  b        L0980
L0484  ldr      w8, [x20, #0x18]
L0485  add      w21, w21, #1
L0486  cmp      w21, w8
L0487  b.lt     L0427
L0488  adrp     x8, ext_00001
L0489  ldr      x8, [x8, #0xcc8]
L0490  adrp     x20, ext_00241
L0491  ldr      x0, [x8]
L0492  ldr      x20, [x20, #0x3e8]
L0493  bl       ext_00004
L0494  ldr      x1, [x20]
L0495  mov      x2, xzr
L0496  mov      x23, x0
L0497  bl       ActorAttrImpactMgr::.ctor
L0498  ldr      x0, [x27]
L0499  add      x20, x19, #0x268
L0500  ldr      w8, [x0, #0xe0]
L0501  cbnz     w8, L0503
L0502  bl       ext_00016
L0503  mov      x0, x20
L0504  mov      x1, xzr
L0505  bl       Int128::ClampToFP
L0506  cbz      x23, L0980
L0507  adrp     x24, ext_00184
L0508  ldr      x24, [x24, #0x970]
L0509  mov      x3, x0
L0510  mov      w1, #1
L0511  mov      w2, #1
L0512  mov      x0, x23
L0513  mov      x4, xzr
L0514  bl       ActorAttrImpactMgr::AddAttrImpact
L0515  ldr      x3, [x19, #0x2b8]
L0516  mov      w1, #1
L0517  mov      w2, #2
L0518  mov      x0, x23
L0519  mov      x4, xzr
L0520  bl       ActorAttrImpactMgr::AddAttrImpact
L0521  add      x21, x19, #0x278
L0522  mov      x0, x21
L0523  mov      x1, xzr
L0524  bl       Int128::ClampToFP
L0525  mov      x3, x0
L0526  mov      w1, #2
L0527  mov      w2, #1
L0528  mov      x0, x23
L0529  mov      x4, xzr
L0530  bl       ActorAttrImpactMgr::AddAttrImpact
L0531  ldr      x3, [x19, #0x2c0]
L0532  mov      w1, #2
L0533  mov      w2, #2
L0534  mov      x0, x23
L0535  mov      x4, xzr
L0536  bl       ActorAttrImpactMgr::AddAttrImpact
L0537  add      x22, x19, #0x288
L0538  mov      x0, x22
L0539  mov      x1, xzr
L0540  bl       Int128::ClampToFP
L0541  mov      x3, x0
L0542  mov      w1, #3
L0543  mov      w2, #1
L0544  mov      x0, x23
L0545  mov      x4, xzr
L0546  bl       ActorAttrImpactMgr::AddAttrImpact
L0547  ldr      x3, [x19, #0x2c8]
L0548  mov      w1, #3
L0549  mov      w2, #2
L0550  mov      x0, x23
L0551  mov      x4, xzr
L0552  bl       ActorAttrImpactMgr::AddAttrImpact
L0553  ldr      x3, [x19, #0x298]
L0554  mov      w1, #4
L0555  mov      w2, #1
L0556  mov      x0, x23
L0557  mov      x4, xzr
L0558  bl       ActorAttrImpactMgr::AddAttrImpact
L0559  ldr      x3, [x19, #0x2d0]
L0560  mov      w1, #4
L0561  mov      w2, #2
L0562  mov      x0, x23
L0563  mov      x4, xzr
L0564  bl       ActorAttrImpactMgr::AddAttrImpact
L0565  ldr      x3, [x19, #0x2a0]
L0566  mov      w1, #0x12
L0567  mov      w2, #1
L0568  mov      x0, x23
L0569  mov      x4, xzr
L0570  bl       ActorAttrImpactMgr::AddAttrImpact
L0571  ldr      x3, [x19, #0x2d8]
L0572  mov      w1, #0x12
L0573  mov      w2, #2
L0574  mov      x0, x23
L0575  mov      x4, xzr
L0576  bl       ActorAttrImpactMgr::AddAttrImpact
L0577  ldr      x3, [x19, #0x2a8]
L0578  mov      w1, #0x38
L0579  mov      w2, #1
L0580  mov      x0, x23
L0581  mov      x4, xzr
L0582  bl       ActorAttrImpactMgr::AddAttrImpact
L0583  ldr      x3, [x19, #0x2e0]
L0584  mov      w1, #0x38
L0585  mov      w2, #2
L0586  mov      x0, x23
L0587  mov      x4, xzr
L0588  bl       ActorAttrImpactMgr::AddAttrImpact
L0589  ldr      x3, [x19, #0x2b0]
L0590  mov      w1, #0x39
L0591  mov      w2, #1
L0592  mov      x0, x23
L0593  mov      x4, xzr
L0594  bl       ActorAttrImpactMgr::AddAttrImpact
L0595  ldr      x3, [x19, #0x2e8]
L0596  mov      w1, #0x39
L0597  mov      w2, #2
L0598  mov      x0, x23
L0599  mov      x4, xzr
L0600  bl       ActorAttrImpactMgr::AddAttrImpact
L0601  ldr      x0, [x24]
L0602  bl       ext_00004
L0603  mov      x1, xzr
L0604  mov      x24, x0
L0605  bl       ActorAttrData::.ctor
L0606  mov      x0, x23
L0607  mov      x1, x24
L0608  mov      x2, xzr
L0609  bl       ActorAttrImpactMgr::RefreshFinalAttr
L0610  cbz      x24, L0980
L0611  ldr      q0, [x24, #0x10]
L0612  adrp     x28, ext_00191
L0613  str      q0, [x20]
L0614  ldr      q0, [x24, #0x20]
L0615  str      q0, [x21]
L0616  ldur     q0, [x24, #0x38]
L0617  str      q0, [x22]
L0618  ldr      x0, [x29]
L0619  ldr      w23, [x24, #0x48]
L0620  ldr      w8, [x0, #0xe0]
L0621  ldr      x28, [x28, #0xc70]
L0622  cbnz     w8, L0624
L0623  bl       ext_00016
L0624  mov      w0, w23
L0625  mov      x1, xzr
L0626  bl       FP::op_Implicit
L0627  str      x0, [x19, #0x298]
L0628  ldr      x8, [x24, #0xb8]
L0629  mov      x1, xzr
L0630  str      x8, [x19, #0x2a0]
L0631  ldr      w0, [x24, #0x1e4]
L0632  bl       FP::op_Implicit
L0633  str      x0, [x19, #0x2a8]
L0634  ldr      w0, [x24, #0x1e8]
L0635  mov      x1, xzr
L0636  bl       FP::op_Implicit
L0637  str      x0, [x19, #0x2b0]
L0638  ldr      x0, [x28]
L0639  bl       ext_00030
L0640  ldr      x8, [x19, #0x50]
L0641  cbz      x8, L0980
L0642  ldr      x8, [x8, #0x90]
L0643  cbz      x8, L0980
L0644  cbz      x0, L0980
L0645  ldrh     w1, [x8, #0x16]
L0646  mov      x2, xzr
L0647  bl       FenceConfigMgr::GetFenceUpgradeConfig
L0648  cbz      x0, L0671
L0649  mov      x23, x0
L0650  ldr      x0, [x27]
L0651  ldr      x26, [x19, #0x278]
L0652  ldr      x24, [x19, #0x280]
L0653  ldr      x25, [x23, #0x18]
L0654  ldr      w8, [x0, #0xe0]
L0655  cbnz     w8, L0657
L0656  bl       ext_00016
L0657  mov      x0, x26
L0658  mov      x1, x24
L0659  mov      x2, x25
L0660  mov      x3, xzr
L0661  bl       Int128::op_Multiply
L0662  str      x0, [x19, #0x278]
L0663  str      x1, [x19, #0x280]
L0664  ldr      x0, [x19, #0x268]
L0665  ldr      x1, [x19, #0x270]
L0666  ldr      x2, [x23, #0x18]
L0667  mov      x3, xzr
L0668  bl       Int128::op_Multiply
L0669  str      x0, [x19, #0x268]
L0670  str      x1, [x19, #0x270]
L0671  ldr      x8, [x19, #0x10]
L0672  cbz      x8, L0712
L0673  ldr      x8, [x8, #0x78]
L0674  cbz      x8, L0712
L0675  ldr      x8, [x8, #0x60]
L0676  cbz      x8, L0712
L0677  ldrb     w9, [x8, #0x20]
L0678  cmp      w9, #1
L0679  b.ne     L0712
L0680  ldr      x0, [x29]
L0681  ldr      x23, [x8, #0x90]
L0682  ldr      w9, [x0, #0xe0]
L0683  cbnz     w9, L0686
L0684  bl       ext_00016
L0685  ldr      x0, [x29]
L0686  ldr      x8, [x0, #0xb8]
L0687  mov      x0, x23
L0688  mov      x2, xzr
L0689  ldr      x1, [x8, #0x30]
L0690  bl       FP::op_GreaterThan
L0691  tbz      w0, #0, L0712
L0692  ldr      x8, [x19, #0x10]
L0693  cbz      x8, L0980
L0694  ldr      x8, [x8, #0x78]
L0695  cbz      x8, L0980
L0696  ldr      x8, [x8, #0x60]
L0697  cbz      x8, L0980
L0698  ldr      x0, [x27]
L0699  ldr      x25, [x19, #0x278]
L0700  ldr      x23, [x19, #0x280]
L0701  ldr      x24, [x8, #0x90]
L0702  ldr      w9, [x0, #0xe0]
L0703  cbnz     w9, L0705
L0704  bl       ext_00016
L0705  mov      x0, x25
L0706  mov      x1, x23
L0707  mov      x2, x24
L0708  mov      x3, xzr
L0709  bl       Int128::op_Multiply
L0710  str      x0, [x19, #0x278]
L0711  str      x1, [x19, #0x280]
L0712  ldr      x8, [x19, #0x188]
L0713  cbz      x8, L0980
L0714  ldr      x24, [x8, #0x30]
L0715  ldr      q0, [x20]
L0716  str      q0, [sp]
L0717  cbz      x24, L0980
L0718  ldr      q0, [sp]
L0719  add      x26, x24, #0x10
L0720  add      x20, x19, #0x298
L0721  str      q0, [x24, #0x10]
L0722  ldr      q0, [x21]
L0723  str      q0, [x24, #0x20]
L0724  ldr      q0, [x22]
L0725  stur     q0, [x24, #0x38]
L0726  ldr      x0, [x29]
L0727  ldr      w8, [x0, #0xe0]
L0728  cbnz     w8, L0730
L0729  bl       ext_00016
L0730  adrp     x25, ext_00241
L0731  adrp     x22, ext_00241
L0732  adrp     x21, ext_00241
L0733  ldr      x25, [x25, #0x3b0]
L0734  ldr      x22, [x22, #0x3c0]
L0735  ldr      x21, [x21, #0x3d0]
L0736  mov      x0, x20
L0737  mov      x1, xzr
L0738  add      x23, x24, #0x20
L0739  bl       FP::AsInt
L0740  str      w0, [x24, #0x48]
L0741  ldr      x8, [x19, #0x2a0]
L0742  add      x0, x19, #0x2a8
L0743  mov      x1, xzr
L0744  str      x8, [x24, #0xb8]
L0745  bl       FP::AsInt
L0746  str      w0, [x24, #0x1e4]
L0747  add      x0, x19, #0x2b0
L0748  mov      x1, xzr
L0749  bl       FP::AsInt
L0750  str      w0, [x24, #0x1e8]
L0751  ldr      q0, [x26]
L0752  ldr      x0, [x27]
L0753  str      q0, [sp, #0x10]
L0754  ldr      w8, [x0, #0xe0]
L0755  cbnz     w8, L0757
L0756  bl       ext_00016
L0757  add      x0, sp, #0x10
L0758  mov      x1, xzr
L0759  bl       Int128::ToString
L0760  ldr      x8, [x25]
L0761  mov      x1, x0
L0762  mov      x2, xzr
L0763  mov      x0, x8
L0764  bl       ext_00067
L0765  ldr      x8, [x19]
L0766  mov      x20, x0
L0767  mov      x0, x19
L0768  ldp      x9, x1, [x8, #0x1a8]
L0769  blr      x9
L0770  mov      w2, w0
L0771  mov      x0, x19
L0772  mov      x1, x20
L0773  mov      x3, xzr
L0774  bl       ActorEntity::DebugAttrData
L0775  ldr      q0, [x23]
L0776  add      x0, sp, #0x10
L0777  mov      x1, xzr
L0778  str      q0, [sp, #0x10]
L0779  bl       Int128::ToString
L0780  ldr      x8, [x22]
L0781  mov      x1, x0
L0782  mov      x2, xzr
L0783  mov      x0, x8
L0784  bl       ext_00067
L0785  ldr      x8, [x19]
L0786  mov      x20, x0
L0787  mov      x0, x19
L0788  ldp      x9, x1, [x8, #0x1a8]
L0789  blr      x9
L0790  mov      w2, w0
L0791  mov      x0, x19
L0792  mov      x1, x20
L0793  mov      x3, xzr
L0794  bl       ActorEntity::DebugAttrData
L0795  adrp     x8, ext_00001
L0796  ldr      x8, [x8, #0xcc8]
L0797  ldr      x0, [x8]
L0798  bl       ext_00004
L0799  ldr      x1, [x21]
L0800  mov      x2, xzr
L0801  mov      x20, x0
L0802  bl       ActorAttrImpactMgr::.ctor
L0803  ldr      x8, [x19, #0x50]
L0804  cbz      x8, L0980
L0805  ldr      x9, [x8, #0x90]
L0806  cbz      x9, L0980
L0807  ldrh     w25, [x9, #0x28]
L0808  cbz      w25, L0876
L0809  ldr      x9, [x9, #0x30]
L0810  cbz      x9, L0876
L0811  adrp     x26, ext_00241
L0812  adrp     x27, ext_00241
L0813  ldr      x26, [x26, #0x3a8]
L0814  ldr      x27, [x27, #0x3e0]
L0815  mov      w21, wzr
L0816  ldr      x8, [x8, #0x90]
L0817  cbz      x8, L0980
L0818  ldr      x0, [x8, #0x30]
L0819  cbz      x0, L0980
L0820  ldr      x2, [x26]
L0821  mov      w1, w21
L0822  bl       ext_00039
L0823  ldr      x8, [x28]
L0824  mov      x22, x0
L0825  mov      x0, x8
L0826  bl       ext_00030
L0827  cbz      x22, L0980
L0828  cbz      x0, L0980
L0829  ldrh     w2, [x22, #0x14]
L0830  ldr      w1, [x22, #0x10]
L0831  mov      x3, xzr
L0832  bl       FenceConfigMgr::GetFenceStarConfig
L0833  cbz      x0, L0870
L0834  ldr      x8, [x0, #0x18]
L0835  mov      x22, x0
L0836  cbz      x8, L0980
L0837  mov      x29, xzr
L0838  ldr      w9, [x8, #0x18]
L0839  cmp      w29, w9
L0840  b.ge     L0870
L0841  cmp      w29, w9
L0842  b.hs     L0981
L0843  add      x9, x8, x29, lsl #3
L0844  ldr      x23, [x9, #0x20]
L0845  cbz      x23, L0980
L0846  ldrsh    w9, [x23, #0x10]
L0847  cmp      w9, #1
L0848  b.lt     L0867
L0849  cbz      x20, L0980
L0850  mov      x0, x20
L0851  mov      x1, x23
L0852  mov      x2, xzr
L0853  bl       ActorAttrImpactMgr::AddAttrImpact
L0854  ldr      x8, [x19]
L0855  mov      x0, x19
L0856  ldp      x9, x1, [x8, #0x1a8]
L0857  blr      x9
L0858  ldrsh    w3, [x23, #0x10]
L0859  ldrb     w4, [x23, #0x12]
L0860  ldr      x5, [x23, #0x18]
L0861  ldr      x1, [x27]
L0862  mov      w2, w0
L0863  mov      x0, x19
L0864  mov      x6, xzr
L0865  bl       ActorEntity::DebugAttrData
L0866  ldr      x8, [x22, #0x18]
L0867  add      x29, x29, #1
L0868  cbnz     x8, L0838
L0869  b        L0980
L0870  add      w21, w21, #1
L0871  cmp      w21, w25
L0872  b.eq     L0876
L0873  ldr      x8, [x19, #0x50]
L0874  cbnz     x8, L0816
L0875  b        L0980
L0876  ldr      x0, [x19, #0x188]
L0877  cbz      x0, L0980
L0878  adrp     x21, ext_00241
L0879  ldr      x21, [x21, #0x3b8]
L0880  mov      x1, x20
L0881  mov      x2, xzr
L0882  bl       ActorData::RegAttrImpact
L0883  adrp     x8, ext_00001
L0884  ldr      x8, [x8, #0xcc8]
L0885  ldr      x0, [x8]
L0886  bl       ext_00004
L0887  ldr      x1, [x21]
L0888  mov      x2, xzr
L0889  mov      x20, x0
L0890  bl       ActorAttrImpactMgr::.ctor
L0891  ldr      x8, [x19, #0x50]
L0892  cbz      x8, L0980
L0893  ldr      x9, [x8, #0x90]
L0894  cbz      x9, L0980
L0895  ldrh     w25, [x9, #0x18]
L0896  cbz      w25, L0964
L0897  ldr      x9, [x9, #0x20]
L0898  cbz      x9, L0964
L0899  adrp     x26, ext_00241
L0900  adrp     x27, ext_00241
L0901  ldr      x26, [x26, #0x398]
L0902  ldr      x27, [x27, #0x400]
L0903  mov      w21, wzr
L0904  ldr      x8, [x8, #0x90]
L0905  cbz      x8, L0980
L0906  ldr      x0, [x8, #0x20]
L0907  cbz      x0, L0980
L0908  ldr      x2, [x26]
L0909  mov      w1, w21
L0910  bl       ext_00039
L0911  ldr      x8, [x28]
L0912  mov      x22, x0
L0913  mov      x0, x8
L0914  bl       ext_00030
L0915  cbz      x22, L0980
L0916  cbz      x0, L0980
L0917  ldrh     w2, [x22, #0x14]
L0918  ldr      w1, [x22, #0x10]
L0919  mov      x3, xzr
L0920  bl       FenceConfigMgr::GetFenceTalentConfig
L0921  cbz      x0, L0958
L0922  ldr      x8, [x0, #0x20]
L0923  mov      x22, x0
L0924  cbz      x8, L0958
L0925  mov      x29, xzr
L0926  ldr      w9, [x8, #0x18]
L0927  cmp      w29, w9
L0928  b.ge     L0958
L0929  cmp      w29, w9
L0930  b.hs     L0981
L0931  add      x9, x8, x29, lsl #3
L0932  ldr      x23, [x9, #0x20]
L0933  cbz      x23, L0980
L0934  ldrsh    w9, [x23, #0x10]
L0935  cmp      w9, #1
L0936  b.lt     L0955
L0937  cbz      x20, L0980
L0938  mov      x0, x20
L0939  mov      x1, x23
L0940  mov      x2, xzr
L0941  bl       ActorAttrImpactMgr::AddAttrImpact
L0942  ldr      x8, [x19]
L0943  mov      x0, x19
L0944  ldp      x9, x1, [x8, #0x1a8]
L0945  blr      x9
L0946  ldrsh    w3, [x23, #0x10]
L0947  ldrb     w4, [x23, #0x12]
L0948  ldr      x5, [x23, #0x18]
L0949  ldr      x1, [x27]
L0950  mov      w2, w0
L0951  mov      x0, x19
L0952  mov      x6, xzr
L0953  bl       ActorEntity::DebugAttrData
L0954  ldr      x8, [x22, #0x20]
L0955  add      x29, x29, #1
L0956  cbnz     x8, L0926
L0957  b        L0980
L0958  add      w21, w21, #1
L0959  cmp      w21, w25
L0960  b.eq     L0964
L0961  ldr      x8, [x19, #0x50]
L0962  cbnz     x8, L0904
L0963  b        L0980
L0964  ldr      x0, [x19, #0x188]
L0965  cbz      x0, L0980
L0966  mov      x1, x20
L0967  mov      x2, xzr
L0968  bl       ActorData::RegAttrImpact
L0969  mov      w8, #1
L0970  str      w8, [x24, #0x30]
L0971  ldp      x29, x30, [sp, #0x70]
L0972  ldp      x20, x19, [sp, #0x60]
L0973  ldp      x22, x21, [sp, #0x50]
L0974  ldp      x24, x23, [sp, #0x40]
L0975  ldp      x26, x25, [sp, #0x30]
L0976  ldp      x28, x27, [sp, #0x20]
L0977  mov      w0, #1
L0978  add      sp, sp, #0x80
L0979  ret
L0980  bl       ext_00011
L0981  bl       ext_00012

; 99206  DoorEntity::GetTypeId()
L0000  mov      w0, #5
L0001  ret

; 99207  DoorEntity::get_ActorType()
L0000  mov      w0, #6
L0001  ret

; 99208  DoorEntity::RecordDamageTaken(value)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0]
L0004  mov      x20, x1
L0005  mov      x19, x2
L0006  mov      x21, x0
L0007  ldp      x9, x8, [x8, #0x1e8]
L0008  mov      x1, x8
L0009  blr      x9
L0010  cmp      w0, #6
L0011  b.ne     L0029
L0012  ldr      x8, [x21, #0x90]
L0013  cbz      x8, L0033
L0014  ldr      x9, [x21]
L0015  ldr      x22, [x8, #0x40]
L0016  mov      x0, x21
L0017  ldp      x8, x1, [x9, #0x1a8]
L0018  blr      x8
L0019  cbz      x22, L0033
L0020  mov      x2, x20
L0021  mov      x3, x19
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, w0
L0025  mov      x0, x22
L0026  mov      x4, xzr
L0027  ldr      x22, [sp], #0x30
L0028  b        BattleDoorMgr::RecordDamageTaken
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011

; 99209  DoorEntity::RecordDamage(damage)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldr      x8, [x0]
L0004  mov      x20, x1
L0005  mov      x19, x2
L0006  mov      x21, x0
L0007  ldp      x9, x8, [x8, #0x1e8]
L0008  mov      x1, x8
L0009  blr      x9
L0010  cmp      w0, #6
L0011  b.ne     L0029
L0012  ldr      x8, [x21, #0x90]
L0013  cbz      x8, L0033
L0014  ldr      x9, [x21]
L0015  ldr      x22, [x8, #0x40]
L0016  mov      x0, x21
L0017  ldp      x8, x1, [x9, #0x1a8]
L0018  blr      x8
L0019  cbz      x22, L0033
L0020  mov      x2, x20
L0021  mov      x3, x19
L0022  ldp      x19, x30, [sp, #0x20]
L0023  ldp      x21, x20, [sp, #0x10]
L0024  mov      w1, w0
L0025  mov      x0, x22
L0026  mov      x4, xzr
L0027  ldr      x22, [sp], #0x30
L0028  b        BattleDoorMgr::RecordDealDamage
L0029  ldp      x19, x30, [sp, #0x20]
L0030  ldp      x21, x20, [sp, #0x10]
L0031  ldr      x22, [sp], #0x30
L0032  ret
L0033  bl       ext_00011

; 99210  DoorEntity::CollectAttrData(dataType, addType, value)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xe1c]
L0006  mov      x20, x3
L0007  mov      w21, w2
L0008  mov      w22, w1
L0009  mov      x19, x0
L0010  str      x3, [sp, #8]
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0xe1c]
L0020  adrp     x8, ext_00001
L0021  ldr      x8, [x8, #0x698]
L0022  cmp      w22, #0x12
L0023  b.le     L0043
L0024  cmp      w22, #0x38
L0025  b.eq     L0085
L0026  cmp      w22, #0x39
L0027  b.ne     L0270
L0028  cmp      w21, #2
L0029  b.eq     L0194
L0030  cmp      w21, #1
L0031  b.ne     L0270
L0032  ldr      x0, [x8]
L0033  ldr      x21, [x19, #0x2b0]
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0037
L0036  bl       ext_00016
L0037  mov      x0, x21
L0038  mov      x1, x20
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  str      x0, [x19, #0x2b0]
L0042  b        L0270
L0043  sub      w9, w22, #1
L0044  cmp      w9, #3
L0045  b.hi     L0100
L0046  adrp     x10, ext_00114
L0047  add      x10, x10, #0xd0e
L0048  adrp     x22, ext_00001
L0049  adr      x11, L0054
L0050  ldrb     w12, [x10, x9]
L0051  add      x11, x11, x12, lsl #2
L0052  ldr      x22, [x22, #0xa50]
L0053  br       x11
L0054  cmp      w21, #2
L0055  b.eq     L0216
L0056  cmp      w21, #1
L0057  b.ne     L0270
L0058  ldr      x0, [x8]
L0059  ldr      x20, [x19, #0x268]
L0060  ldr      x21, [x19, #0x270]
L0061  ldr      w8, [x0, #0xe0]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  add      x0, sp, #8
L0065  mov      x1, xzr
L0066  bl       FP::AsLong
L0067  ldr      x8, [x22]
L0068  mov      x22, x0
L0069  ldr      w9, [x8, #0xe0]
L0070  cbnz     w9, L0073
L0071  mov      x0, x8
L0072  bl       ext_00016
L0073  mov      x0, x22
L0074  mov      x1, xzr
L0075  bl       Int128::op_Implicit
L0076  mov      x2, x0
L0077  mov      x3, x1
L0078  mov      x0, x20
L0079  mov      x1, x21
L0080  mov      x4, xzr
L0081  bl       Int128::op_Addition
L0082  str      x0, [x19, #0x268]
L0083  str      x1, [x19, #0x270]
L0084  b        L0270
L0085  cmp      w21, #2
L0086  b.eq     L0205
L0087  cmp      w21, #1
L0088  b.ne     L0270
L0089  ldr      x0, [x8]
L0090  ldr      x21, [x19, #0x2a8]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  mov      x0, x21
L0095  mov      x1, x20
L0096  mov      x2, xzr
L0097  bl       FP::op_Addition
L0098  str      x0, [x19, #0x2a8]
L0099  b        L0270
L0100  cmp      w22, #0x12
L0101  b.ne     L0270
L0102  cmp      w21, #2
L0103  b.eq     L0227
L0104  cmp      w21, #1
L0105  b.ne     L0270
L0106  ldr      x0, [x8]
L0107  ldr      x21, [x19, #0x2a0]
L0108  ldr      w8, [x0, #0xe0]
L0109  cbnz     w8, L0111
L0110  bl       ext_00016
L0111  mov      x0, x21
L0112  mov      x1, x20
L0113  mov      x2, xzr
L0114  bl       FP::op_Addition
L0115  str      x0, [x19, #0x2a0]
L0116  b        L0270
L0117  cmp      w21, #2
L0118  b.eq     L0238
L0119  cmp      w21, #1
L0120  b.ne     L0270
L0121  ldr      x0, [x8]
L0122  ldr      x20, [x19, #0x288]
L0123  ldr      x21, [x19, #0x290]
L0124  ldr      w8, [x0, #0xe0]
L0125  cbnz     w8, L0127
L0126  bl       ext_00016
L0127  add      x0, sp, #8
L0128  mov      x1, xzr
L0129  bl       FP::AsLong
L0130  ldr      x8, [x22]
L0131  mov      x22, x0
L0132  ldr      w9, [x8, #0xe0]
L0133  cbnz     w9, L0136
L0134  mov      x0, x8
L0135  bl       ext_00016
L0136  mov      x0, x22
L0137  mov      x1, xzr
L0138  bl       Int128::op_Implicit
L0139  mov      x2, x0
L0140  mov      x3, x1
L0141  mov      x0, x20
L0142  mov      x1, x21
L0143  mov      x4, xzr
L0144  bl       Int128::op_Addition
L0145  str      x0, [x19, #0x288]
L0146  str      x1, [x19, #0x290]
L0147  b        L0270
L0148  cmp      w21, #2
L0149  b.eq     L0249
L0150  cmp      w21, #1
L0151  b.ne     L0270
L0152  ldr      x0, [x8]
L0153  ldr      x20, [x19, #0x278]
L0154  ldr      x21, [x19, #0x280]
L0155  ldr      w8, [x0, #0xe0]
L0156  cbnz     w8, L0158
L0157  bl       ext_00016
L0158  add      x0, sp, #8
L0159  mov      x1, xzr
L0160  bl       FP::AsLong
L0161  ldr      x8, [x22]
L0162  mov      x22, x0
L0163  ldr      w9, [x8, #0xe0]
L0164  cbnz     w9, L0167
L0165  mov      x0, x8
L0166  bl       ext_00016
L0167  mov      x0, x22
L0168  mov      x1, xzr
L0169  bl       Int128::op_Implicit
L0170  mov      x2, x0
L0171  mov      x3, x1
L0172  mov      x0, x20
L0173  mov      x1, x21
L0174  mov      x4, xzr
L0175  bl       Int128::op_Addition
L0176  str      x0, [x19, #0x278]
L0177  str      x1, [x19, #0x280]
L0178  b        L0270
L0179  cmp      w21, #2
L0180  b.eq     L0260
L0181  cmp      w21, #1
L0182  b.ne     L0270
L0183  ldr      x0, [x8]
L0184  ldr      x21, [x19, #0x298]
L0185  ldr      w8, [x0, #0xe0]
L0186  cbnz     w8, L0188
L0187  bl       ext_00016
L0188  mov      x0, x21
L0189  mov      x1, x20
L0190  mov      x2, xzr
L0191  bl       FP::op_Addition
L0192  str      x0, [x19, #0x298]
L0193  b        L0270
L0194  ldr      x0, [x8]
L0195  ldr      x21, [x19, #0x2e8]
L0196  ldr      w8, [x0, #0xe0]
L0197  cbnz     w8, L0199
L0198  bl       ext_00016
L0199  mov      x0, x21
L0200  mov      x1, x20
L0201  mov      x2, xzr
L0202  bl       FP::op_Addition
L0203  str      x0, [x19, #0x2e8]
L0204  b        L0270
L0205  ldr      x0, [x8]
L0206  ldr      x21, [x19, #0x2e0]
L0207  ldr      w8, [x0, #0xe0]
L0208  cbnz     w8, L0210
L0209  bl       ext_00016
L0210  mov      x0, x21
L0211  mov      x1, x20
L0212  mov      x2, xzr
L0213  bl       FP::op_Addition
L0214  str      x0, [x19, #0x2e0]
L0215  b        L0270
L0216  ldr      x0, [x8]
L0217  ldr      x21, [x19, #0x2b8]
L0218  ldr      w8, [x0, #0xe0]
L0219  cbnz     w8, L0221
L0220  bl       ext_00016
L0221  mov      x0, x21
L0222  mov      x1, x20
L0223  mov      x2, xzr
L0224  bl       FP::op_Addition
L0225  str      x0, [x19, #0x2b8]
L0226  b        L0270
L0227  ldr      x0, [x8]
L0228  ldr      x21, [x19, #0x2d8]
L0229  ldr      w8, [x0, #0xe0]
L0230  cbnz     w8, L0232
L0231  bl       ext_00016
L0232  mov      x0, x21
L0233  mov      x1, x20
L0234  mov      x2, xzr
L0235  bl       FP::op_Addition
L0236  str      x0, [x19, #0x2d8]
L0237  b        L0270
L0238  ldr      x0, [x8]
L0239  ldr      x21, [x19, #0x2c8]
L0240  ldr      w8, [x0, #0xe0]
L0241  cbnz     w8, L0243
L0242  bl       ext_00016
L0243  mov      x0, x21
L0244  mov      x1, x20
L0245  mov      x2, xzr
L0246  bl       FP::op_Addition
L0247  str      x0, [x19, #0x2c8]
L0248  b        L0270
L0249  ldr      x0, [x8]
L0250  ldr      x21, [x19, #0x2c0]
L0251  ldr      w8, [x0, #0xe0]
L0252  cbnz     w8, L0254
L0253  bl       ext_00016
L0254  mov      x0, x21
L0255  mov      x1, x20
L0256  mov      x2, xzr
L0257  bl       FP::op_Addition
L0258  str      x0, [x19, #0x2c0]
L0259  b        L0270
L0260  ldr      x0, [x8]
L0261  ldr      x21, [x19, #0x2d0]
L0262  ldr      w8, [x0, #0xe0]
L0263  cbnz     w8, L0265
L0264  bl       ext_00016
L0265  mov      x0, x21
L0266  mov      x1, x20
L0267  mov      x2, xzr
L0268  bl       FP::op_Addition
L0269  str      x0, [x19, #0x2d0]
L0270  ldp      x19, x30, [sp, #0x30]
L0271  ldp      x21, x20, [sp, #0x20]
L0272  ldp      x23, x22, [sp, #0x10]
L0273  add      sp, sp, #0x40
L0274  ret
