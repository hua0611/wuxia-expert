; 99021  BufferItem::get_Context()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x0, [x0, #0x60]
L0002  cbz      x0, L0006
L0003  mov      x1, xzr
L0004  ldr      x30, [sp], #0x10
L0005  b        ActorEntityCmpt::get_Context
L0006  bl       ext_00011

; 99022  BufferItem::get_BuffStackNum()
L0000  ldr      w0, [x0, #0x10]
L0001  ret

; 99023  BufferItem::set_BuffStackNum(value)
L0000  ldr      w8, [x0, #0x10]
L0001  cmp      w8, w1
L0002  b.eq     L0012
L0003  mov      x9, x0
L0004  ldr      x0, [x0, #0x98]
L0005  mov      w2, w1
L0006  str      w1, [x9, #0x10]
L0007  cbz      x0, L0012
L0008  ldr      x9, [x0]
L0009  mov      w1, w8
L0010  ldp      x4, x3, [x9, #0x1b8]
L0011  br       x4
L0012  ret

; 99024  BufferItem::get_IsAlive()
L0000  ldr      x8, [x0, #0x60]
L0001  cmp      x8, #0
L0002  cset     w0, ne
L0003  ret

; 99025  BufferItem::get_IsCoexist()
L0000  ldrb     w0, [x0, #0x88]
L0001  ret

; 99026  BufferItem::get_Caster()
L0000  ldr      x0, [x0, #0x78]
L0001  ret

; 99027  BufferItem::get_DecSpeed()
L0000  ldr      x0, [x0, #0x70]
L0001  ret

; 99028  BufferItem::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xda9]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xda9]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x1, xzr
L0020  ldr      x8, [x8, #0x10]
L0021  str      x8, [x19, #0x48]
L0022  ldr      x8, [x0, #0xb8]
L0023  ldr      x8, [x8, #0x10]
L0024  str      x8, [x19, #0x50]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x19
L0027  ldr      x8, [x8, #0x30]
L0028  str      x8, [x19, #0x70]
L0029  ldp      x19, x30, [sp, #0x10]
L0030  ldp      x21, x20, [sp], #0x20
L0031  b        ext_00015

; 99029  BufferItem::InitFromPool()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x20, #0xdaa]
L0007  ldr      x22, [x22, #0x698]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0x190]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0xfa8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00241
L0020  ldr      x0, [x0, #0x198]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00241
L0026  ldr      x0, [x0, #0x10]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xdaa]
L0030  stp      xzr, xzr, [x19, #0x30]
L0031  ldr      x0, [x22]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, wzr
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  str      x0, [x19, #0x58]
L0039  ldr      x8, [x22]
L0040  ldr      x8, [x8, #0xb8]
L0041  ldr      x9, [x8, #0x30]
L0042  ldr      x8, [x19, #0xa0]
L0043  str      x9, [x19, #0x70]
L0044  cbz      x8, L0082
L0045  adrp     x23, ext_00184
L0046  adrp     x24, ext_00241
L0047  adrp     x25, ext_00241
L0048  ldr      x23, [x23, #0xfa8]
L0049  ldr      x24, [x24, #0x10]
L0050  ldr      x25, [x25, #0x190]
L0051  mov      w20, wzr
L0052  ldr      w2, [x8, #0x18]
L0053  cmp      w20, w2
L0054  b.ge     L0073
L0055  ldr      x0, [x23]
L0056  bl       ext_00030
L0057  ldr      x8, [x19, #0xa0]
L0058  cbz      x8, L0072
L0059  ldr      x2, [x24]
L0060  mov      x21, x0
L0061  mov      x0, x8
L0062  mov      w1, w20
L0063  bl       ext_00039
L0064  cbz      x21, L0072
L0065  ldr      x2, [x25]
L0066  mov      x1, x0
L0067  mov      x0, x21
L0068  bl       ext_00065
L0069  ldr      x8, [x19, #0xa0]
L0070  add      w20, w20, #1
L0071  cbnz     x8, L0052
L0072  bl       ext_00011
L0073  ldr      w9, [x8, #0x1c]
L0074  cmp      w2, #1
L0075  add      w9, w9, #1
L0076  stp      wzr, w9, [x8, #0x18]
L0077  b.lt     L0082
L0078  ldr      x0, [x8, #0x10]
L0079  mov      w1, wzr
L0080  mov      x3, xzr
L0081  bl       ext_00059
L0082  ldr      x0, [x19, #0x98]
L0083  str      xzr, [x19, #0xa8]
L0084  str      wzr, [x19, #0x14]
L0085  strb     wzr, [x19, #0x18]
L0086  stp      xzr, xzr, [x19, #0x78]
L0087  cbz      x0, L0091
L0088  mov      x1, xzr
L0089  bl       BuffBaseFunc::Destroy
L0090  str      xzr, [x19, #0x98]
L0091  str      wzr, [x19, #0x10]
L0092  stp      wzr, wzr, [x19, #0x1c]
L0093  str      xzr, [x19, #0x28]
L0094  str      wzr, [x19, #0x40]
L0095  ldr      x0, [x22]
L0096  ldr      w8, [x0, #0xe0]
L0097  cbnz     w8, L0100
L0098  bl       ext_00016
L0099  ldr      x0, [x22]
L0100  ldr      x8, [x0, #0xb8]
L0101  ldr      x8, [x8, #0x10]
L0102  str      x8, [x19, #0x48]
L0103  ldr      x8, [x0, #0xb8]
L0104  ldr      x8, [x8, #0x10]
L0105  strb     wzr, [x19, #0x88]
L0106  stp      xzr, xzr, [x19, #0x60]
L0107  str      x8, [x19, #0x50]
L0108  ldr      x8, [x0, #0xb8]
L0109  ldr      x8, [x8, #0x30]
L0110  str      x8, [x19, #0x90]
L0111  ldr      x8, [x0, #0xb8]
L0112  ldr      x8, [x8, #0x30]
L0113  str      x8, [x19, #0xb0]
L0114  ldr      x8, [x0, #0xb8]
L0115  ldr      x8, [x8, #0x30]
L0116  strh     wzr, [x19, #0xc0]
L0117  str      x8, [x19, #0xb8]
L0118  ldp      x19, x30, [sp, #0x30]
L0119  ldp      x21, x20, [sp, #0x20]
L0120  ldp      x23, x22, [sp, #0x10]
L0121  ldp      x25, x24, [sp], #0x40
L0122  ret

; 99030  BufferItem::Create(target, caster, buffMgr, buffId, fromSkillId, config, stackNum, reduceRatio, isCoexistItem)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x29, ext_00000
L0008  ldrb     w27, [sp, #0x78]
L0009  ldrb     w8, [x29, #0xdab]
L0010  ldr      x28, [sp, #0x70]
L0011  mov      w22, w7
L0012  mov      x26, x6
L0013  mov      w23, w5
L0014  mov      w20, w4
L0015  mov      x25, x3
L0016  mov      x21, x2
L0017  mov      x24, x1
L0018  mov      x19, x0
L0019  str      w7, [sp, #0xc]
L0020  tbnz     w8, #0, L0032
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x1a0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x698]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00241
L0028  ldr      x0, [x0, #0x1a8]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x29, #0xdab]
L0032  str      w20, [x19, #0x14]
L0033  cbz      x26, L0173
L0034  ldr      x29, [x26, #0x10]
L0035  cbz      x29, L0173
L0036  ldrb     w9, [x29, #0x16]
L0037  and      w8, w27, #1
L0038  cmp      w22, #0
L0039  str      x25, [x19, #0x60]
L0040  stp      x21, x24, [x19, #0x78]
L0041  strb     w9, [x19, #0x18]
L0042  strb     w8, [x19, #0x88]
L0043  b.gt     L0046
L0044  mov      w8, #1
L0045  str      w8, [sp, #0xc]
L0046  ldr      w22, [x19, #0x10]
L0047  add      x1, sp, #0xc
L0048  mov      x0, x19
L0049  bl       BufferItem::CheckBuffStackNum
L0050  tbz      w0, #0, L0061
L0051  ldr      w2, [sp, #0xc]
L0052  ldr      w1, [x19, #0x10]
L0053  cmp      w1, w2
L0054  b.eq     L0061
L0055  ldr      x0, [x19, #0x98]
L0056  str      w2, [x19, #0x10]
L0057  cbz      x0, L0061
L0058  ldr      x8, [x0]
L0059  ldp      x9, x3, [x8, #0x1b8]
L0060  blr      x9
L0061  ldr      w1, [x19, #0x10]
L0062  mov      x0, x26
L0063  mov      x2, xzr
L0064  bl       BuffConfigClient::FindAttr
L0065  stp      x26, x29, [x19, #0x28]
L0066  str      x0, [x19, #0x38]
L0067  str      x28, [x19, #0x90]
L0068  ldr      x8, [x29, #0x28]
L0069  cbz      x8, L0173
L0070  ldrh     w8, [x8, #0x10]
L0071  mov      x25, x0
L0072  mov      x0, x19
L0073  str      w8, [x19, #0x40]
L0074  bl       BufferItem::RegistryEvent
L0075  mov      x0, x19
L0076  bl       BufferItem::SetDuringTime
L0077  ldr      x8, [x19, #0x30]
L0078  cbz      x8, L0173
L0079  ldrb     w8, [x8, #0x15]
L0080  cmp      w8, #4
L0081  b.ne     L0089
L0082  tbnz     w27, #0, L0089
L0083  mov      x0, x19
L0084  mov      x1, x24
L0085  mov      x2, x21
L0086  mov      w3, w23
L0087  bl       BufferItem::CreateCoexistBuffItem
L0088  b        L0151
L0089  ldr      x0, [x19, #0x68]
L0090  cbnz     x0, L0102
L0091  adrp     x8, ext_00241
L0092  ldr      x8, [x8, #0x1a8]
L0093  ldr      x0, [x8]
L0094  bl       ext_00030
L0095  cbz      x0, L0173
L0096  adrp     x8, ext_00241
L0097  ldr      x8, [x8, #0x1a0]
L0098  ldr      x1, [x8]
L0099  bl       ext_00058
L0100  str      x0, [x19, #0x68]
L0101  cbz      x0, L0173
L0102  mov      x1, x24
L0103  mov      x2, x21
L0104  mov      w3, w20
L0105  mov      w4, w23
L0106  mov      x5, x25
L0107  mov      w6, wzr
L0108  mov      x7, xzr
L0109  bl       BuffDot::Init
L0110  cbz      x25, L0173
L0111  ldr      x8, [x25, #0x40]
L0112  cbz      x8, L0173
L0113  ldr      w0, [x8, #0x10]
L0114  adrp     x26, ext_00001
L0115  ldr      x26, [x26, #0x698]
L0116  cmp      w0, #1
L0117  b.lt     L0129
L0118  mov      x1, xzr
L0119  bl       BuffFuncFactory::CreateFunc
L0120  cbz      x0, L0129
L0121  str      x0, [x19, #0x98]
L0122  ldr      x4, [x25, #0x40]
L0123  mov      x1, x19
L0124  mov      x2, x24
L0125  mov      x3, x21
L0126  mov      w5, w23
L0127  mov      x6, xzr
L0128  bl       BuffBaseFunc::Create
L0129  ldr      x0, [x26]
L0130  ldr      w8, [x0, #0xe0]
L0131  cbnz     w8, L0134
L0132  bl       ext_00016
L0133  ldr      x0, [x26]
L0134  ldr      x8, [x0, #0xb8]
L0135  mov      x0, x21
L0136  mov      x1, xzr
L0137  mov      x2, xzr
L0138  ldr      x8, [x8, #0x30]
L0139  str      x8, [x19, #0x70]
L0140  bl       ActorEntity::op_Inequality
L0141  tbz      w0, #0, L0151
L0142  cbz      x21, L0173
L0143  ldr      x8, [x21, #0x188]
L0144  cbz      x8, L0173
L0145  ldr      x0, [x8, #0x40]
L0146  cbz      x0, L0173
L0147  mov      w1, w20
L0148  mov      x2, xzr
L0149  bl       BattleGlobalAttrData::GetBuffDescSpeed
L0150  str      x0, [x19, #0x70]
L0151  ldr      x0, [x19, #0x98]
L0152  cbz      x0, L0165
L0153  ldr      x8, [x0]
L0154  ldr      w2, [x19, #0x10]
L0155  mov      w1, w22
L0156  ldp      x29, x30, [sp, #0x60]
L0157  ldp      x4, x3, [x8, #0x1b8]
L0158  ldp      x20, x19, [sp, #0x50]
L0159  ldp      x22, x21, [sp, #0x40]
L0160  ldp      x24, x23, [sp, #0x30]
L0161  ldp      x26, x25, [sp, #0x20]
L0162  ldp      x28, x27, [sp, #0x10]
L0163  add      sp, sp, #0x70
L0164  br       x4
L0165  ldp      x29, x30, [sp, #0x60]
L0166  ldp      x20, x19, [sp, #0x50]
L0167  ldp      x22, x21, [sp, #0x40]
L0168  ldp      x24, x23, [sp, #0x30]
L0169  ldp      x26, x25, [sp, #0x20]
L0170  ldp      x28, x27, [sp, #0x10]
L0171  add      sp, sp, #0x70
L0172  ret
L0173  bl       ext_00011

; 99031  BufferItem::RegistryEvent()
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xdac]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0067
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x980]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00137
L0012  ldr      x0, [x0, #0x130]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0xb28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0xb28]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0xb30]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0xb40]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00184
L0027  ldr      x0, [x0, #0xa60]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x1b0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00241
L0033  ldr      x0, [x0, #0x1b8]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00241
L0036  ldr      x0, [x0, #0x1c0]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00241
L0039  ldr      x0, [x0, #0x1c8]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00241
L0042  ldr      x0, [x0, #0x1d0]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00241
L0045  ldr      x0, [x0, #0x1d8]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00241
L0048  ldr      x0, [x0, #0x1e0]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00017
L0051  ldr      x0, [x0, #0x958]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00191
L0054  ldr      x0, [x0, #0xed0]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00017
L0057  ldr      x0, [x0, #0x980]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00191
L0060  ldr      x0, [x0, #0xed8]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00191
L0063  ldr      x0, [x0, #0xee0]
L0064  bl       ext_00002
L0065  mov      w8, #1
L0066  strb     w8, [x20, #0xdac]
L0067  ldr      x8, [x19, #0x30]
L0068  cbz      x8, L0266
L0069  ldrb     w20, [x8, #0x38]
L0070  adrp     x23, ext_00001
L0071  adrp     x22, ext_00184
L0072  adrp     x21, ext_00023
L0073  ldr      x23, [x23, #0x980]
L0074  ldr      x22, [x22, #0xb40]
L0075  ldr      x21, [x21, #0xb28]
L0076  sub      w8, w20, #3
L0077  cmp      w8, #9
L0078  b.hi     L0124
L0079  adrp     x9, ext_00114
L0080  add      x9, x9, #0xcf8
L0081  adr      x10, L0085
L0082  ldrb     w11, [x9, x8]
L0083  add      x10, x10, x11, lsl #2
L0084  br       x10
L0085  ldr      x8, [x19, #0x80]
L0086  cbz      x8, L0271
L0087  ldr      x0, [x21]
L0088  adrp     x21, ext_00241
L0089  ldr      x20, [x8, #0x200]
L0090  ldr      x21, [x21, #0x1c0]
L0091  bl       ext_00004
L0092  ldr      x2, [x21]
L0093  mov      x1, x19
L0094  mov      x3, xzr
L0095  mov      x21, x0
L0096  bl       ext_00024
L0097  cbz      x20, L0271
L0098  ldr      x3, [x19, #0x80]
L0099  mov      w1, #0x11
L0100  b        L0189
L0101  ldr      x8, [x19, #0x80]
L0102  cbz      x8, L0271
L0103  ldr      x0, [x23]
L0104  adrp     x21, ext_00241
L0105  ldr      x20, [x8, #0x200]
L0106  ldr      x21, [x21, #0x1c8]
L0107  bl       ext_00004
L0108  ldr      x2, [x21]
L0109  mov      x1, x19
L0110  mov      x3, xzr
L0111  mov      x21, x0
L0112  bl       ext_00028
L0113  cbz      x20, L0271
L0114  ldr      x3, [x19, #0x80]
L0115  ldr      x4, [x22]
L0116  mov      x0, x20
L0117  mov      x2, x21
L0118  ldp      x19, x30, [sp, #0x30]
L0119  ldp      x21, x20, [sp, #0x20]
L0120  ldp      x23, x22, [sp, #0x10]
L0121  mov      w1, #0x19
L0122  add      sp, sp, #0x40
L0123  b        ext_00211
L0124  ldr      x8, [x19, #0x38]
L0125  cbz      x8, L0197
L0126  adrp     x9, ext_00191
L0127  ldr      x9, [x9, #0xed8]
L0128  ldrb     w1, [x8, #0x20]
L0129  add      x0, sp, #0xc
L0130  strh     wzr, [sp, #0xc]
L0131  ldr      x2, [x9]
L0132  bl       ext_00256
L0133  ldrh     w8, [sp, #0xc]
L0134  tst      w8, #0xff
L0135  b.eq     L0197
L0136  adrp     x9, ext_00017
L0137  ldr      x9, [x9, #0x980]
L0138  lsr      w1, w8, #8
L0139  mov      x0, sp
L0140  str      xzr, [sp]
L0141  ldr      x2, [x9]
L0142  bl       ext_00227
L0143  ldr      w8, [sp, #4]
L0144  cmp      x8, #1
L0145  b.ne     L0197
L0146  ldrb     w8, [x19, #0xc1]
L0147  cbnz     w8, L0266
L0148  ldr      x8, [x19, #0x80]
L0149  cbz      x8, L0271
L0150  adrp     x9, ext_00137
L0151  ldr      x9, [x9, #0x130]
L0152  adrp     x21, ext_00241
L0153  ldr      x20, [x8, #0x200]
L0154  ldr      x0, [x9]
L0155  ldr      x21, [x21, #0x1b0]
L0156  bl       ext_00004
L0157  ldr      x2, [x21]
L0158  mov      x1, x19
L0159  mov      x3, xzr
L0160  mov      x21, x0
L0161  bl       ext_00170
L0162  cbz      x20, L0271
L0163  adrp     x8, ext_00184
L0164  ldr      x8, [x8, #0xa60]
L0165  ldr      x3, [x19, #0x80]
L0166  mov      w1, #0xb
L0167  mov      x0, x20
L0168  ldr      x4, [x8]
L0169  mov      x2, x21
L0170  bl       ext_00209
L0171  mov      w8, #1
L0172  strb     w8, [x19, #0xc1]
L0173  b        L0266
L0174  ldr      x8, [x19, #0x80]
L0175  cbz      x8, L0271
L0176  ldr      x0, [x21]
L0177  adrp     x21, ext_00241
L0178  ldr      x20, [x8, #0x200]
L0179  ldr      x21, [x21, #0x1d8]
L0180  bl       ext_00004
L0181  ldr      x2, [x21]
L0182  mov      x1, x19
L0183  mov      x3, xzr
L0184  mov      x21, x0
L0185  bl       ext_00024
L0186  cbz      x20, L0271
L0187  ldr      x3, [x19, #0x80]
L0188  mov      w1, #0x1e
L0189  mov      x0, x20
L0190  mov      x2, x21
L0191  ldp      x19, x30, [sp, #0x30]
L0192  ldp      x21, x20, [sp, #0x20]
L0193  ldp      x23, x22, [sp, #0x10]
L0194  mov      x4, xzr
L0195  add      sp, sp, #0x40
L0196  b        ActorEntityEventDispatcher::AddEventListener
L0197  cmp      w20, #0xb
L0198  b.eq     L0223
L0199  cmp      w20, #6
L0200  b.eq     L0243
L0201  cmp      w20, #1
L0202  b.ne     L0266
L0203  ldr      x8, [x19, #0x80]
L0204  cbz      x8, L0271
L0205  ldr      x0, [x21]
L0206  adrp     x21, ext_00241
L0207  ldr      x20, [x8, #0x200]
L0208  ldr      x21, [x21, #0x1d0]
L0209  bl       ext_00004
L0210  ldr      x2, [x21]
L0211  mov      x1, x19
L0212  mov      x3, xzr
L0213  mov      x21, x0
L0214  bl       ext_00024
L0215  cbz      x20, L0271
L0216  ldr      x3, [x19, #0x80]
L0217  mov      w1, #0x20
L0218  mov      x0, x20
L0219  mov      x2, x21
L0220  mov      x4, xzr
L0221  bl       ActorEntityEventDispatcher::AddEventListener
L0222  b        L0266
L0223  ldr      x8, [x19, #0x80]
L0224  cbz      x8, L0271
L0225  ldr      x0, [x23]
L0226  adrp     x21, ext_00241
L0227  ldr      x20, [x8, #0x200]
L0228  ldr      x21, [x21, #0x1e0]
L0229  bl       ext_00004
L0230  ldr      x2, [x21]
L0231  mov      x1, x19
L0232  mov      x3, xzr
L0233  mov      x21, x0
L0234  bl       ext_00028
L0235  cbz      x20, L0271
L0236  ldr      x3, [x19, #0x80]
L0237  ldr      x4, [x22]
L0238  mov      w1, #0x25
L0239  mov      x0, x20
L0240  mov      x2, x21
L0241  bl       ext_00211
L0242  b        L0266
L0243  ldr      x8, [x19, #0x80]
L0244  cbz      x8, L0271
L0245  adrp     x9, ext_00184
L0246  ldr      x9, [x9, #0xb28]
L0247  adrp     x21, ext_00241
L0248  ldr      x20, [x8, #0x200]
L0249  ldr      x0, [x9]
L0250  ldr      x21, [x21, #0x1b8]
L0251  bl       ext_00004
L0252  ldr      x2, [x21]
L0253  mov      x1, x19
L0254  mov      x3, xzr
L0255  mov      x21, x0
L0256  bl       ext_00029
L0257  cbz      x20, L0271
L0258  adrp     x8, ext_00184
L0259  ldr      x8, [x8, #0xb30]
L0260  ldr      x3, [x19, #0x80]
L0261  mov      w1, #0x17
L0262  mov      x0, x20
L0263  ldr      x4, [x8]
L0264  mov      x2, x21
L0265  bl       ext_00217
L0266  ldp      x19, x30, [sp, #0x30]
L0267  ldp      x21, x20, [sp, #0x20]
L0268  ldp      x23, x22, [sp, #0x10]
L0269  add      sp, sp, #0x40
L0270  ret
L0271  bl       ext_00011

; 99032  BufferItem::RemoveEvent()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdad]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0051
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x980]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x130]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0xb28]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00023
L0017  ldr      x0, [x0, #0xb28]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0xbf0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0xc00]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0xa80]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0x1b0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0x1b8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00241
L0035  ldr      x0, [x0, #0x1c0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00241
L0038  ldr      x0, [x0, #0x1c8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00241
L0041  ldr      x0, [x0, #0x1d0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00241
L0044  ldr      x0, [x0, #0x1d8]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00241
L0047  ldr      x0, [x0, #0x1e0]
L0048  bl       ext_00002
L0049  mov      w8, #1
L0050  strb     w8, [x20, #0xdad]
L0051  ldr      x0, [x19, #0x80]
L0052  mov      x1, xzr
L0053  mov      x2, xzr
L0054  bl       ActorEntity::op_Inequality
L0055  tbz      w0, #0, L0081
L0056  ldrb     w8, [x19, #0xc1]
L0057  cbz      w8, L0081
L0058  ldr      x8, [x19, #0x80]
L0059  cbz      x8, L0222
L0060  adrp     x9, ext_00137
L0061  ldr      x9, [x9, #0x130]
L0062  adrp     x21, ext_00241
L0063  ldr      x20, [x8, #0x200]
L0064  ldr      x0, [x9]
L0065  ldr      x21, [x21, #0x1b0]
L0066  bl       ext_00004
L0067  ldr      x2, [x21]
L0068  mov      x1, x19
L0069  mov      x3, xzr
L0070  mov      x21, x0
L0071  bl       ext_00170
L0072  cbz      x20, L0222
L0073  adrp     x8, ext_00184
L0074  ldr      x8, [x8, #0xa80]
L0075  mov      w1, #0xb
L0076  mov      x0, x20
L0077  mov      x2, x21
L0078  ldr      x3, [x8]
L0079  bl       ext_00210
L0080  strb     wzr, [x19, #0xc1]
L0081  ldr      x8, [x19, #0x30]
L0082  cbz      x8, L0114
L0083  ldrb     w8, [x8, #0x38]
L0084  sub      w8, w8, #1
L0085  cmp      w8, #0xb
L0086  b.hi     L0114
L0087  adrp     x10, ext_00114
L0088  adrp     x9, ext_00001
L0089  adrp     x22, ext_00184
L0090  add      x10, x10, #0xd02
L0091  ldr      x9, [x9, #0x980]
L0092  ldr      x22, [x22, #0xc00]
L0093  adr      x11, L0099
L0094  ldrb     w12, [x10, x8]
L0095  add      x11, x11, x12, lsl #2
L0096  adrp     x8, ext_00023
L0097  ldr      x8, [x8, #0xb28]
L0098  br       x11
L0099  ldr      x9, [x19, #0x80]
L0100  cbz      x9, L0222
L0101  ldr      x0, [x8]
L0102  adrp     x21, ext_00241
L0103  ldr      x20, [x9, #0x200]
L0104  ldr      x21, [x21, #0x1c0]
L0105  bl       ext_00004
L0106  ldr      x2, [x21]
L0107  mov      x1, x19
L0108  mov      x3, xzr
L0109  mov      x21, x0
L0110  bl       ext_00024
L0111  cbz      x20, L0222
L0112  mov      w1, #0x11
L0113  b        L0215
L0114  ldp      x19, x30, [sp, #0x20]
L0115  ldp      x21, x20, [sp, #0x10]
L0116  ldr      x22, [sp], #0x30
L0117  ret
L0118  ldr      x8, [x19, #0x80]
L0119  cbz      x8, L0222
L0120  ldr      x0, [x9]
L0121  adrp     x21, ext_00241
L0122  ldr      x20, [x8, #0x200]
L0123  ldr      x21, [x21, #0x1c8]
L0124  bl       ext_00004
L0125  ldr      x2, [x21]
L0126  mov      x1, x19
L0127  mov      x3, xzr
L0128  mov      x21, x0
L0129  bl       ext_00028
L0130  cbz      x20, L0222
L0131  ldr      x3, [x22]
L0132  mov      w1, #0x19
L0133  b        L0170
L0134  ldr      x9, [x19, #0x80]
L0135  cbz      x9, L0222
L0136  ldr      x0, [x8]
L0137  adrp     x21, ext_00241
L0138  ldr      x20, [x9, #0x200]
L0139  ldr      x21, [x21, #0x1d0]
L0140  bl       ext_00004
L0141  ldr      x2, [x21]
L0142  mov      x1, x19
L0143  mov      x3, xzr
L0144  mov      x21, x0
L0145  bl       ext_00024
L0146  cbz      x20, L0222
L0147  mov      x0, x20
L0148  mov      x2, x21
L0149  ldp      x19, x30, [sp, #0x20]
L0150  ldp      x21, x20, [sp, #0x10]
L0151  mov      w1, #0x20
L0152  mov      x3, xzr
L0153  ldr      x22, [sp], #0x30
L0154  b        ActorEntityEventDispatcher::RemoveEventListener
L0155  ldr      x8, [x19, #0x80]
L0156  cbz      x8, L0222
L0157  ldr      x0, [x9]
L0158  adrp     x21, ext_00241
L0159  ldr      x20, [x8, #0x200]
L0160  ldr      x21, [x21, #0x1e0]
L0161  bl       ext_00004
L0162  ldr      x2, [x21]
L0163  mov      x1, x19
L0164  mov      x3, xzr
L0165  mov      x21, x0
L0166  bl       ext_00028
L0167  cbz      x20, L0222
L0168  ldr      x3, [x22]
L0169  mov      w1, #0x25
L0170  mov      x0, x20
L0171  mov      x2, x21
L0172  ldp      x19, x30, [sp, #0x20]
L0173  ldp      x21, x20, [sp, #0x10]
L0174  ldr      x22, [sp], #0x30
L0175  b        ext_00212
L0176  ldr      x8, [x19, #0x80]
L0177  cbz      x8, L0222
L0178  adrp     x9, ext_00184
L0179  ldr      x9, [x9, #0xb28]
L0180  adrp     x21, ext_00241
L0181  ldr      x20, [x8, #0x200]
L0182  ldr      x0, [x9]
L0183  ldr      x21, [x21, #0x1b8]
L0184  bl       ext_00004
L0185  ldr      x2, [x21]
L0186  mov      x1, x19
L0187  mov      x3, xzr
L0188  mov      x21, x0
L0189  bl       ext_00029
L0190  cbz      x20, L0222
L0191  adrp     x8, ext_00184
L0192  ldr      x8, [x8, #0xbf0]
L0193  mov      x0, x20
L0194  mov      x2, x21
L0195  ldp      x19, x30, [sp, #0x20]
L0196  ldr      x3, [x8]
L0197  ldp      x21, x20, [sp, #0x10]
L0198  mov      w1, #0x17
L0199  ldr      x22, [sp], #0x30
L0200  b        ext_00220
L0201  ldr      x9, [x19, #0x80]
L0202  cbz      x9, L0222
L0203  ldr      x0, [x8]
L0204  adrp     x21, ext_00241
L0205  ldr      x20, [x9, #0x200]
L0206  ldr      x21, [x21, #0x1d8]
L0207  bl       ext_00004
L0208  ldr      x2, [x21]
L0209  mov      x1, x19
L0210  mov      x3, xzr
L0211  mov      x21, x0
L0212  bl       ext_00024
L0213  cbz      x20, L0222
L0214  mov      w1, #0x1e
L0215  mov      x0, x20
L0216  mov      x2, x21
L0217  ldp      x19, x30, [sp, #0x20]
L0218  ldp      x21, x20, [sp, #0x10]
L0219  mov      x3, xzr
L0220  ldr      x22, [sp], #0x30
L0221  b        ActorEntityEventDispatcher::RemoveEventListener
L0222  bl       ext_00011

; 99033  BufferItem::OnActorStateChange(oldVal, newVal)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xdae]
L0005  mov      w20, w2
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0025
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
L0023  mov      w8, #1
L0024  strb     w8, [x21, #0xdae]
L0025  ldr      x8, [x19, #0x30]
L0026  cbz      x8, L0068
L0027  cmp      w20, #0xa
L0028  b.eq     L0058
L0029  cmp      w20, #4
L0030  b.ne     L0068
L0031  ldr      x8, [x19, #0x38]
L0032  cbz      x8, L0068
L0033  adrp     x9, ext_00191
L0034  ldr      x9, [x9, #0xed8]
L0035  ldrb     w1, [x8, #0x20]
L0036  add      x0, sp, #0xc
L0037  strh     wzr, [sp, #0xc]
L0038  ldr      x2, [x9]
L0039  bl       ext_00256
L0040  ldrh     w8, [sp, #0xc]
L0041  tst      w8, #0xff
L0042  b.eq     L0068
L0043  adrp     x9, ext_00017
L0044  ldr      x9, [x9, #0x980]
L0045  lsr      w1, w8, #8
L0046  mov      x0, sp
L0047  str      xzr, [sp]
L0048  ldr      x2, [x9]
L0049  bl       ext_00227
L0050  ldr      w8, [sp, #4]
L0051  cmp      x8, #1
L0052  b.ne     L0068
L0053  ldr      x0, [x19, #0x60]
L0054  cbz      x0, L0072
L0055  ldr      w1, [x19, #0x14]
L0056  bl       BuffManger::RmvBuff
L0057  b        L0068
L0058  ldrb     w8, [x8, #0x38]
L0059  cmp      w8, #0xa
L0060  b.ne     L0068
L0061  ldr      x0, [x19, #0x60]
L0062  cbz      x0, L0072
L0063  ldr      w1, [x19, #0x14]
L0064  ldp      x19, x30, [sp, #0x20]
L0065  ldp      x21, x20, [sp, #0x10]
L0066  add      sp, sp, #0x30
L0067  b        BuffManger::RmvBuff
L0068  ldp      x19, x30, [sp, #0x20]
L0069  ldp      x21, x20, [sp, #0x10]
L0070  add      sp, sp, #0x30
L0071  ret
L0072  bl       ext_00011

; 99034  BufferItem::OnReload()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x30]
L0002  cbz      x8, L0012
L0003  ldrb     w8, [x8, #0x38]
L0004  cmp      w8, #8
L0005  b.ne     L0012
L0006  ldr      x8, [x0, #0x60]
L0007  cbz      x8, L0014
L0008  ldr      w1, [x0, #0x14]
L0009  mov      x0, x8
L0010  ldr      x30, [sp], #0x10
L0011  b        BuffManger::RmvBuff
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 99035  BufferItem::OnReloadEnd()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x30]
L0002  cbz      x8, L0012
L0003  ldrb     w8, [x8, #0x38]
L0004  cmp      w8, #1
L0005  b.ne     L0012
L0006  ldr      x8, [x0, #0x60]
L0007  cbz      x8, L0014
L0008  ldr      w1, [x0, #0x14]
L0009  mov      x0, x8
L0010  ldr      x30, [sp], #0x10
L0011  b        BuffManger::RmvBuff
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 99036  BufferItem::OnAttackTarget(target, damageInfo)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdaf]
L0004  mov      x20, x2
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xa50]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xdaf]
L0012  ldr      x8, [x19, #0x30]
L0013  cbz      x8, L0043
L0014  cbz      x20, L0046
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xa50]
L0017  ldp      x21, x20, [x20, #0x10]
L0018  ldr      x0, [x8]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      w0, wzr
L0023  mov      x1, xzr
L0024  bl       Int128::op_Implicit
L0025  mov      x2, x0
L0026  mov      x3, x1
L0027  mov      x0, x21
L0028  mov      x1, x20
L0029  mov      x4, xzr
L0030  bl       Int128::op_GreaterThan
L0031  tbz      w0, #0, L0043
L0032  ldr      x8, [x19, #0x30]
L0033  cbz      x8, L0046
L0034  ldrb     w8, [x8, #0x38]
L0035  cmp      w8, #6
L0036  b.ne     L0043
L0037  ldr      x0, [x19, #0x60]
L0038  cbz      x0, L0046
L0039  ldr      w1, [x19, #0x14]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        BuffManger::RmvBuff
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  ret
L0046  bl       ext_00011

; 99037  BufferItem::OnShieldDisappears(target)
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdb0]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0024
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0x958]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x980]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xed8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xee0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x20, #0xdb0]
L0024  ldr      x8, [x19, #0x30]
L0025  cbz      x8, L0050
L0026  adrp     x9, ext_00191
L0027  ldr      x9, [x9, #0xed8]
L0028  ldrb     w1, [x8, #0x38]
L0029  add      x0, sp, #0x1c
L0030  strh     wzr, [sp, #0x1c]
L0031  ldr      x2, [x9]
L0032  bl       ext_00256
L0033  ldrh     w8, [sp, #0x1c]
L0034  tst      w8, #0xff
L0035  b.eq     L0050
L0036  adrp     x9, ext_00017
L0037  ldr      x9, [x9, #0x980]
L0038  lsr      w1, w8, #8
L0039  add      x0, sp, #8
L0040  str      xzr, [sp, #8]
L0041  ldr      x2, [x9]
L0042  bl       ext_00227
L0043  ldr      w8, [sp, #0xc]
L0044  cmp      x8, #0xb
L0045  b.ne     L0050
L0046  ldr      x0, [x19, #0x60]
L0047  cbz      x0, L0054
L0048  ldr      w1, [x19, #0x14]
L0049  bl       BuffManger::RmvBuff
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldr      x20, [sp, #0x10]
L0052  add      sp, sp, #0x30
L0053  ret
L0054  bl       ext_00011

; 99038  BufferItem::OnAttack()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdb1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xdb1]
L0011  ldr      x8, [x19, #0x30]
L0012  cbz      x8, L0081
L0013  ldrb     w9, [x8, #0x38]
L0014  cmp      w9, #3
L0015  b.eq     L0069
L0016  cmp      w9, #7
L0017  b.ne     L0081
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0x698]
L0020  ldr      x20, [x19, #0x50]
L0021  ldr      x0, [x21]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x21]
L0026  ldr      x8, [x0, #0xb8]
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  ldr      x1, [x8, #0x10]
L0030  bl       FP::op_Equality
L0031  tbz      w0, #0, L0081
L0032  ldr      x8, [x19, #0x30]
L0033  cbz      x8, L0090
L0034  ldr      x0, [x19, #0x60]
L0035  cbz      x0, L0090
L0036  ldr      w1, [x19, #0x14]
L0037  ldr      w20, [x8, #0x3c]
L0038  bl       BuffManger::GetBuffParamValue
L0039  ldr      x8, [x21]
L0040  add      w20, w0, w20
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      w0, w20
L0046  mov      x1, xzr
L0047  bl       FP::op_Implicit
L0048  mov      x20, x0
L0049  mov      w0, #0x64
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  mov      x1, x0
L0053  mov      x0, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Division
L0056  ldr      x8, [x19, #0x60]
L0057  cbz      x8, L0090
L0058  mov      x20, x0
L0059  mov      x0, x8
L0060  mov      x1, xzr
L0061  bl       ActorEntityCmpt::get_Context
L0062  cbz      x0, L0090
L0063  ldr      x0, [x0, #0x20]
L0064  mov      x1, x20
L0065  mov      x2, xzr
L0066  bl       FP::op_Addition
L0067  str      x0, [x19, #0x50]
L0068  b        L0081
L0069  ldr      w9, [x19, #0xa8]
L0070  ldr      x0, [x19, #0x60]
L0071  add      w9, w9, #1
L0072  str      w9, [x19, #0xa8]
L0073  cbz      x0, L0090
L0074  ldr      w1, [x19, #0x14]
L0075  ldr      w20, [x8, #0x3c]
L0076  bl       BuffManger::GetBuffParamValue
L0077  ldr      w8, [x19, #0xa8]
L0078  add      w9, w0, w20
L0079  cmp      w8, w9
L0080  b.ge     L0084
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldp      x21, x20, [sp], #0x20
L0083  ret
L0084  ldr      x0, [x19, #0x60]
L0085  cbz      x0, L0090
L0086  ldr      w1, [x19, #0x14]
L0087  ldp      x19, x30, [sp, #0x10]
L0088  ldp      x21, x20, [sp], #0x20
L0089  b        BuffManger::RmvBuff
L0090  bl       ext_00011

; 99039  BufferItem::OnBeAttack(actorEntity)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdb2]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xdb2]
L0011  ldr      x8, [x19, #0x30]
L0012  cbz      x8, L0081
L0013  ldrb     w9, [x8, #0x38]
L0014  cmp      w9, #9
L0015  b.eq     L0069
L0016  cmp      w9, #0xc
L0017  b.ne     L0081
L0018  adrp     x21, ext_00001
L0019  ldr      x21, [x21, #0x698]
L0020  ldr      x20, [x19, #0x50]
L0021  ldr      x0, [x21]
L0022  ldr      w8, [x0, #0xe0]
L0023  cbnz     w8, L0026
L0024  bl       ext_00016
L0025  ldr      x0, [x21]
L0026  ldr      x8, [x0, #0xb8]
L0027  mov      x0, x20
L0028  mov      x2, xzr
L0029  ldr      x1, [x8, #0x10]
L0030  bl       FP::op_Equality
L0031  tbz      w0, #0, L0081
L0032  ldr      x8, [x19, #0x30]
L0033  cbz      x8, L0090
L0034  ldr      x0, [x19, #0x60]
L0035  cbz      x0, L0090
L0036  ldr      w1, [x19, #0x14]
L0037  ldr      w20, [x8, #0x3c]
L0038  bl       BuffManger::GetBuffParamValue
L0039  ldr      x8, [x21]
L0040  add      w20, w0, w20
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      w0, w20
L0046  mov      x1, xzr
L0047  bl       FP::op_Implicit
L0048  mov      x20, x0
L0049  mov      w0, #0x64
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  mov      x1, x0
L0053  mov      x0, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Division
L0056  ldr      x8, [x19, #0x60]
L0057  cbz      x8, L0090
L0058  mov      x20, x0
L0059  mov      x0, x8
L0060  mov      x1, xzr
L0061  bl       ActorEntityCmpt::get_Context
L0062  cbz      x0, L0090
L0063  ldr      x0, [x0, #0x20]
L0064  mov      x1, x20
L0065  mov      x2, xzr
L0066  bl       FP::op_Addition
L0067  str      x0, [x19, #0x50]
L0068  b        L0081
L0069  ldr      w9, [x19, #0xac]
L0070  ldr      x0, [x19, #0x60]
L0071  add      w9, w9, #1
L0072  str      w9, [x19, #0xac]
L0073  cbz      x0, L0090
L0074  ldr      w1, [x19, #0x14]
L0075  ldr      w20, [x8, #0x3c]
L0076  bl       BuffManger::GetBuffParamValue
L0077  ldr      w8, [x19, #0xac]
L0078  add      w9, w0, w20
L0079  cmp      w8, w9
L0080  b.ge     L0084
L0081  ldp      x19, x30, [sp, #0x10]
L0082  ldp      x21, x20, [sp], #0x20
L0083  ret
L0084  ldr      x0, [x19, #0x60]
L0085  cbz      x0, L0090
L0086  ldr      w1, [x19, #0x14]
L0087  ldp      x19, x30, [sp, #0x10]
L0088  ldp      x21, x20, [sp], #0x20
L0089  b        BuffManger::RmvBuff
L0090  bl       ext_00011

; 99040  BufferItem::CreateCoexistBuffItem(target, caster, fromSkillId)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xdb3]
L0006  mov      w20, w3
L0007  mov      x21, x2
L0008  mov      x22, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0xfa0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0xfa8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xfb0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0x1e8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0x1f0]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x23, #0xdb3]
L0031  str      wzr, [sp, #0x1c]
L0032  ldr      x23, [x19, #0xa0]
L0033  cbnz     x23, L0045
L0034  adrp     x8, ext_00241
L0035  ldr      x8, [x8, #0x1f0]
L0036  adrp     x23, ext_00241
L0037  ldr      x0, [x8]
L0038  ldr      x23, [x23, #0x1e8]
L0039  bl       ext_00004
L0040  ldr      x1, [x23]
L0041  mov      x23, x0
L0042  bl       ext_00055
L0043  str      x23, [x19, #0xa0]
L0044  cbz      x23, L0130
L0045  ldr      w2, [x23, #0x18]
L0046  ldr      w1, [x19, #0x10]
L0047  cmp      w1, w2
L0048  b.eq     L0056
L0049  ldr      x0, [x19, #0x98]
L0050  str      w2, [x19, #0x10]
L0051  cbz      x0, L0056
L0052  ldr      x8, [x0]
L0053  ldp      x9, x3, [x8, #0x1b8]
L0054  blr      x9
L0055  ldr      w2, [x19, #0x10]
L0056  add      w8, w2, #1
L0057  add      x1, sp, #0x1c
L0058  mov      x0, x19
L0059  str      w8, [sp, #0x1c]
L0060  bl       BufferItem::CheckBuffStackNum
L0061  tbz      w0, #0, L0125
L0062  ldr      w8, [sp, #0x1c]
L0063  ldr      w9, [x19, #0x10]
L0064  cmp      w8, w9
L0065  b.le     L0125
L0066  adrp     x8, ext_00184
L0067  ldr      x8, [x8, #0xfa8]
L0068  ldr      x0, [x8]
L0069  bl       ext_00030
L0070  cbz      x0, L0130
L0071  adrp     x8, ext_00184
L0072  ldr      x8, [x8, #0xfa0]
L0073  ldr      x1, [x8]
L0074  bl       ext_00058
L0075  cbz      x0, L0130
L0076  ldr      x8, [x19, #0x90]
L0077  ldr      x6, [x19, #0x28]
L0078  ldr      w4, [x19, #0x14]
L0079  ldr      x3, [x19, #0x60]
L0080  mov      w9, #1
L0081  mov      w7, #1
L0082  mov      x1, x22
L0083  mov      x2, x21
L0084  mov      w5, w20
L0085  mov      x23, x0
L0086  strb     w9, [sp, #8]
L0087  str      x8, [sp]
L0088  bl       BufferItem::Create
L0089  ldr      x0, [x19, #0xa0]
L0090  cbz      x0, L0130
L0091  adrp     x9, ext_00184
L0092  ldr      x9, [x9, #0xfb0]
L0093  ldr      w10, [x0, #0x1c]
L0094  ldr      x8, [x0, #0x10]
L0095  ldr      x9, [x9]
L0096  add      w10, w10, #1
L0097  str      w10, [x0, #0x1c]
L0098  cbz      x8, L0130
L0099  ldrsw    x10, [x0, #0x18]
L0100  ldr      w11, [x8, #0x18]
L0101  cmp      w10, w11
L0102  b.hs     L0108
L0103  add      w9, w10, #1
L0104  add      x8, x8, x10, lsl #3
L0105  str      w9, [x0, #0x18]
L0106  str      x23, [x8, #0x20]
L0107  b        L0113
L0108  ldr      x8, [x9, #0x20]
L0109  mov      x1, x23
L0110  ldr      x8, [x8, #0xc0]
L0111  ldr      x2, [x8, #0x70]
L0112  bl       ext_00075
L0113  ldr      x8, [x19, #0xa0]
L0114  cbz      x8, L0130
L0115  ldr      w2, [x8, #0x18]
L0116  ldr      w1, [x19, #0x10]
L0117  cmp      w1, w2
L0118  b.eq     L0125
L0119  ldr      x0, [x19, #0x98]
L0120  str      w2, [x19, #0x10]
L0121  cbz      x0, L0125
L0122  ldr      x8, [x0]
L0123  ldp      x9, x3, [x8, #0x1b8]
L0124  blr      x9
L0125  ldp      x19, x30, [sp, #0x40]
L0126  ldp      x21, x20, [sp, #0x30]
L0127  ldp      x23, x22, [sp, #0x20]
L0128  add      sp, sp, #0x50
L0129  ret
L0130  bl       ext_00011

; 99041  BufferItem::SetDuringTime()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x30]
L0002  cbz      x8, L0014
L0003  ldrb     w8, [x8, #0x14]
L0004  cbz      w8, L0007
L0005  ldp      x19, x30, [sp], #0x10
L0006  ret
L0007  ldr      x1, [x0, #0x78]
L0008  mov      x19, x0
L0009  bl       BufferItem::CalcDurTime
L0010  mov      x1, x0
L0011  mov      x0, x19
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        BufferItem::SetDurtime
L0014  bl       ext_00011

; 99042  BufferItem::CalcDurTime(caster)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdb4]
L0005  mov      x21, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xdb4]
L0013  ldr      x8, [x19, #0x38]
L0014  cbz      x8, L0067
L0015  adrp     x22, ext_00001
L0016  ldr      x20, [x8, #0x18]
L0017  ldr      x22, [x22, #0x698]
L0018  mov      x0, x21
L0019  mov      x1, xzr
L0020  mov      x2, xzr
L0021  bl       ActorEntity::op_Inequality
L0022  tbz      w0, #0, L0042
L0023  cbz      x21, L0067
L0024  ldr      x8, [x21, #0x188]
L0025  cbz      x8, L0042
L0026  ldr      x0, [x8, #0x40]
L0027  cbz      x0, L0067
L0028  ldr      w1, [x19, #0x14]
L0029  mov      x2, xzr
L0030  bl       BattleGlobalAttrData::GetAddBuffTimeByBuffID
L0031  ldr      x8, [x22]
L0032  mov      x21, x0
L0033  ldr      w9, [x8, #0xe0]
L0034  cbnz     w9, L0037
L0035  mov      x0, x8
L0036  bl       ext_00016
L0037  mov      x0, x20
L0038  mov      x1, x21
L0039  mov      x2, xzr
L0040  bl       FP::op_Addition
L0041  mov      x20, x0
L0042  ldr      x0, [x19, #0x60]
L0043  cbz      x0, L0067
L0044  ldr      x2, [x19, #0x30]
L0045  ldr      w1, [x19, #0x14]
L0046  mov      x3, x20
L0047  bl       BuffManger::ProcessReviseBuffTime
L0048  ldr      x8, [x22]
L0049  mov      x20, x0
L0050  ldr      w9, [x8, #0xe0]
L0051  cbnz     w9, L0055
L0052  mov      x0, x8
L0053  bl       ext_00016
L0054  ldr      x8, [x22]
L0055  ldr      x8, [x8, #0xb8]
L0056  ldr      x1, [x19, #0x90]
L0057  mov      x2, xzr
L0058  ldr      x0, [x8, #0x18]
L0059  bl       FP::op_Subtraction
L0060  mov      x1, x0
L0061  mov      x0, x20
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldp      x21, x20, [sp, #0x10]
L0064  mov      x2, xzr
L0065  ldr      x22, [sp], #0x30
L0066  b        FP::op_Multiply
L0067  bl       ext_00011

; 99043  BufferItem::RefreshDurTimeByReviseBuffTime()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xdb5]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xdb5]
L0013  ldr      x8, [x19, #0x30]
L0014  cbz      x8, L0052
L0015  ldrb     w8, [x8, #0x14]
L0016  cbnz     w8, L0052
L0017  adrp     x24, ext_00001
L0018  ldr      x24, [x24, #0x698]
L0019  ldr      x20, [x19, #0x48]
L0020  ldr      x0, [x24]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x24]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  ldr      x1, [x8, #0x10]
L0029  bl       FP::op_Equality
L0030  tbnz     w0, #0, L0052
L0031  ldr      x1, [x19, #0x78]
L0032  mov      x0, x19
L0033  bl       BufferItem::CalcDurTime
L0034  ldr      x8, [x24]
L0035  ldr      x21, [x19, #0x58]
L0036  mov      x20, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  mov      x0, x20
L0042  mov      x1, x21
L0043  mov      x2, xzr
L0044  bl       FP::op_Subtraction
L0045  ldr      x8, [x24]
L0046  mov      x2, xzr
L0047  mov      x21, x0
L0048  ldr      x8, [x8, #0xb8]
L0049  ldr      x1, [x8, #0x30]
L0050  bl       FP::op_Equality
L0051  tbz      w0, #0, L0057
L0052  ldp      x19, x30, [sp, #0x30]
L0053  ldp      x21, x20, [sp, #0x20]
L0054  ldp      x23, x22, [sp, #0x10]
L0055  ldr      x24, [sp], #0x40
L0056  ret
L0057  ldr      x0, [x19, #0x60]
L0058  cbz      x0, L0097
L0059  ldr      x22, [x19, #0x48]
L0060  mov      x1, xzr
L0061  bl       ActorEntityCmpt::get_Context
L0062  cbz      x0, L0097
L0063  ldr      x8, [x24]
L0064  ldr      x23, [x0, #0x20]
L0065  ldr      w9, [x8, #0xe0]
L0066  cbnz     w9, L0069
L0067  mov      x0, x8
L0068  bl       ext_00016
L0069  mov      x0, x22
L0070  mov      x1, x23
L0071  mov      x2, xzr
L0072  bl       FP::op_Subtraction
L0073  mov      x1, x21
L0074  mov      x2, xzr
L0075  bl       FP::op_Addition
L0076  str      x20, [x19, #0x58]
L0077  ldr      x8, [x24]
L0078  mov      x2, xzr
L0079  mov      x20, x0
L0080  ldr      x8, [x8, #0xb8]
L0081  ldr      x1, [x8, #0x30]
L0082  bl       FP::op_LessThanOrEqual
L0083  tbz      w0, #0, L0090
L0084  mov      x0, x19
L0085  ldp      x19, x30, [sp, #0x30]
L0086  ldp      x21, x20, [sp, #0x20]
L0087  ldp      x23, x22, [sp, #0x10]
L0088  ldr      x24, [sp], #0x40
L0089  b        BufferItem::MarkToFree
L0090  str      x20, [x19, #0xb0]
L0091  mov      x0, x19
L0092  ldp      x19, x30, [sp, #0x30]
L0093  ldp      x21, x20, [sp, #0x20]
L0094  ldp      x23, x22, [sp, #0x10]
L0095  ldr      x24, [sp], #0x40
L0096  b        BufferItem::StartDurTimer
L0097  bl       ext_00011

; 99044  BufferItem::RemoveCoexistBufferItem(removeCount)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xdb6]
L0006  mov      w20, w1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x190]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0xfa8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00241
L0016  ldr      x0, [x0, #0x1f8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x10]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x21, #0xdb6]
L0026  ldr      x0, [x19, #0xa0]
L0027  cbz      x0, L0077
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w8, #1
L0030  b.lt     L0077
L0031  cmp      w8, w20
L0032  b.le     L0077
L0033  adrp     x22, ext_00241
L0034  adrp     x23, ext_00241
L0035  adrp     x24, ext_00184
L0036  adrp     x25, ext_00241
L0037  ldr      x22, [x22, #0x10]
L0038  ldr      x23, [x23, #0x1f8]
L0039  ldr      x24, [x24, #0xfa8]
L0040  ldr      x25, [x25, #0x190]
L0041  sub      w20, w20, #1
L0042  tbnz     w20, #0x1f, L0063
L0043  ldr      x2, [x22]
L0044  mov      w1, w20
L0045  bl       ext_00039
L0046  ldr      x8, [x19, #0xa0]
L0047  cbz      x8, L0062
L0048  ldr      x2, [x23]
L0049  mov      x21, x0
L0050  mov      x0, x8
L0051  mov      x1, x21
L0052  bl       ext_00115
L0053  ldr      x0, [x24]
L0054  bl       ext_00030
L0055  cbz      x0, L0062
L0056  ldr      x2, [x25]
L0057  mov      x1, x21
L0058  bl       ext_00065
L0059  ldr      x0, [x19, #0xa0]
L0060  sub      w20, w20, #1
L0061  cbnz     x0, L0042
L0062  bl       ext_00011
L0063  ldr      w2, [x0, #0x18]
L0064  ldr      w1, [x19, #0x10]
L0065  cmp      w1, w2
L0066  b.eq     L0077
L0067  ldr      x0, [x19, #0x98]
L0068  str      w2, [x19, #0x10]
L0069  cbz      x0, L0077
L0070  ldr      x8, [x0]
L0071  ldp      x19, x30, [sp, #0x30]
L0072  ldp      x21, x20, [sp, #0x20]
L0073  ldp      x23, x22, [sp, #0x10]
L0074  ldp      x4, x3, [x8, #0x1b8]
L0075  ldp      x25, x24, [sp], #0x40
L0076  br       x4
L0077  ldp      x19, x30, [sp, #0x30]
L0078  ldp      x21, x20, [sp, #0x20]
L0079  ldp      x23, x22, [sp, #0x10]
L0080  ldp      x25, x24, [sp], #0x40
L0081  ret

; 99045  BufferItem::RemoveCoexistBufferItem(item)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xdb7]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0021
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x190]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00184
L0011  ldr      x0, [x0, #0xfa8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0x1f8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00241
L0017  ldr      x0, [x0, #8]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xdb7]
L0021  ldr      x0, [x20, #0xa0]
L0022  cbz      x0, L0039
L0023  adrp     x8, ext_00241
L0024  ldr      x8, [x8, #0x1f8]
L0025  mov      x1, x19
L0026  ldr      x2, [x8]
L0027  bl       ext_00115
L0028  ldr      x8, [x20, #0xa0]
L0029  cbz      x8, L0065
L0030  ldr      w2, [x8, #0x18]
L0031  ldr      w1, [x20, #0x10]
L0032  cmp      w1, w2
L0033  b.eq     L0048
L0034  ldr      x0, [x20, #0x98]
L0035  str      w2, [x20, #0x10]
L0036  cbz      x0, L0048
L0037  ldr      x8, [x0]
L0038  b        L0046
L0039  ldr      w1, [x20, #0x10]
L0040  cbz      w1, L0048
L0041  ldr      x0, [x20, #0x98]
L0042  str      wzr, [x20, #0x10]
L0043  cbz      x0, L0048
L0044  ldr      x8, [x0]
L0045  mov      w2, wzr
L0046  ldp      x9, x3, [x8, #0x1b8]
L0047  blr      x9
L0048  cbz      x19, L0065
L0049  ldr      x0, [x20, #0x80]
L0050  ldr      w1, [x19, #0x14]
L0051  adrp     x20, ext_00184
L0052  ldr      x20, [x20, #0xfa8]
L0053  mov      x2, xzr
L0054  bl       ActorEntityEventHelper::SendActorBuffStackNumChangeEvent
L0055  ldr      x0, [x20]
L0056  bl       ext_00030
L0057  cbz      x0, L0065
L0058  adrp     x8, ext_00241
L0059  ldr      x8, [x8, #0x190]
L0060  mov      x1, x19
L0061  ldp      x19, x30, [sp, #0x10]
L0062  ldr      x2, [x8]
L0063  ldp      x21, x20, [sp], #0x20
L0064  b        ext_00065
L0065  bl       ext_00011

; 99046  BufferItem::Destroy()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  ldrb     w8, [x20, #0xdb8]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0034
L0008  adrp     x0, ext_00241
L0009  ldr      x0, [x0, #0x200]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0x190]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x1a8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0xfa8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0x198]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0x10]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x20, #0xdb8]
L0034  mov      x0, x19
L0035  bl       BufferItem::RemoveEvent
L0036  ldr      x8, [x19, #0x68]
L0037  cbz      x8, L0048
L0038  adrp     x8, ext_00241
L0039  ldr      x8, [x8, #0x1a8]
L0040  ldr      x0, [x8]
L0041  bl       ext_00030
L0042  cbz      x0, L0094
L0043  adrp     x8, ext_00241
L0044  ldr      x8, [x8, #0x200]
L0045  ldr      x1, [x19, #0x68]
L0046  ldr      x2, [x8]
L0047  bl       ext_00065
L0048  adrp     x22, ext_00001
L0049  ldr      x22, [x22, #0x698]
L0050  str      xzr, [x19, #0x68]
L0051  ldr      x0, [x22]
L0052  ldr      w8, [x0, #0xe0]
L0053  cbnz     w8, L0055
L0054  bl       ext_00016
L0055  mov      w0, wzr
L0056  mov      x1, xzr
L0057  bl       FP::op_Implicit
L0058  ldr      x8, [x19, #0x98]
L0059  str      x0, [x19, #0x58]
L0060  cbz      x8, L0065
L0061  mov      x0, x8
L0062  mov      x1, xzr
L0063  bl       BuffBaseFunc::Destroy
L0064  str      xzr, [x19, #0x98]
L0065  ldr      x8, [x19, #0xa0]
L0066  cbz      x8, L0104
L0067  adrp     x23, ext_00184
L0068  adrp     x24, ext_00241
L0069  adrp     x25, ext_00241
L0070  ldr      x23, [x23, #0xfa8]
L0071  ldr      x24, [x24, #0x10]
L0072  ldr      x25, [x25, #0x190]
L0073  mov      w20, wzr
L0074  ldr      w2, [x8, #0x18]
L0075  cmp      w20, w2
L0076  b.ge     L0095
L0077  ldr      x0, [x23]
L0078  bl       ext_00030
L0079  ldr      x8, [x19, #0xa0]
L0080  cbz      x8, L0094
L0081  ldr      x2, [x24]
L0082  mov      x21, x0
L0083  mov      x0, x8
L0084  mov      w1, w20
L0085  bl       ext_00039
L0086  cbz      x21, L0094
L0087  ldr      x2, [x25]
L0088  mov      x1, x0
L0089  mov      x0, x21
L0090  bl       ext_00065
L0091  ldr      x8, [x19, #0xa0]
L0092  add      w20, w20, #1
L0093  cbnz     x8, L0074
L0094  bl       ext_00011
L0095  ldr      w9, [x8, #0x1c]
L0096  cmp      w2, #1
L0097  add      w9, w9, #1
L0098  stp      wzr, w9, [x8, #0x18]
L0099  b.lt     L0104
L0100  ldr      x0, [x8, #0x10]
L0101  mov      w1, wzr
L0102  mov      x3, xzr
L0103  bl       ext_00059
L0104  str      xzr, [x19, #0x60]
L0105  stp      xzr, xzr, [x19, #0x30]
L0106  ldr      x0, [x22]
L0107  ldr      w8, [x0, #0xe0]
L0108  cbnz     w8, L0111
L0109  bl       ext_00016
L0110  ldr      x0, [x22]
L0111  ldr      x8, [x0, #0xb8]
L0112  movi     v0.2d, #0000000000000000
L0113  ldr      x8, [x8, #0x30]
L0114  str      d0, [x19, #0xa8]
L0115  stur     d0, [x19, #0x1c]
L0116  str      xzr, [x19, #0x28]
L0117  str      wzr, [x19, #0x40]
L0118  str      xzr, [x19, #0x10]
L0119  strb     wzr, [x19, #0x18]
L0120  str      x8, [x19, #0x70]
L0121  ldr      x8, [x0, #0xb8]
L0122  ldr      x8, [x8, #0x10]
L0123  str      x8, [x19, #0x48]
L0124  ldr      x8, [x0, #0xb8]
L0125  ldr      x8, [x8, #0x10]
L0126  stp      xzr, xzr, [x19, #0x78]
L0127  strb     wzr, [x19, #0x88]
L0128  str      x8, [x19, #0x50]
L0129  ldr      x8, [x0, #0xb8]
L0130  ldr      x8, [x8, #0x30]
L0131  str      x8, [x19, #0x90]
L0132  ldr      x8, [x0, #0xb8]
L0133  ldr      x8, [x8, #0x30]
L0134  str      x8, [x19, #0xb0]
L0135  ldr      x8, [x0, #0xb8]
L0136  ldr      x8, [x8, #0x30]
L0137  strh     wzr, [x19, #0xc0]
L0138  str      x8, [x19, #0xb8]
L0139  ldp      x19, x30, [sp, #0x30]
L0140  ldp      x21, x20, [sp, #0x20]
L0141  ldp      x23, x22, [sp, #0x10]
L0142  ldp      x25, x24, [sp], #0x40
L0143  ret

; 99047  BufferItem::AddDurTime(addTime)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x21, #0xdb9]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xdb9]
L0015  ldr      x0, [x23]
L0016  ldr      x21, [x19, #0x48]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0021
L0019  bl       ext_00016
L0020  ldr      x0, [x23]
L0021  ldr      x8, [x0, #0xb8]
L0022  mov      x0, x21
L0023  mov      x2, xzr
L0024  ldr      x1, [x8, #0x10]
L0025  bl       FP::op_Inequality
L0026  tbz      w0, #0, L0065
L0027  ldr      x0, [x19, #0x60]
L0028  cbz      x0, L0069
L0029  ldr      x21, [x19, #0x48]
L0030  mov      x1, xzr
L0031  bl       ActorEntityCmpt::get_Context
L0032  cbz      x0, L0069
L0033  ldr      x8, [x23]
L0034  ldr      x22, [x0, #0x20]
L0035  ldr      w9, [x8, #0xe0]
L0036  cbnz     w9, L0039
L0037  mov      x0, x8
L0038  bl       ext_00016
L0039  mov      x0, x21
L0040  mov      x1, x22
L0041  mov      x2, xzr
L0042  bl       FP::op_Subtraction
L0043  ldr      x8, [x23]
L0044  ldr      x1, [x19, #0x90]
L0045  mov      x21, x0
L0046  mov      x2, xzr
L0047  ldr      x8, [x8, #0xb8]
L0048  ldr      x8, [x8, #0x18]
L0049  mov      x0, x8
L0050  bl       FP::op_Subtraction
L0051  mov      x1, x0
L0052  mov      x0, x20
L0053  mov      x2, xzr
L0054  bl       FP::op_Multiply
L0055  mov      x1, x0
L0056  mov      x0, x21
L0057  mov      x2, xzr
L0058  bl       FP::op_Addition
L0059  mov      x1, x0
L0060  mov      x0, x19
L0061  ldp      x19, x30, [sp, #0x20]
L0062  ldp      x21, x20, [sp, #0x10]
L0063  ldp      x23, x22, [sp], #0x30
L0064  b        BufferItem::SetDurtime
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldp      x23, x22, [sp], #0x30
L0068  ret
L0069  bl       ext_00011

; 99048  BufferItem::ReplaceAdd(needRefreshAttr, stackNum, caster, fromSkillId, stackAddNum)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xdba]
L0007  mov      w25, w5
L0008  mov      w22, w4
L0009  mov      x21, x3
L0010  mov      w26, w2
L0011  mov      x23, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0022
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x9c8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0xdba]
L0022  str      wzr, [sp, #0xc]
L0023  strb     wzr, [x23]
L0024  ldr      x8, [x19, #0x30]
L0025  cbz      x8, L0218
L0026  ldrb     w20, [x8, #0x15]
L0027  cmp      w20, #4
L0028  b.eq     L0078
L0029  cmp      w20, #2
L0030  b.eq     L0036
L0031  cbnz     w20, L0086
L0032  mov      x0, x19
L0033  mov      x1, x21
L0034  bl       BufferItem::CalcDurTime
L0035  b        L0074
L0036  adrp     x24, ext_00001
L0037  ldr      x24, [x24, #0x698]
L0038  ldr      x23, [x19, #0x48]
L0039  ldr      x0, [x24]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0044
L0042  bl       ext_00016
L0043  ldr      x0, [x24]
L0044  ldr      x8, [x0, #0xb8]
L0045  mov      x0, x23
L0046  mov      x2, xzr
L0047  ldr      x1, [x8, #0x10]
L0048  bl       FP::op_Inequality
L0049  tbz      w0, #0, L0132
L0050  ldr      x0, [x19, #0x60]
L0051  cbz      x0, L0218
L0052  ldr      x23, [x19, #0x48]
L0053  mov      x1, xzr
L0054  bl       ActorEntityCmpt::get_Context
L0055  cbz      x0, L0218
L0056  ldr      x8, [x24]
L0057  ldr      x24, [x0, #0x20]
L0058  ldr      w9, [x8, #0xe0]
L0059  cbnz     w9, L0062
L0060  mov      x0, x8
L0061  bl       ext_00016
L0062  mov      x0, x23
L0063  mov      x1, x24
L0064  mov      x2, xzr
L0065  bl       FP::op_Subtraction
L0066  mov      x23, x0
L0067  mov      x0, x19
L0068  mov      x1, x21
L0069  bl       BufferItem::CalcDurTime
L0070  mov      x1, x0
L0071  mov      x0, x23
L0072  mov      x2, xzr
L0073  bl       FP::op_Addition
L0074  mov      x1, x0
L0075  mov      x0, x19
L0076  bl       BufferItem::SetDurtime
L0077  b        L0132
L0078  mov      x0, x19
L0079  bl       BufferItem::SetDuringTime
L0080  ldr      x1, [x19, #0x80]
L0081  mov      x0, x19
L0082  mov      x2, x21
L0083  mov      w3, w22
L0084  bl       BufferItem::CreateCoexistBuffItem
L0085  b        L0212
L0086  ldr      w24, [x19, #0x10]
L0087  cmp      w26, #0
L0088  b.le     L0094
L0089  cmp      w25, #1
L0090  b.lt     L0105
L0091  add      w8, w24, w25
L0092  str      w8, [sp, #0xc]
L0093  b        L0106
L0094  ldr      x0, [x19, #0x98]
L0095  add      w25, w24, #1
L0096  str      w25, [x19, #0x10]
L0097  cbz      x0, L0103
L0098  ldr      x8, [x0]
L0099  mov      w1, w24
L0100  mov      w2, w25
L0101  ldp      x9, x3, [x8, #0x1b8]
L0102  blr      x9
L0103  str      w25, [sp, #0xc]
L0104  b        L0106
L0105  str      w26, [sp, #0xc]
L0106  add      x1, sp, #0xc
L0107  mov      x0, x19
L0108  bl       BufferItem::CheckBuffStackNum
L0109  tbz      w0, #0, L0120
L0110  ldr      w2, [sp, #0xc]
L0111  ldr      w1, [x19, #0x10]
L0112  cmp      w1, w2
L0113  b.eq     L0120
L0114  ldr      x0, [x19, #0x98]
L0115  str      w2, [x19, #0x10]
L0116  cbz      x0, L0120
L0117  ldr      x8, [x0]
L0118  ldp      x9, x3, [x8, #0x1b8]
L0119  blr      x9
L0120  ldr      w8, [x19, #0x10]
L0121  mov      x0, x19
L0122  mov      x1, x21
L0123  cmp      w24, w8
L0124  cset     w8, ne
L0125  strb     w8, [x23]
L0126  bl       BufferItem::CalcDurTime
L0127  mov      x1, x0
L0128  mov      x0, x19
L0129  bl       BufferItem::SetDurtime
L0130  mov      x0, x19
L0131  bl       BufferItem::OnStackChanged
L0132  ldr      x1, [x19, #0x78]
L0133  mov      x0, x21
L0134  mov      x2, xzr
L0135  bl       ActorEntity::op_Inequality
L0136  tbz      w0, #0, L0194
L0137  adrp     x8, ext_00001
L0138  ldr      x8, [x8, #0x9c8]
L0139  ldr      x9, [x19, #0x78]
L0140  ldr      x8, [x8]
L0141  cbz      x9, L0147
L0142  ldr      x10, [x9]
L0143  ldrb     w11, [x8, #0x130]
L0144  ldrb     w12, [x10, #0x130]
L0145  cmp      w12, w11
L0146  b.hs     L0150
L0147  mov      x23, xzr
L0148  cbnz     x21, L0156
L0149  b        L0161
L0150  ldr      x10, [x10, #0xc8]
L0151  add      x10, x10, x11, lsl #3
L0152  ldur     x10, [x10, #-8]
L0153  cmp      x10, x8
L0154  csel     x23, x9, xzr, eq
L0155  cbz      x21, L0161
L0156  ldr      x9, [x21]
L0157  ldrb     w10, [x8, #0x130]
L0158  ldrb     w11, [x9, #0x130]
L0159  cmp      w11, w10
L0160  b.hs     L0163
L0161  mov      x24, xzr
L0162  b        L0168
L0163  ldr      x9, [x9, #0xc8]
L0164  add      x9, x9, x10, lsl #3
L0165  ldur     x9, [x9, #-8]
L0166  cmp      x9, x8
L0167  csel     x24, x21, xzr, eq
L0168  mov      x0, x23
L0169  mov      x1, xzr
L0170  mov      x2, xzr
L0171  bl       ActorEntity::op_Inequality
L0172  tbz      w0, #0, L0193
L0173  mov      x0, x24
L0174  mov      x1, xzr
L0175  mov      x2, xzr
L0176  bl       ActorEntity::op_Inequality
L0177  tbz      w0, #0, L0193
L0178  cbz      x24, L0218
L0179  cbz      x23, L0218
L0180  ldr      w8, [x24, #0x29c]
L0181  ldr      w9, [x23, #0x29c]
L0182  cmp      w8, w9
L0183  b.le     L0193
L0184  ldr      x8, [x19, #0x98]
L0185  cbz      x8, L0187
L0186  str      x21, [x8, #0x28]
L0187  ldr      x0, [x19, #0x68]
L0188  cbz      x0, L0193
L0189  mov      x1, x21
L0190  mov      w2, w22
L0191  mov      x3, xzr
L0192  bl       BuffDot::Replace
L0193  str      x21, [x19, #0x78]
L0194  ldr      x8, [x19, #0x38]
L0195  cbz      x8, L0206
L0196  ldr      x8, [x8, #0x30]
L0197  cbz      x8, L0218
L0198  ldrb     w8, [x8, #0x18]
L0199  cbz      w8, L0206
L0200  ldr      x0, [x19, #0x68]
L0201  cbz      x0, L0206
L0202  mov      w1, #1
L0203  mov      w2, wzr
L0204  mov      x3, xzr
L0205  bl       BuffDot::Dot
L0206  ldr      x0, [x19, #0x98]
L0207  cbz      x0, L0212
L0208  ldr      x8, [x0]
L0209  mov      w1, w20
L0210  ldp      x9, x2, [x8, #0x1c8]
L0211  blr      x9
L0212  ldp      x19, x30, [sp, #0x40]
L0213  ldp      x21, x20, [sp, #0x30]
L0214  ldp      x23, x22, [sp, #0x20]
L0215  ldp      x25, x24, [sp, #0x10]
L0216  ldr      x26, [sp], #0x50
L0217  ret
L0218  bl       ext_00011

; 99049  BufferItem::get_StackMaxNum()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdbb]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xe98]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xdbb]
L0015  str      xzr, [sp, #8]
L0016  str      wzr, [sp, #0x1c]
L0017  ldr      x9, [x19, #0x60]
L0018  cbz      x9, L0059
L0019  ldr      x8, [x19, #0x30]
L0020  cbz      x8, L0059
L0021  ldr      x0, [x9, #0x70]
L0022  cbz      x0, L0059
L0023  adrp     x9, ext_00023
L0024  ldr      x9, [x9, #0xe98]
L0025  ldr      w1, [x8, #0x10]
L0026  add      x2, sp, #0x1c
L0027  ldr      x3, [x9]
L0028  bl       ext_00257
L0029  ldr      x8, [x19, #0x30]
L0030  cbz      x8, L0059
L0031  ldr      x9, [x19, #0x78]
L0032  cbz      x9, L0059
L0033  ldr      x9, [x9, #0x188]
L0034  cbz      x9, L0059
L0035  ldr      x0, [x9, #0x40]
L0036  cbz      x0, L0059
L0037  ldr      w1, [x8, #0x10]
L0038  adrp     x20, ext_00001
L0039  ldr      w19, [x8, #0x18]
L0040  ldr      x20, [x20, #0x698]
L0041  mov      x2, xzr
L0042  bl       BattleGlobalAttrData::GetAddBuffStackNum
L0043  ldr      x8, [x20]
L0044  str      x0, [sp, #8]
L0045  ldr      w9, [x8, #0xe0]
L0046  cbnz     w9, L0049
L0047  mov      x0, x8
L0048  bl       ext_00016
L0049  add      x0, sp, #8
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  ldr      w8, [sp, #0x1c]
L0053  add      w9, w0, w19
L0054  ldp      x19, x30, [sp, #0x20]
L0055  ldr      x20, [sp, #0x10]
L0056  add      w0, w9, w8
L0057  add      sp, sp, #0x30
L0058  ret
L0059  bl       ext_00011

; 99050  BufferItem::CheckBuffStackNum(newStackNum)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x30]
L0003  cbz      x8, L0026
L0004  ldr      w8, [x8, #0x18]
L0005  cmp      w8, #1
L0006  b.lt     L0026
L0007  mov      x20, x0
L0008  mov      x19, x1
L0009  bl       BufferItem::get_StackMaxNum
L0010  ldr      w1, [x20, #0x10]
L0011  mov      w2, w0
L0012  cmp      w0, w1
L0013  b.ge     L0022
L0014  ldr      x0, [x20, #0x98]
L0015  str      w2, [x20, #0x10]
L0016  cbz      x0, L0027
L0017  ldr      x8, [x0]
L0018  ldp      x9, x3, [x8, #0x1b8]
L0019  blr      x9
L0020  mov      w0, wzr
L0021  b        L0027
L0022  ldr      w8, [x19]
L0023  cmp      w8, w2
L0024  b.le     L0026
L0025  str      w2, [x19]
L0026  mov      w0, #1
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldr      x20, [sp], #0x20
L0029  ret

; 99051  BufferItem::OnStackChanged()
L0000  sub      sp, sp, #0x30
L0001  str      x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdbc]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0027
L0007  adrp     x0, ext_00017
L0008  ldr      x0, [x0, #0x958]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xed0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00017
L0014  ldr      x0, [x0, #0x980]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xed8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xee0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00017
L0023  ldr      x0, [x0, #0x960]
L0024  bl       ext_00002
L0025  mov      w8, #1
L0026  strb     w8, [x20, #0xdbc]
L0027  ldr      x0, [x19, #0x28]
L0028  cbz      x0, L0080
L0029  ldr      w1, [x19, #0x10]
L0030  mov      x2, xzr
L0031  bl       BuffConfigClient::FindAttr
L0032  str      x0, [x19, #0x38]
L0033  cbz      x0, L0040
L0034  ldr      x8, [x19, #0x98]
L0035  cbz      x8, L0040
L0036  ldr      x1, [x0, #0x40]
L0037  mov      x0, x8
L0038  mov      x2, xzr
L0039  bl       BuffBaseFunc::UpdateAttrOnStackChanged
L0040  ldr      x8, [x19, #0x30]
L0041  cbz      x8, L0065
L0042  adrp     x9, ext_00191
L0043  ldr      x9, [x9, #0xed8]
L0044  ldrb     w1, [x8, #0x15]
L0045  add      x0, sp, #0x1c
L0046  strh     wzr, [sp, #0x1c]
L0047  ldr      x2, [x9]
L0048  bl       ext_00256
L0049  ldrh     w8, [sp, #0x1c]
L0050  tst      w8, #0xff
L0051  b.eq     L0065
L0052  adrp     x9, ext_00017
L0053  ldr      x9, [x9, #0x980]
L0054  lsr      w1, w8, #8
L0055  add      x0, sp, #8
L0056  str      xzr, [sp, #8]
L0057  ldr      x2, [x9]
L0058  bl       ext_00227
L0059  ldr      x8, [sp, #8]
L0060  lsr      x9, x8, #0x20
L0061  cmp      x9, #4
L0062  b.ne     L0065
L0063  tst      w8, #0xff
L0064  b.ne     L0072
L0065  ldr      x0, [x19, #0x68]
L0066  cbz      x0, L0072
L0067  ldr      x8, [x19, #0x38]
L0068  cbz      x8, L0080
L0069  ldr      x1, [x8, #0x28]
L0070  mov      x2, xzr
L0071  bl       BuffDot::UpdateDamage
L0072  ldr      x0, [x19, #0x80]
L0073  ldr      w1, [x19, #0x14]
L0074  mov      x2, xzr
L0075  bl       ActorEntityEventHelper::SendActorBuffStackNumChangeEvent
L0076  ldp      x19, x30, [sp, #0x20]
L0077  ldr      x20, [sp, #0x10]
L0078  add      sp, sp, #0x30
L0079  ret
L0080  bl       ext_00011

; 99052  BufferItem::TriggerAllRemainDot(jumpTextId)
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0xdbd]
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0038
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x950]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xa50]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00241
L0019  ldr      x0, [x0, #8]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00241
L0022  ldr      x0, [x0, #0x10]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00184
L0025  ldr      x0, [x0, #0x9a8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x9b0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x9b8]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0x7b0]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x21, #0xdbd]
L0038  ldr      x0, [x20, #0x78]
L0039  mov      x1, xzr
L0040  mov      x2, xzr
L0041  bl       ActorEntity::op_Equality
L0042  tbnz     w0, #0, L0054
L0043  ldr      x0, [x20, #0x78]
L0044  cbz      x0, L0305
L0045  mov      x1, xzr
L0046  bl       ActorEntity::get_IsDied
L0047  tbnz     w0, #0, L0054
L0048  ldr      x8, [x20, #0x30]
L0049  cbz      x8, L0054
L0050  ldr      x0, [x20, #0x80]
L0051  mov      x1, xzr
L0052  bl       ActorEntityHelper::IsDied
L0053  tbz      w0, #0, L0062
L0054  ldp      x29, x30, [sp, #0x70]
L0055  ldp      x20, x19, [sp, #0x60]
L0056  ldp      x22, x21, [sp, #0x50]
L0057  ldp      x24, x23, [sp, #0x40]
L0058  ldp      x26, x25, [sp, #0x30]
L0059  ldp      x28, x27, [sp, #0x20]
L0060  add      sp, sp, #0x80
L0061  ret
L0062  ldr      x8, [x20, #0x30]
L0063  cbz      x8, L0305
L0064  ldrb     w8, [x8, #0x15]
L0065  cmp      w8, #4
L0066  b.ne     L0095
L0067  ldr      x8, [x20, #0xa0]
L0068  cbz      x8, L0054
L0069  ldr      w8, [x8, #0x18]
L0070  cmp      w8, #1
L0071  b.lt     L0054
L0072  adrp     x8, ext_00184
L0073  ldr      x8, [x8, #0x950]
L0074  ldr      x0, [x8]
L0075  bl       ext_00004
L0076  mov      x1, xzr
L0077  mov      x21, x0
L0078  bl       DamageInfo::.ctor
L0079  cbz      x21, L0305
L0080  mov      w8, #1
L0081  strb     w8, [x21, #0x89]
L0082  ldr      w8, [x20, #0x14]
L0083  adrp     x25, ext_00184
L0084  str      w8, [x21, #0xa4]
L0085  ldr      x8, [x20, #0x78]
L0086  ldr      x25, [x25, #0x9b0]
L0087  cbz      x8, L0109
L0088  ldr      w1, [x8, #0x58]
L0089  ldr      x2, [x25]
L0090  add      x0, sp, #0x18
L0091  str      xzr, [sp, #0x18]
L0092  bl       ext_00192
L0093  ldr      x23, [sp, #0x18]
L0094  b        L0110
L0095  ldr      x0, [x20, #0x68]
L0096  cbz      x0, L0054
L0097  mov      w3, w19
L0098  ldp      x29, x30, [sp, #0x70]
L0099  ldp      x20, x19, [sp, #0x60]
L0100  ldp      x22, x21, [sp, #0x50]
L0101  ldp      x24, x23, [sp, #0x40]
L0102  ldp      x26, x25, [sp, #0x30]
L0103  ldp      x28, x27, [sp, #0x20]
L0104  mov      w1, wzr
L0105  mov      x2, xzr
L0106  mov      x4, xzr
L0107  add      sp, sp, #0x80
L0108  b        BuffDot::TriggerAllRemainDot
L0109  mov      x23, xzr
L0110  adrp     x22, ext_00001
L0111  ldr      x8, [x20, #0x80]
L0112  ldr      x22, [x22, #0x7b0]
L0113  lsr      x24, x23, #0x20
L0114  cbz      x8, L0121
L0115  ldr      w1, [x8, #0x58]
L0116  ldr      x2, [x25]
L0117  add      x0, sp, #0x18
L0118  str      xzr, [sp, #0x18]
L0119  bl       ext_00192
L0120  ldr      x8, [sp, #0x18]
L0121  tst      w8, #0xff
L0122  lsr      x8, x8, #0x20
L0123  cset     w10, ne
L0124  tst      w23, #0xff
L0125  cset     w11, eq
L0126  cmp      w24, w8
L0127  cset     w8, eq
L0128  eor      w10, w11, w10
L0129  mov      w9, #4
L0130  and      w8, w8, w10
L0131  strb     w8, [x21, #0x88]
L0132  str      w9, [x21, #0x8c]
L0133  ldr      x0, [x22]
L0134  bl       ext_00004
L0135  mov      x1, xzr
L0136  str      x0, [sp, #8]
L0137  bl       SkillImpactData::.ctor
L0138  ldr      x0, [x22]
L0139  bl       ext_00004
L0140  mov      x1, xzr
L0141  str      x0, [sp, #0x10]
L0142  bl       SkillImpactData::.ctor
L0143  ldr      x0, [x20, #0xa0]
L0144  cbz      x0, L0305
L0145  adrp     x23, ext_00241
L0146  ldr      x23, [x23, #0x10]
L0147  mov      w24, wzr
L0148  ldr      w8, [x0, #0x18]
L0149  ldr      x2, [x23]
L0150  cmp      w24, w8
L0151  b.ge     L0231
L0152  mov      w1, w24
L0153  bl       ext_00039
L0154  cbz      x0, L0305
L0155  mov      x25, x0
L0156  ldr      x0, [x0, #0x68]
L0157  cbz      x0, L0227
L0158  mov      w1, #1
L0159  mov      x2, x25
L0160  mov      w3, wzr
L0161  mov      x4, xzr
L0162  bl       BuffDot::TriggerAllRemainDot
L0163  ldr      x8, [x25, #0x68]
L0164  cbz      x8, L0305
L0165  ldr      x22, [x8, #0x48]
L0166  cbz      x22, L0305
L0167  adrp     x8, ext_00001
L0168  ldr      x8, [x8, #0xa50]
L0169  ldp      x29, x28, [x21, #0x68]
L0170  ldp      x27, x26, [x22, #0x68]
L0171  ldr      x0, [x8]
L0172  ldr      w8, [x0, #0xe0]
L0173  cbnz     w8, L0175
L0174  bl       ext_00016
L0175  mov      x0, x29
L0176  mov      x1, x28
L0177  mov      x2, x27
L0178  mov      x3, x26
L0179  mov      x4, xzr
L0180  bl       Int128::op_Addition
L0181  stp      x0, x1, [x21, #0x68]
L0182  ldp      x26, x27, [x22, #0x68]
L0183  mov      w0, wzr
L0184  mov      x1, xzr
L0185  bl       Int128::op_Implicit
L0186  mov      x2, x0
L0187  mov      x3, x1
L0188  mov      x0, x26
L0189  mov      x1, x27
L0190  mov      x4, xzr
L0191  bl       Int128::op_Inequality
L0192  tbz      w0, #0, L0197
L0193  ldr      x8, [x25, #0x68]
L0194  cbz      x8, L0305
L0195  ldr      x8, [x8, #0x50]
L0196  str      x8, [sp, #8]
L0197  adrp     x8, ext_00001
L0198  ldr      x8, [x8, #0xa50]
L0199  ldp      x29, x28, [x21, #0x10]
L0200  ldp      x27, x26, [x22, #0x10]
L0201  ldr      x0, [x8]
L0202  ldr      w8, [x0, #0xe0]
L0203  cbnz     w8, L0205
L0204  bl       ext_00016
L0205  mov      x0, x29
L0206  mov      x1, x28
L0207  mov      x2, x27
L0208  mov      x3, x26
L0209  mov      x4, xzr
L0210  bl       Int128::op_Addition
L0211  stp      x0, x1, [x21, #0x10]
L0212  ldp      x26, x27, [x22, #0x10]
L0213  mov      w0, wzr
L0214  mov      x1, xzr
L0215  bl       Int128::op_Implicit
L0216  mov      x2, x0
L0217  mov      x3, x1
L0218  mov      x0, x26
L0219  mov      x1, x27
L0220  mov      x4, xzr
L0221  bl       Int128::op_Inequality
L0222  tbz      w0, #0, L0227
L0223  ldr      x8, [x25, #0x68]
L0224  cbz      x8, L0305
L0225  ldr      x8, [x8, #0x50]
L0226  str      x8, [sp, #0x10]
L0227  ldr      x0, [x20, #0xa0]
L0228  add      w24, w24, #1
L0229  cbnz     x0, L0148
L0230  b        L0305
L0231  mov      w1, wzr
L0232  bl       ext_00039
L0233  cbz      x0, L0305
L0234  ldr      x8, [x0, #0x68]
L0235  cbz      x8, L0246
L0236  ldr      x0, [x20, #0xa0]
L0237  cbz      x0, L0305
L0238  ldr      x2, [x23]
L0239  mov      w1, wzr
L0240  bl       ext_00039
L0241  cbz      x0, L0305
L0242  ldr      x8, [x0, #0x68]
L0243  cbz      x8, L0305
L0244  ldr      x24, [x8, #0x58]
L0245  b        L0247
L0246  mov      x24, xzr
L0247  adrp     x8, ext_00001
L0248  ldr      x8, [x8, #0xa50]
L0249  ldp      x26, x25, [x21, #0x68]
L0250  ldr      x0, [x8]
L0251  ldr      w8, [x0, #0xe0]
L0252  cbnz     w8, L0254
L0253  bl       ext_00016
L0254  mov      w0, wzr
L0255  mov      x1, xzr
L0256  bl       Int128::op_Implicit
L0257  mov      x2, x0
L0258  mov      x3, x1
L0259  mov      x0, x26
L0260  mov      x1, x25
L0261  mov      x4, xzr
L0262  bl       Int128::op_Inequality
L0263  tbz      w0, #0, L0270
L0264  ldp      x1, x0, [x20, #0x78]
L0265  ldr      x3, [sp, #8]
L0266  mov      x2, x21
L0267  mov      x4, x24
L0268  mov      x5, xzr
L0269  bl       ActorEntityEventHelper::SendSkillImpacted
L0270  adrp     x8, ext_00001
L0271  ldr      x8, [x8, #0xa50]
L0272  ldp      x25, x23, [x21, #0x10]
L0273  ldr      x0, [x8]
L0274  ldr      w8, [x0, #0xe0]
L0275  cbnz     w8, L0277
L0276  bl       ext_00016
L0277  mov      w0, wzr
L0278  mov      x1, xzr
L0279  bl       Int128::op_Implicit
L0280  mov      x2, x0
L0281  mov      x3, x1
L0282  mov      x0, x25
L0283  mov      x1, x23
L0284  mov      x4, xzr
L0285  bl       Int128::op_Inequality
L0286  tbz      w0, #0, L0054
L0287  adrp     x8, ext_00001
L0288  ldr      x8, [x8, #0xa50]
L0289  ldr      x0, [x8]
L0290  ldr      w8, [x0, #0xe0]
L0291  cbnz     w8, L0293
L0292  bl       ext_00016
L0293  mov      w0, wzr
L0294  mov      x1, xzr
L0295  bl       Int128::op_Implicit
L0296  stp      x0, x1, [x21, #0x68]
L0297  str      w19, [x21, #0x90]
L0298  ldp      x1, x0, [x20, #0x78]
L0299  ldr      x3, [sp, #0x10]
L0300  mov      x2, x21
L0301  mov      x4, x24
L0302  mov      x5, xzr
L0303  bl       ActorEntityEventHelper::SendSkillImpacted
L0304  b        L0054
L0305  bl       ext_00011

; 99053  BufferItem::ReviseDotTriggerInterval(interval, FontStay)
L0000  ldr      x0, [x0, #0x68]
L0001  cbz      x0, L0005
L0002  and      w2, w2, #1
L0003  mov      x3, xzr
L0004  b        BuffDot::ReviseDotTriggerInterval
L0005  ret

; 99054  BufferItem::GetBuffDotTickTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xdbe]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xdbe]
L0011  ldr      x8, [x19, #0x68]
L0012  cbz      x8, L0015
L0013  add      x8, x8, #0x70
L0014  b        L0024
L0015  adrp     x19, ext_00001
L0016  ldr      x19, [x19, #0x698]
L0017  ldr      x0, [x19]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x19]
L0022  ldr      x8, [x0, #0xb8]
L0023  add      x8, x8, #0x30
L0024  ldr      x0, [x8]
L0025  ldp      x19, x30, [sp, #0x10]
L0026  ldr      x20, [sp], #0x20
L0027  ret

; 99055  BufferItem::SetDurtime(durTime)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xdbf]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x20, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xdbf]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  ldr      x9, [x8, #0x10]
L0022  ldr      x8, [x19, #0x30]
L0023  str      x9, [x19, #0x48]
L0024  cbz      x8, L0038
L0025  ldrb     w8, [x8, #0x14]
L0026  cbz      w8, L0031
L0027  ldp      x19, x30, [sp, #0x20]
L0028  ldp      x21, x20, [sp, #0x10]
L0029  ldr      x22, [sp], #0x30
L0030  ret
L0031  str      x20, [x19, #0x58]
L0032  str      x20, [x19, #0xb0]
L0033  mov      x0, x19
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  b        BufferItem::StartDurTimer
L0038  bl       ext_00011

; 99056  BufferItem::StartDurTimer()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xdc0]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xdc0]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0xb0]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x30]
L0023  bl       FP::op_LessThanOrEqual
L0024  tbnz     w0, #0, L0050
L0025  ldr      x0, [x19, #0x60]
L0026  cbz      x0, L0053
L0027  mov      x1, xzr
L0028  bl       ActorEntityCmpt::get_Context
L0029  cbz      x0, L0053
L0030  ldr      x8, [x0, #0x20]
L0031  ldr      x0, [x19, #0x60]
L0032  strb     wzr, [x19, #0xc0]
L0033  str      x8, [x19, #0xb8]
L0034  cbz      x0, L0053
L0035  mov      x1, xzr
L0036  bl       ActorEntityCmpt::get_Context
L0037  cbz      x0, L0053
L0038  ldr      x8, [x21]
L0039  ldr      x20, [x0, #0x20]
L0040  ldr      x21, [x19, #0xb0]
L0041  ldr      w9, [x8, #0xe0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x20
L0046  mov      x1, x21
L0047  mov      x2, xzr
L0048  bl       FP::op_Addition
L0049  str      x0, [x19, #0x48]
L0050  ldp      x19, x30, [sp, #0x10]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 99057  BufferItem::PauseTimer()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xdc1]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xaa0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0xdc1]
L0015  ldrb     w8, [x19, #0xc0]
L0016  cbnz     w8, L0084
L0017  adrp     x22, ext_00001
L0018  ldr      x22, [x22, #0x698]
L0019  ldr      x20, [x19, #0x48]
L0020  ldr      x0, [x22]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x22]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x20
L0027  mov      x2, xzr
L0028  ldr      x1, [x8, #0x10]
L0029  bl       FP::op_Equality
L0030  tbnz     w0, #0, L0084
L0031  ldr      x0, [x19, #0x60]
L0032  cbz      x0, L0088
L0033  mov      x1, xzr
L0034  bl       ActorEntityCmpt::get_Context
L0035  cbz      x0, L0088
L0036  ldr      x8, [x22]
L0037  adrp     x23, ext_00001
L0038  ldr      x21, [x0, #0x20]
L0039  ldr      x20, [x19, #0xb8]
L0040  ldr      w9, [x8, #0xe0]
L0041  ldr      x23, [x23, #0xaa0]
L0042  cbnz     w9, L0045
L0043  mov      x0, x8
L0044  bl       ext_00016
L0045  mov      x0, x21
L0046  mov      x1, x20
L0047  mov      x2, xzr
L0048  bl       FP::op_Subtraction
L0049  ldr      x8, [x22]
L0050  mov      x1, x0
L0051  mov      x2, xzr
L0052  ldr      x8, [x8, #0xb8]
L0053  ldr      x20, [x8, #0x30]
L0054  ldr      x8, [x19, #0xb0]
L0055  mov      x0, x8
L0056  bl       FP::op_Subtraction
L0057  ldr      x8, [x23]
L0058  mov      x21, x0
L0059  ldr      w9, [x8, #0xe0]
L0060  cbnz     w9, L0063
L0061  mov      x0, x8
L0062  bl       ext_00016
L0063  mov      x0, x20
L0064  mov      x1, x21
L0065  mov      x2, xzr
L0066  bl       TSMath::Max
L0067  str      x0, [x19, #0xb0]
L0068  ldr      x8, [x22]
L0069  mov      x2, xzr
L0070  ldr      x8, [x8, #0xb8]
L0071  ldr      x1, [x8, #0x30]
L0072  bl       FP::op_LessThanOrEqual
L0073  tbnz     w0, #0, L0084
L0074  ldr      x0, [x22]
L0075  ldr      w8, [x0, #0xe0]
L0076  cbnz     w8, L0079
L0077  bl       ext_00016
L0078  ldr      x0, [x22]
L0079  ldr      x8, [x0, #0xb8]
L0080  mov      w9, #1
L0081  ldr      x8, [x8, #0x10]
L0082  strb     w9, [x19, #0xc0]
L0083  str      x8, [x19, #0x48]
L0084  ldp      x19, x30, [sp, #0x20]
L0085  ldp      x21, x20, [sp, #0x10]
L0086  ldp      x23, x22, [sp], #0x30
L0087  ret
L0088  bl       ext_00011

; 99058  BufferItem::ContinueTimer()
L0000  ldrb     w8, [x0, #0xc0]
L0001  cbz      w8, L0003
L0002  b        BufferItem::StartDurTimer
L0003  ret

; 99059  BufferItem::GetRemainTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xdc2]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xdc2]
L0013  ldr      x0, [x21]
L0014  ldr      x20, [x19, #0x48]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x21]
L0019  ldr      x8, [x0, #0xb8]
L0020  mov      x0, x20
L0021  mov      x2, xzr
L0022  ldr      x1, [x8, #0x10]
L0023  bl       FP::op_Inequality
L0024  tbz      w0, #0, L0043
L0025  ldr      x0, [x19, #0x60]
L0026  cbz      x0, L0053
L0027  ldr      x19, [x19, #0x48]
L0028  mov      x1, xzr
L0029  bl       ActorEntityCmpt::get_Context
L0030  cbz      x0, L0053
L0031  ldr      x8, [x21]
L0032  ldr      x20, [x0, #0x20]
L0033  ldr      w9, [x8, #0xe0]
L0034  cbnz     w9, L0037
L0035  mov      x0, x8
L0036  bl       ext_00016
L0037  mov      x0, x19
L0038  ldp      x19, x30, [sp, #0x10]
L0039  mov      x1, x20
L0040  mov      x2, xzr
L0041  ldp      x21, x20, [sp], #0x20
L0042  b        FP::op_Subtraction
L0043  ldr      x0, [x21]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0048
L0046  bl       ext_00016
L0047  ldr      x0, [x21]
L0048  ldr      x8, [x0, #0xb8]
L0049  ldp      x19, x30, [sp, #0x10]
L0050  ldr      x0, [x8, #0x30]
L0051  ldp      x21, x20, [sp], #0x20
L0052  ret
L0053  bl       ext_00011

; 99060  BufferItem::MarkToFree()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x60]
L0003  cbz      x0, L0011
L0004  mov      x1, xzr
L0005  bl       ActorEntityCmpt::get_Context
L0006  cbz      x0, L0011
L0007  ldr      x8, [x0, #0x20]
L0008  str      x8, [x19, #0x48]
L0009  ldp      x19, x30, [sp], #0x10
L0010  ret
L0011  bl       ext_00011

; 99061  BufferItem::DestroyBuffFromTimer()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x60]
L0003  cbz      x0, L0016
L0004  ldrb     w8, [x19, #0x88]
L0005  ldr      w1, [x19, #0x14]
L0006  cbz      w8, L0012
L0007  bl       BuffManger::GetBuffItem
L0008  cbz      x0, L0014
L0009  mov      x1, x19
L0010  ldp      x19, x30, [sp], #0x10
L0011  b        BufferItem::RemoveCoexistBufferItem
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        BuffManger::RmvBuff
L0014  ldp      x19, x30, [sp], #0x10
L0015  ret
L0016  bl       ext_00011

; 99062  BufferItem::GetCoexistBuffItemList()
L0000  ldr      x0, [x0, #0xa0]
L0001  ret
