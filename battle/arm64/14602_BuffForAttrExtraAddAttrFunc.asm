; 98596  BuffForAttrExtraAddAttrFunc::OnCreate()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  adrp     x20, ext_00184
L0006  ldrb     w8, [x21, #0xc7c]
L0007  ldr      x22, [x22, #0xcc8]
L0008  ldr      x20, [x20, #0xa18]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcc8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0xa18]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x21, #0xc7c]
L0022  ldr      x0, [x22]
L0023  bl       ext_00004
L0024  ldr      x1, [x20]
L0025  mov      x20, x0
L0026  bl       ActorAttrImpactMgr::.ctor
L0027  ldr      x8, [x19, #0x20]
L0028  str      x20, [x19, #0x60]
L0029  cbz      x8, L0111
L0030  ldr      x0, [x8, #0x188]
L0031  cbz      x0, L0111
L0032  mov      x1, x20
L0033  bl       ActorData::RegAttrImpact
L0034  ldr      x8, [x19, #0x18]
L0035  cbz      x8, L0111
L0036  ldr      x20, [x8, #0x18]
L0037  cbz      x20, L0111
L0038  adrp     x8, ext_00001
L0039  ldr      x8, [x8, #0x698]
L0040  ldr      x0, [x8]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0044
L0043  bl       ext_00016
L0044  ldr      w8, [x20, #0x18]
L0045  cbz      w8, L0112
L0046  add      x0, x20, #0x20
L0047  mov      x1, xzr
L0048  bl       FP::AsInt
L0049  ldr      x8, [x19, #0x18]
L0050  str      w0, [x19, #0x38]
L0051  cbz      x8, L0111
L0052  ldr      x8, [x8, #0x18]
L0053  cbz      x8, L0111
L0054  ldr      w9, [x8, #0x18]
L0055  cmp      w9, #1
L0056  b.ls     L0112
L0057  add      x0, x8, #0x28
L0058  mov      x1, xzr
L0059  bl       FP::AsInt
L0060  ldr      x8, [x19, #0x18]
L0061  str      w0, [x19, #0x3c]
L0062  cbz      x8, L0111
L0063  ldr      x9, [x8, #0x18]
L0064  cbz      x9, L0111
L0065  ldr      w10, [x9, #0x18]
L0066  cmp      w10, #2
L0067  b.ls     L0112
L0068  ldr      x9, [x9, #0x30]
L0069  str      x9, [x19, #0x40]
L0070  ldr      x8, [x8, #0x18]
L0071  cbz      x8, L0111
L0072  ldr      w9, [x8, #0x18]
L0073  cmp      w9, #3
L0074  b.ls     L0112
L0075  add      x0, x8, #0x38
L0076  mov      x1, xzr
L0077  bl       FP::AsInt
L0078  ldr      x8, [x19, #0x18]
L0079  str      w0, [x19, #0x48]
L0080  cbz      x8, L0111
L0081  ldr      x8, [x8, #0x18]
L0082  cbz      x8, L0111
L0083  ldr      w9, [x8, #0x18]
L0084  cmp      w9, #4
L0085  b.ls     L0112
L0086  add      x0, x8, #0x40
L0087  mov      x1, xzr
L0088  bl       FP::AsInt
L0089  ldr      x8, [x19, #0x18]
L0090  str      w0, [x19, #0x4c]
L0091  cbz      x8, L0111
L0092  ldr      x9, [x8, #0x18]
L0093  cbz      x9, L0111
L0094  ldr      w10, [x9, #0x18]
L0095  cmp      w10, #5
L0096  b.ls     L0112
L0097  ldr      x9, [x9, #0x48]
L0098  str      x9, [x19, #0x50]
L0099  ldr      x8, [x8, #0x18]
L0100  cbz      x8, L0111
L0101  ldr      w9, [x8, #0x18]
L0102  cmp      w9, #6
L0103  b.ls     L0112
L0104  ldr      x8, [x8, #0x50]
L0105  mov      x0, x19
L0106  str      x8, [x19, #0x58]
L0107  ldp      x19, x30, [sp, #0x20]
L0108  ldp      x21, x20, [sp, #0x10]
L0109  ldr      x22, [sp], #0x30
L0110  b        BuffForAttrExtraAddAttrFunc::AddAttr
L0111  bl       ext_00011
L0112  bl       ext_00012

; 98597  BuffForAttrExtraAddAttrFunc::AddAttr()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00184
L0004  ldrb     w8, [x20, #0xc7d]
L0005  ldr      x21, [x21, #0xa20]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00184
L0009  ldr      x0, [x0, #0xa20]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xc7d]
L0013  ldr      x0, [x21]
L0014  bl       ext_00004
L0015  mov      x1, xzr
L0016  mov      x20, x0
L0017  bl       ext_00015
L0018  cbz      x20, L0046
L0019  ldr      w8, [x19, #0x38]
L0020  str      w8, [x20, #0x10]
L0021  ldr      x8, [x19, #0x40]
L0022  str      x8, [x20, #0x18]
L0023  ldr      x8, [x19, #0x48]
L0024  str      x8, [x20, #0x20]
L0025  ldr      x8, [x19, #0x50]
L0026  str      x8, [x20, #0x28]
L0027  ldr      x8, [x19, #0x58]
L0028  str      x8, [x20, #0x30]
L0029  ldr      x8, [x19, #0x20]
L0030  cbz      x8, L0046
L0031  ldr      x8, [x8, #0x188]
L0032  cbz      x8, L0046
L0033  ldr      x0, [x8, #0x28]
L0034  cbz      x0, L0046
L0035  mov      x1, x20
L0036  bl       ActorAttrData::AddAttrCharacteristic
L0037  ldr      x8, [x19, #0x20]
L0038  cbz      x8, L0046
L0039  ldr      x0, [x8, #0x188]
L0040  cbz      x0, L0046
L0041  mov      w8, #1
L0042  strb     w8, [x0, #0x38]
L0043  ldp      x19, x30, [sp, #0x10]
L0044  ldp      x21, x20, [sp], #0x20
L0045  b        ActorData::RefreshAttr
L0046  bl       ext_00011

; 98598  BuffForAttrExtraAddAttrFunc::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
