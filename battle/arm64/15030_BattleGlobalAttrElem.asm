; 101119  BattleGlobalAttrElem::get_Value()
L0000  ldr      x0, [x0, #0x18]
L0001  ret

; 101120  BattleGlobalAttrElem::.ctor(cfg)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00001
L0005  ldrb     w8, [x21, #0x8c7]
L0006  ldr      x22, [x22, #0x750]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcc8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x750]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xc80]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0x8c7]
L0021  ldr      x0, [x22]
L0022  mov      w1, #4
L0023  bl       ext_00007
L0024  str      x0, [x20, #0x28]
L0025  mov      x0, x20
L0026  mov      x1, xzr
L0027  bl       ext_00015
L0028  cbz      x19, L0056
L0029  ldr      x8, [x19, #0x18]
L0030  cbz      x8, L0056
L0031  ldrsh    w8, [x8, #0x10]
L0032  str      w8, [x20, #0x10]
L0033  ldr      x8, [x19, #0x20]
L0034  cbz      x8, L0056
L0035  adrp     x9, ext_00001
L0036  adrp     x21, ext_00191
L0037  ldr      x9, [x9, #0xcc8]
L0038  ldr      x21, [x21, #0xc80]
L0039  mov      w10, #4
L0040  ldr      w12, [x8, #0x18]
L0041  sub      x11, x10, #4
L0042  cmp      x11, w12, sxtw
L0043  b.ge     L0057
L0044  cmp      x11, x12
L0045  b.hs     L0070
L0046  ldr      x12, [x20, #0x28]
L0047  cbz      x12, L0056
L0048  ldr      w13, [x12, #0x18]
L0049  cmp      x11, x13
L0050  b.hs     L0070
L0051  ldr      x8, [x8, x10, lsl #3]
L0052  str      x8, [x12, x10, lsl #3]
L0053  ldr      x8, [x19, #0x20]
L0054  add      x10, x10, #1
L0055  cbnz     x8, L0040
L0056  bl       ext_00011
L0057  ldr      x0, [x9]
L0058  bl       ext_00004
L0059  ldr      x1, [x21]
L0060  mov      x2, xzr
L0061  mov      x21, x0
L0062  bl       ActorAttrImpactMgr::.ctor
L0063  str      x21, [x20, #0x20]
L0064  mov      x0, x20
L0065  mov      x1, x19
L0066  ldp      x19, x30, [sp, #0x20]
L0067  ldp      x21, x20, [sp, #0x10]
L0068  ldr      x22, [sp], #0x30
L0069  b        BattleGlobalAttrElem::CalImpact
L0070  bl       ext_00012

; 101121  BattleGlobalAttrElem::CalImpact(cfg)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  adrp     x22, ext_00191
L0005  ldrb     w8, [x20, #0x8c8]
L0006  ldr      x22, [x22, #0xc88]
L0007  mov      x21, x1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0021
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xc90]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xc98]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xc88]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x20, #0x8c8]
L0021  ldr      x0, [x22]
L0022  bl       ext_00030
L0023  cbz      x0, L0057
L0024  adrp     x8, ext_00191
L0025  ldr      x8, [x8, #0xc90]
L0026  ldr      x1, [x8]
L0027  bl       ext_00058
L0028  cbz      x21, L0057
L0029  ldr      x8, [x21, #0x18]
L0030  cbz      x8, L0057
L0031  mov      x20, x0
L0032  cbz      x0, L0057
L0033  ldr      x3, [x8, #0x18]
L0034  ldrb     w2, [x8, #0x12]
L0035  ldrsh    w1, [x8, #0x10]
L0036  mov      x0, x20
L0037  mov      x4, xzr
L0038  bl       ActorAttrImpactData::UpdateData
L0039  ldr      x0, [x19, #0x20]
L0040  cbz      x0, L0057
L0041  mov      x1, x20
L0042  mov      x2, xzr
L0043  bl       ActorAttrImpactMgr::MergeAttrImpactAct
L0044  ldr      x0, [x22]
L0045  bl       ext_00030
L0046  cbz      x0, L0057
L0047  adrp     x8, ext_00191
L0048  ldr      x8, [x8, #0xc98]
L0049  mov      x1, x20
L0050  ldr      x2, [x8]
L0051  bl       ext_00065
L0052  mov      x0, x19
L0053  ldp      x19, x30, [sp, #0x20]
L0054  ldp      x21, x20, [sp, #0x10]
L0055  ldr      x22, [sp], #0x30
L0056  b        BattleGlobalAttrElem::RefreshAttrValue
L0057  bl       ext_00011

; 101122  BattleGlobalAttrElem::RefreshAttrValue()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x8c9]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xcc8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x8c9]
L0011  ldr      x8, [x19, #0x20]
L0012  cbz      x8, L0027
L0013  adrp     x9, ext_00001
L0014  ldr      x9, [x9, #0xcc8]
L0015  ldr      x20, [x8, #0x18]
L0016  ldr      x0, [x9]
L0017  ldr      w9, [x0, #0xe0]
L0018  cbnz     w9, L0020
L0019  bl       ext_00016
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  bl       ActorAttrImpactMgr::RefreshGlobalFinalAttr
L0023  str      x0, [x19, #0x18]
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x20, [sp], #0x20
L0026  ret
L0027  bl       ext_00011

; 101123  BattleGlobalAttrElem::Equals(cfg)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x8ca]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x8ca]
L0014  cbz      x19, L0051
L0015  ldr      x8, [x19, #0x18]
L0016  cbz      x8, L0051
L0017  ldr      w9, [x20, #0x10]
L0018  ldrsh    w8, [x8, #0x10]
L0019  cmp      w9, w8
L0020  b.ne     L0052
L0021  ldr      x8, [x19, #0x20]
L0022  cbz      x8, L0051
L0023  adrp     x23, ext_00001
L0024  ldr      x23, [x23, #0x698]
L0025  mov      w24, #4
L0026  ldr      w9, [x8, #0x18]
L0027  sub      x10, x24, #4
L0028  cmp      x10, w9, sxtw
L0029  b.ge     L0054
L0030  cmp      x10, x9
L0031  b.hs     L0060
L0032  ldr      x9, [x20, #0x28]
L0033  cbz      x9, L0051
L0034  ldr      w11, [x9, #0x18]
L0035  cmp      x10, x11
L0036  b.hs     L0060
L0037  ldr      x0, [x23]
L0038  ldr      x21, [x8, x24, lsl #3]
L0039  ldr      x22, [x9, x24, lsl #3]
L0040  ldr      w8, [x0, #0xe0]
L0041  cbnz     w8, L0043
L0042  bl       ext_00016
L0043  mov      x0, x21
L0044  mov      x1, x22
L0045  mov      x2, xzr
L0046  bl       FP::op_Inequality
L0047  tbnz     w0, #0, L0052
L0048  ldr      x8, [x19, #0x20]
L0049  add      x24, x24, #1
L0050  cbnz     x8, L0026
L0051  bl       ext_00011
L0052  mov      w0, wzr
L0053  b        L0055
L0054  mov      w0, #1
L0055  ldp      x19, x30, [sp, #0x30]
L0056  ldp      x21, x20, [sp, #0x20]
L0057  ldp      x23, x22, [sp, #0x10]
L0058  ldr      x24, [sp], #0x40
L0059  ret
L0060  bl       ext_00012
