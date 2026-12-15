; 11867  C4Game.TourDataMgr::RefreshTourData
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_0000
L0005  adrp     x21, ext_0001
L0006  adrp     x22, ext_0002
L0007  ldrb     w8, [x23, #0x352]
L0008  ldr      x21, [x21, #0xca0]
L0009  ldr      x22, [x22, #0xe28]
L0010  mov      x20, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0033
L0013  adrp     x0, ext_0001
L0014  ldr      x0, [x0, #0xca0]
L0015  bl       ext_0003
L0016  adrp     x0, ext_0004
L0017  ldr      x0, [x0, #0x528]
L0018  bl       ext_0003
L0019  adrp     x0, ext_0002
L0020  ldr      x0, [x0, #0x5e0]
L0021  bl       ext_0003
L0022  adrp     x0, ext_0004
L0023  ldr      x0, [x0, #0x530]
L0024  bl       ext_0003
L0025  adrp     x0, ext_0001
L0026  ldr      x0, [x0, #0xca8]
L0027  bl       ext_0003
L0028  adrp     x0, ext_0002
L0029  ldr      x0, [x0, #0xe28]
L0030  bl       ext_0003
L0031  mov      w8, #1
L0032  strb     w8, [x23, #0x352]
L0033  ldr      x0, [x21]
L0034  adrp     x23, ext_0001
L0035  ldr      x23, [x23, #0xca8]
L0036  bl       ext_0005
L0037  mov      x1, xzr
L0038  mov      x21, x0
L0039  bl       ext_0006
L0040  ldr      x0, [x22]
L0041  str      x21, [sp, #8]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_0007
L0045  ldr      x2, [x23]
L0046  add      x1, sp, #8
L0047  mov      x0, x20
L0048  bl       ext_0008
L0049  ldr      x8, [sp, #8]
L0050  cbz      x8, L0102
L0051  ldr      w9, [x8, #0x18]
L0052  adrp     x20, ext_0004
L0053  str      w9, [x19, #0x18]
L0054  ldr      x9, [x8, #0x20]
L0055  str      x9, [x19, #0x10]
L0056  ldr      x9, [x8, #0x28]
L0057  str      x9, [x19, #0x28]
L0058  ldr      x8, [x8, #0x10]
L0059  adrp     x9, ext_0002
L0060  ldr      x9, [x9, #0x5e0]
L0061  stur     x8, [x19, #0x1c]
L0062  ldr      x0, [x9]
L0063  ldr      w8, [x0, #0xe0]
L0064  ldr      x20, [x20, #0x528]
L0065  cbnz     w8, L0067
L0066  bl       ext_0007
L0067  ldr      x0, [x20]
L0068  bl       ext_0009
L0069  cbz      x0, L0102
L0070  adrp     x10, ext_0004
L0071  ldr      x8, [x0]
L0072  ldr      x10, [x10, #0x530]
L0073  mov      x20, x0
L0074  ldrh     w9, [x8, #0x12e]
L0075  ldr      x1, [x10]
L0076  cbz      x9, L0085
L0077  ldr      x10, [x8, #0xb0]
L0078  add      x10, x10, #8
L0079  ldur     x11, [x10, #-8]
L0080  cmp      x11, x1
L0081  b.eq     L0089
L0082  subs     x9, x9, #1
L0083  add      x10, x10, #0x10
L0084  b.ne     L0079
L0085  mov      x0, x20
L0086  mov      w2, wzr
L0087  bl       ext_0010
L0088  b        L0092
L0089  ldrsw    x9, [x10]
L0090  add      x8, x8, x9, lsl #4
L0091  add      x0, x8, #0x138
L0092  ldp      x8, x1, [x0]
L0093  mov      x0, x20
L0094  blr      x8
L0095  mov      x0, x19
L0096  bl       TourDataMgr::RefreshRedNode@M11869
L0097  ldp      x19, x30, [sp, #0x30]
L0098  ldp      x21, x20, [sp, #0x20]
L0099  ldp      x23, x22, [sp, #0x10]
L0100  add      sp, sp, #0x40
L0101  ret
L0102  bl       ext_0011

; 11869  C4Game.TourDataMgr::RefreshRedNode
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_0000
L0003  adrp     x21, ext_0001
L0004  ldrb     w8, [x20, #0x353]
L0005  ldr      x21, [x21, #0x178]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_0001
L0009  ldr      x0, [x0, #0x970]
L0010  bl       ext_0002
L0011  adrp     x0, ext_0003
L0012  ldr      x0, [x0, #0xaf8]
L0013  bl       ext_0002
L0014  adrp     x0, ext_0001
L0015  ldr      x0, [x0, #0x178]
L0016  bl       ext_0002
L0017  adrp     x0, ext_0001
L0018  ldr      x0, [x0, #0x978]
L0019  bl       ext_0002
L0020  mov      w8, #1
L0021  strb     w8, [x20, #0x353]
L0022  ldr      x0, [x21]
L0023  bl       ext_0004
L0024  cbz      x0, L0081
L0025  adrp     x20, ext_0003
L0026  ldr      x20, [x20, #0xaf8]
L0027  mov      w1, #0x14e
L0028  mov      w2, wzr
L0029  mov      x3, xzr
L0030  bl       FuncOpenMgr::CheckFuncOpen@M18490
L0031  ldr      x8, [x20]
L0032  ldr      x21, [x19, #0x10]
L0033  mov      w20, w0
L0034  mov      x0, x8
L0035  bl       ext_0004
L0036  cbz      x0, L0081
L0037  adrp     x19, ext_0001
L0038  ldr      x19, [x19, #0x978]
L0039  mov      w1, #0x50
L0040  mov      x2, xzr
L0041  bl       RedNoteMgr::GetRedNoteItem@M19514
L0042  ldr      x8, [x19]
L0043  mov      x19, x0
L0044  mov      x0, x8
L0045  bl       ext_0005
L0046  cbz      x0, L0081
L0047  adrp     x8, ext_0001
L0048  ldr      x8, [x8, #0x970]
L0049  ldr      x1, [x8]
L0050  bl       ext_0006
L0051  cmp      x19, #0
L0052  cset     w8, eq
L0053  orn      w8, w8, w20
L0054  tbnz     w8, #0, L0072
L0055  cbz      x21, L0075
L0056  ldr      w8, [x21, #0x10]
L0057  cmp      w8, #1
L0058  b.lt     L0075
L0059  mov      x20, x0
L0060  cbz      x0, L0081
L0061  ldr      w21, [x20, #0xf4]
L0062  mov      x0, x19
L0063  mov      x2, xzr
L0064  cmp      w21, #1
L0065  cset     w1, lt
L0066  bl       RedNoteBaseItem::set_SelfNote@M19475
L0067  cmp      w21, #0
L0068  b.gt     L0072
L0069  ldr      w8, [x20, #0xf4]
L0070  add      w8, w8, #1
L0071  str      w8, [x20, #0xf4]
L0072  ldp      x19, x30, [sp, #0x10]
L0073  ldp      x21, x20, [sp], #0x20
L0074  ret
L0075  mov      x0, x19
L0076  ldp      x19, x30, [sp, #0x10]
L0077  mov      w1, wzr
L0078  mov      x2, xzr
L0079  ldp      x21, x20, [sp], #0x20
L0080  b        RedNoteBaseItem::set_SelfNote@M19475
L0081  bl       ext_0007

; 11872  C4Game.TourDataMgr::IsShowFastTourRedDot
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_0000
L0004  adrp     x21, ext_0001
L0005  ldrb     w8, [x20, #0x355]
L0006  ldr      x21, [x21, #0x978]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0026
L0009  adrp     x0, ext_0002
L0010  ldr      x0, [x0, #0xd8]
L0011  bl       ext_0003
L0012  adrp     x0, ext_0004
L0013  ldr      x0, [x0, #0x920]
L0014  bl       ext_0003
L0015  adrp     x0, ext_0005
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_0003
L0018  adrp     x0, ext_0001
L0019  ldr      x0, [x0, #0x978]
L0020  bl       ext_0003
L0021  adrp     x0, ext_0006
L0022  ldr      x0, [x0, #0xf98]
L0023  bl       ext_0003
L0024  mov      w8, #1
L0025  strb     w8, [x20, #0x355]
L0026  ldr      x0, [x21]
L0027  bl       ext_0007
L0028  cbz      x0, L0104
L0029  adrp     x8, ext_0005
L0030  ldr      x8, [x8, #0xcb0]
L0031  ldr      x1, [x8]
L0032  bl       ext_0008
L0033  cbz      x0, L0104
L0034  mov      x20, x0
L0035  ldr      x0, [x0, #0x18]
L0036  mov      x1, xzr
L0037  bl       ext_0009
L0038  tbnz     w0, #0, L0099
L0039  adrp     x8, ext_0004
L0040  ldr      x8, [x8, #0x920]
L0041  ldr      x21, [x20, #0x18]
L0042  mov      w1, #1
L0043  ldr      x0, [x8]
L0044  bl       ext_0010
L0045  cbz      x0, L0104
L0046  ldr      w8, [x0, #0x18]
L0047  mov      x1, x0
L0048  cbz      w8, L0105
L0049  mov      w8, #0x5f
L0050  strh     w8, [x1, #0x20]
L0051  cbz      x21, L0104
L0052  mov      x0, x21
L0053  mov      x2, xzr
L0054  bl       ext_0011
L0055  cbz      x0, L0104
L0056  ldr      w8, [x0, #0x18]
L0057  adrp     x23, ext_0006
L0058  ldr      x23, [x23, #0xf98]
L0059  mov      x22, x0
L0060  cmp      w8, #1
L0061  b.le     L0092
L0062  ldr      x0, [x22, #0x20]
L0063  mov      x1, xzr
L0064  bl       ext_0012
L0065  ldr      w8, [x22, #0x18]
L0066  cmp      w8, #1
L0067  b.ls     L0105
L0068  mov      x21, x0
L0069  ldr      x0, [x22, #0x28]
L0070  adrp     x22, ext_0002
L0071  ldr      x22, [x22, #0xd8]
L0072  mov      x1, xzr
L0073  bl       ext_0012
L0074  ldr      x8, [x22]
L0075  mov      x22, x0
L0076  mov      x0, x8
L0077  bl       ext_0013
L0078  cbz      x0, L0104
L0079  ldr      x8, [x0, #0x48]
L0080  cbz      x8, L0104
L0081  ldr      x8, [x8, #0x18]
L0082  cmp      x21, x8
L0083  b.ne     L0092
L0084  mov      x1, x22
L0085  bl       TourDataMgr::IsToday@M11874
L0086  tbz      w0, #0, L0099
L0087  ldp      x19, x30, [sp, #0x20]
L0088  ldp      x21, x20, [sp, #0x10]
L0089  mov      w0, wzr
L0090  ldp      x23, x22, [sp], #0x30
L0091  ret
L0092  ldr      x8, [x23]
L0093  mov      x0, x20
L0094  mov      x1, xzr
L0095  ldr      x8, [x8, #0xb8]
L0096  ldr      x8, [x8]
L0097  str      x8, [x20, #0x18]
L0098  bl       BaseClientData::Save@M4070
L0099  mov      x0, x19
L0100  ldp      x19, x30, [sp, #0x20]
L0101  ldp      x21, x20, [sp, #0x10]
L0102  ldp      x23, x22, [sp], #0x30
L0103  b        TourDataMgr::IsEnoughFastTourTili@M11873
L0104  bl       ext_0014
L0105  bl       ext_0015

; 11873  C4Game.TourDataMgr::IsEnoughFastTourTili
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_0000
L0003  adrp     x20, ext_0001
L0004  ldrb     w8, [x19, #0x356]
L0005  ldr      x20, [x20, #0xd8]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_0001
L0008  ldr      x0, [x0, #0xd8]
L0009  bl       ext_0002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x356]
L0012  ldr      x0, [x20]
L0013  bl       ext_0003
L0014  cbz      x0, L0027
L0015  ldr      x0, [x0, #0x48]
L0016  cbz      x0, L0022
L0017  mov      w1, #1
L0018  mov      x2, xzr
L0019  mov      w19, #1
L0020  bl       PlayerData::GetMoney@M9474
L0021  b        L0023
L0022  mov      w19, wzr
L0023  mov      w0, w19
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x20, [sp], #0x20
L0026  ret
L0027  bl       ext_0004

; 11875  C4Game.TourDataMgr::GetFastTourTiliCount
L0000  mov      w0, wzr
L0001  ret
