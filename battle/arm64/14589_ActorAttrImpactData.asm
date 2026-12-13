; 98423  ActorAttrImpactData::UpdateData(dataType, addType, value)
L0000  stp      w2, w1, [x0, #0x10]
L0001  str      x3, [x0, #0x18]
L0002  ret

; 98424  ActorAttrImpactData::CalAddVal(baseVal, addValue)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x23, ext_00001
L0005  ldrb     w8, [x22, #0xc34]
L0006  ldr      x23, [x23, #0x698]
L0007  mov      x20, x2
L0008  mov      x19, x1
L0009  mov      x21, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0xc34]
L0016  ldr      x0, [x23]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0021
L0019  bl       ext_00016
L0020  ldr      x0, [x23]
L0021  ldr      x8, [x0, #0xb8]
L0022  ldr      x22, [x8, #0x30]
L0023  str      x22, [x20]
L0024  ldr      w8, [x21, #0x10]
L0025  sub      w9, w8, #2
L0026  cmp      w9, #3
L0027  b.hs     L0039
L0028  ldr      x0, [x23]
L0029  ldr      x21, [x21, #0x18]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      x0, x19
L0034  mov      x1, x21
L0035  mov      x2, xzr
L0036  bl       FP::op_Multiply
L0037  mov      x22, x0
L0038  b        L0042
L0039  cmp      w8, #1
L0040  b.ne     L0043
L0041  ldr      x22, [x21, #0x18]
L0042  str      x22, [x20]
L0043  ldr      x0, [x23]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0047
L0046  bl       ext_00016
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x20]
L0049  ldp      x21, x20, [sp, #0x10]
L0050  mov      x1, x22
L0051  mov      x2, xzr
L0052  ldp      x23, x22, [sp], #0x30
L0053  b        FP::op_Addition

; 98425  ActorAttrImpactData::CanMerge(other)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0015
L0002  ldr      w8, [x0, #0x10]
L0003  ldr      w9, [x1, #0x10]
L0004  cmp      w8, w9
L0005  b.ne     L0012
L0006  ldr      w8, [x0, #0x14]
L0007  ldr      w9, [x1, #0x14]
L0008  cmp      w8, w9
L0009  b.ne     L0012
L0010  mov      w0, #1
L0011  b        L0013
L0012  mov      w0, wzr
L0013  ldr      x30, [sp], #0x10
L0014  ret
L0015  bl       ext_00011

; 98426  ActorAttrImpactData::Merge(other)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0xc35]
L0004  mov      x20, x1
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0xc35]
L0012  ldr      w9, [x19, #0x10]
L0013  adrp     x8, ext_00001
L0014  ldr      x8, [x8, #0x698]
L0015  cmp      w9, #4
L0016  b.hi     L0032
L0017  mov      w10, #1
L0018  lsl      w9, w10, w9
L0019  mov      w10, #0x16
L0020  tst      w9, w10
L0021  b.eq     L0032
L0022  ldr      x21, [x19, #0x18]!
L0023  cbz      x20, L0057
L0024  ldr      x0, [x8]
L0025  ldr      x20, [x20, #0x18]
L0026  ldr      w8, [x0, #0xe0]
L0027  cbnz     w8, L0029
L0028  bl       ext_00016
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  b        L0051
L0032  ldr      x21, [x19, #0x18]!
L0033  cbz      x20, L0057
L0034  ldr      x0, [x8]
L0035  ldr      x20, [x20, #0x18]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  mov      w0, #1
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  ldr      x1, [x19]
L0043  mov      x2, xzr
L0044  bl       FP::op_Addition
L0045  mov      x1, x0
L0046  mov      x0, x20
L0047  mov      x2, xzr
L0048  bl       FP::op_Multiply
L0049  mov      x1, x0
L0050  mov      x0, x21
L0051  mov      x2, xzr
L0052  bl       FP::op_Addition
L0053  str      x0, [x19]
L0054  ldp      x19, x30, [sp, #0x10]
L0055  ldp      x21, x20, [sp], #0x20
L0056  ret
L0057  bl       ext_00011

; 98427  ActorAttrImpactData::Clone()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00191
L0004  ldrb     w8, [x20, #0xc36]
L0005  ldr      x21, [x21, #0xc88]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xc90]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xc88]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x20, #0xc36]
L0016  ldr      x0, [x21]
L0017  bl       ext_00030
L0018  cbz      x0, L0031
L0019  adrp     x8, ext_00191
L0020  ldr      x8, [x8, #0xc90]
L0021  ldr      x1, [x8]
L0022  bl       ext_00058
L0023  cbz      x0, L0031
L0024  ldp      x8, x9, [x19, #0x10]
L0025  stp      x8, x9, [x0, #0x10]
L0026  ldr      w8, [x19, #0x20]
L0027  str      w8, [x0, #0x20]
L0028  ldp      x19, x30, [sp, #0x10]
L0029  ldp      x21, x20, [sp], #0x20
L0030  ret
L0031  bl       ext_00011

; 98428  ActorAttrImpactData::InitFromPool()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc37]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc37]
L0013  str      xzr, [x19, #0x10]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x20]
L0019  ldr      x8, [x0, #0xb8]
L0020  ldr      x8, [x8, #0x30]
L0021  str      wzr, [x19, #0x20]
L0022  str      x8, [x19, #0x18]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret

; 98429  ActorAttrImpactData::Destroy()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc38]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc38]
L0013  str      xzr, [x19, #0x10]
L0014  ldr      x0, [x20]
L0015  ldr      w8, [x0, #0xe0]
L0016  cbnz     w8, L0019
L0017  bl       ext_00016
L0018  ldr      x0, [x20]
L0019  ldr      x8, [x0, #0xb8]
L0020  ldr      x8, [x8, #0x30]
L0021  str      wzr, [x19, #0x20]
L0022  str      x8, [x19, #0x18]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  ret

; 98430  ActorAttrImpactData::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xc39]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xc39]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x18]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        ext_00015
