; 97981  ActorEntityEventDispatcher::InitFromPool()
L0000  b        ActorEntityEventDispatcher::DestroyAllEventListener

; 97982  ActorEntityEventDispatcher::Destroy()
L0000  b        ActorEntityEventDispatcher::DestroyAllEventListener

; 97983  ActorEntityEventDispatcher::DestroyAllEventListener()
L0000  sub      sp, sp, #0x80
L0001  str      x26, [sp, #0x30]
L0002  stp      x25, x24, [sp, #0x40]
L0003  stp      x23, x22, [sp, #0x50]
L0004  stp      x21, x20, [sp, #0x60]
L0005  stp      x19, x30, [sp, #0x70]
L0006  adrp     x20, ext_00000
L0007  ldrb     w8, [x20, #0x6c1]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0045
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcf0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcf8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xd00]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xd08]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xd10]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00023
L0026  ldr      x0, [x0, #0xbc0]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xd18]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xd20]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00017
L0035  ldr      x0, [x0, #0x508]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00001
L0038  ldr      x0, [x0, #0xd28]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00001
L0041  ldr      x0, [x0, #0xd30]
L0042  bl       ext_00002
L0043  mov      w8, #1
L0044  strb     w8, [x20, #0x6c1]
L0045  movi     v0.2d, #0000000000000000
L0046  str      xzr, [sp, #0x20]
L0047  stp      q0, q0, [sp]
L0048  ldr      x0, [x19, #0x10]
L0049  cbz      x0, L0120
L0050  adrp     x8, ext_00001
L0051  ldr      x8, [x8, #0xcf0]
L0052  adrp     x23, ext_00001
L0053  ldr      x1, [x8]
L0054  ldr      x23, [x23, #0xcf8]
L0055  mov      x8, sp
L0056  bl       ext_00080
L0057  ldr      x1, [x23]
L0058  mov      x0, sp
L0059  bl       ext_00081
L0060  tbz      w0, #0, L0102
L0061  adrp     x24, ext_00001
L0062  adrp     x25, ext_00001
L0063  adrp     x26, ext_00001
L0064  ldr      x24, [x24, #0xd10]
L0065  ldr      x25, [x25, #0xd30]
L0066  ldr      x26, [x26, #0xd08]
L0067  ldr      x20, [sp, #0x18]
L0068  cbz      x20, L0120
L0069  ldr      w2, [x20, #0x18]
L0070  cmp      w2, #1
L0071  b.lt     L0089
L0072  mov      w21, wzr
L0073  ldr      x0, [x24]
L0074  bl       ext_00030
L0075  ldr      x2, [x25]
L0076  mov      x22, x0
L0077  mov      x0, x20
L0078  mov      w1, w21
L0079  bl       ext_00039
L0080  cbz      x22, L0120
L0081  ldr      x2, [x26]
L0082  mov      x1, x0
L0083  mov      x0, x22
L0084  bl       ext_00065
L0085  ldr      w2, [x20, #0x18]
L0086  add      w21, w21, #1
L0087  cmp      w21, w2
L0088  b.lt     L0073
L0089  ldr      w8, [x20, #0x1c]
L0090  cmp      w2, #1
L0091  add      w8, w8, #1
L0092  stp      wzr, w8, [x20, #0x18]
L0093  b.lt     L0098
L0094  ldr      x0, [x20, #0x10]
L0095  mov      w1, wzr
L0096  mov      x3, xzr
L0097  bl       ext_00059
L0098  ldr      x1, [x23]
L0099  mov      x0, sp
L0100  bl       ext_00081
L0101  tbnz     w0, #0, L0067
L0102  ldr      x8, [x19, #0x18]
L0103  cbz      x8, L0120
L0104  ldr      w9, [x8, #0x1c]
L0105  add      w9, w9, #1
L0106  stp      wzr, w9, [x8, #0x18]
L0107  ldr      x0, [x19, #0x20]
L0108  cbz      x0, L0120
L0109  adrp     x8, ext_00023
L0110  ldr      x8, [x8, #0xbc0]
L0111  ldr      x1, [x8]
L0112  bl       ext_00082
L0113  ldp      x19, x30, [sp, #0x70]
L0114  ldp      x21, x20, [sp, #0x60]
L0115  ldp      x23, x22, [sp, #0x50]
L0116  ldp      x25, x24, [sp, #0x40]
L0117  ldr      x26, [sp, #0x30]
L0118  add      sp, sp, #0x80
L0119  ret
L0120  bl       ext_00011

; 97984  ActorEntityEventDispatcher::AddDelayDelete(eventId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x6c2]
L0004  mov      w19, w1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00023
L0008  ldr      x0, [x0, #0xc68]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x6c2]
L0012  ldr      x0, [x20, #0x20]
L0013  cbz      x0, L0021
L0014  adrp     x8, ext_00023
L0015  ldr      x8, [x8, #0xc68]
L0016  mov      w1, w19
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x2, [x8]
L0019  ldp      x21, x20, [sp], #0x20
L0020  b        ext_00083
L0021  bl       ext_00011

; 97985  ActorEntityEventDispatcher::CheckDelayDetete(eventId)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x6c3]
L0007  mov      w19, w1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0036
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xd38]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xd08]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xd10]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xd40]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xd48]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xd28]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00001
L0029  ldr      x0, [x0, #0xd30]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00001
L0032  ldr      x0, [x0, #0xd50]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x21, #0x6c3]
L0036  str      xzr, [sp, #8]
L0037  ldr      x0, [x20, #0x20]
L0038  cbz      x0, L0105
L0039  adrp     x8, ext_00001
L0040  ldr      x8, [x8, #0xd40]
L0041  mov      w1, w19
L0042  ldr      x2, [x8]
L0043  bl       ext_00084
L0044  tbz      w0, #0, L0106
L0045  ldr      x0, [x20, #0x10]
L0046  cbz      x0, L0105
L0047  adrp     x8, ext_00001
L0048  ldr      x8, [x8, #0xd38]
L0049  add      x2, sp, #8
L0050  mov      w1, w19
L0051  ldr      x3, [x8]
L0052  bl       ext_00013
L0053  tbz      w0, #0, L0106
L0054  ldr      x0, [sp, #8]
L0055  cbz      x0, L0105
L0056  adrp     x22, ext_00001
L0057  adrp     x23, ext_00001
L0058  adrp     x24, ext_00001
L0059  adrp     x25, ext_00001
L0060  adrp     x26, ext_00001
L0061  ldr      x22, [x22, #0xd30]
L0062  ldr      x23, [x23, #0xd50]
L0063  ldr      x24, [x24, #0xd48]
L0064  ldr      x25, [x25, #0xd10]
L0065  ldr      x26, [x26, #0xd08]
L0066  mov      w19, wzr
L0067  ldr      w8, [x0, #0x18]
L0068  cmp      w19, w8
L0069  b.ge     L0106
L0070  ldr      x2, [x22]
L0071  mov      w1, w19
L0072  bl       ext_00039
L0073  cbz      x0, L0105
L0074  ldrb     w8, [x0, #0x20]
L0075  mov      x20, x0
L0076  cbz      w8, L0102
L0077  ldr      x21, [sp, #8]
L0078  cbz      x21, L0105
L0079  ldr      w8, [x21, #0x18]
L0080  ldr      x2, [x22]
L0081  mov      x0, x21
L0082  sub      w1, w8, #1
L0083  bl       ext_00039
L0084  ldr      x3, [x23]
L0085  mov      x2, x0
L0086  mov      x0, x21
L0087  mov      w1, w19
L0088  bl       ext_00085
L0089  ldr      x0, [sp, #8]
L0090  cbz      x0, L0105
L0091  ldr      w8, [x0, #0x18]
L0092  ldr      x2, [x24]
L0093  sub      w1, w8, #1
L0094  bl       ext_00086
L0095  ldr      x0, [x25]
L0096  bl       ext_00030
L0097  cbz      x0, L0105
L0098  ldr      x2, [x26]
L0099  mov      x1, x20
L0100  bl       ext_00065
L0101  sub      w19, w19, #1
L0102  ldr      x0, [sp, #8]
L0103  add      w19, w19, #1
L0104  cbnz     x0, L0067
L0105  bl       ext_00011
L0106  ldp      x19, x30, [sp, #0x40]
L0107  ldp      x21, x20, [sp, #0x30]
L0108  ldp      x23, x22, [sp, #0x20]
L0109  ldp      x25, x24, [sp, #0x10]
L0110  ldr      x26, [sp], #0x50
L0111  ret

; 97986  ActorEntityEventDispatcher::SendEvent(eEventId)
L0000  sub      sp, sp, #0x70
L0001  stp      x28, x27, [sp, #0x10]
L0002  stp      x26, x25, [sp, #0x20]
L0003  stp      x24, x23, [sp, #0x30]
L0004  stp      x22, x21, [sp, #0x40]
L0005  stp      x20, x19, [sp, #0x50]
L0006  stp      x29, x30, [sp, #0x60]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x6c4]
L0009  mov      w19, w1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0050
L0012  adrp     x0, ext_00023
L0013  ldr      x0, [x0, #0xb28]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00023
L0016  ldr      x0, [x0, #0x498]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xd38]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00018
L0022  ldr      x0, [x0, #0xbf0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00023
L0025  ldr      x0, [x0, #0x558]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00017
L0028  ldr      x0, [x0, #0x540]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00017
L0031  ldr      x0, [x0, #0x740]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xd28]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00023
L0037  ldr      x0, [x0, #0x538]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0xd30]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00018
L0043  ldr      x0, [x0, #0xb58]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xd58]
L0047  bl       ext_00002
L0048  mov      w8, #1
L0049  strb     w8, [x21, #0x6c4]
L0050  str      xzr, [sp, #8]
L0051  ldr      x0, [x20, #0x10]
L0052  cbz      x0, L0211
L0053  adrp     x8, ext_00001
L0054  ldr      x8, [x8, #0xd38]
L0055  add      x2, sp, #8
L0056  mov      w1, w19
L0057  ldr      x3, [x8]
L0058  bl       ext_00013
L0059  tbz      w0, #0, L0228
L0060  ldr      x8, [sp, #8]
L0061  cbz      x8, L0211
L0062  ldr      w8, [x8, #0x18]
L0063  cmp      w8, #1
L0064  b.lt     L0228
L0065  ldr      x0, [x20, #0x18]
L0066  cbz      x0, L0211
L0067  adrp     x8, ext_00017
L0068  ldr      x8, [x8, #0x540]
L0069  mov      w1, w19
L0070  ldr      x2, [x8]
L0071  bl       ext_00087
L0072  mov      w21, w0
L0073  tbnz     w0, #0, L0098
L0074  ldr      x0, [x20, #0x18]
L0075  cbz      x0, L0211
L0076  adrp     x9, ext_00023
L0077  ldr      x9, [x9, #0x558]
L0078  ldr      w10, [x0, #0x1c]
L0079  ldr      x8, [x0, #0x10]
L0080  ldr      x9, [x9]
L0081  add      w10, w10, #1
L0082  str      w10, [x0, #0x1c]
L0083  cbz      x8, L0211
L0084  ldrsw    x10, [x0, #0x18]
L0085  ldr      w11, [x8, #0x18]
L0086  cmp      w10, w11
L0087  b.hs     L0093
L0088  add      w9, w10, #1
L0089  add      x8, x8, x10, lsl #2
L0090  str      w9, [x0, #0x18]
L0091  str      w19, [x8, #0x20]
L0092  b        L0098
L0093  ldr      x8, [x9, #0x20]
L0094  mov      w1, w19
L0095  ldr      x8, [x8, #0xc0]
L0096  ldr      x2, [x8, #0x70]
L0097  bl       ext_00088
L0098  ldr      x0, [sp, #8]
L0099  cbz      x0, L0211
L0100  adrp     x25, ext_00001
L0101  adrp     x28, ext_00018
L0102  ldr      x25, [x25, #0xd30]
L0103  ldr      x28, [x28, #0xb58]
L0104  ldr      w26, [x0, #0x18]
L0105  adrp     x27, ext_00018
L0106  adrp     x29, ext_00023
L0107  ldr      x27, [x27, #0xbf0]
L0108  ldr      x29, [x29, #0xb28]
L0109  cmp      w26, #1
L0110  b.ne     L0156
L0111  ldr      x2, [x25]
L0112  mov      w1, wzr
L0113  bl       ext_00039
L0114  cbz      x0, L0211
L0115  ldrb     w8, [x0, #0x20]
L0116  cbnz     w8, L0216
L0117  ldr      x8, [x0, #0x10]
L0118  cbz      x8, L0123
L0119  ldr      x9, [x29]
L0120  ldr      x10, [x8]
L0121  cmp      x10, x9
L0122  b.eq     L0212
L0123  ldr      x0, [x28]
L0124  mov      w1, #1
L0125  bl       ext_00007
L0126  mov      x22, x0
L0127  ldr      x0, [x27]
L0128  add      x1, sp, #4
L0129  str      w19, [sp, #4]
L0130  bl       ext_00040
L0131  cbz      x22, L0211
L0132  mov      x23, x0
L0133  cbz      x0, L0139
L0134  ldr      x8, [x22]
L0135  mov      x0, x23
L0136  ldr      x1, [x8, #0x40]
L0137  bl       ext_00019
L0138  cbz      x0, L0237
L0139  ldr      w8, [x22, #0x18]
L0140  cbz      w8, L0236
L0141  str      x23, [x22, #0x20]
L0142  adrp     x8, ext_00023
L0143  ldr      x8, [x8, #0x498]
L0144  ldr      x0, [x8]
L0145  ldr      w8, [x0, #0xe0]
L0146  cbnz     w8, L0148
L0147  bl       ext_00016
L0148  adrp     x8, ext_00001
L0149  ldr      x8, [x8, #0xd58]
L0150  mov      x1, x22
L0151  mov      x2, xzr
L0152  ldr      x0, [x8]
L0153  bl       ext_00070
L0154  tbz      w21, #0, L0217
L0155  b        L0228
L0156  b.lt     L0216
L0157  mov      w22, wzr
L0158  ldr      x2, [x25]
L0159  mov      w1, w22
L0160  bl       ext_00039
L0161  cbz      x0, L0211
L0162  ldrb     w8, [x0, #0x20]
L0163  cbnz     w8, L0206
L0164  ldr      x8, [x0, #0x10]
L0165  cbz      x8, L0170
L0166  ldr      x9, [x29]
L0167  ldr      x10, [x8]
L0168  cmp      x10, x9
L0169  b.eq     L0202
L0170  ldr      x0, [x28]
L0171  mov      w1, #1
L0172  bl       ext_00007
L0173  mov      x23, x0
L0174  ldr      x0, [x27]
L0175  add      x1, sp, #4
L0176  str      w19, [sp, #4]
L0177  bl       ext_00040
L0178  cbz      x23, L0211
L0179  mov      x24, x0
L0180  cbz      x0, L0186
L0181  ldr      x8, [x23]
L0182  mov      x0, x24
L0183  ldr      x1, [x8, #0x40]
L0184  bl       ext_00019
L0185  cbz      x0, L0237
L0186  ldr      w8, [x23, #0x18]
L0187  cbz      w8, L0236
L0188  str      x24, [x23, #0x20]
L0189  adrp     x8, ext_00023
L0190  ldr      x8, [x8, #0x498]
L0191  ldr      x0, [x8]
L0192  ldr      w8, [x0, #0xe0]
L0193  cbnz     w8, L0195
L0194  bl       ext_00016
L0195  adrp     x8, ext_00001
L0196  ldr      x8, [x8, #0xd58]
L0197  mov      x1, x23
L0198  mov      x2, xzr
L0199  ldr      x0, [x8]
L0200  bl       ext_00070
L0201  b        L0206
L0202  ldr      x9, [x8, #0x18]
L0203  ldr      x0, [x8, #0x40]
L0204  ldr      x1, [x8, #0x28]
L0205  blr      x9
L0206  add      w22, w22, #1
L0207  cmp      w26, w22
L0208  b.eq     L0216
L0209  ldr      x0, [sp, #8]
L0210  cbnz     x0, L0158
L0211  bl       ext_00011
L0212  ldr      x9, [x8, #0x18]
L0213  ldr      x0, [x8, #0x40]
L0214  ldr      x1, [x8, #0x28]
L0215  blr      x9
L0216  tbnz     w21, #0, L0228
L0217  ldr      x0, [x20, #0x18]
L0218  cbz      x0, L0211
L0219  adrp     x8, ext_00017
L0220  ldr      x8, [x8, #0x740]
L0221  ldr      w9, [x0, #0x18]
L0222  ldr      x2, [x8]
L0223  sub      w1, w9, #1
L0224  bl       ext_00089
L0225  mov      x0, x20
L0226  mov      w1, w19
L0227  bl       ActorEntityEventDispatcher::CheckDelayDetete
L0228  ldp      x29, x30, [sp, #0x60]
L0229  ldp      x20, x19, [sp, #0x50]
L0230  ldp      x22, x21, [sp, #0x40]
L0231  ldp      x24, x23, [sp, #0x30]
L0232  ldp      x26, x25, [sp, #0x20]
L0233  ldp      x28, x27, [sp, #0x10]
L0234  add      sp, sp, #0x70
L0235  ret
L0236  bl       ext_00012
L0237  bl       ext_00020
L0238  mov      x1, xzr
L0239  bl       ext_00021

; 97991  ActorEntityEventDispatcher::AddEventListener(eventHashId, eventCallback, owner)
L0000  b        ActorEntityEventDispatcher::AddEventListenerImp

; 97996  ActorEntityEventDispatcher::AddEventListenerImp(eventHashId, listener, owner)
L0000  sub      sp, sp, #0x50
L0001  str      x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00000
L0006  adrp     x22, ext_00001
L0007  ldrb     w8, [x24, #0x6c5]
L0008  ldr      x22, [x22, #0xd60]
L0009  mov      x20, x3
L0010  mov      x23, x2
L0011  mov      w19, w1
L0012  mov      x21, x0
L0013  tbnz     w8, #0, L0064
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xd68]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00023
L0018  ldr      x0, [x0, #0x498]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xd70]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xd38]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xd78]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xd10]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xd80]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0xd88]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0xd90]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00001
L0042  ldr      x0, [x0, #0xd98]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00018
L0045  ldr      x0, [x0, #0xb58]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00001
L0048  ldr      x0, [x0, #0xda0]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00001
L0051  ldr      x0, [x0, #0xda8]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00001
L0054  ldr      x0, [x0, #0xd60]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00001
L0057  ldr      x0, [x0, #0xdb0]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00001
L0060  ldr      x0, [x0, #0xdb8]
L0061  bl       ext_00002
L0062  mov      w8, #1
L0063  strb     w8, [x24, #0x6c5]
L0064  ldr      x0, [x22]
L0065  str      xzr, [sp, #0x18]
L0066  bl       ext_00004
L0067  mov      x1, xzr
L0068  mov      x22, x0
L0069  bl       ext_00015
L0070  cbz      x22, L0231
L0071  str      x23, [x22, #0x10]
L0072  ldr      x0, [x21, #0x10]
L0073  cbz      x0, L0231
L0074  adrp     x8, ext_00001
L0075  ldr      x8, [x8, #0xd38]
L0076  add      x2, sp, #0x18
L0077  mov      w1, w19
L0078  ldr      x3, [x8]
L0079  bl       ext_00013
L0080  tbnz     w0, #0, L0099
L0081  adrp     x8, ext_00001
L0082  ldr      x8, [x8, #0xd98]
L0083  adrp     x23, ext_00001
L0084  ldr      x0, [x8]
L0085  ldr      x23, [x23, #0xd90]
L0086  bl       ext_00004
L0087  ldr      x1, [x23]
L0088  mov      x23, x0
L0089  bl       ext_00055
L0090  str      x23, [sp, #0x18]
L0091  ldr      x0, [x21, #0x10]
L0092  cbz      x0, L0231
L0093  adrp     x8, ext_00001
L0094  ldr      x8, [x8, #0xd70]
L0095  mov      w1, w19
L0096  mov      x2, x23
L0097  ldr      x3, [x8]
L0098  bl       ext_00090
L0099  adrp     x8, ext_00001
L0100  ldr      x8, [x8, #0xda0]
L0101  adrp     x23, ext_00001
L0102  ldr      x21, [sp, #0x18]
L0103  ldr      x0, [x8]
L0104  ldr      x23, [x23, #0xda8]
L0105  bl       ext_00004
L0106  ldr      x2, [x23]
L0107  mov      x1, x22
L0108  mov      x3, xzr
L0109  mov      x23, x0
L0110  bl       ext_00091
L0111  cbz      x21, L0231
L0112  adrp     x8, ext_00001
L0113  ldr      x8, [x8, #0xd88]
L0114  mov      x0, x21
L0115  mov      x1, x23
L0116  ldr      x2, [x8]
L0117  bl       ext_00092
L0118  cbz      x0, L0158
L0119  adrp     x8, ext_00018
L0120  adrp     x22, ext_00001
L0121  adrp     x21, ext_00023
L0122  ldrb     w9, [x0, #0x20]
L0123  ldr      x8, [x8, #0xb58]
L0124  ldr      x22, [x22, #0xd68]
L0125  ldr      x21, [x21, #0x498]
L0126  cbz      w9, L0191
L0127  strb     wzr, [x0, #0x20]
L0128  ldr      x0, [x8]
L0129  mov      w1, #1
L0130  bl       ext_00007
L0131  mov      x20, x0
L0132  ldr      x0, [x22]
L0133  add      x1, sp, #0xc
L0134  str      w19, [sp, #0xc]
L0135  bl       ext_00040
L0136  cbz      x20, L0231
L0137  mov      x19, x0
L0138  cbz      x0, L0144
L0139  ldr      x8, [x20]
L0140  mov      x0, x19
L0141  ldr      x1, [x8, #0x40]
L0142  bl       ext_00019
L0143  cbz      x0, L0233
L0144  ldr      w8, [x20, #0x18]
L0145  cbz      w8, L0232
L0146  str      x19, [x20, #0x20]
L0147  ldr      x0, [x21]
L0148  adrp     x19, ext_00001
L0149  ldr      w8, [x0, #0xe0]
L0150  ldr      x19, [x19, #0xdb0]
L0151  cbnz     w8, L0153
L0152  bl       ext_00016
L0153  ldr      x0, [x19]
L0154  mov      x1, x20
L0155  mov      x2, xzr
L0156  bl       ext_00093
L0157  b        L0225
L0158  adrp     x8, ext_00001
L0159  ldr      x8, [x8, #0xd10]
L0160  ldr      x0, [x8]
L0161  bl       ext_00030
L0162  cbz      x0, L0231
L0163  adrp     x8, ext_00001
L0164  ldr      x8, [x8, #0xd78]
L0165  ldr      x1, [x8]
L0166  bl       ext_00058
L0167  cbz      x0, L0231
L0168  ldr      x8, [x22, #0x10]
L0169  strb     wzr, [x0, #0x20]
L0170  mov      x1, x0
L0171  stp      x8, x20, [x0, #0x10]
L0172  ldr      x0, [sp, #0x18]
L0173  cbz      x0, L0231
L0174  adrp     x9, ext_00001
L0175  ldr      x9, [x9, #0xd80]
L0176  ldr      w10, [x0, #0x1c]
L0177  ldr      x8, [x0, #0x10]
L0178  ldr      x9, [x9]
L0179  add      w10, w10, #1
L0180  str      w10, [x0, #0x1c]
L0181  cbz      x8, L0231
L0182  ldrsw    x10, [x0, #0x18]
L0183  ldr      w11, [x8, #0x18]
L0184  cmp      w10, w11
L0185  b.hs     L0221
L0186  add      w9, w10, #1
L0187  add      x8, x8, x10, lsl #3
L0188  str      w9, [x0, #0x18]
L0189  str      x1, [x8, #0x20]
L0190  b        L0225
L0191  ldr      x0, [x8]
L0192  mov      w1, #1
L0193  bl       ext_00007
L0194  mov      x20, x0
L0195  ldr      x0, [x22]
L0196  add      x1, sp, #0xc
L0197  str      w19, [sp, #0xc]
L0198  bl       ext_00040
L0199  cbz      x20, L0231
L0200  mov      x19, x0
L0201  cbz      x0, L0207
L0202  ldr      x8, [x20]
L0203  mov      x0, x19
L0204  ldr      x1, [x8, #0x40]
L0205  bl       ext_00019
L0206  cbz      x0, L0233
L0207  ldr      w8, [x20, #0x18]
L0208  cbz      w8, L0232
L0209  str      x19, [x20, #0x20]
L0210  ldr      x0, [x21]
L0211  adrp     x19, ext_00001
L0212  ldr      w8, [x0, #0xe0]
L0213  ldr      x19, [x19, #0xdb8]
L0214  cbnz     w8, L0216
L0215  bl       ext_00016
L0216  ldr      x0, [x19]
L0217  mov      x1, x20
L0218  mov      x2, xzr
L0219  bl       ext_00070
L0220  b        L0225
L0221  ldr      x8, [x9, #0x20]
L0222  ldr      x8, [x8, #0xc0]
L0223  ldr      x2, [x8, #0x70]
L0224  bl       ext_00075
L0225  ldp      x19, x30, [sp, #0x40]
L0226  ldp      x21, x20, [sp, #0x30]
L0227  ldp      x23, x22, [sp, #0x20]
L0228  ldr      x24, [sp, #0x10]
L0229  add      sp, sp, #0x50
L0230  ret
L0231  bl       ext_00011
L0232  bl       ext_00012
L0233  bl       ext_00020
L0234  mov      x1, xzr
L0235  bl       ext_00021

; 97997  ActorEntityEventDispatcher::RemoveAllListenerByOwner(owner)
L0000  sub      sp, sp, #0xa0
L0001  stp      x28, x27, [sp, #0x40]
L0002  stp      x26, x25, [sp, #0x50]
L0003  stp      x24, x23, [sp, #0x60]
L0004  stp      x22, x21, [sp, #0x70]
L0005  stp      x20, x19, [sp, #0x80]
L0006  stp      x29, x30, [sp, #0x90]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0x6c6]
L0009  mov      x19, x1
L0010  mov      x24, x0
L0011  tbnz     w8, #0, L0050
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcf0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcf8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xd00]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xd08]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xd10]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xdc0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xd18]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00017
L0034  ldr      x0, [x0, #0x540]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xd48]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00001
L0040  ldr      x0, [x0, #0xd28]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00001
L0043  ldr      x0, [x0, #0xd30]
L0044  bl       ext_00002
L0045  adrp     x0, ext_00001
L0046  ldr      x0, [x0, #0xd50]
L0047  bl       ext_00002
L0048  mov      w8, #1
L0049  strb     w8, [x20, #0x6c6]
L0050  movi     v0.2d, #0000000000000000
L0051  str      xzr, [sp, #0x30]
L0052  stp      q0, q0, [sp, #0x10]
L0053  ldr      x0, [x24, #0x10]
L0054  cbz      x0, L0151
L0055  adrp     x8, ext_00001
L0056  ldr      x8, [x8, #0xcf0]
L0057  adrp     x20, ext_00001
L0058  ldr      x1, [x8]
L0059  ldr      x20, [x20, #0xcf8]
L0060  add      x8, sp, #0x10
L0061  bl       ext_00080
L0062  ldr      x1, [x20]
L0063  add      x0, sp, #0x10
L0064  bl       ext_00081
L0065  tbz      w0, #0, L0143
L0066  adrp     x28, ext_00001
L0067  adrp     x26, ext_00001
L0068  adrp     x27, ext_00001
L0069  adrp     x20, ext_00001
L0070  ldr      x28, [x28, #0xd30]
L0071  ldr      x26, [x26, #0xd48]
L0072  ldr      x27, [x27, #0xd10]
L0073  ldr      x20, [x20, #0xd08]
L0074  str      x24, [sp, #8]
L0075  ldr      x0, [x24, #0x18]
L0076  cbz      x0, L0151
L0077  adrp     x8, ext_00017
L0078  ldr      w21, [sp, #0x20]
L0079  ldr      x22, [sp, #0x28]
L0080  ldr      x8, [x8, #0x540]
L0081  mov      w1, w21
L0082  ldr      x2, [x8]
L0083  bl       ext_00087
L0084  cbz      x22, L0151
L0085  ldr      w8, [x22, #0x18]
L0086  cmp      w8, #1
L0087  b.lt     L0137
L0088  mov      w23, w0
L0089  mov      w24, wzr
L0090  mov      w29, wzr
L0091  ldr      x2, [x28]
L0092  mov      x0, x22
L0093  mov      w1, w24
L0094  bl       ext_00039
L0095  cbz      x0, L0151
L0096  ldr      x8, [x0, #0x18]
L0097  mov      x25, x0
L0098  cmp      x8, x19
L0099  b.ne     L0128
L0100  tbz      w23, #0, L0104
L0101  mov      w29, #1
L0102  strb     w29, [x25, #0x20]
L0103  b        L0128
L0104  ldr      w8, [x22, #0x18]
L0105  ldr      x2, [x28]
L0106  mov      x0, x22
L0107  sub      w1, w8, #1
L0108  bl       ext_00039
L0109  adrp     x8, ext_00001
L0110  ldr      x8, [x8, #0xd50]
L0111  mov      x2, x0
L0112  mov      x0, x22
L0113  mov      w1, w24
L0114  ldr      x3, [x8]
L0115  bl       ext_00085
L0116  ldr      w8, [x22, #0x18]
L0117  ldr      x2, [x26]
L0118  mov      x0, x22
L0119  sub      w1, w8, #1
L0120  bl       ext_00086
L0121  ldr      x0, [x27]
L0122  bl       ext_00030
L0123  cbz      x0, L0151
L0124  ldr      x2, [x20]
L0125  mov      x1, x25
L0126  bl       ext_00065
L0127  sub      w24, w24, #1
L0128  ldr      w8, [x22, #0x18]
L0129  add      w24, w24, #1
L0130  cmp      w24, w8
L0131  b.lt     L0091
L0132  ldr      x24, [sp, #8]
L0133  tbz      w29, #0, L0137
L0134  mov      x0, x24
L0135  mov      w1, w21
L0136  bl       ActorEntityEventDispatcher::AddDelayDelete
L0137  adrp     x8, ext_00001
L0138  ldr      x8, [x8, #0xcf8]
L0139  add      x0, sp, #0x10
L0140  ldr      x1, [x8]
L0141  bl       ext_00081
L0142  tbnz     w0, #0, L0075
L0143  ldp      x29, x30, [sp, #0x90]
L0144  ldp      x20, x19, [sp, #0x80]
L0145  ldp      x22, x21, [sp, #0x70]
L0146  ldp      x24, x23, [sp, #0x60]
L0147  ldp      x26, x25, [sp, #0x50]
L0148  ldp      x28, x27, [sp, #0x40]
L0149  add      sp, sp, #0xa0
L0150  ret
L0151  bl       ext_00011

; 97998  ActorEntityEventDispatcher::RemoveEventListener(eventHashId, eventCallback)
L0000  b        ActorEntityEventDispatcher::RemoveEventListenerImp

; 97999  ActorEntityEventDispatcher::RemoveEventListener(eventHashId, eventCallback)
L0000  b        ActorEntityEventDispatcher::RemoveEventListenerImp

; 98004  ActorEntityEventDispatcher::RemoveEventListenerImp(eventHashId, listener)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x6c7]
L0007  mov      x19, x2
L0008  mov      w20, w1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xd38]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xd08]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xd10]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00017
L0021  ldr      x0, [x0, #0x540]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xd48]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xd28]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xd30]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x22, #0x6c7]
L0034  str      xzr, [sp, #8]
L0035  ldr      x0, [x21, #0x10]
L0036  cbz      x0, L0120
L0037  adrp     x8, ext_00001
L0038  ldr      x8, [x8, #0xd38]
L0039  add      x2, sp, #8
L0040  mov      w1, w20
L0041  ldr      x3, [x8]
L0042  bl       ext_00013
L0043  tbz      w0, #0, L0114
L0044  ldr      x0, [x21, #0x18]
L0045  cbz      x0, L0120
L0046  adrp     x8, ext_00017
L0047  ldr      x8, [x8, #0x540]
L0048  mov      w1, w20
L0049  ldr      x2, [x8]
L0050  bl       ext_00087
L0051  ldr      x8, [sp, #8]
L0052  cbz      x8, L0120
L0053  adrp     x25, ext_00001
L0054  ldr      w22, [x8, #0x18]
L0055  ldr      x25, [x25, #0xd30]
L0056  tbz      w0, #0, L0077
L0057  cmp      w22, #1
L0058  b.lt     L0114
L0059  mov      w23, wzr
L0060  ldr      x2, [x25]
L0061  mov      x0, x8
L0062  mov      w1, w23
L0063  bl       ext_00039
L0064  cbz      x0, L0120
L0065  mov      x24, x0
L0066  ldr      x0, [x0, #0x10]
L0067  mov      x1, x19
L0068  mov      x2, xzr
L0069  bl       ext_00094
L0070  tbnz     w0, #0, L0109
L0071  add      w23, w23, #1
L0072  cmp      w22, w23
L0073  b.eq     L0114
L0074  ldr      x8, [sp, #8]
L0075  cbnz     x8, L0060
L0076  b        L0120
L0077  adrp     x24, ext_00001
L0078  adrp     x23, ext_00001
L0079  adrp     x21, ext_00001
L0080  ldr      x24, [x24, #0xd48]
L0081  ldr      x23, [x23, #0xd10]
L0082  ldr      x21, [x21, #0xd08]
L0083  subs     w22, w22, #1
L0084  b.mi     L0114
L0085  ldr      x0, [sp, #8]
L0086  cbz      x0, L0120
L0087  ldr      x2, [x25]
L0088  mov      w1, w22
L0089  bl       ext_00039
L0090  cbz      x0, L0120
L0091  mov      x20, x0
L0092  ldr      x0, [x0, #0x10]
L0093  mov      x1, x19
L0094  mov      x2, xzr
L0095  bl       ext_00094
L0096  tbz      w0, #0, L0083
L0097  ldr      x0, [sp, #8]
L0098  cbz      x0, L0120
L0099  ldr      x2, [x24]
L0100  mov      w1, w22
L0101  bl       ext_00086
L0102  ldr      x0, [x23]
L0103  bl       ext_00030
L0104  cbz      x0, L0120
L0105  ldr      x2, [x21]
L0106  mov      x1, x20
L0107  bl       ext_00065
L0108  b        L0114
L0109  mov      w8, #1
L0110  mov      x0, x21
L0111  mov      w1, w20
L0112  strb     w8, [x24, #0x20]
L0113  bl       ActorEntityEventDispatcher::AddDelayDelete
L0114  ldp      x19, x30, [sp, #0x40]
L0115  ldp      x21, x20, [sp, #0x30]
L0116  ldp      x23, x22, [sp, #0x20]
L0117  ldp      x25, x24, [sp, #0x10]
L0118  add      sp, sp, #0x50
L0119  ret
L0120  bl       ext_00011

; 98005  ActorEntityEventDispatcher::.ctor()
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x26, ext_00001
L0007  adrp     x20, ext_00001
L0008  adrp     x24, ext_00023
L0009  adrp     x23, ext_00023
L0010  adrp     x22, ext_00023
L0011  adrp     x21, ext_00023
L0012  ldr      x26, [x26, #0xdc8]
L0013  ldrb     w8, [x25, #0x6c8]
L0014  ldr      x20, [x20, #0xdd0]
L0015  ldr      x24, [x24, #0x580]
L0016  ldr      x23, [x23, #0x588]
L0017  ldr      x22, [x22, #0x9c0]
L0018  ldr      x21, [x21, #0xb10]
L0019  mov      x19, x0
L0020  tbnz     w8, #0, L0041
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xdd0]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xdc8]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00023
L0028  ldr      x0, [x0, #0xb10]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00023
L0031  ldr      x0, [x0, #0x9c0]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00023
L0034  ldr      x0, [x0, #0x588]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00023
L0037  ldr      x0, [x0, #0x580]
L0038  bl       ext_00002
L0039  mov      w8, #1
L0040  strb     w8, [x25, #0x6c8]
L0041  ldr      x0, [x26]
L0042  bl       ext_00004
L0043  ldr      x1, [x20]
L0044  mov      x20, x0
L0045  bl       ext_00006
L0046  str      x20, [x19, #0x10]
L0047  ldr      x0, [x24]
L0048  bl       ext_00004
L0049  ldr      x1, [x23]
L0050  mov      x20, x0
L0051  bl       ext_00095
L0052  str      x20, [x19, #0x18]
L0053  ldr      x0, [x22]
L0054  bl       ext_00004
L0055  ldr      x1, [x21]
L0056  mov      x20, x0
L0057  bl       ext_00096
L0058  str      x20, [x19, #0x20]
L0059  mov      x0, x19
L0060  ldp      x19, x30, [sp, #0x40]
L0061  ldp      x21, x20, [sp, #0x30]
L0062  ldp      x23, x22, [sp, #0x20]
L0063  ldp      x25, x24, [sp, #0x10]
L0064  mov      x1, xzr
L0065  ldr      x26, [sp], #0x50
L0066  b        ext_00015
