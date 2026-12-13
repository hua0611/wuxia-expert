; 98431  ActorAttrImpactMgr::.ctor(name)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00184
L0005  adrp     x21, ext_00184
L0006  ldrb     w8, [x22, #0xc3a]
L0007  ldr      x23, [x23, #0x8c8]
L0008  ldr      x21, [x21, #0x8d0]
L0009  mov      x19, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x8d0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x8c8]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x22, #0xc3a]
L0020  ldr      x0, [x23]
L0021  bl       ext_00004
L0022  ldr      x1, [x21]
L0023  mov      x21, x0
L0024  bl       ext_00055
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  str      x21, [x20, #0x18]
L0028  bl       ext_00015
L0029  str      x19, [x20, #0x20]
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldp      x23, x22, [sp], #0x30
L0033  ret

; 98432  ActorAttrImpactMgr::get_listEffect()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 98433  ActorAttrImpactMgr::Merge(other)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc3b]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x8d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x8e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xc3b]
L0016  cbz      x19, L0034
L0017  ldr      x0, [x19, #0x18]
L0018  cbz      x0, L0034
L0019  adrp     x22, ext_00184
L0020  ldr      x22, [x22, #0x8e0]
L0021  mov      w21, wzr
L0022  ldr      w8, [x0, #0x18]
L0023  cmp      w21, w8
L0024  b.ge     L0035
L0025  ldr      x2, [x22]
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  mov      x1, x0
L0029  mov      x0, x20
L0030  bl       ActorAttrImpactMgr::MergeAttrImpactAct
L0031  ldr      x0, [x19, #0x18]
L0032  add      w21, w21, #1
L0033  cbnz     x0, L0022
L0034  bl       ext_00011
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldr      x22, [sp], #0x30
L0038  ret

; 98434  ActorAttrImpactMgr::MergeAttrImpact(impactData)
L0000  b        ActorAttrImpactMgr::MergeAttrImpactAct

; 98435  ActorAttrImpactMgr::MergeAttrImpactAct(impactData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0xc3c]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00184
L0010  ldr      x0, [x0, #0x8e8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x8f0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x8d8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x8e0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x21, #0xc3c]
L0023  ldr      x0, [x20, #0x18]
L0024  cbz      x0, L0114
L0025  ldr      w22, [x0, #0x18]
L0026  cmp      w22, #1
L0027  b.lt     L0055
L0028  adrp     x23, ext_00184
L0029  ldr      x23, [x23, #0x8e0]
L0030  mov      w24, #1
L0031  ldr      x2, [x23]
L0032  sub      w21, w24, #1
L0033  mov      w1, w21
L0034  bl       ext_00039
L0035  cbz      x0, L0114
L0036  cbz      x19, L0114
L0037  ldr      w8, [x0, #0x20]
L0038  ldr      w9, [x19, #0x20]
L0039  cmp      w8, w9
L0040  b.gt     L0059
L0041  ldr      w8, [x0, #0x10]
L0042  ldr      w9, [x19, #0x10]
L0043  cmp      w8, w9
L0044  b.ne     L0049
L0045  ldr      w8, [x0, #0x14]
L0046  ldr      w9, [x19, #0x14]
L0047  cmp      w8, w9
L0048  b.eq     L0108
L0049  cmp      w22, w24
L0050  b.eq     L0058
L0051  ldr      x0, [x20, #0x18]
L0052  add      w24, w24, #1
L0053  cbnz     x0, L0031
L0054  b        L0114
L0055  cbz      x19, L0114
L0056  mov      w21, wzr
L0057  b        L0059
L0058  mov      w21, w22
L0059  mov      x0, x19
L0060  bl       ActorAttrImpactData::Clone
L0061  ldr      x8, [x20, #0x18]
L0062  cbz      x8, L0114
L0063  mov      x9, x0
L0064  cmp      w21, w22
L0065  b.ge     L0077
L0066  adrp     x10, ext_00184
L0067  ldr      x10, [x10, #0x8f0]
L0068  mov      w1, w21
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldr      x3, [x10]
L0072  ldp      x23, x22, [sp, #0x10]
L0073  mov      x0, x8
L0074  mov      x2, x9
L0075  ldr      x24, [sp], #0x40
L0076  b        ext_00121
L0077  adrp     x11, ext_00184
L0078  ldr      x11, [x11, #0x8e8]
L0079  ldr      w12, [x8, #0x1c]
L0080  ldr      x10, [x8, #0x10]
L0081  ldr      x11, [x11]
L0082  add      w12, w12, #1
L0083  str      w12, [x8, #0x1c]
L0084  cbz      x10, L0114
L0085  ldrsw    x12, [x8, #0x18]
L0086  ldr      w13, [x10, #0x18]
L0087  cmp      w12, w13
L0088  b.hs     L0098
L0089  add      w11, w12, #1
L0090  add      x10, x10, x12, lsl #3
L0091  str      w11, [x8, #0x18]
L0092  str      x9, [x10, #0x20]
L0093  ldp      x19, x30, [sp, #0x30]
L0094  ldp      x21, x20, [sp, #0x20]
L0095  ldp      x23, x22, [sp, #0x10]
L0096  ldr      x24, [sp], #0x40
L0097  ret
L0098  ldr      x10, [x11, #0x20]
L0099  ldp      x19, x30, [sp, #0x30]
L0100  ldp      x21, x20, [sp, #0x20]
L0101  ldp      x23, x22, [sp, #0x10]
L0102  ldr      x10, [x10, #0xc0]
L0103  mov      x0, x8
L0104  mov      x1, x9
L0105  ldr      x2, [x10, #0x70]
L0106  ldr      x24, [sp], #0x40
L0107  b        ext_00075
L0108  mov      x1, x19
L0109  ldp      x19, x30, [sp, #0x30]
L0110  ldp      x21, x20, [sp, #0x20]
L0111  ldp      x23, x22, [sp, #0x10]
L0112  ldr      x24, [sp], #0x40
L0113  b        ActorAttrImpactData::Merge
L0114  bl       ext_00011

; 98436  ActorAttrImpactMgr::AddAttrImpact(dataType, addType, val)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xc3d]
L0006  mov      x19, x3
L0007  mov      w21, w2
L0008  mov      w20, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc90]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xc98]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xc88]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0xc3d]
L0022  cbz      w20, L0051
L0023  adrp     x24, ext_00191
L0024  ldr      x24, [x24, #0xc88]
L0025  ldr      x0, [x24]
L0026  bl       ext_00030
L0027  cbz      x0, L0056
L0028  adrp     x8, ext_00191
L0029  ldr      x8, [x8, #0xc90]
L0030  ldr      x1, [x8]
L0031  bl       ext_00058
L0032  cbz      x0, L0056
L0033  mov      x23, x0
L0034  stp      w21, w20, [x0, #0x10]
L0035  str      x19, [x0, #0x18]
L0036  mov      x0, x22
L0037  mov      x1, x23
L0038  bl       ActorAttrImpactMgr::MergeAttrImpactAct
L0039  ldr      x0, [x24]
L0040  bl       ext_00030
L0041  cbz      x0, L0056
L0042  adrp     x8, ext_00191
L0043  ldr      x8, [x8, #0xc98]
L0044  mov      x1, x23
L0045  ldp      x19, x30, [sp, #0x30]
L0046  ldp      x21, x20, [sp, #0x20]
L0047  ldr      x2, [x8]
L0048  ldp      x23, x22, [sp, #0x10]
L0049  ldr      x24, [sp], #0x40
L0050  b        ext_00065
L0051  ldp      x19, x30, [sp, #0x30]
L0052  ldp      x21, x20, [sp, #0x20]
L0053  ldp      x23, x22, [sp, #0x10]
L0054  ldr      x24, [sp], #0x40
L0055  ret
L0056  bl       ext_00011

; 98437  ActorAttrImpactMgr::AddAttrImpact(attrData, additiveVal)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  cbz      x1, L0031
L0004  ldr      x8, [x1, #0x18]
L0005  mov      x20, x1
L0006  cmp      w8, #1
L0007  b.lt     L0026
L0008  mov      x19, x2
L0009  mov      x21, x0
L0010  mov      x22, xzr
L0011  and      x8, x8, #0xffffffff
L0012  add      x23, x20, #0x20
L0013  cmp      x22, w8, uxtw
L0014  b.hs     L0030
L0015  ldr      x1, [x23, x22, lsl #3]
L0016  cbz      x1, L0022
L0017  ldrh     w8, [x1, #0x10]
L0018  cbz      w8, L0022
L0019  mov      x0, x21
L0020  mov      x2, x19
L0021  bl       ActorAttrImpactMgr::AddAttrImpact
L0022  ldr      w8, [x20, #0x18]
L0023  add      x22, x22, #1
L0024  cmp      x22, w8, sxtw
L0025  b.lt     L0013
L0026  ldp      x19, x30, [sp, #0x20]
L0027  ldp      x21, x20, [sp, #0x10]
L0028  ldp      x23, x22, [sp], #0x30
L0029  ret
L0030  bl       ext_00012
L0031  bl       ext_00011

; 98438  ActorAttrImpactMgr::AddAttrImpact(resData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xc3e]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xc3e]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x0, x20
L0022  mov      x1, x19
L0023  ldp      x19, x30, [sp, #0x20]
L0024  ldr      x2, [x8, #0x30]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldr      x22, [sp], #0x30
L0027  b        ActorAttrImpactMgr::AddAttrImpact

; 98439  ActorAttrImpactMgr::AddAttrImpact(resData, additiveVal)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xc3f]
L0005  mov      x20, x2
L0006  mov      x21, x1
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xc3f]
L0014  cbz      x21, L0054
L0015  ldrh     w8, [x21, #0x10]
L0016  cbz      w8, L0031
L0017  adrp     x23, ext_00001
L0018  ldr      x23, [x23, #0x698]
L0019  ldr      x22, [x21, #0x18]
L0020  ldr      x0, [x23]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x23]
L0025  ldr      x8, [x0, #0xb8]
L0026  mov      x0, x22
L0027  mov      x2, xzr
L0028  ldr      x1, [x8, #0x30]
L0029  bl       FP::op_Equality
L0030  tbz      w0, #0, L0035
L0031  ldp      x19, x30, [sp, #0x20]
L0032  ldp      x21, x20, [sp, #0x10]
L0033  ldp      x23, x22, [sp], #0x30
L0034  ret
L0035  ldr      x0, [x23]
L0036  ldrsh    w23, [x21, #0x10]
L0037  ldrb     w22, [x21, #0x12]
L0038  ldr      x21, [x21, #0x18]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      x0, x21
L0043  mov      x1, x20
L0044  mov      x2, xzr
L0045  bl       FP::op_Addition
L0046  mov      x3, x0
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      w1, w23
L0051  mov      w2, w22
L0052  ldp      x23, x22, [sp], #0x30
L0053  b        ActorAttrImpactMgr::AddAttrImpact
L0054  bl       ext_00011

; 98440  ActorAttrImpactMgr::AddAttrImpact(attrData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc40]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc40]
L0013  cbz      x19, L0042
L0014  ldrh     w8, [x19, #0x10]
L0015  cbz      w8, L0030
L0016  adrp     x22, ext_00001
L0017  ldr      x22, [x22, #0x698]
L0018  ldr      x21, [x19, #0x18]
L0019  ldr      x0, [x22]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0024
L0022  bl       ext_00016
L0023  ldr      x0, [x22]
L0024  ldr      x8, [x0, #0xb8]
L0025  mov      x0, x21
L0026  mov      x2, xzr
L0027  ldr      x1, [x8, #0x30]
L0028  bl       FP::op_Equality
L0029  tbz      w0, #0, L0034
L0030  ldp      x19, x30, [sp, #0x20]
L0031  ldp      x21, x20, [sp, #0x10]
L0032  ldr      x22, [sp], #0x30
L0033  ret
L0034  ldrsh    w1, [x19, #0x10]
L0035  ldrb     w2, [x19, #0x12]
L0036  ldr      x3, [x19, #0x18]
L0037  mov      x0, x20
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  b        ActorAttrImpactMgr::AddAttrImpact
L0042  bl       ext_00011

; 98441  ActorAttrImpactMgr::ClearImpact()
L0000  sub      sp, sp, #0x80
L0001  stp      x25, x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0xc41]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0035
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcc8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00184
L0013  ldr      x0, [x0, #0x8f8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x900]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x908]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00191
L0022  ldr      x0, [x0, #0xc98]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00191
L0025  ldr      x0, [x0, #0xc88]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00184
L0028  ldr      x0, [x0, #0x910]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00184
L0031  ldr      x0, [x0, #0x918]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x20, #0xc41]
L0035  stp      xzr, xzr, [sp, #0x28]
L0036  str      xzr, [sp, #0x20]
L0037  ldr      x0, [x19, #0x18]
L0038  cbz      x0, L0147
L0039  adrp     x8, ext_00184
L0040  ldr      x8, [x8, #0x918]
L0041  adrp     x23, ext_00184
L0042  adrp     x24, ext_00191
L0043  ldr      x23, [x23, #0x900]
L0044  ldr      x24, [x24, #0xc88]
L0045  ldr      x1, [x8]
L0046  adrp     x25, ext_00191
L0047  adrp     x22, ext_00001
L0048  adrp     x21, ext_00184
L0049  ldr      x25, [x25, #0xc98]
L0050  ldr      x22, [x22, #0xcc8]
L0051  ldr      x21, [x21, #0x8f8]
L0052  add      x8, sp, #8
L0053  bl       ext_00126
L0054  ldur     q0, [sp, #8]
L0055  ldr      x8, [sp, #0x18]
L0056  str      q0, [sp, #0x20]
L0057  str      x8, [sp, #0x30]
L0058  ldr      x1, [x23]
L0059  add      x0, sp, #0x20
L0060  bl       ext_00127
L0061  tbz      w0, #0, L0070
L0062  ldr      x20, [sp, #0x30]
L0063  ldr      x0, [x24]
L0064  bl       ext_00030
L0065  cbz      x0, L0146
L0066  ldr      x2, [x25]
L0067  mov      x1, x20
L0068  bl       ext_00065
L0069  b        L0058
L0070  ldr      x1, [x21]
L0071  add      x0, sp, #0x20
L0072  bl       ext_00128
L0073  ldr      x8, [x19, #0x18]
L0074  cbz      x8, L0147
L0075  ldp      w2, w9, [x8, #0x18]
L0076  add      w9, w9, #1
L0077  cmp      w2, #1
L0078  stp      wzr, w9, [x8, #0x18]
L0079  b.lt     L0084
L0080  ldr      x0, [x8, #0x10]
L0081  mov      w1, wzr
L0082  mov      x3, xzr
L0083  bl       ext_00059
L0084  ldr      x0, [x22]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0089
L0087  bl       ext_00016
L0088  ldr      x0, [x22]
L0089  ldr      x8, [x0, #0xb8]
L0090  ldr      x9, [x8]
L0091  cbz      x9, L0147
L0092  ldp      w2, w10, [x9, #0x18]
L0093  add      w10, w10, #1
L0094  cmp      w2, #1
L0095  stp      wzr, w10, [x9, #0x18]
L0096  b.lt     L0103
L0097  ldr      x0, [x9, #0x10]
L0098  mov      w1, wzr
L0099  mov      x3, xzr
L0100  bl       ext_00059
L0101  ldr      x8, [x22]
L0102  ldr      x8, [x8, #0xb8]
L0103  ldr      x9, [x8, #0x10]
L0104  cbz      x9, L0147
L0105  ldp      w2, w10, [x9, #0x18]
L0106  add      w10, w10, #1
L0107  cmp      w2, #1
L0108  stp      wzr, w10, [x9, #0x18]
L0109  b.lt     L0116
L0110  ldr      x0, [x9, #0x10]
L0111  mov      w1, wzr
L0112  mov      x3, xzr
L0113  bl       ext_00059
L0114  ldr      x8, [x22]
L0115  ldr      x8, [x8, #0xb8]
L0116  ldr      x9, [x8, #8]
L0117  cbz      x9, L0147
L0118  ldp      w2, w10, [x9, #0x18]
L0119  add      w10, w10, #1
L0120  cmp      w2, #1
L0121  stp      wzr, w10, [x9, #0x18]
L0122  b.lt     L0129
L0123  ldr      x0, [x9, #0x10]
L0124  mov      w1, wzr
L0125  mov      x3, xzr
L0126  bl       ext_00059
L0127  ldr      x8, [x22]
L0128  ldr      x8, [x8, #0xb8]
L0129  ldr      x8, [x8, #0x18]
L0130  cbz      x8, L0147
L0131  ldp      w2, w9, [x8, #0x18]
L0132  add      w9, w9, #1
L0133  cmp      w2, #1
L0134  stp      wzr, w9, [x8, #0x18]
L0135  b.lt     L0140
L0136  ldr      x0, [x8, #0x10]
L0137  mov      w1, wzr
L0138  mov      x3, xzr
L0139  bl       ext_00059
L0140  ldp      x19, x30, [sp, #0x70]
L0141  ldp      x21, x20, [sp, #0x60]
L0142  ldp      x23, x22, [sp, #0x50]
L0143  ldp      x25, x24, [sp, #0x40]
L0144  add      sp, sp, #0x80
L0145  ret
L0146  bl       ext_00011
L0147  bl       ext_00011
L0148  b        L0151
L0149  b        L0151
L0150  b        L0151
L0151  mov      x20, x0
L0152  cmp      w1, #1
L0153  b.ne     L0166
L0154  mov      x0, x20
L0155  bl       ext_00129
L0156  ldr      x21, [x0]
L0157  bl       ext_00130
L0158  adrp     x8, ext_00184
L0159  ldr      x8, [x8, #0x8f8]
L0160  add      x0, sp, #0x20
L0161  ldr      x1, [x8]
L0162  bl       ext_00128
L0163  cbz      x21, L0073
L0164  mov      x0, x21
L0165  bl       ext_00131
L0166  mov      x21, xzr
L0167  b        L0169
L0168  mov      x20, x0
L0169  adrp     x8, ext_00184
L0170  ldr      x8, [x8, #0x8f8]
L0171  ldr      x1, [x8]
L0172  add      x0, sp, #0x20
L0173  bl       ext_00128
L0174  cbnz     x21, L0177
L0175  mov      x0, x20
L0176  bl       ext_00132
L0177  mov      x0, x21
L0178  bl       ext_00131
L0179  bl       ext_00133

; 98442  ActorAttrImpactMgr::SetDirty()
L0000  ldr      x8, [x0, #0x10]
L0001  cbz      x8, L0006
L0002  ldr      x2, [x8, #0x18]
L0003  ldr      x0, [x8, #0x40]
L0004  ldr      x1, [x8, #0x28]
L0005  br       x2
L0006  ret

; 98443  ActorAttrImpactMgr::MergeAttrImpactList(attrImpactList, resultMgr)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc42]
L0005  mov      x19, x1
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0022
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xcc8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x920]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x928]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x930]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xc42]
L0022  ldr      x0, [x19]
L0023  cbz      x0, L0027
L0024  bl       ActorAttrImpactMgr::ClearImpact
L0025  cbnz     x20, L0038
L0026  b        L0063
L0027  adrp     x8, ext_00001
L0028  ldr      x8, [x8, #0xcc8]
L0029  adrp     x21, ext_00184
L0030  ldr      x0, [x8]
L0031  ldr      x21, [x21, #0x930]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x21, x0
L0035  bl       ActorAttrImpactMgr::.ctor
L0036  str      x21, [x19]
L0037  cbz      x20, L0063
L0038  ldr      w8, [x20, #0x18]
L0039  ldr      x21, [x19]
L0040  cmp      w8, #1
L0041  b.lt     L0058
L0042  adrp     x23, ext_00184
L0043  ldr      x23, [x23, #0x928]
L0044  mov      w22, wzr
L0045  ldr      x2, [x23]
L0046  mov      x0, x20
L0047  mov      w1, w22
L0048  bl       ext_00039
L0049  cbz      x21, L0063
L0050  mov      x1, x0
L0051  mov      x0, x21
L0052  bl       ActorAttrImpactMgr::Merge
L0053  ldr      w8, [x20, #0x18]
L0054  ldr      x21, [x19]
L0055  add      w22, w22, #1
L0056  cmp      w22, w8
L0057  b.lt     L0045
L0058  mov      x0, x21
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  ldp      x23, x22, [sp], #0x30
L0062  ret
L0063  bl       ext_00011

; 98444  ActorAttrImpactMgr::RefreshFinalAttr(attrData)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x21, #0xc43]
L0007  ldr      x23, [x23, #0xcc8]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcc8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00184
L0015  ldr      x0, [x0, #0x8e8]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x910]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00184
L0021  ldr      x0, [x0, #0x8d8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00184
L0024  ldr      x0, [x0, #0x8e0]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x21, #0xc43]
L0028  ldr      x0, [x23]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x23]
L0033  ldr      x8, [x0, #0xb8]
L0034  ldr      x9, [x8]
L0035  cbz      x9, L0196
L0036  ldp      w2, w10, [x9, #0x18]
L0037  add      w10, w10, #1
L0038  cmp      w2, #1
L0039  stp      wzr, w10, [x9, #0x18]
L0040  b.lt     L0047
L0041  ldr      x0, [x9, #0x10]
L0042  mov      w1, wzr
L0043  mov      x3, xzr
L0044  bl       ext_00059
L0045  ldr      x8, [x23]
L0046  ldr      x8, [x8, #0xb8]
L0047  ldr      x9, [x8, #0x10]
L0048  cbz      x9, L0196
L0049  ldp      w2, w10, [x9, #0x18]
L0050  add      w10, w10, #1
L0051  cmp      w2, #1
L0052  stp      wzr, w10, [x9, #0x18]
L0053  b.lt     L0060
L0054  ldr      x0, [x9, #0x10]
L0055  mov      w1, wzr
L0056  mov      x3, xzr
L0057  bl       ext_00059
L0058  ldr      x8, [x23]
L0059  ldr      x8, [x8, #0xb8]
L0060  ldr      x9, [x8, #8]
L0061  cbz      x9, L0196
L0062  ldp      w2, w10, [x9, #0x18]
L0063  add      w10, w10, #1
L0064  cmp      w2, #1
L0065  stp      wzr, w10, [x9, #0x18]
L0066  b.lt     L0073
L0067  ldr      x0, [x9, #0x10]
L0068  mov      w1, wzr
L0069  mov      x3, xzr
L0070  bl       ext_00059
L0071  ldr      x8, [x23]
L0072  ldr      x8, [x8, #0xb8]
L0073  ldr      x8, [x8, #0x18]
L0074  cbz      x8, L0196
L0075  ldp      w2, w9, [x8, #0x18]
L0076  add      w9, w9, #1
L0077  cmp      w2, #1
L0078  stp      wzr, w9, [x8, #0x18]
L0079  b.lt     L0084
L0080  ldr      x0, [x8, #0x10]
L0081  mov      w1, wzr
L0082  mov      x3, xzr
L0083  bl       ext_00059
L0084  ldr      x0, [x20, #0x18]
L0085  cbz      x0, L0196
L0086  adrp     x24, ext_00184
L0087  adrp     x25, ext_00184
L0088  ldr      x24, [x24, #0x8e0]
L0089  ldr      x25, [x25, #0x8e8]
L0090  mov      w21, wzr
L0091  ldr      w8, [x0, #0x18]
L0092  cmp      w21, w8
L0093  b.ge     L0197
L0094  ldr      x2, [x24]
L0095  mov      w1, w21
L0096  bl       ext_00039
L0097  cbz      x0, L0196
L0098  ldr      w8, [x0, #0x10]
L0099  cmp      w8, #1
L0100  b.ne     L0111
L0101  ldr      x0, [x23]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0106
L0104  bl       ext_00016
L0105  ldr      x0, [x23]
L0106  ldr      x8, [x20, #0x18]
L0107  cbz      x8, L0196
L0108  ldr      x9, [x0, #0xb8]
L0109  ldr      x22, [x9]
L0110  b        L0167
L0111  ldr      x0, [x20, #0x18]
L0112  cbz      x0, L0196
L0113  ldr      x2, [x24]
L0114  mov      w1, w21
L0115  bl       ext_00039
L0116  cbz      x0, L0196
L0117  ldr      w8, [x0, #0x10]
L0118  cmp      w8, #2
L0119  b.ne     L0130
L0120  ldr      x0, [x23]
L0121  ldr      w8, [x0, #0xe0]
L0122  cbnz     w8, L0125
L0123  bl       ext_00016
L0124  ldr      x0, [x23]
L0125  ldr      x8, [x20, #0x18]
L0126  cbz      x8, L0196
L0127  ldr      x9, [x0, #0xb8]
L0128  ldr      x22, [x9, #8]
L0129  b        L0167
L0130  ldr      x0, [x20, #0x18]
L0131  cbz      x0, L0196
L0132  ldr      x2, [x24]
L0133  mov      w1, w21
L0134  bl       ext_00039
L0135  cbz      x0, L0196
L0136  ldr      w8, [x0, #0x10]
L0137  cmp      w8, #3
L0138  b.ne     L0149
L0139  ldr      x0, [x23]
L0140  ldr      w8, [x0, #0xe0]
L0141  cbnz     w8, L0144
L0142  bl       ext_00016
L0143  ldr      x0, [x23]
L0144  ldr      x8, [x20, #0x18]
L0145  cbz      x8, L0196
L0146  ldr      x9, [x0, #0xb8]
L0147  ldr      x22, [x9, #0x10]
L0148  b        L0167
L0149  ldr      x0, [x20, #0x18]
L0150  cbz      x0, L0196
L0151  ldr      x2, [x24]
L0152  mov      w1, w21
L0153  bl       ext_00039
L0154  cbz      x0, L0196
L0155  ldr      w8, [x0, #0x10]
L0156  cmp      w8, #4
L0157  b.ne     L0193
L0158  ldr      x0, [x23]
L0159  ldr      w8, [x0, #0xe0]
L0160  cbnz     w8, L0163
L0161  bl       ext_00016
L0162  ldr      x0, [x23]
L0163  ldr      x8, [x20, #0x18]
L0164  cbz      x8, L0196
L0165  ldr      x9, [x0, #0xb8]
L0166  ldr      x22, [x9, #0x18]
L0167  ldr      x2, [x24]
L0168  mov      x0, x8
L0169  mov      w1, w21
L0170  bl       ext_00039
L0171  cbz      x22, L0196
L0172  ldr      w10, [x22, #0x1c]
L0173  ldr      x8, [x22, #0x10]
L0174  ldr      x9, [x25]
L0175  add      w10, w10, #1
L0176  str      w10, [x22, #0x1c]
L0177  cbz      x8, L0196
L0178  ldrsw    x10, [x22, #0x18]
L0179  ldr      w11, [x8, #0x18]
L0180  mov      x1, x0
L0181  cmp      w10, w11
L0182  b.hs     L0188
L0183  add      w9, w10, #1
L0184  add      x8, x8, x10, lsl #3
L0185  str      w9, [x22, #0x18]
L0186  str      x1, [x8, #0x20]
L0187  b        L0193
L0188  ldr      x8, [x9, #0x20]
L0189  mov      x0, x22
L0190  ldr      x8, [x8, #0xc0]
L0191  ldr      x2, [x8, #0x70]
L0192  bl       ext_00075
L0193  ldr      x0, [x20, #0x18]
L0194  add      w21, w21, #1
L0195  cbnz     x0, L0091
L0196  bl       ext_00011
L0197  ldr      x0, [x23]
L0198  ldr      w8, [x0, #0xe0]
L0199  cbnz     w8, L0202
L0200  bl       ext_00016
L0201  ldr      x0, [x23]
L0202  ldr      x8, [x0, #0xb8]
L0203  mov      x1, x19
L0204  ldr      x2, [x8]
L0205  bl       ActorAttrImpactMgr::CalAttrList
L0206  ldr      x8, [x23]
L0207  mov      x1, x19
L0208  ldr      x8, [x8, #0xb8]
L0209  ldr      x2, [x8, #8]
L0210  bl       ActorAttrImpactMgr::CalAttrList
L0211  ldr      x8, [x23]
L0212  mov      x1, x19
L0213  ldr      x8, [x8, #0xb8]
L0214  ldr      x2, [x8, #0x10]
L0215  bl       ActorAttrImpactMgr::CalAttrList
L0216  ldr      x8, [x23]
L0217  mov      x1, x19
L0218  ldp      x19, x30, [sp, #0x30]
L0219  ldp      x21, x20, [sp, #0x20]
L0220  ldr      x8, [x8, #0xb8]
L0221  ldp      x23, x22, [sp, #0x10]
L0222  ldr      x2, [x8, #0x18]
L0223  ldp      x25, x24, [sp], #0x40
L0224  b        ActorAttrImpactMgr::CalAttrList

; 98445  ActorAttrImpactMgr::CalAttrList(attrData, listAttr)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0xc44]
L0005  mov      x19, x2
L0006  mov      x20, x1
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0x8d8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00184
L0012  ldr      x0, [x0, #0x8e0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0xc44]
L0016  cbz      x19, L0038
L0017  ldr      w22, [x19, #0x18]
L0018  cmp      w22, #1
L0019  b.lt     L0034
L0020  adrp     x23, ext_00184
L0021  ldr      x23, [x23, #0x8e0]
L0022  mov      w21, wzr
L0023  ldr      x2, [x23]
L0024  mov      x0, x19
L0025  mov      w1, w21
L0026  bl       ext_00039
L0027  cbz      x20, L0038
L0028  mov      x1, x0
L0029  mov      x0, x20
L0030  bl       ActorAttrData::CalImpact
L0031  add      w21, w21, #1
L0032  cmp      w22, w21
L0033  b.ne     L0023
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldp      x23, x22, [sp], #0x30
L0037  ret
L0038  bl       ext_00011

; 98446  ActorAttrImpactMgr::RefreshGlobalFinalAttr(attrList)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x20, #0xc45]
L0007  ldr      x23, [x23, #0xcc8]
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcc8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x8e8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00184
L0020  ldr      x0, [x0, #0x910]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00184
L0023  ldr      x0, [x0, #0x8d8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00184
L0026  ldr      x0, [x0, #0x8e0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x20, #0xc45]
L0030  ldr      x0, [x23]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x23]
L0035  ldr      x8, [x0, #0xb8]
L0036  ldr      x9, [x8]
L0037  cbz      x9, L0222
L0038  ldp      w2, w10, [x9, #0x18]
L0039  add      w10, w10, #1
L0040  cmp      w2, #1
L0041  stp      wzr, w10, [x9, #0x18]
L0042  b.lt     L0049
L0043  ldr      x0, [x9, #0x10]
L0044  mov      w1, wzr
L0045  mov      x3, xzr
L0046  bl       ext_00059
L0047  ldr      x8, [x23]
L0048  ldr      x8, [x8, #0xb8]
L0049  ldr      x9, [x8, #0x10]
L0050  cbz      x9, L0222
L0051  ldp      w2, w10, [x9, #0x18]
L0052  add      w10, w10, #1
L0053  cmp      w2, #1
L0054  stp      wzr, w10, [x9, #0x18]
L0055  b.lt     L0062
L0056  ldr      x0, [x9, #0x10]
L0057  mov      w1, wzr
L0058  mov      x3, xzr
L0059  bl       ext_00059
L0060  ldr      x8, [x23]
L0061  ldr      x8, [x8, #0xb8]
L0062  ldr      x9, [x8, #8]
L0063  cbz      x9, L0222
L0064  ldp      w2, w10, [x9, #0x18]
L0065  add      w10, w10, #1
L0066  cmp      w2, #1
L0067  stp      wzr, w10, [x9, #0x18]
L0068  b.lt     L0075
L0069  ldr      x0, [x9, #0x10]
L0070  mov      w1, wzr
L0071  mov      x3, xzr
L0072  bl       ext_00059
L0073  ldr      x8, [x23]
L0074  ldr      x8, [x8, #0xb8]
L0075  ldr      x8, [x8, #0x18]
L0076  cbz      x8, L0222
L0077  ldp      w2, w9, [x8, #0x18]
L0078  adrp     x20, ext_00001
L0079  ldr      x20, [x20, #0x698]
L0080  add      w9, w9, #1
L0081  cmp      w2, #1
L0082  stp      wzr, w9, [x8, #0x18]
L0083  b.lt     L0088
L0084  ldr      x0, [x8, #0x10]
L0085  mov      w1, wzr
L0086  mov      x3, xzr
L0087  bl       ext_00059
L0088  ldr      x0, [x20]
L0089  ldr      w8, [x0, #0xe0]
L0090  cbnz     w8, L0093
L0091  bl       ext_00016
L0092  ldr      x0, [x20]
L0093  cbz      x19, L0222
L0094  ldr      x8, [x0, #0xb8]
L0095  ldr      w9, [x19, #0x18]
L0096  ldr      x20, [x8, #0x30]
L0097  cmp      w9, #1
L0098  b.lt     L0197
L0099  adrp     x24, ext_00184
L0100  adrp     x25, ext_00184
L0101  ldr      x24, [x24, #0x8e0]
L0102  ldr      x25, [x25, #0x8e8]
L0103  mov      w21, wzr
L0104  ldr      x2, [x24]
L0105  mov      x0, x19
L0106  mov      w1, w21
L0107  bl       ext_00039
L0108  cbz      x0, L0222
L0109  ldr      w8, [x0, #0x10]
L0110  cmp      w8, #1
L0111  b.ne     L0120
L0112  ldr      x0, [x23]
L0113  ldr      w8, [x0, #0xe0]
L0114  cbnz     w8, L0117
L0115  bl       ext_00016
L0116  ldr      x0, [x23]
L0117  ldr      x8, [x0, #0xb8]
L0118  ldr      x22, [x8]
L0119  b        L0167
L0120  ldr      x2, [x24]
L0121  mov      x0, x19
L0122  mov      w1, w21
L0123  bl       ext_00039
L0124  cbz      x0, L0222
L0125  ldr      w8, [x0, #0x10]
L0126  cmp      w8, #2
L0127  b.ne     L0136
L0128  ldr      x0, [x23]
L0129  ldr      w8, [x0, #0xe0]
L0130  cbnz     w8, L0133
L0131  bl       ext_00016
L0132  ldr      x0, [x23]
L0133  ldr      x8, [x0, #0xb8]
L0134  ldr      x22, [x8, #8]
L0135  b        L0167
L0136  ldr      x2, [x24]
L0137  mov      x0, x19
L0138  mov      w1, w21
L0139  bl       ext_00039
L0140  cbz      x0, L0222
L0141  ldr      w8, [x0, #0x10]
L0142  cmp      w8, #3
L0143  b.ne     L0152
L0144  ldr      x0, [x23]
L0145  ldr      w8, [x0, #0xe0]
L0146  cbnz     w8, L0149
L0147  bl       ext_00016
L0148  ldr      x0, [x23]
L0149  ldr      x8, [x0, #0xb8]
L0150  ldr      x22, [x8, #0x10]
L0151  b        L0167
L0152  ldr      x2, [x24]
L0153  mov      x0, x19
L0154  mov      w1, w21
L0155  bl       ext_00039
L0156  cbz      x0, L0222
L0157  ldr      w8, [x0, #0x10]
L0158  cmp      w8, #4
L0159  b.ne     L0193
L0160  ldr      x0, [x23]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0165
L0163  bl       ext_00016
L0164  ldr      x0, [x23]
L0165  ldr      x8, [x0, #0xb8]
L0166  ldr      x22, [x8, #0x18]
L0167  ldr      x2, [x24]
L0168  mov      x0, x19
L0169  mov      w1, w21
L0170  bl       ext_00039
L0171  cbz      x22, L0222
L0172  ldr      w10, [x22, #0x1c]
L0173  ldr      x8, [x22, #0x10]
L0174  ldr      x9, [x25]
L0175  add      w10, w10, #1
L0176  str      w10, [x22, #0x1c]
L0177  cbz      x8, L0222
L0178  ldrsw    x10, [x22, #0x18]
L0179  ldr      w11, [x8, #0x18]
L0180  mov      x1, x0
L0181  cmp      w10, w11
L0182  b.hs     L0188
L0183  add      w9, w10, #1
L0184  add      x8, x8, x10, lsl #3
L0185  str      w9, [x22, #0x18]
L0186  str      x1, [x8, #0x20]
L0187  b        L0193
L0188  ldr      x8, [x9, #0x20]
L0189  mov      x0, x22
L0190  ldr      x8, [x8, #0xc0]
L0191  ldr      x2, [x8, #0x70]
L0192  bl       ext_00075
L0193  ldr      w8, [x19, #0x18]
L0194  add      w21, w21, #1
L0195  cmp      w21, w8
L0196  b.lt     L0104
L0197  ldr      x0, [x23]
L0198  ldr      w8, [x0, #0xe0]
L0199  cbnz     w8, L0202
L0200  bl       ext_00016
L0201  ldr      x0, [x23]
L0202  ldr      x8, [x0, #0xb8]
L0203  mov      x0, x20
L0204  ldr      x1, [x8]
L0205  bl       ActorAttrImpactMgr::CalGlobalAttrList
L0206  ldr      x8, [x23]
L0207  ldr      x8, [x8, #0xb8]
L0208  ldr      x1, [x8, #8]
L0209  bl       ActorAttrImpactMgr::CalGlobalAttrList
L0210  ldr      x8, [x23]
L0211  ldr      x8, [x8, #0xb8]
L0212  ldr      x1, [x8, #0x10]
L0213  bl       ActorAttrImpactMgr::CalGlobalAttrList
L0214  ldr      x8, [x23]
L0215  ldp      x19, x30, [sp, #0x30]
L0216  ldp      x21, x20, [sp, #0x20]
L0217  ldp      x23, x22, [sp, #0x10]
L0218  ldr      x8, [x8, #0xb8]
L0219  ldr      x1, [x8, #0x18]
L0220  ldp      x25, x24, [sp], #0x40
L0221  b        ActorAttrImpactMgr::CalGlobalAttrList
L0222  bl       ext_00011

; 98447  ActorAttrImpactMgr::CalGlobalAttrList(value, listAttr)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0xc46]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00184
L0014  ldr      x0, [x0, #0x8d8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00184
L0017  ldr      x0, [x0, #0x8e0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0xc46]
L0021  str      xzr, [sp, #8]
L0022  cbz      x19, L0061
L0023  ldr      w23, [x19, #0x18]
L0024  cmp      w23, #1
L0025  b.lt     L0054
L0026  adrp     x24, ext_00184
L0027  adrp     x25, ext_00001
L0028  ldr      x24, [x24, #0x8e0]
L0029  ldr      x25, [x25, #0x698]
L0030  mov      w21, wzr
L0031  ldr      x2, [x24]
L0032  mov      x0, x19
L0033  mov      w1, w21
L0034  bl       ext_00039
L0035  ldr      x8, [x25]
L0036  mov      x22, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0042
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  ldr      x8, [x25]
L0042  ldr      x8, [x8, #0xb8]
L0043  ldr      x8, [x8, #0x30]
L0044  str      x8, [sp, #8]
L0045  cbz      x22, L0061
L0046  add      x2, sp, #8
L0047  mov      x0, x22
L0048  mov      x1, x20
L0049  bl       ActorAttrImpactData::CalAddVal
L0050  add      w21, w21, #1
L0051  cmp      w23, w21
L0052  mov      x20, x0
L0053  b.ne     L0031
L0054  mov      x0, x20
L0055  ldp      x19, x30, [sp, #0x40]
L0056  ldp      x21, x20, [sp, #0x30]
L0057  ldp      x23, x22, [sp, #0x20]
L0058  ldp      x25, x24, [sp, #0x10]
L0059  add      sp, sp, #0x50
L0060  ret
L0061  bl       ext_00011

; 98448  ActorAttrImpactMgr::.cctor()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x19, ext_00000
L0004  adrp     x22, ext_00184
L0005  adrp     x21, ext_00184
L0006  adrp     x20, ext_00001
L0007  ldrb     w8, [x19, #0xc47]
L0008  ldr      x22, [x22, #0x8c8]
L0009  ldr      x21, [x21, #0x8d0]
L0010  ldr      x20, [x20, #0xcc8]
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcc8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00184
L0016  ldr      x0, [x0, #0x8d0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00184
L0019  ldr      x0, [x0, #0x8c8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x19, #0xc47]
L0023  ldr      x0, [x22]
L0024  bl       ext_00004
L0025  ldr      x1, [x21]
L0026  mov      x19, x0
L0027  bl       ext_00055
L0028  ldr      x8, [x20]
L0029  ldr      x8, [x8, #0xb8]
L0030  str      x19, [x8]
L0031  ldr      x0, [x22]
L0032  bl       ext_00004
L0033  ldr      x1, [x21]
L0034  mov      x19, x0
L0035  bl       ext_00055
L0036  ldr      x8, [x20]
L0037  ldr      x8, [x8, #0xb8]
L0038  str      x19, [x8, #8]
L0039  ldr      x0, [x22]
L0040  bl       ext_00004
L0041  ldr      x1, [x21]
L0042  mov      x19, x0
L0043  bl       ext_00055
L0044  ldr      x8, [x20]
L0045  ldr      x8, [x8, #0xb8]
L0046  str      x19, [x8, #0x10]
L0047  ldr      x0, [x22]
L0048  bl       ext_00004
L0049  ldr      x1, [x21]
L0050  mov      x19, x0
L0051  bl       ext_00055
L0052  ldr      x8, [x20]
L0053  ldr      x8, [x8, #0xb8]
L0054  str      x19, [x8, #0x18]
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldr      x22, [sp], #0x30
L0058  ret
