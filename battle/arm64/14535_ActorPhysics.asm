; 98117  ActorPhysics::InitBvh()
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  adrp     x24, ext_00001
L0006  adrp     x20, ext_00001
L0007  adrp     x22, ext_00001
L0008  adrp     x21, ext_00001
L0009  ldrb     w8, [x23, #0x714]
L0010  ldr      x24, [x24, #0xfc0]
L0011  ldr      x20, [x20, #0xfc8]
L0012  ldr      x22, [x22, #0xfd0]
L0013  ldr      x21, [x21, #0xfd8]
L0014  mov      x19, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xfc8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xfc0]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xfd8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xfd0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x23, #0x714]
L0030  ldr      x0, [x24]
L0031  bl       ext_00004
L0032  ldr      x1, [x20]
L0033  mov      x20, x0
L0034  bl       ext_00135
L0035  str      x20, [x19, #0x10]
L0036  ldr      x0, [x22]
L0037  bl       ext_00004
L0038  ldr      x1, [x21]
L0039  mov      x20, x0
L0040  bl       ext_00136
L0041  str      x20, [x19, #0x18]
L0042  ldp      x19, x30, [sp, #0x30]
L0043  ldp      x21, x20, [sp, #0x20]
L0044  ldp      x23, x22, [sp, #0x10]
L0045  ldr      x24, [sp], #0x40
L0046  ret

; 98118  ActorPhysics::PrebuildBvh()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x45]
L0002  cbnz     w8, L0014
L0003  mov      x19, x0
L0004  ldr      x0, [x0, #0x48]
L0005  mov      w8, #1
L0006  strb     w8, [x19, #0x45]
L0007  cbz      x0, L0016
L0008  bl       ActorEntityMgr::get_SideDefCount
L0009  cmp      w0, #0x10
L0010  b.lt     L0014
L0011  mov      x0, x19
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        ActorPhysics::BuildAllTrees
L0014  ldp      x19, x30, [sp], #0x10
L0015  ret
L0016  bl       ext_00011

; 98119  ActorPhysics::DestroyBvh()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x715]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xec8]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xed0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x715]
L0014  mov      x0, x19
L0015  bl       ActorPhysics::DisableBvh
L0016  ldr      x8, [x19, #0x28]
L0017  cbz      x8, L0054
L0018  ldp      w2, w9, [x8, #0x18]
L0019  add      w9, w9, #1
L0020  cmp      w2, #1
L0021  stp      wzr, w9, [x8, #0x18]
L0022  b.lt     L0027
L0023  ldr      x0, [x8, #0x10]
L0024  mov      w1, wzr
L0025  mov      x3, xzr
L0026  bl       ext_00059
L0027  ldr      x8, [x19, #0x20]
L0028  cbz      x8, L0054
L0029  ldp      w2, w9, [x8, #0x18]
L0030  add      w9, w9, #1
L0031  cmp      w2, #1
L0032  stp      wzr, w9, [x8, #0x18]
L0033  b.lt     L0038
L0034  ldr      x0, [x8, #0x10]
L0035  mov      w1, wzr
L0036  mov      x3, xzr
L0037  bl       ext_00059
L0038  ldr      x8, [x19, #0x18]
L0039  cbz      x8, L0054
L0040  ldp      w2, w9, [x8, #0x18]
L0041  add      w9, w9, #1
L0042  cmp      w2, #1
L0043  stp      wzr, w9, [x8, #0x18]
L0044  b.lt     L0051
L0045  ldr      x0, [x8, #0x10]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  mov      w1, wzr
L0048  mov      x3, xzr
L0049  ldr      x20, [sp], #0x20
L0050  b        ext_00059
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldr      x20, [sp], #0x20
L0053  ret
L0054  bl       ext_00011

; 98120  ActorPhysics::OnActorCreated(actor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  cbz      x1, L0036
L0003  mov      x20, x1
L0004  mov      x19, x0
L0005  mov      x0, x1
L0006  mov      x1, xzr
L0007  bl       ActorEntity::get_IsMonster
L0008  tbz      w0, #0, L0033
L0009  ldrb     w8, [x19, #0x44]
L0010  cbz      w8, L0022
L0011  ldr      x0, [x19, #0x48]
L0012  cbz      x0, L0036
L0013  bl       ActorEntityMgr::get_SideDefCount
L0014  mov      w1, w0
L0015  mov      x0, x19
L0016  bl       ActorPhysics::EnsureListCapacity
L0017  mov      x0, x19
L0018  ldp      x19, x30, [sp, #0x10]
L0019  mov      x1, x20
L0020  ldr      x20, [sp], #0x20
L0021  b        ActorPhysics::AddActorProxy
L0022  ldrb     w8, [x19, #0x45]
L0023  cbz      w8, L0033
L0024  ldr      x0, [x19, #0x48]
L0025  cbz      x0, L0036
L0026  bl       ActorEntityMgr::get_SideDefCount
L0027  cmp      w0, #0x10
L0028  b.lt     L0033
L0029  mov      x0, x19
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldr      x20, [sp], #0x20
L0032  b        ActorPhysics::BuildAllTrees
L0033  ldp      x19, x30, [sp, #0x10]
L0034  ldr      x20, [sp], #0x20
L0035  ret
L0036  bl       ext_00011

; 98121  ActorPhysics::OnActorDestroying(actor)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldrb     w8, [x0, #0x44]
L0003  cbz      w8, L0024
L0004  mov      x20, x1
L0005  cbz      x1, L0027
L0006  mov      x19, x0
L0007  mov      x0, x20
L0008  mov      x1, xzr
L0009  bl       ActorEntity::get_IsMonster
L0010  tbz      w0, #0, L0024
L0011  mov      x0, x19
L0012  mov      x1, x20
L0013  bl       ActorPhysics::RemoveActorProxy
L0014  ldr      x0, [x19, #0x48]
L0015  cbz      x0, L0027
L0016  bl       ActorEntityMgr::get_SideDefCount
L0017  sub      w8, w0, #1
L0018  cmp      w8, #7
L0019  b.gt     L0024
L0020  mov      x0, x19
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  b        ActorPhysics::DisableBvh
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x20, [sp], #0x20
L0026  ret
L0027  bl       ext_00011

; 98122  ActorPhysics::MarkActorBoundsDirty(actor, displacement)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x716]
L0006  mov      x21, x2
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf00]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x778]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x716]
L0018  ldrb     w8, [x20, #0x44]
L0019  cbz      w8, L0060
L0020  cbz      x19, L0074
L0021  ldr      w8, [x19, #0x5c]
L0022  tbnz     w8, #0x1f, L0060
L0023  adrp     x8, ext_00001
L0024  ldr      x8, [x8, #0x778]
L0025  ldp      x24, x23, [x19, #0x68]
L0026  ldp      x22, x21, [x21]
L0027  ldr      x0, [x8]
L0028  ldr      w8, [x0, #0xe0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      x0, x24
L0032  mov      x1, x23
L0033  mov      x2, x22
L0034  mov      x3, x21
L0035  mov      x4, xzr
L0036  bl       TSVector2::op_Addition
L0037  ldrb     w8, [x19, #0x60]
L0038  stp      x0, x1, [x19, #0x68]
L0039  cbnz     w8, L0060
L0040  mov      w8, #1
L0041  strb     w8, [x19, #0x60]
L0042  ldr      x0, [x20, #0x28]
L0043  cbz      x0, L0074
L0044  adrp     x9, ext_00001
L0045  ldr      x9, [x9, #0xf00]
L0046  ldr      w10, [x0, #0x1c]
L0047  ldr      x8, [x0, #0x10]
L0048  ldr      x9, [x9]
L0049  add      w10, w10, #1
L0050  str      w10, [x0, #0x1c]
L0051  cbz      x8, L0074
L0052  ldrsw    x10, [x0, #0x18]
L0053  ldr      w11, [x8, #0x18]
L0054  cmp      w10, w11
L0055  b.hs     L0065
L0056  add      w9, w10, #1
L0057  add      x8, x8, x10, lsl #3
L0058  str      w9, [x0, #0x18]
L0059  str      x19, [x8, #0x20]
L0060  ldp      x19, x30, [sp, #0x30]
L0061  ldp      x21, x20, [sp, #0x20]
L0062  ldp      x23, x22, [sp, #0x10]
L0063  ldr      x24, [sp], #0x40
L0064  ret
L0065  ldr      x8, [x9, #0x20]
L0066  mov      x1, x19
L0067  ldp      x19, x30, [sp, #0x30]
L0068  ldp      x21, x20, [sp, #0x20]
L0069  ldr      x8, [x8, #0xc0]
L0070  ldp      x23, x22, [sp, #0x10]
L0071  ldr      x2, [x8, #0x70]
L0072  ldr      x24, [sp], #0x40
L0073  b        ext_00075
L0074  bl       ext_00011

; 98123  ActorPhysics::EnsureBvhReady()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldrb     w8, [x0, #0x44]
L0002  mov      x19, x0
L0003  cbnz     w8, L0013
L0004  ldr      x0, [x19, #0x48]
L0005  cbz      x0, L0020
L0006  bl       ActorEntityMgr::get_SideDefCount
L0007  cmp      w0, #0x10
L0008  b.lt     L0011
L0009  mov      x0, x19
L0010  bl       ActorPhysics::BuildAllTrees
L0011  ldrb     w8, [x19, #0x44]
L0012  cbz      w8, L0018
L0013  mov      x0, x19
L0014  bl       ActorPhysics::FlushDirtyActors
L0015  mov      w0, #1
L0016  ldp      x19, x30, [sp], #0x10
L0017  ret
L0018  mov      w0, wzr
L0019  b        L0016
L0020  bl       ext_00011

; 98124  ActorPhysics::BuildAllTrees()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  ldr      x0, [x0, #0x48]
L0003  cbz      x0, L0017
L0004  bl       ActorEntityMgr::get_SideDefCount
L0005  mov      w1, w0
L0006  mov      x0, x19
L0007  bl       ActorPhysics::EnsureListCapacity
L0008  mov      x0, x19
L0009  bl       ActorPhysics::ClearProxyState
L0010  mov      w1, #2
L0011  mov      x0, x19
L0012  bl       ActorPhysics::BuildSideTree
L0013  mov      w8, #1
L0014  strb     w8, [x19, #0x44]
L0015  ldp      x19, x30, [sp], #0x10
L0016  ret
L0017  bl       ext_00011

; 98125  ActorPhysics::BuildSideTree(side)
L0000  sub      sp, sp, #0x120
L0001  stp      x28, x27, [sp, #0xc0]
L0002  stp      x26, x25, [sp, #0xd0]
L0003  stp      x24, x23, [sp, #0xe0]
L0004  stp      x22, x21, [sp, #0xf0]
L0005  stp      x20, x19, [sp, #0x100]
L0006  stp      x29, x30, [sp, #0x110]
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x717]
L0009  mov      w20, w1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0047
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x10]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x18]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x20]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x28]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xed0]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00137
L0028  ldr      x0, [x0, #0x30]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00137
L0031  ldr      x0, [x0, #0x38]
L0032  bl       ext_00002
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0xcb0]
L0035  bl       ext_00002
L0036  adrp     x0, ext_00001
L0037  ldr      x0, [x0, #0xcb8]
L0038  bl       ext_00002
L0039  adrp     x0, ext_00137
L0040  ldr      x0, [x0, #0x40]
L0041  bl       ext_00002
L0042  adrp     x0, ext_00137
L0043  ldr      x0, [x0, #0x48]
L0044  bl       ext_00002
L0045  mov      w8, #1
L0046  strb     w8, [x21, #0x717]
L0047  ldr      x8, [x19, #0x18]
L0048  cbz      x8, L0191
L0049  ldp      w2, w9, [x8, #0x18]
L0050  add      w9, w9, #1
L0051  cmp      w2, #1
L0052  stp      wzr, w9, [x8, #0x18]
L0053  b.lt     L0058
L0054  ldr      x0, [x8, #0x10]
L0055  mov      w1, wzr
L0056  mov      x3, xzr
L0057  bl       ext_00059
L0058  ldr      x0, [x19, #0x48]
L0059  cbz      x0, L0191
L0060  mov      w1, w20
L0061  bl       ActorEntityMgr::GetRawActorsBySide
L0062  ldr      x8, [x19, #0x18]
L0063  cbz      x8, L0191
L0064  adrp     x9, ext_00137
L0065  ldr      x9, [x9, #0x30]
L0066  mov      x20, x0
L0067  mov      x0, x8
L0068  ldr      x1, [x9]
L0069  bl       ext_00138
L0070  cbz      x20, L0191
L0071  ldr      w1, [x20, #0x18]
L0072  cmp      w0, w1
L0073  b.ge     L0081
L0074  ldr      x0, [x19, #0x18]
L0075  cbz      x0, L0191
L0076  adrp     x8, ext_00137
L0077  ldr      x8, [x8, #0x48]
L0078  ldr      x2, [x8]
L0079  bl       ext_00139
L0080  ldr      w1, [x20, #0x18]
L0081  cmp      w1, #1
L0082  b.lt     L0159
L0083  adrp     x25, ext_00001
L0084  adrp     x26, ext_00137
L0085  adrp     x27, ext_00137
L0086  ldr      x25, [x25, #0xcb8]
L0087  ldr      x26, [x26, #0x10]
L0088  ldr      x27, [x27, #0x28]
L0089  mov      w21, wzr
L0090  mov      w28, #0x30
L0091  ldr      x2, [x25]
L0092  mov      x0, x20
L0093  mov      w1, w21
L0094  bl       ext_00039
L0095  cbz      x0, L0191
L0096  ldr      x8, [x0, #0x190]
L0097  mov      x23, x0
L0098  cbz      x8, L0155
L0099  ldrb     w8, [x23, #0x1a0]
L0100  cbnz     w8, L0155
L0101  ldr      x22, [x19, #0x18]
L0102  mov      x0, x23
L0103  mov      x1, xzr
L0104  bl       ActorEntity::get_ActorID
L0105  mov      w24, w0
L0106  add      x8, sp, #0x90
L0107  mov      x0, x23
L0108  bl       ActorPhysics::GetActorBounds
L0109  ldp      q1, q0, [sp, #0x90]
L0110  ldr      x4, [x26]
L0111  movi     v2.2d, #0000000000000000
L0112  add      x0, sp, #0x30
L0113  add      x3, sp, #0x90
L0114  mov      x1, x23
L0115  mov      w2, w24
L0116  stp      q2, q2, [sp, #0x40]
L0117  stp      q0, q2, [sp, #0x20]
L0118  str      q1, [sp, #0x10]
L0119  stp      q1, q0, [sp, #0x90]
L0120  bl       ext_00140
L0121  cbz      x22, L0191
L0122  ldp      q1, q0, [sp, #0x30]
L0123  ldr      q2, [sp, #0x50]
L0124  ldr      x10, [x27]
L0125  stp      q1, q0, [sp, #0x60]
L0126  str      q2, [sp, #0x80]
L0127  ldr      w9, [x22, #0x1c]
L0128  ldr      x8, [x22, #0x10]
L0129  add      w9, w9, #1
L0130  str      w9, [x22, #0x1c]
L0131  cbz      x8, L0191
L0132  ldrsw    x9, [x22, #0x18]
L0133  ldr      w11, [x8, #0x18]
L0134  cmp      w9, w11
L0135  b.hs     L0145
L0136  add      w10, w9, #1
L0137  str      w10, [x22, #0x18]
L0138  ldp      q2, q0, [sp, #0x70]
L0139  ldr      q1, [sp, #0x60]
L0140  nop
L0141  madd     x8, x9, x28, x8
L0142  stp      q2, q0, [x8, #0x30]
L0143  str      q1, [x8, #0x20]
L0144  b        L0155
L0145  ldr      x8, [x10, #0x20]
L0146  ldp      q0, q2, [sp, #0x60]
L0147  ldr      q1, [sp, #0x80]
L0148  add      x1, sp, #0x90
L0149  ldr      x8, [x8, #0xc0]
L0150  mov      x0, x22
L0151  ldr      x2, [x8, #0x70]
L0152  stp      q0, q2, [sp, #0x90]
L0153  str      q1, [sp, #0xb0]
L0154  bl       ext_00141
L0155  ldr      w8, [x20, #0x18]
L0156  add      w21, w21, #1
L0157  cmp      w21, w8
L0158  b.lt     L0091
L0159  ldr      x0, [x19, #0x10]
L0160  cbz      x0, L0191
L0161  adrp     x8, ext_00137
L0162  ldr      x8, [x8, #0x18]
L0163  ldr      x1, [x19, #0x18]
L0164  ldr      x2, [x8]
L0165  bl       ext_00142
L0166  ldr      x0, [x19, #0x18]
L0167  cbz      x0, L0191
L0168  adrp     x21, ext_00137
L0169  adrp     x22, ext_00137
L0170  ldr      x21, [x21, #0x40]
L0171  ldr      x22, [x22, #0x20]
L0172  mov      w20, wzr
L0173  ldr      w2, [x0, #0x18]
L0174  cmp      w20, w2
L0175  b.ge     L0192
L0176  ldr      x2, [x21]
L0177  add      x8, sp, #0x90
L0178  mov      w1, w20
L0179  bl       ext_00143
L0180  ldr      x0, [x19, #0x10]
L0181  cbz      x0, L0191
L0182  ldr      x2, [x22]
L0183  ldr      x23, [sp, #0x90]
L0184  mov      w1, w20
L0185  bl       ext_00144
L0186  cbz      x23, L0191
L0187  str      w0, [x23, #0x5c]
L0188  ldr      x0, [x19, #0x18]
L0189  add      w20, w20, #1
L0190  cbnz     x0, L0173
L0191  bl       ext_00011
L0192  ldr      w8, [x0, #0x1c]
L0193  cmp      w2, #1
L0194  add      w8, w8, #1
L0195  stp      wzr, w8, [x0, #0x18]
L0196  b.lt     L0201
L0197  ldr      x0, [x0, #0x10]
L0198  mov      w1, wzr
L0199  mov      x3, xzr
L0200  bl       ext_00059
L0201  ldp      x29, x30, [sp, #0x110]
L0202  ldp      x20, x19, [sp, #0x100]
L0203  ldp      x22, x21, [sp, #0xf0]
L0204  ldp      x24, x23, [sp, #0xe0]
L0205  ldp      x26, x25, [sp, #0xd0]
L0206  ldp      x28, x27, [sp, #0xc0]
L0207  add      sp, sp, #0x120
L0208  ret

; 98126  ActorPhysics::EnsureListCapacity(actorCount)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x718]
L0005  mov      w20, w1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0016
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0xfe8]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xff0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x21, #0x718]
L0016  adrp     x23, ext_00001
L0017  adrp     x22, ext_00001
L0018  ldr      x23, [x23, #0xfe8]
L0019  ldr      x22, [x22, #0xff0]
L0020  mov      w8, #0x10
L0021  mov      w21, w8
L0022  cmp      w8, w20
L0023  lsl      w8, w8, #1
L0024  b.lt     L0021
L0025  ldr      x0, [x19, #0x20]
L0026  cbz      x0, L0054
L0027  ldr      x1, [x23]
L0028  bl       ext_00145
L0029  cmp      w0, w20
L0030  b.ge     L0036
L0031  ldr      x0, [x19, #0x20]
L0032  cbz      x0, L0054
L0033  ldr      x2, [x22]
L0034  mov      w1, w21
L0035  bl       ext_00146
L0036  ldr      x0, [x19, #0x28]
L0037  cbz      x0, L0054
L0038  ldr      x1, [x23]
L0039  bl       ext_00145
L0040  cmp      w0, w20
L0041  b.ge     L0050
L0042  ldr      x0, [x19, #0x28]
L0043  cbz      x0, L0054
L0044  ldr      x2, [x22]
L0045  mov      w1, w21
L0046  ldp      x19, x30, [sp, #0x20]
L0047  ldp      x21, x20, [sp, #0x10]
L0048  ldp      x23, x22, [sp], #0x30
L0049  b        ext_00146
L0050  ldp      x19, x30, [sp, #0x20]
L0051  ldp      x21, x20, [sp, #0x10]
L0052  ldp      x23, x22, [sp], #0x30
L0053  ret
L0054  bl       ext_00011

; 98127  ActorPhysics::DisableBvh()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x719]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xfe0]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x719]
L0011  mov      x0, x19
L0012  bl       ActorPhysics::ClearProxyState
L0013  ldr      x0, [x19, #0x10]
L0014  cbz      x0, L0023
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xfe0]
L0017  ldr      x1, [x8]
L0018  bl       ext_00147
L0019  strb     wzr, [x19, #0x44]
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  bl       ext_00011

; 98128  ActorPhysics::ClearProxyState()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x71a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0xec8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xcb0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xcb8]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0x71a]
L0018  ldr      x0, [x19, #0x48]
L0019  cbz      x0, L0052
L0020  mov      w1, #1
L0021  bl       ActorEntityMgr::GetAllActors
L0022  cbz      x0, L0052
L0023  ldr      w8, [x0, #0x18]
L0024  adrp     x22, ext_00001
L0025  ldr      x22, [x22, #0xcb8]
L0026  mov      x20, x0
L0027  cmp      w8, #1
L0028  b.lt     L0039
L0029  mov      w21, wzr
L0030  ldr      x2, [x22]
L0031  mov      x0, x20
L0032  mov      w1, w21
L0033  bl       ext_00039
L0034  bl       ActorPhysics::ResetProxyState
L0035  ldr      w8, [x20, #0x18]
L0036  add      w21, w21, #1
L0037  cmp      w21, w8
L0038  b.lt     L0030
L0039  ldr      x0, [x19, #0x28]
L0040  cbz      x0, L0052
L0041  mov      w20, wzr
L0042  ldr      w2, [x0, #0x18]
L0043  cmp      w20, w2
L0044  b.ge     L0053
L0045  ldr      x2, [x22]
L0046  mov      w1, w20
L0047  bl       ext_00039
L0048  bl       ActorPhysics::ResetDirtyState
L0049  ldr      x0, [x19, #0x28]
L0050  add      w20, w20, #1
L0051  cbnz     x0, L0042
L0052  bl       ext_00011
L0053  ldr      w8, [x0, #0x1c]
L0054  cmp      w2, #1
L0055  add      w8, w8, #1
L0056  stp      wzr, w8, [x0, #0x18]
L0057  b.lt     L0065
L0058  ldr      x0, [x0, #0x10]
L0059  ldp      x19, x30, [sp, #0x20]
L0060  ldp      x21, x20, [sp, #0x10]
L0061  mov      w1, wzr
L0062  mov      x3, xzr
L0063  ldr      x22, [sp], #0x30
L0064  b        ext_00059
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  ldr      x22, [sp], #0x30
L0068  ret

; 98129  ActorPhysics::AddActorProxy(actor)
L0000  sub      sp, sp, #0x80
L0001  stp      x23, x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x71b]
L0006  mov      x19, x1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xff8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x778]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x71b]
L0017  movi     v0.2d, #0000000000000000
L0018  mov      x0, x19
L0019  mov      x1, xzr
L0020  mov      x2, xzr
L0021  stp      q0, q0, [sp, #0x30]
L0022  stp      xzr, xzr, [sp, #0x20]
L0023  bl       ActorEntity::op_Equality
L0024  tbnz     w0, #0, L0075
L0025  cbz      x19, L0080
L0026  ldr      x8, [x19, #0x190]
L0027  cbz      x8, L0075
L0028  ldrb     w8, [x19, #0x1a0]
L0029  cbnz     w8, L0075
L0030  adrp     x22, ext_00001
L0031  ldr      x20, [x20, #0x10]
L0032  ldr      x22, [x22, #0x778]
L0033  mov      x0, x19
L0034  mov      x1, xzr
L0035  bl       ActorEntity::get_ActorID
L0036  mov      w21, w0
L0037  mov      x8, sp
L0038  mov      x0, x19
L0039  bl       ActorPhysics::GetActorBounds
L0040  ldp      q0, q1, [sp]
L0041  ldr      x0, [x22]
L0042  stp      q0, q1, [sp, #0x30]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  adrp     x23, ext_00000
L0047  ldrb     w8, [x23, #0x6ea]
L0048  cbnz     w8, L0054
L0049  adrp     x0, ext_00001
L0050  ldr      x0, [x0, #0x778]
L0051  bl       ext_00002
L0052  mov      w8, #1
L0053  strb     w8, [x23, #0x6ea]
L0054  ldr      x0, [x22]
L0055  ldr      w8, [x0, #0xe0]
L0056  cbnz     w8, L0059
L0057  bl       ext_00016
L0058  ldr      x0, [x22]
L0059  ldr      x8, [x0, #0xb8]
L0060  ldr      q0, [x8]
L0061  str      q0, [sp, #0x20]
L0062  cbz      x20, L0080
L0063  adrp     x8, ext_00001
L0064  ldr      x8, [x8, #0xff8]
L0065  add      x3, sp, #0x30
L0066  add      x4, sp, #0x20
L0067  mov      x0, x20
L0068  ldr      x5, [x8]
L0069  mov      x1, x19
L0070  mov      w2, w21
L0071  bl       ext_00148
L0072  str      w0, [x19, #0x5c]
L0073  mov      x0, x19
L0074  bl       ActorPhysics::ResetDirtyState
L0075  ldp      x19, x30, [sp, #0x70]
L0076  ldp      x21, x20, [sp, #0x60]
L0077  ldp      x23, x22, [sp, #0x50]
L0078  add      sp, sp, #0x80
L0079  ret
L0080  bl       ext_00011

; 98130  ActorPhysics::RemoveActorProxy(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x71c]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00137
L0008  ldr      x0, [x0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x71c]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  mov      x2, xzr
L0015  bl       ActorEntity::op_Equality
L0016  tbnz     w0, #0, L0030
L0017  cbz      x19, L0033
L0018  ldr      w1, [x19, #0x5c]
L0019  tbnz     w1, #0x1f, L0030
L0020  ldr      x0, [x20, #0x10]
L0021  cbz      x0, L0033
L0022  adrp     x8, ext_00137
L0023  ldr      x8, [x8]
L0024  ldr      x2, [x8]
L0025  bl       ext_00149
L0026  mov      x0, x19
L0027  ldp      x19, x30, [sp, #0x10]
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        ActorPhysics::ResetProxyState
L0030  ldp      x19, x30, [sp, #0x10]
L0031  ldp      x21, x20, [sp], #0x20
L0032  ret
L0033  bl       ext_00011

; 98131  ActorPhysics::FlushDirtyActors()
L0000  sub      sp, sp, #0x80
L0001  stp      x25, x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x20, ext_00000
L0006  ldrb     w8, [x20, #0x71d]
L0007  mov      x19, x0
L0008  tbnz     w8, #0, L0023
L0009  adrp     x0, ext_00137
L0010  ldr      x0, [x0, #8]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xec8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb8]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0x71d]
L0023  movi     v0.2d, #0000000000000000
L0024  stp      q0, q0, [sp, #0x20]
L0025  ldr      x0, [x19, #0x28]
L0026  cbz      x0, L0062
L0027  adrp     x24, ext_00001
L0028  adrp     x25, ext_00137
L0029  ldr      x24, [x24, #0xcb8]
L0030  ldr      x25, [x25, #8]
L0031  mov      w20, wzr
L0032  ldr      w2, [x0, #0x18]
L0033  cmp      w20, w2
L0034  b.ge     L0063
L0035  ldr      x2, [x24]
L0036  mov      w1, w20
L0037  bl       ext_00039
L0038  cbz      x0, L0062
L0039  ldr      w22, [x0, #0x5c]
L0040  mov      x21, x0
L0041  tbnz     w22, #0x1f, L0057
L0042  ldrb     w8, [x21, #0x1a0]
L0043  cbnz     w8, L0057
L0044  ldr      x23, [x19, #0x10]
L0045  mov      x8, sp
L0046  mov      x0, x21
L0047  bl       ActorPhysics::GetActorBounds
L0048  ldp      q0, q1, [sp]
L0049  stp      q0, q1, [sp, #0x20]
L0050  cbz      x23, L0062
L0051  ldr      x4, [x25]
L0052  add      x3, x21, #0x68
L0053  add      x2, sp, #0x20
L0054  mov      x0, x23
L0055  mov      w1, w22
L0056  bl       ext_00150
L0057  mov      x0, x21
L0058  bl       ActorPhysics::ResetDirtyState
L0059  ldr      x0, [x19, #0x28]
L0060  add      w20, w20, #1
L0061  cbnz     x0, L0032
L0062  bl       ext_00011
L0063  ldr      w8, [x0, #0x1c]
L0064  cmp      w2, #1
L0065  add      w8, w8, #1
L0066  stp      wzr, w8, [x0, #0x18]
L0067  b.lt     L0072
L0068  ldr      x0, [x0, #0x10]
L0069  mov      w1, wzr
L0070  mov      x3, xzr
L0071  bl       ext_00059
L0072  ldp      x19, x30, [sp, #0x70]
L0073  ldp      x21, x20, [sp, #0x60]
L0074  ldp      x23, x22, [sp, #0x50]
L0075  ldp      x25, x24, [sp, #0x40]
L0076  add      sp, sp, #0x80
L0077  ret

; 98132  ActorPhysics::ResetProxyState(actor)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x2, xzr
L0003  mov      x19, x0
L0004  bl       ActorEntity::op_Equality
L0005  tbz      w0, #0, L0008
L0006  ldp      x19, x30, [sp], #0x10
L0007  ret
L0008  cbz      x19, L0014
L0009  mov      w8, #-1
L0010  str      w8, [x19, #0x5c]
L0011  mov      x0, x19
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        ActorPhysics::ResetDirtyState
L0014  bl       ext_00011

; 98133  ActorPhysics::ResetDirtyState(actor)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x71e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x778]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x71e]
L0011  mov      x0, x19
L0012  mov      x1, xzr
L0013  mov      x2, xzr
L0014  bl       ActorEntity::op_Equality
L0015  tbnz     w0, #0, L0040
L0016  cbz      x19, L0043
L0017  adrp     x20, ext_00001
L0018  ldr      x20, [x20, #0x778]
L0019  strb     wzr, [x19, #0x60]
L0020  ldr      x0, [x20]
L0021  ldr      w8, [x0, #0xe0]
L0022  cbnz     w8, L0024
L0023  bl       ext_00016
L0024  adrp     x21, ext_00000
L0025  ldrb     w8, [x21, #0x6ea]
L0026  cbnz     w8, L0032
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x778]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x21, #0x6ea]
L0032  ldr      x0, [x20]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x20]
L0037  ldr      x8, [x0, #0xb8]
L0038  ldr      q0, [x8]
L0039  stur     q0, [x19, #0x68]
L0040  ldp      x19, x30, [sp, #0x10]
L0041  ldp      x21, x20, [sp], #0x20
L0042  ret
L0043  bl       ext_00011

; 98134  ActorPhysics::GetActorBounds(actor)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w9, [x21, #0x71f]
L0007  mov      x20, x0
L0008  mov      x19, x8
L0009  tbnz     w9, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x778]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0x71f]
L0018  stp      xzr, xzr, [sp]
L0019  cbz      x20, L0079
L0020  ldr      x8, [x20, #0x30]
L0021  cbz      x8, L0079
L0022  ldr      x9, [x20, #0x190]
L0023  cbz      x9, L0079
L0024  adrp     x25, ext_00001
L0025  ldr      x25, [x25, #0x698]
L0026  adrp     x24, ext_00001
L0027  ldp      x21, x20, [x8, #0x28]
L0028  ldr      x22, [x9, #0x18]
L0029  ldr      x0, [x25]
L0030  ldr      x23, [x9, #0x40]
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x24, [x24, #0x778]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x25]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      x0, x23
L0038  mov      x2, xzr
L0039  ldr      x1, [x8, #0x28]
L0040  bl       FP::op_Multiply
L0041  ldr      x8, [x24]
L0042  mov      x23, x0
L0043  ldr      w9, [x8, #0xe0]
L0044  cbnz     w9, L0047
L0045  mov      x0, x8
L0046  bl       ext_00016
L0047  mov      x0, sp
L0048  mov      x1, x22
L0049  mov      x2, x23
L0050  mov      x3, xzr
L0051  bl       TSVector2::.ctor
L0052  ldp      x2, x3, [sp]
L0053  mov      x0, x21
L0054  mov      x1, x20
L0055  mov      x4, xzr
L0056  bl       TSVector2::op_Subtraction
L0057  ldp      x2, x3, [sp]
L0058  mov      x22, x0
L0059  mov      x23, x1
L0060  mov      x0, x21
L0061  mov      x1, x20
L0062  mov      x4, xzr
L0063  bl       TSVector2::op_Addition
L0064  mov      x3, x0
L0065  mov      x4, x1
L0066  movi     v0.2d, #0000000000000000
L0067  mov      x0, x19
L0068  mov      x1, x22
L0069  mov      x2, x23
L0070  mov      x5, xzr
L0071  stp      q0, q0, [x19]
L0072  bl       ActorAabb::.ctor
L0073  ldp      x19, x30, [sp, #0x40]
L0074  ldp      x21, x20, [sp, #0x30]
L0075  ldp      x23, x22, [sp, #0x20]
L0076  ldp      x25, x24, [sp, #0x10]
L0077  add      sp, sp, #0x50
L0078  ret
L0079  bl       ext_00011

; 98135  ActorPhysics::MatchesBvhActor(actor, ignoreActor, side)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      w20, w2
L0003  mov      x21, x1
L0004  mov      x1, xzr
L0005  mov      x2, xzr
L0006  mov      x19, x0
L0007  bl       ActorEntity::op_Equality
L0008  tbnz     w0, #0, L0019
L0009  mov      x0, x19
L0010  mov      x1, x21
L0011  mov      x2, xzr
L0012  bl       ActorEntity::op_Equality
L0013  tbnz     w0, #0, L0019
L0014  cbz      x19, L0029
L0015  mov      x0, x19
L0016  mov      x1, xzr
L0017  bl       ActorEntity::get_IsDied
L0018  tbz      w0, #0, L0023
L0019  mov      w0, wzr
L0020  ldp      x19, x30, [sp, #0x10]
L0021  ldp      x21, x20, [sp], #0x20
L0022  ret
L0023  cmp      w20, #1
L0024  b.ne     L0027
L0025  ldrb     w8, [x19, #0x89]
L0026  cbz      w8, L0019
L0027  mov      w0, #1
L0028  b        L0020
L0029  bl       ext_00011

; 98136  ActorPhysics::PrepareBvhSides(targetType, side)
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  cbz      w1, L0011
L0003  ldr      x8, [x19, #0x38]
L0004  cbz      x8, L0024
L0005  ldr      w9, [x8, #0x18]
L0006  cbz      w9, L0023
L0007  mov      w9, #1
L0008  str      w2, [x8, #0x20]
L0009  str      w9, [x19, #0x40]
L0010  b        L0016
L0011  mov      x0, x19
L0012  mov      w1, w2
L0013  bl       ActorPhysics::SetEnemyBvhSides
L0014  ldr      x8, [x19, #0x38]
L0015  cbz      x8, L0024
L0016  ldr      w9, [x8, #0x18]
L0017  cbz      w9, L0023
L0018  ldr      w8, [x8, #0x20]
L0019  cmp      w8, #2
L0020  cset     w0, eq
L0021  ldp      x19, x30, [sp], #0x10
L0022  ret
L0023  bl       ext_00012
L0024  bl       ext_00011

; 98137  ActorPhysics::SetEnemyBvhSides(side)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x20, [x0, #0x38]
L0003  mov      x19, x0
L0004  mov      w0, w1
L0005  mov      x1, xzr
L0006  bl       ActorEntityHelper::GetEnemySides
L0007  cbz      x20, L0023
L0008  ldr      w8, [x20, #0x18]
L0009  cbz      w8, L0024
L0010  str      w0, [x20, #0x20]
L0011  ldr      x8, [x19, #0x38]
L0012  mov      w9, #1
L0013  str      w9, [x19, #0x40]
L0014  cbz      x8, L0023
L0015  ldr      w9, [x8, #0x18]
L0016  cbz      w9, L0024
L0017  ldr      w8, [x8, #0x20]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  cmp      w8, #2
L0020  cset     w0, eq
L0021  ldr      x20, [sp], #0x20
L0022  ret
L0023  bl       ext_00011
L0024  bl       ext_00012

; 98138  ActorPhysics::TryBvhListQuery(query, ignoreActor, results, includeDoor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  mov      w22, w4
L0005  mov      x19, x3
L0006  mov      x20, x2
L0007  mov      x21, x1
L0008  mov      x23, x0
L0009  bl       ActorPhysics::EnsureBvhReady
L0010  tbz      w0, #0, L0039
L0011  ldr      w8, [x23, #0x40]
L0012  cmp      w8, #1
L0013  b.lt     L0031
L0014  mov      x24, xzr
L0015  ldr      x8, [x23, #0x38]
L0016  cbz      x8, L0045
L0017  ldr      w9, [x8, #0x18]
L0018  cmp      x24, x9
L0019  b.hs     L0046
L0020  add      x8, x8, x24, lsl #2
L0021  ldr      w1, [x8, #0x20]
L0022  mov      x0, x23
L0023  mov      x2, x21
L0024  mov      x3, x20
L0025  mov      x4, x19
L0026  bl       ActorPhysics::AppendSideHits
L0027  ldrsw    x8, [x23, #0x40]
L0028  add      x24, x24, #1
L0029  cmp      x24, x8
L0030  b.lt     L0015
L0031  tbz      w22, #0, L0037
L0032  mov      x0, x23
L0033  mov      x1, x21
L0034  mov      x2, x20
L0035  mov      x3, x19
L0036  bl       ActorPhysics::AppendDoorHit
L0037  mov      w0, #1
L0038  b        L0040
L0039  mov      w0, wzr
L0040  ldp      x19, x30, [sp, #0x30]
L0041  ldp      x21, x20, [sp, #0x20]
L0042  ldp      x23, x22, [sp, #0x10]
L0043  ldr      x24, [sp], #0x40
L0044  ret
L0045  bl       ext_00011
L0046  bl       ext_00012

; 98139  ActorPhysics::TryBvhAnyQuery(query, ignoreActor, hit)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      x19, x3
L0004  mov      x20, x2
L0005  mov      x21, x1
L0006  mov      x22, x0
L0007  strb     wzr, [x3]
L0008  bl       ActorPhysics::EnsureBvhReady
L0009  mov      w8, w0
L0010  mov      w0, wzr
L0011  tbz      w8, #0, L0036
L0012  ldr      w8, [x22, #0x40]
L0013  cmp      w8, #1
L0014  b.lt     L0032
L0015  mov      x23, xzr
L0016  ldr      x8, [x22, #0x38]
L0017  cbz      x8, L0040
L0018  ldr      w9, [x8, #0x18]
L0019  cmp      x23, x9
L0020  b.hs     L0041
L0021  add      x8, x8, x23, lsl #2
L0022  ldr      w1, [x8, #0x20]
L0023  mov      x0, x22
L0024  mov      x2, x21
L0025  mov      x3, x20
L0026  bl       ActorPhysics::HasSideHit
L0027  tbnz     w0, #0, L0034
L0028  ldrsw    x8, [x22, #0x40]
L0029  add      x23, x23, #1
L0030  cmp      x23, x8
L0031  b.lt     L0016
L0032  mov      w0, #1
L0033  b        L0036
L0034  mov      w0, #1
L0035  strb     w0, [x19]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldp      x23, x22, [sp], #0x30
L0039  ret
L0040  bl       ext_00011
L0041  bl       ext_00012

; 98140  ActorPhysics::AppendSideHits(side, query, ignoreActor, results)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0x720]
L0008  mov      x19, x4
L0009  mov      x21, x3
L0010  mov      x22, x2
L0011  mov      w23, w1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00137
L0018  ldr      x0, [x0, #0x50]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xcb8]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x24, #0x720]
L0028  cbz      x19, L0083
L0029  ldr      w24, [x19, #0x18]
L0030  add      x2, x22, #8
L0031  mov      x0, x20
L0032  mov      w1, w23
L0033  bl       ActorPhysics::CollectSideCandidates
L0034  ldr      x0, [x20, #0x20]
L0035  cbz      x0, L0083
L0036  adrp     x28, ext_00001
L0037  adrp     x29, ext_00001
L0038  adrp     x27, ext_00137
L0039  ldr      x28, [x28, #0xcb8]
L0040  ldr      x29, [x29, #0xf00]
L0041  ldr      x27, [x27, #0x50]
L0042  mov      w25, wzr
L0043  ldr      w8, [x0, #0x18]
L0044  cmp      w25, w8
L0045  b.ge     L0084
L0046  ldr      x2, [x28]
L0047  mov      w1, w25
L0048  bl       ext_00039
L0049  mov      x1, x21
L0050  mov      w2, w23
L0051  mov      x26, x0
L0052  bl       ActorPhysics::MatchesBvhActor
L0053  tbz      w0, #0, L0080
L0054  mov      x0, x20
L0055  mov      x1, x22
L0056  mov      x2, x26
L0057  bl       ActorPhysics::CheckBvhExact
L0058  tbz      w0, #0, L0080
L0059  ldr      w10, [x19, #0x1c]
L0060  ldr      x8, [x19, #0x10]
L0061  ldr      x9, [x29]
L0062  add      w10, w10, #1
L0063  str      w10, [x19, #0x1c]
L0064  cbz      x8, L0083
L0065  ldrsw    x10, [x19, #0x18]
L0066  ldr      w11, [x8, #0x18]
L0067  cmp      w10, w11
L0068  b.hs     L0074
L0069  add      w9, w10, #1
L0070  add      x8, x8, x10, lsl #3
L0071  str      w9, [x19, #0x18]
L0072  str      x26, [x8, #0x20]
L0073  b        L0080
L0074  ldr      x8, [x9, #0x20]
L0075  mov      x0, x19
L0076  mov      x1, x26
L0077  ldr      x8, [x8, #0xc0]
L0078  ldr      x2, [x8, #0x70]
L0079  bl       ext_00075
L0080  ldr      x0, [x20, #0x20]
L0081  add      w25, w25, #1
L0082  cbnz     x0, L0043
L0083  bl       ext_00011
L0084  ldr      w8, [x19, #0x18]
L0085  sub      w2, w8, w24
L0086  cmp      w2, #2
L0087  b.lt     L0099
L0088  ldr      x3, [x20, #0x30]
L0089  ldr      x4, [x27]
L0090  mov      x0, x19
L0091  mov      w1, w24
L0092  ldp      x29, x30, [sp, #0x50]
L0093  ldp      x20, x19, [sp, #0x40]
L0094  ldp      x22, x21, [sp, #0x30]
L0095  ldp      x24, x23, [sp, #0x20]
L0096  ldp      x26, x25, [sp, #0x10]
L0097  ldp      x28, x27, [sp], #0x60
L0098  b        ext_00151
L0099  ldp      x29, x30, [sp, #0x50]
L0100  ldp      x20, x19, [sp, #0x40]
L0101  ldp      x22, x21, [sp, #0x30]
L0102  ldp      x24, x23, [sp, #0x20]
L0103  ldp      x26, x25, [sp, #0x10]
L0104  ldp      x28, x27, [sp], #0x60
L0105  ret

; 98141  ActorPhysics::HasSideHit(side, query, ignoreActor)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0x721]
L0006  mov      x19, x3
L0007  mov      x20, x2
L0008  mov      w21, w1
L0009  mov      x22, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xcb0]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb8]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x23, #0x721]
L0019  add      x2, x20, #8
L0020  mov      x0, x22
L0021  mov      w1, w21
L0022  bl       ActorPhysics::CollectSideCandidates
L0023  ldr      x0, [x22, #0x20]
L0024  cbz      x0, L0047
L0025  adrp     x25, ext_00001
L0026  ldr      x25, [x25, #0xcb8]
L0027  mov      w23, wzr
L0028  ldr      w8, [x0, #0x18]
L0029  cmp      w23, w8
L0030  b.ge     L0048
L0031  ldr      x2, [x25]
L0032  mov      w1, w23
L0033  bl       ext_00039
L0034  mov      x1, x19
L0035  mov      w2, w21
L0036  mov      x24, x0
L0037  bl       ActorPhysics::MatchesBvhActor
L0038  tbz      w0, #0, L0044
L0039  mov      x0, x22
L0040  mov      x1, x20
L0041  mov      x2, x24
L0042  bl       ActorPhysics::CheckBvhExact
L0043  tbnz     w0, #0, L0050
L0044  ldr      x0, [x22, #0x20]
L0045  add      w23, w23, #1
L0046  cbnz     x0, L0028
L0047  bl       ext_00011
L0048  mov      w0, wzr
L0049  b        L0051
L0050  mov      w0, #1
L0051  ldp      x19, x30, [sp, #0x30]
L0052  ldp      x21, x20, [sp, #0x20]
L0053  ldp      x23, x22, [sp, #0x10]
L0054  ldp      x25, x24, [sp], #0x40
L0055  ret

; 98142  ActorPhysics::AppendDoorHit(query, ignoreActor, results)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x722]
L0005  mov      x19, x3
L0006  mov      x23, x2
L0007  mov      x21, x1
L0008  mov      x22, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0xf00]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x20, #0x722]
L0015  ldr      x8, [x22, #0x48]
L0016  cbz      x8, L0068
L0017  ldr      x20, [x8, #0x48]
L0018  mov      x1, xzr
L0019  mov      x2, xzr
L0020  mov      x0, x20
L0021  bl       ActorEntity::op_Equality
L0022  tbnz     w0, #0, L0055
L0023  mov      x0, x20
L0024  mov      x1, x23
L0025  mov      x2, xzr
L0026  bl       ActorEntity::op_Equality
L0027  tbnz     w0, #0, L0055
L0028  cbz      x20, L0068
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  bl       ActorEntity::get_IsDied
L0032  tbnz     w0, #0, L0055
L0033  mov      x0, x22
L0034  mov      x1, x21
L0035  mov      x2, x20
L0036  bl       ActorPhysics::CheckBvhExact
L0037  tbz      w0, #0, L0055
L0038  cbz      x19, L0068
L0039  adrp     x9, ext_00001
L0040  ldr      x9, [x9, #0xf00]
L0041  ldr      w10, [x19, #0x1c]
L0042  ldr      x8, [x19, #0x10]
L0043  ldr      x9, [x9]
L0044  add      w10, w10, #1
L0045  str      w10, [x19, #0x1c]
L0046  cbz      x8, L0068
L0047  ldrsw    x10, [x19, #0x18]
L0048  ldr      w11, [x8, #0x18]
L0049  cmp      w10, w11
L0050  b.hs     L0059
L0051  add      w9, w10, #1
L0052  add      x8, x8, x10, lsl #3
L0053  str      w9, [x19, #0x18]
L0054  str      x20, [x8, #0x20]
L0055  ldp      x19, x30, [sp, #0x20]
L0056  ldp      x21, x20, [sp, #0x10]
L0057  ldp      x23, x22, [sp], #0x30
L0058  ret
L0059  ldr      x8, [x9, #0x20]
L0060  mov      x0, x19
L0061  mov      x1, x20
L0062  ldp      x19, x30, [sp, #0x20]
L0063  ldr      x8, [x8, #0xc0]
L0064  ldp      x21, x20, [sp, #0x10]
L0065  ldr      x2, [x8, #0x70]
L0066  ldp      x23, x22, [sp], #0x30
L0067  b        ext_00075
L0068  bl       ext_00011

; 98143  ActorPhysics::CollectSideCandidates(side, queryBounds)
L0000  sub      sp, sp, #0x90
L0001  str      x22, [sp, #0x60]
L0002  stp      x21, x20, [sp, #0x70]
L0003  stp      x19, x30, [sp, #0x80]
L0004  adrp     x22, ext_00000
L0005  ldrb     w8, [x22, #0x723]
L0006  mov      x20, x2
L0007  mov      w21, w1
L0008  mov      x19, x0
L0009  tbnz     w8, #0, L0030
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x58]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00137
L0014  ldr      x0, [x0, #0x60]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x68]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x70]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00001
L0023  ldr      x0, [x0, #0xec8]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0xcb0]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x22, #0x723]
L0030  movi     v0.2d, #0000000000000000
L0031  str      wzr, [sp, #0x6c]
L0032  stp      q0, q0, [sp, #0x40]
L0033  stp      q0, q0, [sp, #0x20]
L0034  ldr      x0, [x19, #0x48]
L0035  cbz      x0, L0101
L0036  mov      w1, w21
L0037  bl       ActorEntityMgr::GetRawActorsBySide
L0038  cbz      x0, L0101
L0039  ldr      w8, [x0, #0x18]
L0040  mov      x21, x0
L0041  cmp      w8, #0x10
L0042  b.lt     L0066
L0043  ldr      x0, [x19, #0x10]
L0044  cbz      x0, L0101
L0045  adrp     x8, ext_00137
L0046  ldr      x8, [x8, #0x60]
L0047  ldr      x1, [x8]
L0048  bl       ext_00152
L0049  tbnz     w0, #0, L0066
L0050  ldp      q1, q0, [x20]
L0051  stp      q1, q0, [sp, #0x40]
L0052  ldr      x0, [x19, #0x10]
L0053  cbz      x0, L0101
L0054  adrp     x8, ext_00137
L0055  ldr      x8, [x8, #0x68]
L0056  ldr      x1, [x8]
L0057  mov      x8, sp
L0058  bl       ext_00153
L0059  ldp      q0, q1, [sp]
L0060  add      x0, sp, #0x40
L0061  add      x1, sp, #0x20
L0062  mov      x2, xzr
L0063  stp      q0, q1, [sp, #0x20]
L0064  bl       ext_00154
L0065  tbz      w0, #0, L0090
L0066  ldr      x0, [x19, #0x20]
L0067  cbz      x0, L0101
L0068  ldp      w2, w8, [x0, #0x18]
L0069  add      w8, w8, #1
L0070  cmp      w2, #1
L0071  stp      wzr, w8, [x0, #0x18]
L0072  b.lt     L0079
L0073  ldr      x0, [x0, #0x10]
L0074  mov      w1, wzr
L0075  mov      x3, xzr
L0076  bl       ext_00059
L0077  ldr      x0, [x19, #0x20]
L0078  cbz      x0, L0101
L0079  adrp     x8, ext_00137
L0080  ldr      x8, [x8, #0x70]
L0081  mov      x1, x21
L0082  ldr      x2, [x8]
L0083  bl       ext_00155
L0084  mov      w0, wzr
L0085  ldp      x19, x30, [sp, #0x80]
L0086  ldp      x21, x20, [sp, #0x70]
L0087  ldr      x22, [sp, #0x60]
L0088  add      sp, sp, #0x90
L0089  ret
L0090  ldr      x0, [x19, #0x10]
L0091  cbz      x0, L0101
L0092  adrp     x8, ext_00137
L0093  ldr      x8, [x8, #0x58]
L0094  ldr      x2, [x19, #0x20]
L0095  add      x3, sp, #0x6c
L0096  mov      x1, x20
L0097  ldr      x4, [x8]
L0098  bl       ext_00156
L0099  mov      w0, #1
L0100  b        L0085
L0101  bl       ext_00011

; 98144  ActorPhysics::CheckBvhExact(query, actor)
L0000  ldr      w8, [x1]
L0001  cmp      w8, #4
L0002  b.hi     L0011
L0003  adrp     x9, ext_00114
L0004  add      x9, x9, #0x786
L0005  adr      x10, L0009
L0006  ldrb     w11, [x9, x8]
L0007  add      x10, x10, x11, lsl #2
L0008  br       x10
L0009  add      x1, x1, #0x28
L0010  b        ActorPhysics::CheckOverlap
L0011  mov      w0, wzr
L0012  ret
L0013  add      x1, x1, #0x48
L0014  b        ActorPhysics::CheckOverlap
L0015  add      x1, x1, #0x130
L0016  b        ActorPhysics::CheckOverlap
L0017  add      x1, x1, #0x148
L0018  b        ActorPhysics::CheckRangeOverlap
L0019  add      x1, x1, #0x178
L0020  b        ActorPhysics::CheckOverlap

; 98145  ActorPhysics::CreateBvhQuery(input)
L0000  sub      sp, sp, #0xb0
L0001  str      x24, [sp, #0x70]
L0002  stp      x23, x22, [sp, #0x80]
L0003  stp      x21, x20, [sp, #0x90]
L0004  stp      x19, x30, [sp, #0xa0]
L0005  mrs      x23, tpidr_el0
L0006  mov      x19, x8
L0007  ldr      x8, [x23, #0x28]
L0008  adrp     x22, ext_00000
L0009  adrp     x21, ext_00001
L0010  mov      x20, x0
L0011  str      x8, [sp, #0x68]
L0012  ldrb     w8, [x22, #0x724]
L0013  ldr      x21, [x21, #0xaa0]
L0014  tbnz     w8, #0, L0023
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xaa0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x778]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0x724]
L0023  ldr      x0, [x21]
L0024  movi     v0.2d, #0000000000000000
L0025  stp      xzr, xzr, [sp, #0x30]
L0026  stp      xzr, xzr, [sp, #0x20]
L0027  str      wzr, [sp, #0x60]
L0028  stp      q0, q0, [sp, #0x40]
L0029  adrp     x24, ext_00001
L0030  ldr      x21, [x20]
L0031  ldr      w8, [x0, #0xe0]
L0032  ldr      x22, [x20, #0x10]
L0033  ldr      x24, [x24, #0x778]
L0034  cbnz     w8, L0036
L0035  bl       ext_00016
L0036  mov      x0, x21
L0037  mov      x1, x22
L0038  mov      x2, xzr
L0039  bl       TSMath::Min
L0040  ldr      x8, [x20, #8]
L0041  ldr      x1, [x20, #0x18]
L0042  mov      x21, x0
L0043  mov      x2, xzr
L0044  mov      x0, x8
L0045  bl       TSMath::Min
L0046  ldr      x8, [x24]
L0047  mov      x22, x0
L0048  ldr      w9, [x8, #0xe0]
L0049  cbnz     w9, L0052
L0050  mov      x0, x8
L0051  bl       ext_00016
L0052  add      x0, sp, #0x30
L0053  mov      x1, x21
L0054  mov      x2, x22
L0055  mov      x3, xzr
L0056  bl       TSVector2::.ctor
L0057  ldr      x0, [x20]
L0058  ldr      x1, [x20, #0x10]
L0059  mov      x2, xzr
L0060  bl       TSMath::Max
L0061  ldr      x8, [x20, #8]
L0062  ldr      x1, [x20, #0x18]
L0063  mov      x21, x0
L0064  mov      x2, xzr
L0065  mov      x0, x8
L0066  bl       TSMath::Max
L0067  mov      x2, x0
L0068  add      x0, sp, #0x20
L0069  mov      x1, x21
L0070  mov      x3, xzr
L0071  bl       TSVector2::.ctor
L0072  ldp      x1, x2, [sp, #0x30]
L0073  ldp      x3, x4, [sp, #0x20]
L0074  movi     v0.2d, #0000000000000000
L0075  mov      x0, sp
L0076  mov      x5, xzr
L0077  str      wzr, [sp, #0x60]
L0078  stp      q0, q0, [sp, #0x40]
L0079  stp      q0, q0, [sp]
L0080  bl       ActorAabb::.ctor
L0081  ldp      q0, q1, [sp]
L0082  str      wzr, [x19]
L0083  add      x0, x19, #0x48
L0084  mov      w2, #0x1e0
L0085  stur     q0, [sp, #0x44]
L0086  stur     q1, [sp, #0x54]
L0087  ldr      w8, [sp, #0x60]
L0088  ldp      q1, q0, [sp, #0x40]
L0089  mov      w1, wzr
L0090  str      w8, [x19, #0x24]
L0091  stur     q0, [x19, #0x14]
L0092  stur     q1, [x19, #4]
L0093  ldp      q1, q0, [x20]
L0094  stur     q0, [x19, #0x38]
L0095  stur     q1, [x19, #0x28]
L0096  bl       ext_00157
L0097  ldr      x8, [x23, #0x28]
L0098  ldr      x9, [sp, #0x68]
L0099  cmp      x8, x9
L0100  b.ne     L0107
L0101  ldp      x19, x30, [sp, #0xa0]
L0102  ldp      x21, x20, [sp, #0x90]
L0103  ldp      x23, x22, [sp, #0x80]
L0104  ldr      x24, [sp, #0x70]
L0105  add      sp, sp, #0xb0
L0106  ret
L0107  bl       ext_00158

; 98146  ActorPhysics::CreateBvhQuery(input)
L0000  sub      sp, sp, #0x1e0
L0001  str      x28, [sp, #0x1a0]
L0002  stp      x23, x22, [sp, #0x1b0]
L0003  stp      x21, x20, [sp, #0x1c0]
L0004  stp      x19, x30, [sp, #0x1d0]
L0005  mrs      x21, tpidr_el0
L0006  mov      x19, x8
L0007  ldr      x8, [x21, #0x28]
L0008  mov      x20, x0
L0009  movi     v0.2d, #0000000000000000
L0010  add      x0, sp, #0x20
L0011  mov      w2, #0x108
L0012  mov      w1, wzr
L0013  add      x22, sp, #0x170
L0014  str      x8, [sp, #0x198]
L0015  stp      q0, q0, [sp, #0x150]
L0016  stp      q0, q0, [sp, #0x130]
L0017  stp      q0, q0, [sp, #0x170]
L0018  str      wzr, [sp, #0x190]
L0019  add      x23, sp, #0x20
L0020  bl       ext_00157
L0021  ldp      x1, x2, [x20, #0x88]
L0022  ldp      x3, x4, [x20, #0x98]
L0023  add      x0, sp, #0x150
L0024  mov      x5, xzr
L0025  bl       ActorAabb::.ctor
L0026  ldrb     w8, [x20, #0xe0]
L0027  cbnz     w8, L0052
L0028  add      x0, x20, #0xb0
L0029  mov      x8, sp
L0030  bl       ActorPhysics::GetSphereBounds
L0031  ldp      q0, q1, [sp]
L0032  mov      x8, sp
L0033  add      x0, sp, #0x150
L0034  add      x1, sp, #0x130
L0035  mov      x2, xzr
L0036  stp      q0, q1, [sp, #0x130]
L0037  bl       ActorAabb::Combine
L0038  ldp      q0, q1, [sp]
L0039  add      x0, x20, #0xc8
L0040  mov      x8, sp
L0041  stp      q0, q1, [sp, #0x150]
L0042  bl       ActorPhysics::GetSphereBounds
L0043  ldp      q0, q1, [sp]
L0044  mov      x8, sp
L0045  add      x0, sp, #0x150
L0046  add      x1, sp, #0x130
L0047  mov      x2, xzr
L0048  stp      q0, q1, [sp, #0x130]
L0049  bl       ActorAabb::Combine
L0050  ldp      q0, q1, [sp]
L0051  stp      q0, q1, [sp, #0x150]
L0052  ldp      q1, q0, [sp, #0x150]
L0053  movi     v2.2d, #0000000000000000
L0054  add      x0, x23, #0x20
L0055  mov      w2, #0xe8
L0056  mov      x1, x20
L0057  str      wzr, [sp, #0x170]
L0058  stp      q2, q2, [sp, #0x20]
L0059  stur     q1, [x22, #4]
L0060  stur     q0, [x22, #0x14]
L0061  bl       ext_00159
L0062  ldp      q1, q0, [sp, #0x170]
L0063  ldr      w9, [sp, #0x190]
L0064  mov      w8, #1
L0065  add      x0, x19, #0x28
L0066  add      x1, sp, #0x20
L0067  mov      w2, #0x108
L0068  str      w8, [x19]
L0069  stur     q1, [x19, #4]
L0070  stur     q0, [x19, #0x14]
L0071  str      w9, [x19, #0x24]
L0072  bl       ext_00159
L0073  add      x0, x19, #0x130
L0074  mov      w2, #0xf8
L0075  mov      w1, wzr
L0076  bl       ext_00157
L0077  ldr      x8, [x21, #0x28]
L0078  ldr      x9, [sp, #0x198]
L0079  cmp      x8, x9
L0080  b.ne     L0087
L0081  ldp      x19, x30, [sp, #0x1d0]
L0082  ldp      x21, x20, [sp, #0x1c0]
L0083  ldp      x23, x22, [sp, #0x1b0]
L0084  ldr      x28, [sp, #0x1a0]
L0085  add      sp, sp, #0x1e0
L0086  ret
L0087  bl       ext_00158

; 98147  ActorPhysics::CreateBvhQuery(input)
L0000  sub      sp, sp, #0x1d0
L0001  str      x28, [sp, #0x190]
L0002  stp      x23, x22, [sp, #0x1a0]
L0003  stp      x21, x20, [sp, #0x1b0]
L0004  stp      x19, x30, [sp, #0x1c0]
L0005  mrs      x21, tpidr_el0
L0006  mov      x20, x8
L0007  ldr      x8, [x21, #0x28]
L0008  mov      x19, x0
L0009  add      x0, sp, #0x40
L0010  mov      w2, #0x120
L0011  mov      w1, wzr
L0012  add      x22, sp, #0x164
L0013  str      x8, [sp, #0x188]
L0014  str      wzr, [sp, #0x164]
L0015  add      x23, sp, #0x40
L0016  bl       ext_00157
L0017  mov      x8, sp
L0018  mov      x0, x19
L0019  bl       ActorPhysics::GetSphereBounds
L0020  ldp      q1, q0, [sp]
L0021  add      x8, x23, #0x108
L0022  mov      w9, #2
L0023  add      x0, x20, #0x28
L0024  stp      q1, q0, [sp, #0x20]
L0025  stur     q1, [x22, #4]
L0026  stur     q0, [x22, #0x14]
L0027  ldr      q0, [x19]
L0028  ldr      x10, [x19, #0x10]
L0029  str      w9, [x20]
L0030  ldr      w9, [sp, #0x184]
L0031  str      q0, [x8]
L0032  ldp      q1, q0, [x22]
L0033  add      x1, sp, #0x40
L0034  mov      w2, #0x120
L0035  str      x10, [x8, #0x10]
L0036  str      w9, [x20, #0x24]
L0037  stur     q1, [x20, #4]
L0038  stur     q0, [x20, #0x14]
L0039  bl       ext_00159
L0040  add      x0, x20, #0x148
L0041  mov      w2, #0xe0
L0042  mov      w1, wzr
L0043  bl       ext_00157
L0044  ldr      x8, [x21, #0x28]
L0045  ldr      x9, [sp, #0x188]
L0046  cmp      x8, x9
L0047  b.ne     L0054
L0048  ldp      x19, x30, [sp, #0x1c0]
L0049  ldp      x21, x20, [sp, #0x1b0]
L0050  ldp      x23, x22, [sp, #0x1a0]
L0051  ldr      x28, [sp, #0x190]
L0052  add      sp, sp, #0x1d0
L0053  ret
L0054  bl       ext_00158

; 98148  ActorPhysics::CreateBvhQuery(input)
L0000  sub      sp, sp, #0x1f0
L0001  stp      x28, x22, [sp, #0x1c0]
L0002  stp      x21, x20, [sp, #0x1d0]
L0003  stp      x19, x30, [sp, #0x1e0]
L0004  mrs      x21, tpidr_el0
L0005  mov      x20, x8
L0006  ldr      x8, [x21, #0x28]
L0007  mov      x19, x0
L0008  add      x0, sp, #0x40
L0009  mov      w2, #0x150
L0010  mov      w1, wzr
L0011  add      x22, sp, #0x194
L0012  str      x8, [sp, #0x1b8]
L0013  str      wzr, [sp, #0x194]
L0014  bl       ext_00157
L0015  mov      x8, sp
L0016  mov      x0, x19
L0017  bl       ActorPhysics::GetSphereBounds
L0018  ldp      q1, q0, [sp]
L0019  mov      w8, #3
L0020  add      x0, x20, #0x28
L0021  add      x1, sp, #0x40
L0022  stp      q1, q0, [sp, #0x20]
L0023  stur     q1, [x22, #4]
L0024  stur     q0, [x22, #0x14]
L0025  ldp      q0, q1, [x19]
L0026  ldr      q2, [x19, #0x20]
L0027  str      w8, [x20]
L0028  ldr      w8, [sp, #0x1b4]
L0029  str      q0, [sp, #0x160]
L0030  ldp      q0, q3, [x22]
L0031  mov      w2, #0x150
L0032  stp      q1, q2, [sp, #0x170]
L0033  str      w8, [x20, #0x24]
L0034  stur     q0, [x20, #4]
L0035  stur     q3, [x20, #0x14]
L0036  bl       ext_00159
L0037  add      x0, x20, #0x178
L0038  mov      w2, #0xb0
L0039  mov      w1, wzr
L0040  bl       ext_00157
L0041  ldr      x8, [x21, #0x28]
L0042  ldr      x9, [sp, #0x1b8]
L0043  cmp      x8, x9
L0044  b.ne     L0050
L0045  ldp      x19, x30, [sp, #0x1e0]
L0046  ldp      x21, x20, [sp, #0x1d0]
L0047  ldp      x28, x22, [sp, #0x1c0]
L0048  add      sp, sp, #0x1f0
L0049  ret
L0050  bl       ext_00158

; 98149  ActorPhysics::CreateBvhQuery(input)
L0000  str      x28, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  sub      sp, sp, #0x250
L0005  mrs      x21, tpidr_el0
L0006  mov      x20, x8
L0007  ldr      x8, [x21, #0x28]
L0008  mov      x19, x0
L0009  movi     v0.2d, #0000000000000000
L0010  add      x0, sp, #0x20
L0011  mov      w2, #0x200
L0012  mov      w1, wzr
L0013  add      x22, sp, #0x220
L0014  str      x8, [sp, #0x248]
L0015  stp      q0, q0, [sp, #0x220]
L0016  str      wzr, [sp, #0x240]
L0017  add      x23, sp, #0x20
L0018  bl       ext_00157
L0019  ldp      x1, x2, [x19, #0x88]
L0020  ldp      x3, x4, [x19, #0x98]
L0021  movi     v0.2d, #0000000000000000
L0022  mov      x0, sp
L0023  mov      x5, xzr
L0024  stp      q0, q0, [sp]
L0025  bl       ActorAabb::.ctor
L0026  ldp      q0, q1, [sp]
L0027  add      x0, x23, #0x150
L0028  mov      w2, #0xb0
L0029  mov      x1, x19
L0030  stur     q0, [x22, #4]
L0031  stur     q1, [x22, #0x14]
L0032  bl       ext_00159
L0033  ldp      q1, q0, [sp, #0x220]
L0034  ldr      w9, [sp, #0x240]
L0035  mov      w8, #4
L0036  add      x0, x20, #0x28
L0037  add      x1, sp, #0x20
L0038  mov      w2, #0x200
L0039  str      w8, [x20]
L0040  stur     q1, [x20, #4]
L0041  stur     q0, [x20, #0x14]
L0042  str      w9, [x20, #0x24]
L0043  bl       ext_00159
L0044  ldr      x8, [x21, #0x28]
L0045  ldr      x9, [sp, #0x248]
L0046  cmp      x8, x9
L0047  b.ne     L0054
L0048  add      sp, sp, #0x250
L0049  ldp      x19, x30, [sp, #0x30]
L0050  ldp      x21, x20, [sp, #0x20]
L0051  ldp      x23, x22, [sp, #0x10]
L0052  ldr      x28, [sp], #0x40
L0053  ret
L0054  bl       ext_00158

; 98150  ActorPhysics::GetSphereBounds(input)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  mov      x19, x8
L0007  ldrb     w8, [x22, #0x725]
L0008  ldr      x21, [x21, #0x778]
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x778]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x725]
L0016  ldr      x0, [x21]
L0017  stp      xzr, xzr, [sp]
L0018  ldr      x21, [x20, #0x10]
L0019  ldr      w8, [x0, #0xe0]
L0020  cbnz     w8, L0022
L0021  bl       ext_00016
L0022  mov      x0, sp
L0023  mov      x1, x21
L0024  mov      x2, x21
L0025  mov      x3, xzr
L0026  bl       TSVector2::.ctor
L0027  ldp      x0, x1, [x20]
L0028  ldp      x2, x3, [sp]
L0029  mov      x4, xzr
L0030  bl       TSVector2::op_Subtraction
L0031  mov      x21, x0
L0032  ldp      x0, x8, [x20]
L0033  ldp      x2, x3, [sp]
L0034  mov      x20, x1
L0035  mov      x4, xzr
L0036  mov      x1, x8
L0037  bl       TSVector2::op_Addition
L0038  mov      x3, x0
L0039  mov      x4, x1
L0040  movi     v0.2d, #0000000000000000
L0041  mov      x0, x19
L0042  mov      x1, x21
L0043  mov      x2, x20
L0044  mov      x5, xzr
L0045  stp      q0, q0, [x19]
L0046  bl       ActorAabb::.ctor
L0047  ldp      x19, x30, [sp, #0x30]
L0048  ldp      x21, x20, [sp, #0x20]
L0049  ldr      x22, [sp, #0x10]
L0050  add      sp, sp, #0x40
L0051  ret

; 98151  ActorPhysics::.ctor(ownMgr)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  adrp     x25, ext_00001
L0006  adrp     x24, ext_00001
L0007  adrp     x23, ext_00001
L0008  adrp     x22, ext_00001
L0009  ldrb     w8, [x21, #0x726]
L0010  ldr      x25, [x25, #0xea8]
L0011  ldr      x24, [x24, #0xea0]
L0012  ldr      x23, [x23, #0xeb0]
L0013  ldr      x22, [x22, #0xeb8]
L0014  mov      x20, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0031
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xeb8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xeb0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0xea0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0xea8]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x21, #0x726]
L0031  ldr      x0, [x25]
L0032  bl       ext_00004
L0033  ldr      x1, [x24]
L0034  mov      x21, x0
L0035  bl       ext_00055
L0036  str      x21, [x19, #0x20]
L0037  ldr      x0, [x25]
L0038  bl       ext_00004
L0039  ldr      x1, [x24]
L0040  mov      x21, x0
L0041  bl       ext_00055
L0042  str      x21, [x19, #0x28]
L0043  ldr      x0, [x23]
L0044  bl       ext_00004
L0045  mov      x1, xzr
L0046  mov      x21, x0
L0047  bl       ext_00015
L0048  str      x21, [x19, #0x30]
L0049  ldr      x0, [x22]
L0050  mov      w1, #3
L0051  bl       ext_00007
L0052  str      x0, [x19, #0x38]
L0053  mov      x0, x19
L0054  mov      x1, xzr
L0055  bl       ext_00015
L0056  str      x20, [x19, #0x48]
L0057  mov      x0, x19
L0058  ldp      x19, x30, [sp, #0x30]
L0059  ldp      x21, x20, [sp, #0x20]
L0060  ldp      x23, x22, [sp, #0x10]
L0061  ldp      x25, x24, [sp], #0x40
L0062  b        ActorPhysics::InitBvh

; 98152  ActorPhysics::RaycastActor(startPos, dir, dist, target)
L0000  sub      sp, sp, #0x80
L0001  str      x20, [sp, #0x60]
L0002  stp      x19, x30, [sp, #0x70]
L0003  ldp      q1, q0, [x0, #0x50]
L0004  mov      x20, x0
L0005  add      x0, sp, #0x40
L0006  mov      x19, x4
L0007  stp      q1, q0, [sp, #0x40]
L0008  ldr      x8, [x1, #0x10]
L0009  ldr      q0, [x1]
L0010  add      x1, sp, #0x20
L0011  str      x8, [sp, #0x30]
L0012  str      q0, [sp, #0x20]
L0013  ldr      x8, [x2, #0x10]
L0014  ldr      q0, [x2]
L0015  mov      x2, sp
L0016  str      x8, [sp, #0x10]
L0017  str      q0, [sp]
L0018  bl       ActorRaycastInput::Set
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  mov      x2, xzr
L0022  bl       ActorEntity::op_Inequality
L0023  tbz      w0, #0, L0029
L0024  add      x1, sp, #0x40
L0025  mov      x0, x20
L0026  mov      x2, x19
L0027  bl       ActorPhysics::CheckOverlap
L0028  b        L0030
L0029  mov      w0, wzr
L0030  ldp      x19, x30, [sp, #0x70]
L0031  ldr      x20, [sp, #0x60]
L0032  and      w0, w0, #1
L0033  add      sp, sp, #0x80
L0034  ret

; 98153  ActorPhysics::RaycastActor(startPos, dir, dist, listResult, side, targetType, caster)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x290
L0007  adrp     x27, ext_00000
L0008  ldrb     w8, [x27, #0x727]
L0009  mov      x19, x7
L0010  mov      w23, w6
L0011  mov      w22, w5
L0012  mov      x20, x4
L0013  mov      x24, x3
L0014  mov      x25, x2
L0015  mov      x26, x1
L0016  mov      x21, x0
L0017  tbnz     w8, #0, L0035
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf00]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xec8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xf18]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xcb0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xea8]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x27, #0x727]
L0035  movi     v0.2d, #0000000000000000
L0036  add      x0, sp, #0x48
L0037  mov      w2, #0x228
L0038  mov      w1, wzr
L0039  stp      q0, q0, [sp, #0x270]
L0040  bl       ext_00157
L0041  cbz      x20, L0173
L0042  ldp      w2, w8, [x20, #0x18]
L0043  add      w8, w8, #1
L0044  cmp      w2, #1
L0045  stp      wzr, w8, [x20, #0x18]
L0046  b.lt     L0051
L0047  ldr      x0, [x20, #0x10]
L0048  mov      w1, wzr
L0049  mov      x3, xzr
L0050  bl       ext_00059
L0051  ldp      q1, q0, [x21, #0x50]
L0052  add      x0, sp, #0x270
L0053  add      x1, sp, #0x30
L0054  add      x2, sp, #0x10
L0055  stp      q1, q0, [sp, #0x270]
L0056  ldr      x8, [x26, #0x10]
L0057  ldr      q0, [x26]
L0058  mov      x3, x24
L0059  str      x8, [sp, #0x40]
L0060  str      q0, [sp, #0x30]
L0061  ldr      x8, [x25, #0x10]
L0062  ldr      q0, [x25]
L0063  str      x8, [sp, #0x20]
L0064  str      q0, [sp, #0x10]
L0065  bl       ActorRaycastInput::Set
L0066  mov      x0, x21
L0067  mov      w1, w23
L0068  mov      w2, w22
L0069  bl       ActorPhysics::PrepareBvhSides
L0070  tbz      w0, #0, L0086
L0071  cmp      w22, #2
L0072  cset     w8, eq
L0073  cmp      w23, #0
L0074  cset     w9, eq
L0075  and      w24, w8, w9
L0076  add      x8, sp, #0x48
L0077  add      x0, sp, #0x270
L0078  bl       ActorPhysics::CreateBvhQuery
L0079  add      x1, sp, #0x48
L0080  mov      x0, x21
L0081  mov      x2, x19
L0082  mov      x3, x20
L0083  mov      w4, w24
L0084  bl       ActorPhysics::TryBvhListQuery
L0085  tbnz     w0, #0, L0159
L0086  ldr      x24, [x21, #0x48]
L0087  cbz      x24, L0173
L0088  cbz      w23, L0098
L0089  mov      w5, #1
L0090  mov      x0, x24
L0091  mov      w1, w22
L0092  mov      w2, wzr
L0093  mov      w3, wzr
L0094  mov      w4, wzr
L0095  bl       ActorEntityMgr::GetAllActorsBySide
L0096  mov      x22, x0
L0097  b        L0150
L0098  mov      w0, w22
L0099  mov      x1, xzr
L0100  bl       ActorEntityHelper::GetEnemySides
L0101  mov      w1, w0
L0102  mov      w5, #1
L0103  mov      x0, x24
L0104  mov      w2, wzr
L0105  mov      w3, wzr
L0106  mov      w4, wzr
L0107  bl       ActorEntityMgr::GetAllActorsBySide
L0108  cmp      w22, #2
L0109  mov      x22, x0
L0110  b.ne     L0150
L0111  ldr      x8, [x21, #0x48]
L0112  cbz      x8, L0173
L0113  ldr      x0, [x8, #0x48]
L0114  mov      x1, xzr
L0115  mov      x2, xzr
L0116  bl       ActorEntity::op_Inequality
L0117  tbz      w0, #0, L0150
L0118  cbnz     x22, L0129
L0119  adrp     x8, ext_00001
L0120  ldr      x8, [x8, #0xea8]
L0121  adrp     x22, ext_00001
L0122  ldr      x0, [x8]
L0123  ldr      x22, [x22, #0xf18]
L0124  bl       ext_00004
L0125  ldr      x2, [x22]
L0126  mov      w1, #1
L0127  mov      x22, x0
L0128  bl       ext_00073
L0129  ldr      x8, [x21, #0x48]
L0130  cbz      x8, L0173
L0131  cbz      x22, L0173
L0132  adrp     x9, ext_00001
L0133  ldr      x9, [x9, #0xf00]
L0134  ldr      w10, [x22, #0x1c]
L0135  ldr      x1, [x8, #0x48]
L0136  ldr      x8, [x22, #0x10]
L0137  ldr      x9, [x9]
L0138  add      w10, w10, #1
L0139  str      w10, [x22, #0x1c]
L0140  cbz      x8, L0173
L0141  ldrsw    x10, [x22, #0x18]
L0142  ldr      w11, [x8, #0x18]
L0143  cmp      w10, w11
L0144  b.hs     L0167
L0145  add      w9, w10, #1
L0146  add      x8, x8, x10, lsl #3
L0147  str      w9, [x22, #0x18]
L0148  str      x1, [x8, #0x20]
L0149  b        L0151
L0150  cbz      x22, L0159
L0151  ldr      w8, [x22, #0x18]
L0152  cbz      w8, L0159
L0153  add      x1, sp, #0x270
L0154  mov      x0, x21
L0155  mov      x2, x22
L0156  mov      x3, x20
L0157  mov      x4, x19
L0158  bl       ActorPhysics::CheckLineCast
L0159  add      sp, sp, #0x290
L0160  ldp      x19, x30, [sp, #0x50]
L0161  ldp      x21, x20, [sp, #0x40]
L0162  ldp      x23, x22, [sp, #0x30]
L0163  ldp      x25, x24, [sp, #0x20]
L0164  ldp      x27, x26, [sp, #0x10]
L0165  ldr      x28, [sp], #0x60
L0166  ret
L0167  ldr      x8, [x9, #0x20]
L0168  mov      x0, x22
L0169  ldr      x8, [x8, #0xc0]
L0170  ldr      x2, [x8, #0x70]
L0171  bl       ext_00075
L0172  b        L0151
L0173  bl       ext_00011

; 98154  ActorPhysics::SphereCastActor(startPos, radius, dir, dist, target, isSimpleWorld)
L0000  sub      sp, sp, #0x170
L0001  str      x28, [sp, #0x120]
L0002  stp      x25, x24, [sp, #0x130]
L0003  stp      x23, x22, [sp, #0x140]
L0004  stp      x21, x20, [sp, #0x150]
L0005  stp      x19, x30, [sp, #0x160]
L0006  mov      x24, x2
L0007  mov      x25, x1
L0008  mov      x20, x0
L0009  add      x1, x0, #0x70
L0010  add      x0, sp, #0x38
L0011  mov      w2, #0xe8
L0012  mov      w21, w6
L0013  mov      x19, x5
L0014  mov      x22, x4
L0015  mov      x23, x3
L0016  bl       ext_00159
L0017  ldr      q0, [x25]
L0018  ldr      x8, [x25, #0x10]
L0019  and      w5, w21, #1
L0020  add      x0, sp, #0x38
L0021  str      q0, [sp, #0x20]
L0022  str      x8, [sp, #0x30]
L0023  ldr      q0, [x23]
L0024  ldr      x8, [x23, #0x10]
L0025  add      x1, sp, #0x20
L0026  mov      x3, sp
L0027  mov      x2, x24
L0028  mov      x4, x22
L0029  str      q0, [sp]
L0030  str      x8, [sp, #0x10]
L0031  bl       ActorSpherecastInput::Set
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  mov      x2, xzr
L0035  bl       ActorEntity::op_Inequality
L0036  tbz      w0, #0, L0042
L0037  add      x1, sp, #0x38
L0038  mov      x0, x20
L0039  mov      x2, x19
L0040  bl       ActorPhysics::CheckOverlap
L0041  b        L0043
L0042  mov      w0, wzr
L0043  ldp      x19, x30, [sp, #0x160]
L0044  ldp      x21, x20, [sp, #0x150]
L0045  ldp      x23, x22, [sp, #0x140]
L0046  ldp      x25, x24, [sp, #0x130]
L0047  ldr      x28, [sp, #0x120]
L0048  and      w0, w0, #1
L0049  add      sp, sp, #0x170
L0050  ret

; 98155  ActorPhysics::SphereCastActor(startPos, radius, dir, dist, listResult, side, targetType, caster, isSimpleWorld)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x360
L0007  adrp     x21, ext_00000
L0008  ldrb     w8, [x21, #0x728]
L0009  mov      w23, w7
L0010  mov      w22, w6
L0011  mov      x19, x5
L0012  mov      x24, x4
L0013  mov      x26, x3
L0014  mov      x25, x2
L0015  mov      x27, x1
L0016  mov      x20, x0
L0017  tbnz     w8, #0, L0035
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xf00]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0xec8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xf18]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0xcb0]
L0029  bl       ext_00002
L0030  adrp     x0, ext_00001
L0031  ldr      x0, [x0, #0xea8]
L0032  bl       ext_00002
L0033  mov      w8, #1
L0034  strb     w8, [x21, #0x728]
L0035  add      x0, sp, #0x278
L0036  mov      w2, #0xe8
L0037  mov      w1, wzr
L0038  bl       ext_00157
L0039  add      x0, sp, #0x50
L0040  mov      w2, #0x228
L0041  mov      w1, wzr
L0042  bl       ext_00157
L0043  cbz      x19, L0181
L0044  ldp      w2, w8, [x19, #0x18]
L0045  ldr      x21, [sp, #0x3c0]
L0046  ldrb     w28, [sp, #0x3c8]
L0047  add      w8, w8, #1
L0048  cmp      w2, #1
L0049  stp      wzr, w8, [x19, #0x18]
L0050  b.lt     L0055
L0051  ldr      x0, [x19, #0x10]
L0052  mov      w1, wzr
L0053  mov      x3, xzr
L0054  bl       ext_00059
L0055  add      x1, x20, #0x70
L0056  add      x0, sp, #0x278
L0057  mov      w2, #0xe8
L0058  bl       ext_00159
L0059  ldr      q0, [x27]
L0060  ldr      x8, [x27, #0x10]
L0061  and      w5, w28, #1
L0062  add      x0, sp, #0x278
L0063  str      q0, [sp, #0x30]
L0064  str      x8, [sp, #0x40]
L0065  ldr      q0, [x26]
L0066  ldr      x8, [x26, #0x10]
L0067  add      x1, sp, #0x30
L0068  add      x3, sp, #0x10
L0069  mov      x2, x25
L0070  mov      x4, x24
L0071  str      q0, [sp, #0x10]
L0072  str      x8, [sp, #0x20]
L0073  bl       ActorSpherecastInput::Set
L0074  mov      x0, x20
L0075  mov      w1, w23
L0076  mov      w2, w22
L0077  bl       ActorPhysics::PrepareBvhSides
L0078  tbz      w0, #0, L0094
L0079  cmp      w22, #2
L0080  cset     w8, eq
L0081  cmp      w23, #0
L0082  cset     w9, eq
L0083  and      w24, w8, w9
L0084  add      x8, sp, #0x50
L0085  add      x0, sp, #0x278
L0086  bl       ActorPhysics::CreateBvhQuery
L0087  add      x1, sp, #0x50
L0088  mov      x0, x20
L0089  mov      x2, x21
L0090  mov      x3, x19
L0091  mov      w4, w24
L0092  bl       ActorPhysics::TryBvhListQuery
L0093  tbnz     w0, #0, L0167
L0094  ldr      x24, [x20, #0x48]
L0095  cbz      x24, L0181
L0096  cbz      w23, L0106
L0097  mov      w5, #1
L0098  mov      x0, x24
L0099  mov      w1, w22
L0100  mov      w2, wzr
L0101  mov      w3, wzr
L0102  mov      w4, wzr
L0103  bl       ActorEntityMgr::GetAllActorsBySide
L0104  mov      x22, x0
L0105  b        L0158
L0106  mov      w0, w22
L0107  mov      x1, xzr
L0108  bl       ActorEntityHelper::GetEnemySides
L0109  mov      w1, w0
L0110  mov      w5, #1
L0111  mov      x0, x24
L0112  mov      w2, wzr
L0113  mov      w3, wzr
L0114  mov      w4, wzr
L0115  bl       ActorEntityMgr::GetAllActorsBySide
L0116  cmp      w22, #2
L0117  mov      x22, x0
L0118  b.ne     L0158
L0119  ldr      x8, [x20, #0x48]
L0120  cbz      x8, L0181
L0121  ldr      x0, [x8, #0x48]
L0122  mov      x1, xzr
L0123  mov      x2, xzr
L0124  bl       ActorEntity::op_Inequality
L0125  tbz      w0, #0, L0158
L0126  cbnz     x22, L0137
L0127  adrp     x8, ext_00001
L0128  ldr      x8, [x8, #0xea8]
L0129  adrp     x22, ext_00001
L0130  ldr      x0, [x8]
L0131  ldr      x22, [x22, #0xf18]
L0132  bl       ext_00004
L0133  ldr      x2, [x22]
L0134  mov      w1, #1
L0135  mov      x22, x0
L0136  bl       ext_00073
L0137  ldr      x8, [x20, #0x48]
L0138  cbz      x8, L0181
L0139  cbz      x22, L0181
L0140  adrp     x9, ext_00001
L0141  ldr      x9, [x9, #0xf00]
L0142  ldr      w10, [x22, #0x1c]
L0143  ldr      x1, [x8, #0x48]
L0144  ldr      x8, [x22, #0x10]
L0145  ldr      x9, [x9]
L0146  add      w10, w10, #1
L0147  str      w10, [x22, #0x1c]
L0148  cbz      x8, L0181
L0149  ldrsw    x10, [x22, #0x18]
L0150  ldr      w11, [x8, #0x18]
L0151  cmp      w10, w11
L0152  b.hs     L0175
L0153  add      w9, w10, #1
L0154  add      x8, x8, x10, lsl #3
L0155  str      w9, [x22, #0x18]
L0156  str      x1, [x8, #0x20]
L0157  b        L0159
L0158  cbz      x22, L0167
L0159  ldr      w8, [x22, #0x18]
L0160  cbz      w8, L0167
L0161  add      x1, sp, #0x278
L0162  mov      x0, x20
L0163  mov      x2, x22
L0164  mov      x3, x19
L0165  mov      x4, x21
L0166  bl       ActorPhysics::CheckSphereCast
L0167  add      sp, sp, #0x360
L0168  ldp      x29, x30, [sp, #0x50]
L0169  ldp      x20, x19, [sp, #0x40]
L0170  ldp      x22, x21, [sp, #0x30]
L0171  ldp      x24, x23, [sp, #0x20]
L0172  ldp      x26, x25, [sp, #0x10]
L0173  ldp      x28, x27, [sp], #0x60
L0174  ret
L0175  ldr      x8, [x9, #0x20]
L0176  mov      x0, x22
L0177  ldr      x8, [x8, #0xc0]
L0178  ldr      x2, [x8, #0x70]
L0179  bl       ext_00075
L0180  b        L0159
L0181  bl       ext_00011

; 98156  ActorPhysics::SphereOverlapActor(centerPos, radius, targetList, listResult)
L0000  sub      sp, sp, #0x70
L0001  str      x24, [sp, #0x30]
L0002  stp      x23, x22, [sp, #0x40]
L0003  stp      x21, x20, [sp, #0x50]
L0004  stp      x19, x30, [sp, #0x60]
L0005  adrp     x24, ext_00000
L0006  ldrb     w8, [x24, #0x729]
L0007  mov      x19, x4
L0008  mov      x20, x3
L0009  mov      x22, x2
L0010  mov      x23, x1
L0011  mov      x21, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0xec8]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xcb0]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x729]
L0021  stp      xzr, xzr, [sp, #8]
L0022  str      xzr, [sp]
L0023  cbz      x19, L0059
L0024  ldp      w2, w8, [x19, #0x18]
L0025  add      w8, w8, #1
L0026  cmp      w2, #1
L0027  stp      wzr, w8, [x19, #0x18]
L0028  b.lt     L0033
L0029  ldr      x0, [x19, #0x10]
L0030  mov      w1, wzr
L0031  mov      x3, xzr
L0032  bl       ext_00059
L0033  cbz      x20, L0053
L0034  ldr      w8, [x20, #0x18]
L0035  cbz      w8, L0053
L0036  add      x8, x21, #0x158
L0037  ldr      q0, [x8]
L0038  add      x0, sp, #0x20
L0039  mov      x3, xzr
L0040  str      q0, [sp]
L0041  ldr      x1, [x23]
L0042  ldr      x2, [x23, #0x10]
L0043  stp      xzr, xzr, [sp, #0x20]
L0044  bl       TSVector2::.ctor
L0045  ldr      q0, [sp, #0x20]
L0046  mov      x1, sp
L0047  mov      x0, x21
L0048  mov      x2, x20
L0049  mov      x3, x19
L0050  str      q0, [sp]
L0051  str      x22, [sp, #0x10]
L0052  bl       ActorPhysics::CheckSphereOverlap
L0053  ldp      x19, x30, [sp, #0x60]
L0054  ldp      x21, x20, [sp, #0x50]
L0055  ldp      x23, x22, [sp, #0x40]
L0056  ldr      x24, [sp, #0x30]
L0057  add      sp, sp, #0x70
L0058  ret
L0059  bl       ext_00011

; 98157  ActorPhysics::SphereOverlapActor(centerPos, radius, side)
L0000  stp      x28, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  sub      sp, sp, #0x4c0
L0005  mrs      x23, tpidr_el0
L0006  ldr      x8, [x23, #0x28]
L0007  adrp     x24, ext_00000
L0008  mov      w20, w3
L0009  mov      x21, x2
L0010  str      x8, [sp, #0x4b8]
L0011  ldrb     w8, [x24, #0x72a]
L0012  mov      x22, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0020
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x24, #0x72a]
L0020  add      x0, sp, #0x120
L0021  mov      w2, #0x228
L0022  mov      w1, wzr
L0023  strb     wzr, [sp, #0x34c]
L0024  add      x24, sp, #0x120
L0025  bl       ext_00157
L0026  add      x8, x19, #0x158
L0027  ldr      q0, [x8]
L0028  add      x0, sp, #0x370
L0029  mov      x3, xzr
L0030  str      q0, [sp, #0x350]
L0031  ldr      x1, [x22]
L0032  ldr      x2, [x22, #0x10]
L0033  str      xzr, [sp, #0x378]
L0034  str      xzr, [sp, #0x370]
L0035  add      x22, sp, #0x370
L0036  bl       TSVector2::.ctor
L0037  ldr      q0, [sp, #0x370]
L0038  mov      x0, x19
L0039  mov      w1, w20
L0040  str      x21, [sp, #0x360]
L0041  str      q0, [sp, #0x350]
L0042  bl       ActorPhysics::SetEnemyBvhSides
L0043  tbz      w0, #0, L0089
L0044  add      x0, sp, #0x370
L0045  mov      w2, #0x108
L0046  mov      w1, wzr
L0047  add      x21, sp, #0x120
L0048  bl       ext_00157
L0049  mov      x8, sp
L0050  add      x0, sp, #0x350
L0051  bl       ActorPhysics::GetSphereBounds
L0052  ldp      q1, q0, [sp]
L0053  ldr      q2, [sp, #0x350]
L0054  ldr      x9, [sp, #0x360]
L0055  add      x8, x22, #0x108
L0056  mov      x0, sp
L0057  add      x1, sp, #0x370
L0058  mov      w2, #0x120
L0059  str      q1, [sp, #0x490]
L0060  str      q0, [sp, #0x4a0]
L0061  str      q2, [x8]
L0062  str      x9, [x8, #0x10]
L0063  bl       ext_00159
L0064  adrp     x8, ext_00160
L0065  ldr      d0, [x8, #0x1e8]
L0066  ldr      q1, [sp, #0x490]
L0067  ldr      q2, [sp, #0x4a0]
L0068  add      x0, x24, #0x28
L0069  mov      x1, sp
L0070  mov      w2, #0x120
L0071  str      d0, [sp, #0x120]
L0072  stur     q1, [x21, #8]
L0073  stur     q2, [x21, #0x18]
L0074  bl       ext_00159
L0075  add      x0, x24, #0x148
L0076  mov      w2, #0xe0
L0077  mov      w1, wzr
L0078  bl       ext_00157
L0079  add      x1, sp, #0x120
L0080  add      x3, sp, #0x34c
L0081  mov      x0, x19
L0082  mov      x2, xzr
L0083  bl       ActorPhysics::TryBvhAnyQuery
L0084  tbz      w0, #0, L0089
L0085  ldrb     w8, [sp, #0x34c]
L0086  cmp      w8, #0
L0087  cset     w0, ne
L0088  b        L0110
L0089  ldr      x21, [x19, #0x48]
L0090  cbz      x21, L0121
L0091  mov      w0, w20
L0092  mov      x1, xzr
L0093  bl       ActorEntityHelper::GetEnemySides
L0094  mov      w1, w0
L0095  mov      w5, #1
L0096  mov      x0, x21
L0097  mov      w2, wzr
L0098  mov      w3, wzr
L0099  mov      w4, wzr
L0100  bl       ActorEntityMgr::GetAllActorsBySide
L0101  cbz      x0, L0121
L0102  ldr      w8, [x0, #0x18]
L0103  mov      x2, x0
L0104  cbz      w8, L0109
L0105  add      x1, sp, #0x350
L0106  mov      x0, x19
L0107  bl       ActorPhysics::CheckSphereOverlap
L0108  b        L0110
L0109  mov      w0, wzr
L0110  ldr      x8, [x23, #0x28]
L0111  ldr      x9, [sp, #0x4b8]
L0112  cmp      x8, x9
L0113  b.ne     L0122
L0114  and      w0, w0, #1
L0115  add      sp, sp, #0x4c0
L0116  ldp      x19, x30, [sp, #0x30]
L0117  ldp      x21, x20, [sp, #0x20]
L0118  ldp      x23, x22, [sp, #0x10]
L0119  ldp      x28, x24, [sp], #0x40
L0120  ret
L0121  bl       ext_00011
L0122  bl       ext_00158

; 98158  ActorPhysics::SphereOverlapFlyBullet(centerPos, radius, targetList, listResult)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x23, ext_00000
L0006  ldrb     w8, [x23, #0x72b]
L0007  mov      x19, x4
L0008  mov      x20, x3
L0009  mov      x21, x2
L0010  mov      x22, x1
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00137
L0013  ldr      x0, [x0, #0x78]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00137
L0016  ldr      x0, [x0, #0x80]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00137
L0019  ldr      x0, [x0, #0x88]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00137
L0022  ldr      x0, [x0, #0x90]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0x778]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x23, #0x72b]
L0029  stp      xzr, xzr, [sp]
L0030  cbz      x19, L0111
L0031  ldp      w2, w8, [x19, #0x18]
L0032  add      w8, w8, #1
L0033  cmp      w2, #1
L0034  stp      wzr, w8, [x19, #0x18]
L0035  b.lt     L0040
L0036  ldr      x0, [x19, #0x10]
L0037  mov      w1, wzr
L0038  mov      x3, xzr
L0039  bl       ext_00059
L0040  cbz      x20, L0105
L0041  ldr      w8, [x20, #0x18]
L0042  cbz      w8, L0105
L0043  adrp     x8, ext_00001
L0044  ldr      x8, [x8, #0x778]
L0045  ldr      x23, [x22]
L0046  ldr      x22, [x22, #0x10]
L0047  ldr      x0, [x8]
L0048  ldr      w8, [x0, #0xe0]
L0049  cbnz     w8, L0051
L0050  bl       ext_00016
L0051  mov      x0, sp
L0052  mov      x1, x23
L0053  mov      x2, x22
L0054  mov      x3, xzr
L0055  bl       TSVector2::.ctor
L0056  ldr      w8, [x20, #0x18]
L0057  cmp      w8, #1
L0058  b.lt     L0105
L0059  adrp     x24, ext_00137
L0060  adrp     x25, ext_00137
L0061  ldr      x24, [x24, #0x90]
L0062  ldr      x25, [x25, #0x78]
L0063  mov      w22, wzr
L0064  ldr      x2, [x24]
L0065  mov      x0, x20
L0066  mov      w1, w22
L0067  bl       ext_00039
L0068  cbz      x0, L0111
L0069  ldrb     w8, [x0, #0x48]
L0070  mov      x23, x0
L0071  cbnz     w8, L0101
L0072  ldr      x8, [x23, #0x30]
L0073  cbz      x8, L0111
L0074  ldp      x1, x2, [sp]
L0075  ldp      x4, x5, [x8, #0x28]
L0076  ldr      x6, [x23, #0x448]
L0077  mov      x3, x21
L0078  bl       ActorPhysics::CheckOverlap
L0079  tbz      w0, #0, L0101
L0080  ldr      w10, [x19, #0x1c]
L0081  ldr      x8, [x19, #0x10]
L0082  ldr      x9, [x25]
L0083  add      w10, w10, #1
L0084  str      w10, [x19, #0x1c]
L0085  cbz      x8, L0111
L0086  ldrsw    x10, [x19, #0x18]
L0087  ldr      w11, [x8, #0x18]
L0088  cmp      w10, w11
L0089  b.hs     L0095
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #3
L0092  str      w9, [x19, #0x18]
L0093  str      x23, [x8, #0x20]
L0094  b        L0101
L0095  ldr      x8, [x9, #0x20]
L0096  mov      x0, x19
L0097  mov      x1, x23
L0098  ldr      x8, [x8, #0xc0]
L0099  ldr      x2, [x8, #0x70]
L0100  bl       ext_00075
L0101  ldr      w8, [x20, #0x18]
L0102  add      w22, w22, #1
L0103  cmp      w22, w8
L0104  b.lt     L0064
L0105  ldp      x19, x30, [sp, #0x40]
L0106  ldp      x21, x20, [sp, #0x30]
L0107  ldp      x23, x22, [sp, #0x20]
L0108  ldp      x25, x24, [sp, #0x10]
L0109  add      sp, sp, #0x50
L0110  ret
L0111  bl       ext_00011

; 98159  ActorPhysics::RangeOverlapActor(centerPos, radius, forward, degree, targetList, listResult)
L0000  sub      sp, sp, #0x80
L0001  str      x26, [sp, #0x30]
L0002  stp      x25, x24, [sp, #0x40]
L0003  stp      x23, x22, [sp, #0x50]
L0004  stp      x21, x20, [sp, #0x60]
L0005  stp      x19, x30, [sp, #0x70]
L0006  adrp     x26, ext_00000
L0007  ldrb     w8, [x26, #0x72c]
L0008  mov      x19, x6
L0009  mov      x20, x5
L0010  mov      x21, x4
L0011  mov      x23, x3
L0012  mov      x24, x2
L0013  mov      x25, x1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xec8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x26, #0x72c]
L0024  movi     v0.2d, #0000000000000000
L0025  stp      q0, q0, [sp, #0x10]
L0026  str      q0, [sp]
L0027  cbz      x19, L0062
L0028  ldp      w2, w8, [x19, #0x18]
L0029  add      w8, w8, #1
L0030  cmp      w2, #1
L0031  stp      wzr, w8, [x19, #0x18]
L0032  b.lt     L0037
L0033  ldr      x0, [x19, #0x10]
L0034  mov      w1, wzr
L0035  mov      x3, xzr
L0036  bl       ext_00059
L0037  cbz      x20, L0055
L0038  ldr      w8, [x20, #0x18]
L0039  cbz      w8, L0055
L0040  ldp      q1, q0, [x22, #0x180]
L0041  ldr      q2, [x22, #0x170]
L0042  mov      x0, sp
L0043  mov      x1, x25
L0044  mov      x2, x24
L0045  mov      x3, x23
L0046  mov      x4, x21
L0047  stp      q1, q0, [sp, #0x10]
L0048  str      q2, [sp]
L0049  bl       ActorRangeOverlapInput::Set
L0050  mov      x1, sp
L0051  mov      x0, x22
L0052  mov      x2, x20
L0053  mov      x3, x19
L0054  bl       ActorPhysics::CheckRangeOverlap
L0055  ldp      x19, x30, [sp, #0x70]
L0056  ldp      x21, x20, [sp, #0x60]
L0057  ldp      x23, x22, [sp, #0x50]
L0058  ldp      x25, x24, [sp, #0x40]
L0059  ldr      x26, [sp, #0x30]
L0060  add      sp, sp, #0x80
L0061  ret
L0062  bl       ext_00011

; 98160  ActorPhysics::RangeOverlapActor(centerPos, radius, forward, degree, side)
L0000  stp      x28, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  sub      sp, sp, #0x530
L0006  mrs      x25, tpidr_el0
L0007  ldr      x8, [x25, #0x28]
L0008  adrp     x26, ext_00000
L0009  mov      w20, w5
L0010  mov      x21, x4
L0011  str      x8, [sp, #0x528]
L0012  ldrb     w8, [x26, #0x72d]
L0013  mov      x22, x3
L0014  mov      x23, x2
L0015  mov      x24, x1
L0016  mov      x19, x0
L0017  tbnz     w8, #0, L0023
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xcb0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x26, #0x72d]
L0023  add      x0, sp, #0x150
L0024  mov      w2, #0x228
L0025  mov      w1, wzr
L0026  strb     wzr, [sp, #0x37c]
L0027  add      x26, sp, #0x150
L0028  bl       ext_00157
L0029  ldp      q0, q2, [x19, #0x170]
L0030  ldr      q1, [x19, #0x190]
L0031  add      x0, sp, #0x380
L0032  mov      x1, x24
L0033  mov      x2, x23
L0034  mov      x3, x22
L0035  mov      x4, x21
L0036  stp      q0, q2, [sp, #0x380]
L0037  str      q1, [sp, #0x3a0]
L0038  bl       ActorRangeOverlapInput::Set
L0039  mov      x0, x19
L0040  mov      w1, w20
L0041  bl       ActorPhysics::SetEnemyBvhSides
L0042  tbz      w0, #0, L0088
L0043  add      x0, sp, #0x3b0
L0044  mov      w2, #0x150
L0045  mov      w1, wzr
L0046  add      x21, sp, #0x150
L0047  bl       ext_00157
L0048  mov      x8, sp
L0049  add      x0, sp, #0x380
L0050  bl       ActorPhysics::GetSphereBounds
L0051  ldp      q1, q0, [sp]
L0052  ldp      q3, q2, [sp, #0x390]
L0053  ldr      q4, [sp, #0x380]
L0054  mov      x0, sp
L0055  add      x1, sp, #0x3b0
L0056  mov      w2, #0x150
L0057  str      q1, [sp, #0x500]
L0058  str      q0, [sp, #0x510]
L0059  str      q3, [sp, #0x4e0]
L0060  str      q4, [sp, #0x4d0]
L0061  str      q2, [sp, #0x4f0]
L0062  bl       ext_00159
L0063  adrp     x8, ext_00160
L0064  ldr      d0, [x8, #0xb40]
L0065  ldr      q1, [sp, #0x500]
L0066  ldr      q2, [sp, #0x510]
L0067  add      x0, x26, #0x28
L0068  mov      x1, sp
L0069  mov      w2, #0x150
L0070  str      d0, [sp, #0x150]
L0071  stur     q1, [x21, #8]
L0072  stur     q2, [x21, #0x18]
L0073  bl       ext_00159
L0074  add      x0, x26, #0x178
L0075  mov      w2, #0xb0
L0076  mov      w1, wzr
L0077  bl       ext_00157
L0078  add      x1, sp, #0x150
L0079  add      x3, sp, #0x37c
L0080  mov      x0, x19
L0081  mov      x2, xzr
L0082  bl       ActorPhysics::TryBvhAnyQuery
L0083  tbz      w0, #0, L0088
L0084  ldrb     w8, [sp, #0x37c]
L0085  cmp      w8, #0
L0086  cset     w0, ne
L0087  b        L0109
L0088  ldr      x21, [x19, #0x48]
L0089  cbz      x21, L0121
L0090  mov      w0, w20
L0091  mov      x1, xzr
L0092  bl       ActorEntityHelper::GetEnemySides
L0093  mov      w1, w0
L0094  mov      w5, #1
L0095  mov      x0, x21
L0096  mov      w2, wzr
L0097  mov      w3, wzr
L0098  mov      w4, wzr
L0099  bl       ActorEntityMgr::GetAllActorsBySide
L0100  cbz      x0, L0121
L0101  ldr      w8, [x0, #0x18]
L0102  mov      x2, x0
L0103  cbz      w8, L0108
L0104  add      x1, sp, #0x380
L0105  mov      x0, x19
L0106  bl       ActorPhysics::CheckRangeOverlap
L0107  b        L0109
L0108  mov      w0, wzr
L0109  ldr      x8, [x25, #0x28]
L0110  ldr      x9, [sp, #0x528]
L0111  cmp      x8, x9
L0112  b.ne     L0122
L0113  and      w0, w0, #1
L0114  add      sp, sp, #0x530
L0115  ldp      x19, x30, [sp, #0x40]
L0116  ldp      x21, x20, [sp, #0x30]
L0117  ldp      x23, x22, [sp, #0x20]
L0118  ldp      x25, x24, [sp, #0x10]
L0119  ldp      x28, x26, [sp], #0x50
L0120  ret
L0121  bl       ext_00011
L0122  bl       ext_00158

; 98161  ActorPhysics::BoxOverlapActor(center, width, length, forward, targetList, listResult)
L0000  sub      sp, sp, #0x120
L0001  stp      x28, x26, [sp, #0xd0]
L0002  stp      x25, x24, [sp, #0xe0]
L0003  stp      x23, x22, [sp, #0xf0]
L0004  stp      x21, x20, [sp, #0x100]
L0005  stp      x19, x30, [sp, #0x110]
L0006  adrp     x26, ext_00000
L0007  ldrb     w8, [x26, #0x72e]
L0008  mov      x19, x6
L0009  mov      x20, x5
L0010  mov      x25, x4
L0011  mov      x21, x3
L0012  mov      x23, x2
L0013  mov      x24, x1
L0014  mov      x22, x0
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0xec8]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0xcb0]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x26, #0x72e]
L0024  add      x0, sp, #0x20
L0025  mov      w2, #0xb0
L0026  mov      w1, wzr
L0027  bl       ext_00157
L0028  cbz      x19, L0069
L0029  ldp      w2, w8, [x19, #0x18]
L0030  add      w8, w8, #1
L0031  cmp      w2, #1
L0032  stp      wzr, w8, [x19, #0x18]
L0033  b.lt     L0038
L0034  ldr      x0, [x19, #0x10]
L0035  mov      w1, wzr
L0036  mov      x3, xzr
L0037  bl       ext_00059
L0038  cbz      x20, L0062
L0039  ldr      w8, [x20, #0x18]
L0040  cbz      w8, L0062
L0041  add      x1, x22, #0x1a0
L0042  add      x0, sp, #0x20
L0043  mov      w2, #0xa8
L0044  bl       ext_00159
L0045  ldr      q0, [x25]
L0046  ldr      x8, [x25, #0x10]
L0047  add      x0, sp, #0x20
L0048  mov      x4, sp
L0049  str      q0, [sp]
L0050  str      x8, [sp, #0x10]
L0051  ldr      x8, [x24, #8]
L0052  mov      x1, x24
L0053  mov      x2, x23
L0054  mov      x3, x21
L0055  str      x8, [sp, #0xc8]
L0056  bl       AABBBoxVer::Set
L0057  add      x1, sp, #0x20
L0058  mov      x0, x22
L0059  mov      x2, x20
L0060  mov      x3, x19
L0061  bl       ActorPhysics::CheckBoxOverlap
L0062  ldp      x19, x30, [sp, #0x110]
L0063  ldp      x21, x20, [sp, #0x100]
L0064  ldp      x23, x22, [sp, #0xf0]
L0065  ldp      x25, x24, [sp, #0xe0]
L0066  ldp      x28, x26, [sp, #0xd0]
L0067  add      sp, sp, #0x120
L0068  ret
L0069  bl       ext_00011

; 98162  ActorPhysics::BoxOverlapFlyBullet(center, width, length, forward, targetList, listResult)
L0000  sub      sp, sp, #0x130
L0001  stp      x28, x26, [sp, #0xe0]
L0002  stp      x25, x24, [sp, #0xf0]
L0003  stp      x23, x22, [sp, #0x100]
L0004  stp      x21, x20, [sp, #0x110]
L0005  stp      x19, x30, [sp, #0x120]
L0006  adrp     x26, ext_00000
L0007  ldrb     w8, [x26, #0x72f]
L0008  mov      x19, x6
L0009  mov      x20, x5
L0010  mov      x25, x4
L0011  mov      x22, x3
L0012  mov      x23, x2
L0013  mov      x24, x1
L0014  mov      x21, x0
L0015  tbnz     w8, #0, L0030
L0016  adrp     x0, ext_00137
L0017  ldr      x0, [x0, #0x78]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00137
L0020  ldr      x0, [x0, #0x80]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00137
L0023  ldr      x0, [x0, #0x88]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00137
L0026  ldr      x0, [x0, #0x90]
L0027  bl       ext_00002
L0028  mov      w8, #1
L0029  strb     w8, [x26, #0x72f]
L0030  add      x0, sp, #0x30
L0031  mov      w2, #0xb0
L0032  mov      w1, wzr
L0033  bl       ext_00157
L0034  stp      xzr, xzr, [sp, #0x20]
L0035  cbz      x19, L0122
L0036  ldp      w2, w8, [x19, #0x18]
L0037  add      w8, w8, #1
L0038  cmp      w2, #1
L0039  stp      wzr, w8, [x19, #0x18]
L0040  b.lt     L0045
L0041  ldr      x0, [x19, #0x10]
L0042  mov      w1, wzr
L0043  mov      x3, xzr
L0044  bl       ext_00059
L0045  cbz      x20, L0115
L0046  ldr      w8, [x20, #0x18]
L0047  cbz      w8, L0115
L0048  add      x1, x21, #0x1a0
L0049  add      x0, sp, #0x30
L0050  mov      w2, #0xa8
L0051  bl       ext_00159
L0052  ldr      q0, [x25]
L0053  ldr      x8, [x25, #0x10]
L0054  add      x0, sp, #0x30
L0055  mov      x4, sp
L0056  str      q0, [sp]
L0057  str      x8, [sp, #0x10]
L0058  ldr      x8, [x24, #8]
L0059  mov      x1, x24
L0060  mov      x2, x23
L0061  mov      x3, x22
L0062  str      x8, [sp, #0xd8]
L0063  bl       AABBBoxVer::Set
L0064  ldr      w8, [x20, #0x18]
L0065  cmp      w8, #1
L0066  b.lt     L0115
L0067  adrp     x24, ext_00137
L0068  adrp     x25, ext_00137
L0069  ldr      x24, [x24, #0x90]
L0070  ldr      x25, [x25, #0x78]
L0071  mov      w22, wzr
L0072  ldr      x2, [x24]
L0073  mov      x0, x20
L0074  mov      w1, w22
L0075  bl       ext_00039
L0076  cbz      x0, L0122
L0077  ldrb     w8, [x0, #0x48]
L0078  mov      x23, x0
L0079  cbnz     w8, L0111
L0080  ldr      x8, [x23, #0x30]
L0081  cbz      x8, L0122
L0082  ldur     q0, [x8, #0x28]
L0083  add      x1, sp, #0x30
L0084  add      x2, sp, #0x20
L0085  mov      x0, x21
L0086  str      q0, [sp, #0x20]
L0087  ldr      x3, [x23, #0x448]
L0088  bl       ActorPhysics::CheckBoxOverlapCircle
L0089  tbz      w0, #0, L0111
L0090  ldr      w10, [x19, #0x1c]
L0091  ldr      x8, [x19, #0x10]
L0092  ldr      x9, [x25]
L0093  add      w10, w10, #1
L0094  str      w10, [x19, #0x1c]
L0095  cbz      x8, L0122
L0096  ldrsw    x10, [x19, #0x18]
L0097  ldr      w11, [x8, #0x18]
L0098  cmp      w10, w11
L0099  b.hs     L0105
L0100  add      w9, w10, #1
L0101  add      x8, x8, x10, lsl #3
L0102  str      w9, [x19, #0x18]
L0103  str      x23, [x8, #0x20]
L0104  b        L0111
L0105  ldr      x8, [x9, #0x20]
L0106  mov      x0, x19
L0107  mov      x1, x23
L0108  ldr      x8, [x8, #0xc0]
L0109  ldr      x2, [x8, #0x70]
L0110  bl       ext_00075
L0111  ldr      w8, [x20, #0x18]
L0112  add      w22, w22, #1
L0113  cmp      w22, w8
L0114  b.lt     L0072
L0115  ldp      x19, x30, [sp, #0x120]
L0116  ldp      x21, x20, [sp, #0x110]
L0117  ldp      x23, x22, [sp, #0x100]
L0118  ldp      x25, x24, [sp, #0xf0]
L0119  ldp      x28, x26, [sp, #0xe0]
L0120  add      sp, sp, #0x130
L0121  ret
L0122  bl       ext_00011

; 98163  ActorPhysics::BoxOverlapActor(center, width, length, forward, side)
L0000  str      x28, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  sub      sp, sp, #0x2f0
L0006  adrp     x25, ext_00000
L0007  ldrb     w8, [x25, #0x730]
L0008  mov      w20, w5
L0009  mov      x24, x4
L0010  mov      x21, x3
L0011  mov      x22, x2
L0012  mov      x23, x1
L0013  mov      x19, x0
L0014  tbnz     w8, #0, L0020
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0xcb0]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x25, #0x730]
L0020  add      x0, sp, #0x18
L0021  mov      w2, #0x228
L0022  mov      w1, wzr
L0023  strb     wzr, [sp, #0x2fc]
L0024  bl       ext_00157
L0025  add      x1, x19, #0x1a0
L0026  add      x0, sp, #0x240
L0027  mov      w2, #0xa8
L0028  bl       ext_00159
L0029  ldr      q0, [x24]
L0030  ldr      x8, [x24, #0x10]
L0031  add      x0, sp, #0x240
L0032  mov      x4, sp
L0033  str      q0, [sp]
L0034  str      x8, [sp, #0x10]
L0035  ldr      x8, [x23, #8]
L0036  mov      x1, x23
L0037  mov      x2, x22
L0038  mov      x3, x21
L0039  str      x8, [sp, #0x2e8]
L0040  bl       AABBBoxVer::Set
L0041  mov      x0, x19
L0042  mov      w1, w20
L0043  bl       ActorPhysics::SetEnemyBvhSides
L0044  tbz      w0, #0, L0058
L0045  add      x8, sp, #0x18
L0046  add      x0, sp, #0x240
L0047  bl       ActorPhysics::CreateBvhQuery
L0048  add      x1, sp, #0x18
L0049  add      x3, sp, #0x2fc
L0050  mov      x0, x19
L0051  mov      x2, xzr
L0052  bl       ActorPhysics::TryBvhAnyQuery
L0053  tbz      w0, #0, L0058
L0054  ldrb     w8, [sp, #0x2fc]
L0055  cmp      w8, #0
L0056  cset     w0, ne
L0057  b        L0079
L0058  ldr      x21, [x19, #0x48]
L0059  cbz      x21, L0087
L0060  mov      w0, w20
L0061  mov      x1, xzr
L0062  bl       ActorEntityHelper::GetEnemySides
L0063  mov      w1, w0
L0064  mov      w5, #1
L0065  mov      x0, x21
L0066  mov      w2, wzr
L0067  mov      w3, wzr
L0068  mov      w4, wzr
L0069  bl       ActorEntityMgr::GetAllActorsBySide
L0070  cbz      x0, L0087
L0071  ldr      w8, [x0, #0x18]
L0072  mov      x2, x0
L0073  cbz      w8, L0078
L0074  add      x1, sp, #0x240
L0075  mov      x0, x19
L0076  bl       ActorPhysics::CheckBoxOverlap
L0077  b        L0079
L0078  mov      w0, wzr
L0079  and      w0, w0, #1
L0080  add      sp, sp, #0x2f0
L0081  ldp      x19, x30, [sp, #0x40]
L0082  ldp      x21, x20, [sp, #0x30]
L0083  ldp      x23, x22, [sp, #0x20]
L0084  ldp      x25, x24, [sp, #0x10]
L0085  ldr      x28, [sp], #0x50
L0086  ret
L0087  bl       ext_00011

; 98164  ActorPhysics::CheckLineCast(input, listActor, listResult, ignoreActor)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0x731]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  mov      x23, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x24, #0x731]
L0025  cbz      x21, L0085
L0026  ldr      w26, [x21, #0x18]
L0027  cmp      w26, #1
L0028  b.lt     L0078
L0029  adrp     x27, ext_00001
L0030  adrp     x28, ext_00001
L0031  ldr      x27, [x27, #0xcb8]
L0032  ldr      x28, [x28, #0xf00]
L0033  mov      w24, wzr
L0034  ldr      x2, [x27]
L0035  mov      x0, x21
L0036  mov      w1, w24
L0037  bl       ext_00039
L0038  mov      x1, x19
L0039  mov      x2, xzr
L0040  mov      x25, x0
L0041  bl       ActorEntity::op_Equality
L0042  tbnz     w0, #0, L0075
L0043  cbz      x25, L0085
L0044  mov      x0, x25
L0045  mov      x1, xzr
L0046  bl       ActorEntity::get_IsDied
L0047  tbnz     w0, #0, L0075
L0048  mov      x0, x23
L0049  mov      x1, x22
L0050  mov      x2, x25
L0051  bl       ActorPhysics::CheckOverlap
L0052  tbz      w0, #0, L0075
L0053  cbz      x20, L0085
L0054  ldr      w10, [x20, #0x1c]
L0055  ldr      x8, [x20, #0x10]
L0056  ldr      x9, [x28]
L0057  add      w10, w10, #1
L0058  str      w10, [x20, #0x1c]
L0059  cbz      x8, L0085
L0060  ldrsw    x10, [x20, #0x18]
L0061  ldr      w11, [x8, #0x18]
L0062  cmp      w10, w11
L0063  b.hs     L0069
L0064  add      w9, w10, #1
L0065  add      x8, x8, x10, lsl #3
L0066  str      w9, [x20, #0x18]
L0067  str      x25, [x8, #0x20]
L0068  b        L0075
L0069  ldr      x8, [x9, #0x20]
L0070  mov      x0, x20
L0071  mov      x1, x25
L0072  ldr      x8, [x8, #0xc0]
L0073  ldr      x2, [x8, #0x70]
L0074  bl       ext_00075
L0075  add      w24, w24, #1
L0076  cmp      w26, w24
L0077  b.ne     L0034
L0078  ldp      x19, x30, [sp, #0x50]
L0079  ldp      x21, x20, [sp, #0x40]
L0080  ldp      x23, x22, [sp, #0x30]
L0081  ldp      x25, x24, [sp, #0x20]
L0082  ldp      x27, x26, [sp, #0x10]
L0083  ldr      x28, [sp], #0x60
L0084  ret
L0085  bl       ext_00011

; 98165  ActorPhysics::CheckSphereCast(input, listActor, listResult, ignoreActor)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x24, ext_00000
L0007  ldrb     w8, [x24, #0x732]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  mov      x23, x0
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0xcb8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x24, #0x732]
L0025  cbz      x21, L0085
L0026  ldr      w26, [x21, #0x18]
L0027  cmp      w26, #1
L0028  b.lt     L0078
L0029  adrp     x27, ext_00001
L0030  adrp     x28, ext_00001
L0031  ldr      x27, [x27, #0xcb8]
L0032  ldr      x28, [x28, #0xf00]
L0033  mov      w24, wzr
L0034  ldr      x2, [x27]
L0035  mov      x0, x21
L0036  mov      w1, w24
L0037  bl       ext_00039
L0038  mov      x1, x19
L0039  mov      x2, xzr
L0040  mov      x25, x0
L0041  bl       ActorEntity::op_Equality
L0042  tbnz     w0, #0, L0075
L0043  cbz      x25, L0085
L0044  mov      x0, x25
L0045  mov      x1, xzr
L0046  bl       ActorEntity::get_IsDied
L0047  tbnz     w0, #0, L0075
L0048  mov      x0, x23
L0049  mov      x1, x22
L0050  mov      x2, x25
L0051  bl       ActorPhysics::CheckOverlap
L0052  tbz      w0, #0, L0075
L0053  cbz      x20, L0085
L0054  ldr      w10, [x20, #0x1c]
L0055  ldr      x8, [x20, #0x10]
L0056  ldr      x9, [x28]
L0057  add      w10, w10, #1
L0058  str      w10, [x20, #0x1c]
L0059  cbz      x8, L0085
L0060  ldrsw    x10, [x20, #0x18]
L0061  ldr      w11, [x8, #0x18]
L0062  cmp      w10, w11
L0063  b.hs     L0069
L0064  add      w9, w10, #1
L0065  add      x8, x8, x10, lsl #3
L0066  str      w9, [x20, #0x18]
L0067  str      x25, [x8, #0x20]
L0068  b        L0075
L0069  ldr      x8, [x9, #0x20]
L0070  mov      x0, x20
L0071  mov      x1, x25
L0072  ldr      x8, [x8, #0xc0]
L0073  ldr      x2, [x8, #0x70]
L0074  bl       ext_00075
L0075  add      w24, w24, #1
L0076  cmp      w26, w24
L0077  b.ne     L0034
L0078  ldp      x19, x30, [sp, #0x50]
L0079  ldp      x21, x20, [sp, #0x40]
L0080  ldp      x23, x22, [sp, #0x30]
L0081  ldp      x25, x24, [sp, #0x20]
L0082  ldp      x27, x26, [sp, #0x10]
L0083  ldr      x28, [sp], #0x60
L0084  ret
L0085  bl       ext_00011

; 98166  ActorPhysics::CheckSphereOverlap(input, listActor, listResult)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x733]
L0007  mov      x19, x3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf00]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0x733]
L0022  cbz      x20, L0075
L0023  ldr      w24, [x20, #0x18]
L0024  cmp      w24, #1
L0025  b.lt     L0069
L0026  adrp     x25, ext_00001
L0027  adrp     x26, ext_00001
L0028  ldr      x25, [x25, #0xcb8]
L0029  ldr      x26, [x26, #0xf00]
L0030  mov      w22, wzr
L0031  ldr      x2, [x25]
L0032  mov      x0, x20
L0033  mov      w1, w22
L0034  bl       ext_00039
L0035  cbz      x0, L0075
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       ActorEntity::get_IsDied
L0039  tbnz     w0, #0, L0066
L0040  mov      x1, x21
L0041  mov      x2, x23
L0042  bl       ActorPhysics::CheckOverlap
L0043  tbz      w0, #0, L0066
L0044  cbz      x19, L0075
L0045  ldr      w10, [x19, #0x1c]
L0046  ldr      x8, [x19, #0x10]
L0047  ldr      x9, [x26]
L0048  add      w10, w10, #1
L0049  str      w10, [x19, #0x1c]
L0050  cbz      x8, L0075
L0051  ldrsw    x10, [x19, #0x18]
L0052  ldr      w11, [x8, #0x18]
L0053  cmp      w10, w11
L0054  b.hs     L0060
L0055  add      w9, w10, #1
L0056  add      x8, x8, x10, lsl #3
L0057  str      w9, [x19, #0x18]
L0058  str      x23, [x8, #0x20]
L0059  b        L0066
L0060  ldr      x8, [x9, #0x20]
L0061  mov      x0, x19
L0062  mov      x1, x23
L0063  ldr      x8, [x8, #0xc0]
L0064  ldr      x2, [x8, #0x70]
L0065  bl       ext_00075
L0066  add      w22, w22, #1
L0067  cmp      w24, w22
L0068  b.ne     L0031
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldr      x26, [sp], #0x50
L0074  ret
L0075  bl       ext_00011

; 98167  ActorPhysics::CheckSphereOverlap(input, listActor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x734]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x734]
L0017  cbz      x19, L0048
L0018  ldr      w23, [x19, #0x18]
L0019  cmp      w23, #1
L0020  b.lt     L0040
L0021  adrp     x24, ext_00001
L0022  ldr      x24, [x24, #0xcb8]
L0023  mov      w21, wzr
L0024  ldr      x2, [x24]
L0025  mov      x0, x19
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0048
L0029  mov      x1, xzr
L0030  mov      x22, x0
L0031  bl       ActorEntity::get_IsDied
L0032  tbnz     w0, #0, L0037
L0033  mov      x1, x20
L0034  mov      x2, x22
L0035  bl       ActorPhysics::CheckOverlap
L0036  tbnz     w0, #0, L0042
L0037  add      w21, w21, #1
L0038  cmp      w23, w21
L0039  b.ne     L0024
L0040  mov      w0, wzr
L0041  b        L0043
L0042  mov      w0, #1
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  ldr      x24, [sp], #0x40
L0047  ret
L0048  bl       ext_00011

; 98168  ActorPhysics::FilterActor(actor)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0009
L0002  mov      x0, x1
L0003  mov      x1, xzr
L0004  bl       ActorEntity::get_IsDied
L0005  mvn      w8, w0
L0006  and      w0, w8, #1
L0007  ldr      x30, [sp], #0x10
L0008  ret
L0009  bl       ext_00011

; 98169  ActorPhysics::CheckRangeOverlap(input, listActor, listResult)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x735]
L0007  mov      x19, x3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf00]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0x735]
L0022  cbz      x20, L0075
L0023  ldr      w24, [x20, #0x18]
L0024  cmp      w24, #1
L0025  b.lt     L0069
L0026  adrp     x25, ext_00001
L0027  adrp     x26, ext_00001
L0028  ldr      x25, [x25, #0xcb8]
L0029  ldr      x26, [x26, #0xf00]
L0030  mov      w22, wzr
L0031  ldr      x2, [x25]
L0032  mov      x0, x20
L0033  mov      w1, w22
L0034  bl       ext_00039
L0035  cbz      x0, L0075
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       ActorEntity::get_IsDied
L0039  tbnz     w0, #0, L0066
L0040  mov      x1, x21
L0041  mov      x2, x23
L0042  bl       ActorPhysics::CheckRangeOverlap
L0043  tbz      w0, #0, L0066
L0044  cbz      x19, L0075
L0045  ldr      w10, [x19, #0x1c]
L0046  ldr      x8, [x19, #0x10]
L0047  ldr      x9, [x26]
L0048  add      w10, w10, #1
L0049  str      w10, [x19, #0x1c]
L0050  cbz      x8, L0075
L0051  ldrsw    x10, [x19, #0x18]
L0052  ldr      w11, [x8, #0x18]
L0053  cmp      w10, w11
L0054  b.hs     L0060
L0055  add      w9, w10, #1
L0056  add      x8, x8, x10, lsl #3
L0057  str      w9, [x19, #0x18]
L0058  str      x23, [x8, #0x20]
L0059  b        L0066
L0060  ldr      x8, [x9, #0x20]
L0061  mov      x0, x19
L0062  mov      x1, x23
L0063  ldr      x8, [x8, #0xc0]
L0064  ldr      x2, [x8, #0x70]
L0065  bl       ext_00075
L0066  add      w22, w22, #1
L0067  cmp      w24, w22
L0068  b.ne     L0031
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldr      x26, [sp], #0x50
L0074  ret
L0075  bl       ext_00011

; 98170  ActorPhysics::CheckRangeOverlap(input, listActor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x736]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x736]
L0017  cbz      x19, L0048
L0018  ldr      w23, [x19, #0x18]
L0019  cmp      w23, #1
L0020  b.lt     L0040
L0021  adrp     x24, ext_00001
L0022  ldr      x24, [x24, #0xcb8]
L0023  mov      w21, wzr
L0024  ldr      x2, [x24]
L0025  mov      x0, x19
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0048
L0029  mov      x1, xzr
L0030  mov      x22, x0
L0031  bl       ActorEntity::get_IsDied
L0032  tbnz     w0, #0, L0037
L0033  mov      x1, x20
L0034  mov      x2, x22
L0035  bl       ActorPhysics::CheckRangeOverlap
L0036  tbnz     w0, #0, L0042
L0037  add      w21, w21, #1
L0038  cmp      w23, w21
L0039  b.ne     L0024
L0040  mov      w0, wzr
L0041  b        L0043
L0042  mov      w0, #1
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  ldr      x24, [sp], #0x40
L0047  ret
L0048  bl       ext_00011

; 98171  ActorPhysics::CheckBoxOverlap(input, listActor, listResult)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x737]
L0007  mov      x19, x3
L0008  mov      x20, x2
L0009  mov      x21, x1
L0010  tbnz     w8, #0, L0022
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0xf00]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0xcb0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xcb8]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x22, #0x737]
L0022  cbz      x20, L0075
L0023  ldr      w24, [x20, #0x18]
L0024  cmp      w24, #1
L0025  b.lt     L0069
L0026  adrp     x25, ext_00001
L0027  adrp     x26, ext_00001
L0028  ldr      x25, [x25, #0xcb8]
L0029  ldr      x26, [x26, #0xf00]
L0030  mov      w22, wzr
L0031  ldr      x2, [x25]
L0032  mov      x0, x20
L0033  mov      w1, w22
L0034  bl       ext_00039
L0035  cbz      x0, L0075
L0036  mov      x1, xzr
L0037  mov      x23, x0
L0038  bl       ActorEntity::get_IsDied
L0039  tbnz     w0, #0, L0066
L0040  mov      x1, x21
L0041  mov      x2, x23
L0042  bl       ActorPhysics::CheckOverlap
L0043  tbz      w0, #0, L0066
L0044  cbz      x19, L0075
L0045  ldr      w10, [x19, #0x1c]
L0046  ldr      x8, [x19, #0x10]
L0047  ldr      x9, [x26]
L0048  add      w10, w10, #1
L0049  str      w10, [x19, #0x1c]
L0050  cbz      x8, L0075
L0051  ldrsw    x10, [x19, #0x18]
L0052  ldr      w11, [x8, #0x18]
L0053  cmp      w10, w11
L0054  b.hs     L0060
L0055  add      w9, w10, #1
L0056  add      x8, x8, x10, lsl #3
L0057  str      w9, [x19, #0x18]
L0058  str      x23, [x8, #0x20]
L0059  b        L0066
L0060  ldr      x8, [x9, #0x20]
L0061  mov      x0, x19
L0062  mov      x1, x23
L0063  ldr      x8, [x8, #0xc0]
L0064  ldr      x2, [x8, #0x70]
L0065  bl       ext_00075
L0066  add      w22, w22, #1
L0067  cmp      w24, w22
L0068  b.ne     L0031
L0069  ldp      x19, x30, [sp, #0x40]
L0070  ldp      x21, x20, [sp, #0x30]
L0071  ldp      x23, x22, [sp, #0x20]
L0072  ldp      x25, x24, [sp, #0x10]
L0073  ldr      x26, [sp], #0x50
L0074  ret
L0075  bl       ext_00011

; 98172  ActorPhysics::CheckBoxOverlap(input, listActor)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x738]
L0006  mov      x19, x2
L0007  mov      x20, x1
L0008  tbnz     w8, #0, L0017
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xcb0]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0xcb8]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x21, #0x738]
L0017  cbz      x19, L0048
L0018  ldr      w23, [x19, #0x18]
L0019  cmp      w23, #1
L0020  b.lt     L0040
L0021  adrp     x24, ext_00001
L0022  ldr      x24, [x24, #0xcb8]
L0023  mov      w21, wzr
L0024  ldr      x2, [x24]
L0025  mov      x0, x19
L0026  mov      w1, w21
L0027  bl       ext_00039
L0028  cbz      x0, L0048
L0029  mov      x1, xzr
L0030  mov      x22, x0
L0031  bl       ActorEntity::get_IsDied
L0032  tbnz     w0, #0, L0037
L0033  mov      x1, x20
L0034  mov      x2, x22
L0035  bl       ActorPhysics::CheckOverlap
L0036  tbnz     w0, #0, L0042
L0037  add      w21, w21, #1
L0038  cmp      w23, w21
L0039  b.ne     L0024
L0040  mov      w0, wzr
L0041  b        L0043
L0042  mov      w0, #1
L0043  ldp      x19, x30, [sp, #0x30]
L0044  ldp      x21, x20, [sp, #0x20]
L0045  ldp      x23, x22, [sp, #0x10]
L0046  ldr      x24, [sp], #0x40
L0047  ret
L0048  bl       ext_00011

; 98173  ActorPhysics::CheckOverlap(input, actor)
L0000  sub      sp, sp, #0x60
L0001  str      x22, [sp, #0x30]
L0002  stp      x21, x20, [sp, #0x40]
L0003  stp      x19, x30, [sp, #0x50]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x739]
L0006  mov      x20, x2
L0007  mov      x19, x1
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x739]
L0014  stp      xzr, xzr, [sp, #0x20]
L0015  stp      xzr, xzr, [sp, #0x10]
L0016  cbz      x20, L0063
L0017  mov      x0, x20
L0018  mov      x1, xzr
L0019  bl       ActorEntity::CanHit
L0020  tbz      w0, #0, L0056
L0021  ldr      x8, [x20, #0x30]
L0022  cbz      x8, L0063
L0023  ldur     q0, [x8, #0x28]
L0024  str      q0, [sp, #0x20]
L0025  ldr      x22, [x20, #0x190]
L0026  cbz      x22, L0063
L0027  adrp     x8, ext_00001
L0028  ldr      x8, [x8, #0x698]
L0029  ldr      x21, [x22, #0x18]
L0030  add      x20, x19, #0x10
L0031  ldr      x0, [x8]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, #2
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x21
L0040  mov      x2, xzr
L0041  bl       FP::op_Multiply
L0042  ldr      x2, [x22, #0x40]
L0043  mov      x1, x0
L0044  mov      x0, sp
L0045  mov      x3, xzr
L0046  stp      xzr, xzr, [sp]
L0047  bl       TSVector2::.ctor
L0048  ldr      q0, [sp]
L0049  add      x3, sp, #0x20
L0050  add      x4, sp, #0x10
L0051  mov      x1, x19
L0052  mov      x2, x20
L0053  str      q0, [sp, #0x10]
L0054  bl       ActorPhysics::CheckLineOverlapAABBBox
L0055  b        L0057
L0056  mov      w0, wzr
L0057  ldp      x19, x30, [sp, #0x50]
L0058  ldp      x21, x20, [sp, #0x40]
L0059  ldr      x22, [sp, #0x30]
L0060  and      w0, w0, #1
L0061  add      sp, sp, #0x60
L0062  ret
L0063  bl       ext_00011

; 98174  ActorPhysics::CheckOverlap(input, entity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  ldrb     w21, [x1, #0xe0]
L0004  mov      x19, x2
L0005  mov      x20, x1
L0006  cmp      w21, #0
L0007  cset     w22, eq
L0008  bl       ActorPhysics::CheckOverlap
L0009  orr      w8, w0, w22
L0010  cbnz     w21, L0017
L0011  tbnz     w0, #0, L0017
L0012  add      x1, x20, #0xb0
L0013  mov      x2, x19
L0014  bl       ActorPhysics::CheckOverlap
L0015  tbz      w0, #0, L0022
L0016  mov      w8, #1
L0017  ldp      x19, x30, [sp, #0x20]
L0018  ldp      x21, x20, [sp, #0x10]
L0019  and      w0, w8, #1
L0020  ldr      x22, [sp], #0x30
L0021  ret
L0022  add      x1, x20, #0xc8
L0023  mov      x2, x19
L0024  ldp      x19, x30, [sp, #0x20]
L0025  ldp      x21, x20, [sp, #0x10]
L0026  ldr      x22, [sp], #0x30
L0027  b        ActorPhysics::CheckOverlap

; 98175  ActorPhysics::CheckOverlap(input, actor)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x21, ext_00000
L0005  ldrb     w8, [x21, #0x73a]
L0006  mov      x20, x2
L0007  mov      x19, x1
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x21, #0x73a]
L0014  stp      xzr, xzr, [sp]
L0015  cbz      x20, L0054
L0016  mov      x0, x20
L0017  mov      x1, xzr
L0018  bl       ActorEntity::CanHit
L0019  tbz      w0, #0, L0047
L0020  ldr      x9, [x20, #0x30]
L0021  cbz      x9, L0054
L0022  ldr      x8, [x20, #0x190]
L0023  ldur     q0, [x9, #0x28]
L0024  str      q0, [sp]
L0025  cbz      x8, L0054
L0026  adrp     x22, ext_00001
L0027  ldr      x22, [x22, #0x698]
L0028  ldr      x20, [x8, #0x18]
L0029  ldr      x21, [x8, #0x40]
L0030  ldr      x0, [x22]
L0031  ldr      w9, [x0, #0xe0]
L0032  cbnz     w9, L0035
L0033  bl       ext_00016
L0034  ldr      x0, [x22]
L0035  ldr      x8, [x0, #0xb8]
L0036  mov      x0, x21
L0037  mov      x2, xzr
L0038  ldr      x1, [x8, #0x28]
L0039  bl       FP::op_Multiply
L0040  ldr      x4, [x19, #0x10]
L0041  mov      x2, x0
L0042  mov      x0, sp
L0043  mov      x1, x20
L0044  mov      x3, x19
L0045  bl       ActorPhysics::CheckAABBOverlapCircle
L0046  b        L0048
L0047  mov      w0, wzr
L0048  ldp      x19, x30, [sp, #0x30]
L0049  ldp      x21, x20, [sp, #0x20]
L0050  ldr      x22, [sp, #0x10]
L0051  and      w0, w0, #1
L0052  add      sp, sp, #0x40
L0053  ret
L0054  bl       ext_00011

; 98176  ActorPhysics::CheckOverlap(circle1Center, circle1Radius, circle2Center, circle2Radius)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x26, ext_00000
L0006  adrp     x25, ext_00001
L0007  ldrb     w8, [x26, #0x73b]
L0008  ldr      x25, [x25, #0x778]
L0009  mov      x19, x6
L0010  mov      x21, x5
L0011  mov      x22, x4
L0012  mov      x20, x3
L0013  mov      x23, x2
L0014  mov      x24, x1
L0015  tbnz     w8, #0, L0024
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x698]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00001
L0020  ldr      x0, [x0, #0x778]
L0021  bl       ext_00002
L0022  mov      w8, #1
L0023  strb     w8, [x26, #0x73b]
L0024  ldr      x0, [x25]
L0025  adrp     x25, ext_00001
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x25, [x25, #0x698]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x24
L0031  mov      x1, x23
L0032  mov      x2, x22
L0033  mov      x3, x21
L0034  mov      x4, xzr
L0035  bl       TSVector2::DistanceSquared
L0036  ldr      x8, [x25]
L0037  mov      x21, x0
L0038  ldr      w9, [x8, #0xe0]
L0039  cbnz     w9, L0042
L0040  mov      x0, x8
L0041  bl       ext_00016
L0042  mov      x0, x20
L0043  mov      x1, x19
L0044  mov      x2, xzr
L0045  bl       FP::op_Addition
L0046  mov      x1, x0
L0047  mov      x2, xzr
L0048  bl       FP::op_Multiply
L0049  mov      x1, x21
L0050  ldp      x19, x30, [sp, #0x40]
L0051  ldp      x21, x20, [sp, #0x30]
L0052  ldp      x23, x22, [sp, #0x20]
L0053  ldp      x25, x24, [sp, #0x10]
L0054  mov      x2, xzr
L0055  ldr      x26, [sp], #0x50
L0056  b        FP::op_GreaterThanOrEqual

; 98177  ActorPhysics::CheckRangeOverlap(input, actor)
L0000  sub      sp, sp, #0x50
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  ldrb     w8, [x21, #0x73c]
L0007  mov      x20, x2
L0008  mov      x19, x1
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x778]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0x73c]
L0018  stp      xzr, xzr, [sp]
L0019  cbz      x20, L0096
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  bl       ActorEntity::CanHit
L0023  tbz      w0, #0, L0065
L0024  mov      x1, x19
L0025  mov      x2, x20
L0026  bl       ActorPhysics::CheckOverlap
L0027  tbz      w0, #0, L0065
L0028  ldr      x8, [x20, #0x30]
L0029  cbz      x8, L0096
L0030  adrp     x25, ext_00001
L0031  ldr      x25, [x25, #0x778]
L0032  adrp     x24, ext_00001
L0033  ldp      x23, x21, [x8, #0x28]
L0034  ldp      x22, x20, [x19]
L0035  ldr      x0, [x25]
L0036  ldr      w8, [x0, #0xe0]
L0037  ldr      x24, [x24, #0x698]
L0038  cbnz     w8, L0040
L0039  bl       ext_00016
L0040  mov      x0, x23
L0041  mov      x1, x21
L0042  mov      x2, x22
L0043  mov      x3, x20
L0044  mov      x4, xzr
L0045  bl       TSVector2::op_Subtraction
L0046  stp      x0, x1, [sp]
L0047  mov      x0, sp
L0048  mov      x1, xzr
L0049  bl       TSVector2::get_sqrtMagnitude
L0050  ldr      x8, [x24]
L0051  mov      x20, x0
L0052  ldr      w9, [x8, #0xe0]
L0053  cbnz     w9, L0057
L0054  mov      x0, x8
L0055  bl       ext_00016
L0056  ldr      x8, [x24]
L0057  ldr      x8, [x8, #0xb8]
L0058  mov      x0, x20
L0059  mov      x2, xzr
L0060  ldr      x1, [x8, #0x68]
L0061  bl       FP::op_LessThanOrEqual
L0062  tbz      w0, #0, L0073
L0063  mov      w0, #1
L0064  b        L0066
L0065  mov      w0, wzr
L0066  ldp      x19, x30, [sp, #0x40]
L0067  ldp      x21, x20, [sp, #0x30]
L0068  ldp      x23, x22, [sp, #0x20]
L0069  ldp      x25, x24, [sp, #0x10]
L0070  and      w0, w0, #1
L0071  add      sp, sp, #0x50
L0072  ret
L0073  ldr      x0, [x25]
L0074  ldr      w8, [x0, #0xe0]
L0075  cbnz     w8, L0077
L0076  bl       ext_00016
L0077  mov      x0, sp
L0078  mov      x1, xzr
L0079  bl       TSVector2::Normalize
L0080  ldp      x0, x1, [sp]
L0081  ldp      x2, x3, [x19, #0x18]
L0082  mov      x4, xzr
L0083  bl       TSVector2::Dot
L0084  ldr      x8, [x24]
L0085  ldr      x19, [x19, #0x28]
L0086  mov      x20, x0
L0087  ldr      w9, [x8, #0xe0]
L0088  cbnz     w9, L0091
L0089  mov      x0, x8
L0090  bl       ext_00016
L0091  mov      x0, x20
L0092  mov      x1, x19
L0093  mov      x2, xzr
L0094  bl       FP::op_GreaterThanOrEqual
L0095  b        L0066
L0096  bl       ext_00011

; 98178  ActorPhysics::CheckOverlap(input, actor)
L0000  sub      sp, sp, #0x50
L0001  stp      x21, x20, [sp, #0x30]
L0002  stp      x19, x30, [sp, #0x40]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x73d]
L0005  mov      x20, x2
L0006  mov      x19, x1
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x73d]
L0013  stp      xzr, xzr, [sp, #0x20]
L0014  stp      xzr, xzr, [sp, #0x10]
L0015  cbz      x20, L0059
L0016  mov      x0, x20
L0017  mov      x1, xzr
L0018  bl       ActorEntity::CanHit
L0019  tbz      w0, #0, L0053
L0020  ldr      x8, [x20, #0x30]
L0021  cbz      x8, L0059
L0022  ldr      x21, [x20, #0x190]
L0023  ldur     q0, [x8, #0x28]
L0024  str      q0, [sp, #0x20]
L0025  cbz      x21, L0059
L0026  adrp     x8, ext_00001
L0027  ldr      x8, [x8, #0x698]
L0028  ldr      x20, [x21, #0x18]
L0029  ldr      x0, [x8]
L0030  ldr      w8, [x0, #0xe0]
L0031  cbnz     w8, L0033
L0032  bl       ext_00016
L0033  mov      w0, #2
L0034  mov      x1, xzr
L0035  bl       FP::op_Implicit
L0036  mov      x1, x0
L0037  mov      x0, x20
L0038  mov      x2, xzr
L0039  bl       FP::op_Multiply
L0040  ldr      x2, [x21, #0x40]
L0041  mov      x1, x0
L0042  mov      x0, sp
L0043  mov      x3, xzr
L0044  stp      xzr, xzr, [sp]
L0045  bl       TSVector2::.ctor
L0046  ldr      q0, [sp]
L0047  add      x1, sp, #0x20
L0048  add      x2, sp, #0x10
L0049  mov      x0, x19
L0050  str      q0, [sp, #0x10]
L0051  bl       ActorPhysics::CheckBoxOverlapAABBBox
L0052  b        L0054
L0053  mov      w0, wzr
L0054  ldp      x19, x30, [sp, #0x40]
L0055  ldp      x21, x20, [sp, #0x30]
L0056  and      w0, w0, #1
L0057  add      sp, sp, #0x50
L0058  ret
L0059  bl       ext_00011

; 98179  ActorPhysics::GetNormalVector(vector2)
L0000  sub      sp, sp, #0x40
L0001  str      x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0x73e]
L0007  ldr      x21, [x21, #0x698]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x73e]
L0016  ldr      x0, [x21]
L0017  ldr      w8, [x0, #0xe0]
L0018  cbnz     w8, L0020
L0019  bl       ext_00016
L0020  mov      x0, x20
L0021  mov      x1, xzr
L0022  bl       FP::op_UnaryNegation
L0023  mov      x2, x0
L0024  mov      x0, sp
L0025  mov      x1, x19
L0026  mov      x3, xzr
L0027  stp      xzr, xzr, [sp]
L0028  bl       TSVector2::.ctor
L0029  ldp      x0, x1, [sp]
L0030  ldp      x19, x30, [sp, #0x30]
L0031  ldp      x21, x20, [sp, #0x20]
L0032  ldr      x22, [sp, #0x10]
L0033  add      sp, sp, #0x40
L0034  ret

; 98180  ActorPhysics::GetClosestPointOnLine(linePos1, linePos2, point)
L0000  sub      sp, sp, #0x60
L0001  str      x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x23, ext_00000
L0007  adrp     x22, ext_00001
L0008  ldrb     w8, [x23, #0x73f]
L0009  ldr      x22, [x22, #0x778]
L0010  mov      x20, x3
L0011  mov      x21, x2
L0012  mov      x19, x1
L0013  tbnz     w8, #0, L0025
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x778]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x23, #0x73f]
L0025  ldr      x0, [x22]
L0026  stp      xzr, xzr, [sp]
L0027  adrp     x26, ext_00001
L0028  ldp      x24, x22, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  ldp      x23, x21, [x19]
L0031  ldr      x26, [x26, #0x698]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  adrp     x25, ext_00001
L0035  ldr      x25, [x25, #0xaa0]
L0036  mov      x0, x24
L0037  mov      x1, x22
L0038  mov      x2, x23
L0039  mov      x3, x21
L0040  mov      x4, xzr
L0041  bl       TSVector2::op_Subtraction
L0042  stp      x0, x1, [sp]
L0043  mov      x21, x0
L0044  mov      x22, x1
L0045  ldp      x0, x1, [x20]
L0046  ldp      x2, x3, [x19]
L0047  mov      x4, xzr
L0048  bl       TSVector2::op_Subtraction
L0049  mov      x2, x21
L0050  mov      x3, x22
L0051  mov      x4, xzr
L0052  bl       TSVector2::Dot
L0053  mov      x20, x0
L0054  mov      x0, sp
L0055  mov      x1, xzr
L0056  bl       TSVector2::LengthSquared
L0057  ldr      x8, [x26]
L0058  mov      x21, x0
L0059  ldr      w9, [x8, #0xe0]
L0060  cbnz     w9, L0063
L0061  mov      x0, x8
L0062  bl       ext_00016
L0063  mov      x0, x20
L0064  mov      x1, x21
L0065  mov      x2, xzr
L0066  bl       FP::op_Division
L0067  mov      x20, x0
L0068  mov      w0, wzr
L0069  mov      x1, xzr
L0070  bl       FP::op_Implicit
L0071  mov      x21, x0
L0072  mov      w0, #1
L0073  mov      x1, xzr
L0074  bl       FP::op_Implicit
L0075  ldr      x8, [x25]
L0076  mov      x22, x0
L0077  ldr      w9, [x8, #0xe0]
L0078  cbnz     w9, L0081
L0079  mov      x0, x8
L0080  bl       ext_00016
L0081  mov      x0, x20
L0082  mov      x1, x21
L0083  mov      x2, x22
L0084  mov      x3, xzr
L0085  bl       TSMath::Clamp
L0086  ldp      x1, x2, [sp]
L0087  ldp      x20, x19, [x19]
L0088  mov      x3, xzr
L0089  bl       TSVector2::op_Multiply
L0090  mov      x2, x0
L0091  mov      x3, x1
L0092  mov      x0, x20
L0093  mov      x1, x19
L0094  mov      x4, xzr
L0095  bl       TSVector2::op_Addition
L0096  ldp      x19, x30, [sp, #0x50]
L0097  ldp      x21, x20, [sp, #0x40]
L0098  ldp      x23, x22, [sp, #0x30]
L0099  ldp      x25, x24, [sp, #0x20]
L0100  ldr      x26, [sp, #0x10]
L0101  add      sp, sp, #0x60
L0102  ret

; 98181  ActorPhysics::CheckLineOverlapCircle(linePos1, linePos2, center, radius)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x24, ext_00000
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x24, #0x740]
L0007  ldr      x23, [x23, #0x778]
L0008  mov      x19, x4
L0009  mov      x20, x3
L0010  mov      x21, x2
L0011  mov      x22, x1
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x698]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x778]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x24, #0x740]
L0021  adrp     x24, ext_00001
L0022  ldr      x24, [x24, #0x698]
L0023  mov      x1, x22
L0024  mov      x2, x21
L0025  mov      x3, x20
L0026  bl       ActorPhysics::GetClosestPointOnLine
L0027  mov      x21, x0
L0028  ldr      x0, [x23]
L0029  ldp      x22, x20, [x20]
L0030  mov      x23, x1
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x21
L0035  mov      x1, x23
L0036  mov      x2, x22
L0037  mov      x3, x20
L0038  mov      x4, xzr
L0039  bl       TSVector2::DistanceSquared
L0040  ldr      x8, [x24]
L0041  mov      x20, x0
L0042  ldr      w9, [x8, #0xe0]
L0043  cbnz     w9, L0046
L0044  mov      x0, x8
L0045  bl       ext_00016
L0046  mov      x0, x19
L0047  mov      x1, x19
L0048  mov      x2, xzr
L0049  bl       FP::op_Multiply
L0050  mov      x1, x0
L0051  mov      x0, x20
L0052  ldp      x19, x30, [sp, #0x30]
L0053  ldp      x21, x20, [sp, #0x20]
L0054  ldp      x23, x22, [sp, #0x10]
L0055  mov      x2, xzr
L0056  ldr      x24, [sp], #0x40
L0057  b        FP::op_LessThanOrEqual

; 98182  ActorPhysics::CheckLineOverlapAABBBox(linePos1, linePos2, center, size)
L0000  sub      sp, sp, #0x90
L0001  stp      x25, x24, [sp, #0x50]
L0002  stp      x23, x22, [sp, #0x60]
L0003  stp      x21, x20, [sp, #0x70]
L0004  stp      x19, x30, [sp, #0x80]
L0005  adrp     x23, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x23, #0x741]
L0008  ldr      x24, [x24, #0x698]
L0009  mov      x22, x4
L0010  mov      x21, x3
L0011  mov      x19, x2
L0012  mov      x20, x1
L0013  tbnz     w8, #0, L0022
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x778]
L0019  bl       ext_00002
L0020  mov      w8, #1
L0021  strb     w8, [x23, #0x741]
L0022  ldr      x0, [x24]
L0023  stp      xzr, xzr, [sp, #0x40]
L0024  stp      xzr, xzr, [sp, #0x30]
L0025  stp      xzr, xzr, [sp, #0x20]
L0026  adrp     x25, ext_00001
L0027  ldr      w8, [x0, #0xe0]
L0028  ldp      x23, x22, [x22]
L0029  ldr      x25, [x25, #0x778]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x24]
L0033  ldr      x8, [x25]
L0034  ldr      x9, [x0, #0xb8]
L0035  ldr      w10, [x8, #0xe0]
L0036  ldr      x24, [x9, #0x28]
L0037  cbnz     w10, L0040
L0038  mov      x0, x8
L0039  bl       ext_00016
L0040  mov      x0, x23
L0041  mov      x1, x22
L0042  mov      x2, x24
L0043  mov      x3, xzr
L0044  bl       TSVector2::op_Multiply
L0045  mov      x22, x0
L0046  ldp      x0, x8, [x21]
L0047  mov      x23, x1
L0048  mov      x2, x22
L0049  mov      x3, x23
L0050  mov      x1, x8
L0051  mov      x4, xzr
L0052  bl       TSVector2::op_Subtraction
L0053  stp      x0, x1, [sp, #0x40]
L0054  ldp      x0, x1, [x21]
L0055  mov      x2, x22
L0056  mov      x3, x23
L0057  mov      x4, xzr
L0058  bl       TSVector2::op_Addition
L0059  mov      x21, x0
L0060  mov      x22, x1
L0061  stp      x0, x1, [sp, #0x30]
L0062  add      x1, sp, #0x40
L0063  add      x2, sp, #0x30
L0064  mov      x0, x20
L0065  bl       ActorPhysics::IsPosInAABBBox
L0066  tbnz     w0, #0, L0080
L0067  add      x1, sp, #0x40
L0068  add      x2, sp, #0x30
L0069  mov      x0, x19
L0070  bl       ActorPhysics::IsPosInAABBBox
L0071  tbnz     w0, #0, L0080
L0072  add      x2, sp, #0x40
L0073  mov      x0, x20
L0074  mov      x1, x19
L0075  mov      x3, x21
L0076  mov      x4, x22
L0077  mov      x5, xzr
L0078  bl       LevelMapHelper::IsLineIntersection
L0079  tbz      w0, #0, L0088
L0080  mov      w0, #1
L0081  ldp      x19, x30, [sp, #0x80]
L0082  ldp      x21, x20, [sp, #0x70]
L0083  ldp      x23, x22, [sp, #0x60]
L0084  ldp      x25, x24, [sp, #0x50]
L0085  and      w0, w0, #1
L0086  add      sp, sp, #0x90
L0087  ret
L0088  ldr      x1, [sp, #0x40]
L0089  add      x0, sp, #0x10
L0090  mov      x2, x22
L0091  mov      x3, xzr
L0092  stp      xzr, xzr, [sp, #0x10]
L0093  bl       TSVector2::.ctor
L0094  ldr      q0, [sp, #0x10]
L0095  ldr      x2, [sp, #0x48]
L0096  mov      x0, sp
L0097  mov      x1, x21
L0098  mov      x3, xzr
L0099  str      q0, [sp, #0x20]
L0100  stp      xzr, xzr, [sp]
L0101  bl       TSVector2::.ctor
L0102  ldp      x3, x4, [sp]
L0103  add      x2, sp, #0x20
L0104  mov      x0, x20
L0105  mov      x1, x19
L0106  mov      x5, xzr
L0107  bl       LevelMapHelper::IsLineIntersection
L0108  b        L0081

; 98183  ActorPhysics::CheckBoxOverlapCircle(vers, circleCenter, circleRadius)
L0000  sub      sp, sp, #0xc0
L0001  stp      x25, x24, [sp, #0x80]
L0002  stp      x23, x22, [sp, #0x90]
L0003  stp      x21, x20, [sp, #0xa0]
L0004  stp      x19, x30, [sp, #0xb0]
L0005  adrp     x22, ext_00000
L0006  ldrb     w8, [x22, #0x742]
L0007  mov      x21, x3
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x778]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x742]
L0019  stp      xzr, xzr, [sp, #0x70]
L0020  stp      xzr, xzr, [sp, #0x60]
L0021  stp      xzr, xzr, [sp, #0x50]
L0022  stp      xzr, xzr, [sp, #0x40]
L0023  stp      xzr, xzr, [sp, #0x30]
L0024  stp      xzr, xzr, [sp, #0x20]
L0025  stp      xzr, xzr, [sp, #0x10]
L0026  stp      xzr, xzr, [sp]
L0027  adrp     x25, ext_00001
L0028  ldrb     w8, [x20]
L0029  ldr      x25, [x25, #0x698]
L0030  cbz      w8, L0058
L0031  ldr      x0, [x25]
L0032  ldr      x23, [x20, #0x18]
L0033  add      x22, x20, #8
L0034  ldr      w8, [x0, #0xe0]
L0035  cbnz     w8, L0038
L0036  bl       ext_00016
L0037  ldr      x0, [x25]
L0038  ldr      x8, [x0, #0xb8]
L0039  mov      x0, x23
L0040  mov      x2, xzr
L0041  ldr      x1, [x8, #0x28]
L0042  bl       FP::op_Multiply
L0043  ldr      x8, [x25]
L0044  mov      x2, xzr
L0045  ldr      x9, [x8, #0xb8]
L0046  ldr      x8, [x20, #0x20]
L0047  mov      x20, x0
L0048  ldr      x1, [x9, #0x28]
L0049  mov      x0, x8
L0050  bl       FP::op_Multiply
L0051  mov      x2, x0
L0052  mov      x0, x22
L0053  mov      x1, x20
L0054  mov      x3, x19
L0055  mov      x4, x21
L0056  bl       ActorPhysics::CheckAABBOverlapCircle
L0057  b        L0119
L0058  ldr      x0, [x25]
L0059  ldr      x22, [x20, #0x88]
L0060  ldr      x23, [x19]
L0061  ldr      w8, [x0, #0xe0]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  mov      x0, x23
L0065  mov      x1, x21
L0066  mov      x2, xzr
L0067  bl       FP::op_Addition
L0068  mov      x1, x0
L0069  mov      x0, x22
L0070  mov      x2, xzr
L0071  bl       FP::op_GreaterThan
L0072  tbnz     w0, #0, L0118
L0073  ldr      x0, [x25]
L0074  ldr      x22, [x20, #0x90]
L0075  ldr      x23, [x19, #8]
L0076  ldr      w8, [x0, #0xe0]
L0077  cbnz     w8, L0079
L0078  bl       ext_00016
L0079  mov      x0, x23
L0080  mov      x1, x21
L0081  mov      x2, xzr
L0082  bl       FP::op_Addition
L0083  mov      x1, x0
L0084  mov      x0, x22
L0085  mov      x2, xzr
L0086  bl       FP::op_GreaterThan
L0087  tbnz     w0, #0, L0118
L0088  ldr      x0, [x25]
L0089  ldr      x22, [x20, #0x98]
L0090  ldr      x23, [x19]
L0091  ldr      w8, [x0, #0xe0]
L0092  cbnz     w8, L0094
L0093  bl       ext_00016
L0094  mov      x0, x23
L0095  mov      x1, x21
L0096  mov      x2, xzr
L0097  bl       FP::op_Subtraction
L0098  mov      x1, x0
L0099  mov      x0, x22
L0100  mov      x2, xzr
L0101  bl       FP::op_LessThan
L0102  tbnz     w0, #0, L0118
L0103  ldr      x0, [x25]
L0104  ldr      x22, [x20, #0xa0]
L0105  ldr      x23, [x19, #8]
L0106  ldr      w8, [x0, #0xe0]
L0107  cbnz     w8, L0109
L0108  bl       ext_00016
L0109  mov      x0, x23
L0110  mov      x1, x21
L0111  mov      x2, xzr
L0112  bl       FP::op_Subtraction
L0113  mov      x1, x0
L0114  mov      x0, x22
L0115  mov      x2, xzr
L0116  bl       FP::op_LessThan
L0117  tbz      w0, #0, L0126
L0118  mov      w0, wzr
L0119  ldp      x19, x30, [sp, #0xb0]
L0120  ldp      x21, x20, [sp, #0xa0]
L0121  ldp      x23, x22, [sp, #0x90]
L0122  ldp      x25, x24, [sp, #0x80]
L0123  and      w0, w0, #1
L0124  add      sp, sp, #0xc0
L0125  ret
L0126  add      x22, x20, #0x48
L0127  add      x23, x20, #0x58
L0128  mov      x1, x22
L0129  mov      x2, x23
L0130  mov      x3, x19
L0131  mov      x4, x21
L0132  bl       ActorPhysics::CheckLineOverlapCircle
L0133  tbnz     w0, #0, L0154
L0134  add      x24, x20, #0x68
L0135  mov      x1, x23
L0136  mov      x2, x24
L0137  mov      x3, x19
L0138  mov      x4, x21
L0139  bl       ActorPhysics::CheckLineOverlapCircle
L0140  tbnz     w0, #0, L0154
L0141  add      x23, x20, #0x78
L0142  mov      x1, x24
L0143  mov      x2, x23
L0144  mov      x3, x19
L0145  mov      x4, x21
L0146  bl       ActorPhysics::CheckLineOverlapCircle
L0147  tbnz     w0, #0, L0154
L0148  mov      x1, x23
L0149  mov      x2, x22
L0150  mov      x3, x19
L0151  mov      x4, x21
L0152  bl       ActorPhysics::CheckLineOverlapCircle
L0153  tbz      w0, #0, L0156
L0154  mov      w0, #1
L0155  b        L0119
L0156  adrp     x8, ext_00001
L0157  ldr      x8, [x8, #0x778]
L0158  ldp      x24, x23, [x20, #0x58]
L0159  ldp      x22, x21, [x20, #0x48]
L0160  ldr      x0, [x8]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  mov      x0, x24
L0165  mov      x1, x23
L0166  mov      x2, x22
L0167  mov      x3, x21
L0168  mov      x4, xzr
L0169  bl       TSVector2::op_Subtraction
L0170  stp      x0, x1, [sp, #0x70]
L0171  ldp      x0, x1, [x19]
L0172  ldp      x2, x3, [x20, #0x48]
L0173  mov      x4, xzr
L0174  bl       TSVector2::op_Subtraction
L0175  stp      x0, x1, [sp, #0x60]
L0176  ldp      x0, x1, [x20, #0x78]
L0177  ldp      x2, x3, [x20, #0x68]
L0178  mov      x4, xzr
L0179  bl       TSVector2::op_Subtraction
L0180  stp      x0, x1, [sp, #0x50]
L0181  ldp      x0, x1, [x19]
L0182  ldp      x2, x3, [x20, #0x68]
L0183  mov      x4, xzr
L0184  bl       TSVector2::op_Subtraction
L0185  stp      x0, x1, [sp, #0x40]
L0186  ldp      x0, x1, [x20, #0x68]
L0187  ldp      x2, x3, [x20, #0x58]
L0188  mov      x4, xzr
L0189  bl       TSVector2::op_Subtraction
L0190  stp      x0, x1, [sp, #0x30]
L0191  ldp      x0, x1, [x19]
L0192  ldp      x2, x3, [x20, #0x58]
L0193  mov      x4, xzr
L0194  bl       TSVector2::op_Subtraction
L0195  stp      x0, x1, [sp, #0x20]
L0196  ldp      x0, x1, [x20, #0x48]
L0197  ldp      x2, x3, [x20, #0x78]
L0198  mov      x4, xzr
L0199  bl       TSVector2::op_Subtraction
L0200  stp      x0, x1, [sp, #0x10]
L0201  ldp      x0, x1, [x19]
L0202  ldp      x2, x3, [x20, #0x78]
L0203  mov      x4, xzr
L0204  bl       TSVector2::op_Subtraction
L0205  stp      x0, x1, [sp]
L0206  add      x0, sp, #0x70
L0207  add      x1, sp, #0x60
L0208  bl       ActorPhysics::Cross
L0209  mov      x19, x0
L0210  add      x0, sp, #0x50
L0211  add      x1, sp, #0x40
L0212  bl       ActorPhysics::Cross
L0213  ldr      x8, [x25]
L0214  mov      x20, x0
L0215  ldr      w9, [x8, #0xe0]
L0216  cbnz     w9, L0219
L0217  mov      x0, x8
L0218  bl       ext_00016
L0219  mov      x0, x19
L0220  mov      x1, x20
L0221  mov      x2, xzr
L0222  bl       FP::op_Multiply
L0223  mov      x19, x0
L0224  mov      w0, wzr
L0225  mov      x1, xzr
L0226  bl       FP::op_Implicit
L0227  mov      x1, x0
L0228  mov      x0, x19
L0229  mov      x2, xzr
L0230  bl       FP::op_GreaterThan
L0231  tbz      w0, #0, L0118
L0232  add      x0, sp, #0x30
L0233  add      x1, sp, #0x20
L0234  bl       ActorPhysics::Cross
L0235  mov      x19, x0
L0236  add      x0, sp, #0x10
L0237  mov      x1, sp
L0238  bl       ActorPhysics::Cross
L0239  ldr      x8, [x25]
L0240  mov      x20, x0
L0241  ldr      w9, [x8, #0xe0]
L0242  cbnz     w9, L0245
L0243  mov      x0, x8
L0244  bl       ext_00016
L0245  mov      x0, x19
L0246  mov      x1, x20
L0247  mov      x2, xzr
L0248  bl       FP::op_Multiply
L0249  mov      x19, x0
L0250  mov      w0, wzr
L0251  mov      x1, xzr
L0252  bl       FP::op_Implicit
L0253  mov      x1, x0
L0254  mov      x0, x19
L0255  mov      x2, xzr
L0256  bl       FP::op_GreaterThan
L0257  tbz      w0, #0, L0118
L0258  b        L0154

; 98184  ActorPhysics::CheckBoxOverlapAABBBox(vers, box2Center, box2Size)
L0000  ldrb     w9, [x0]
L0001  mov      x8, x1
L0002  cbz      w9, L0009
L0003  ldp      x3, x4, [x2]
L0004  add      x9, x0, #8
L0005  add      x1, x0, #0x18
L0006  mov      x0, x9
L0007  mov      x2, x8
L0008  b        ActorPhysics::CheckAABBOverlapAABBBox
L0009  mov      x1, x8
L0010  b        ActorPhysics::CheckBoxOverlapAABBBoxSat

; 98185  ActorPhysics::CheckAABBOverlapAABBBox(curBoxCeter, curBoxSize, targetBoxCenter, targetBoxSize)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x25, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x25, #0x743]
L0008  ldr      x24, [x24, #0x778]
L0009  mov      x20, x4
L0010  mov      x21, x3
L0011  mov      x22, x2
L0012  mov      x19, x1
L0013  mov      x23, x0
L0014  tbnz     w8, #0, L0026
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xaa0]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x778]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x25, #0x743]
L0026  ldr      x0, [x24]
L0027  ldp      x26, x24, [x22]
L0028  ldp      x25, x22, [x23]
L0029  adrp     x23, ext_00001
L0030  ldr      w8, [x0, #0xe0]
L0031  ldr      x23, [x23, #0x698]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  adrp     x27, ext_00001
L0035  ldr      x27, [x27, #0xaa0]
L0036  mov      x0, x26
L0037  mov      x1, x24
L0038  mov      x2, x25
L0039  mov      x3, x22
L0040  mov      x4, xzr
L0041  bl       TSVector2::op_Subtraction
L0042  mov      x22, x0
L0043  ldp      x0, x8, [x19]
L0044  mov      x19, x1
L0045  mov      x2, x21
L0046  mov      x3, x20
L0047  mov      x1, x8
L0048  mov      x4, xzr
L0049  bl       TSVector2::op_Addition
L0050  mov      x20, x0
L0051  ldr      x0, [x23]
L0052  mov      x21, x1
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0057
L0055  bl       ext_00016
L0056  ldr      x0, [x23]
L0057  ldr      x8, [x0, #0xb8]
L0058  mov      x0, x20
L0059  mov      x1, x21
L0060  mov      x3, xzr
L0061  ldr      x2, [x8, #0x28]
L0062  bl       TSVector2::op_Multiply
L0063  mov      x21, x0
L0064  ldr      x0, [x27]
L0065  mov      x20, x1
L0066  ldr      w8, [x0, #0xe0]
L0067  cbnz     w8, L0069
L0068  bl       ext_00016
L0069  mov      x0, x22
L0070  mov      x1, xzr
L0071  bl       TSMath::Abs
L0072  mov      x1, x21
L0073  mov      x2, xzr
L0074  bl       FP::op_LessThan
L0075  tbz      w0, #0, L0096
L0076  ldr      x0, [x27]
L0077  ldr      w8, [x0, #0xe0]
L0078  cbnz     w8, L0080
L0079  bl       ext_00016
L0080  mov      x0, x19
L0081  mov      x1, xzr
L0082  bl       TSMath::Abs
L0083  ldr      x8, [x23]
L0084  mov      x19, x0
L0085  ldr      w9, [x8, #0xe0]
L0086  cbnz     w9, L0089
L0087  mov      x0, x8
L0088  bl       ext_00016
L0089  mov      x0, x19
L0090  mov      x1, x20
L0091  mov      x2, xzr
L0092  bl       FP::op_LessThan
L0093  tbz      w0, #0, L0096
L0094  mov      w0, #1
L0095  b        L0097
L0096  mov      w0, wzr
L0097  ldp      x19, x30, [sp, #0x40]
L0098  ldp      x21, x20, [sp, #0x30]
L0099  ldp      x23, x22, [sp, #0x20]
L0100  ldp      x25, x24, [sp, #0x10]
L0101  ldp      x27, x26, [sp], #0x50
L0102  ret

; 98186  ActorPhysics::CheckBoxOverlapAABBBoxSat(vers, box2Center, box2Size)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x550
L0007  adrp     x23, ext_00000
L0008  adrp     x28, ext_00001
L0009  adrp     x22, ext_00001
L0010  ldrb     w8, [x23, #0x744]
L0011  ldr      x28, [x28, #0xe98]
L0012  ldr      x22, [x22, #0x698]
L0013  mov      x20, x2
L0014  mov      x21, x1
L0015  mov      x19, x0
L0016  tbnz     w8, #0, L0028
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xe98]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x698]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x778]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x23, #0x744]
L0028  ldr      x8, [x28]
L0029  mov      x0, x21
L0030  mov      x1, x20
L0031  ldr      x2, [x8, #0xb8]
L0032  bl       ActorPhysics::GetAABBBoxVers
L0033  ldr      x8, [x28]
L0034  ldr      x0, [x22]
L0035  ldr      x20, [x19, #0x88]
L0036  ldr      x8, [x8, #0xb8]
L0037  ldr      w9, [x0, #0xe0]
L0038  ldr      x21, [x8, #0x98]
L0039  cbnz     w9, L0041
L0040  bl       ext_00016
L0041  mov      x0, x20
L0042  mov      x1, x21
L0043  mov      x2, xzr
L0044  bl       FP::op_GreaterThan
L0045  tbnz     w0, #0, L0183
L0046  ldr      x8, [x28]
L0047  ldr      x0, [x22]
L0048  ldr      x20, [x19, #0x90]
L0049  ldr      x8, [x8, #0xb8]
L0050  ldr      w9, [x0, #0xe0]
L0051  ldr      x21, [x8, #0xa0]
L0052  cbnz     w9, L0054
L0053  bl       ext_00016
L0054  mov      x0, x20
L0055  mov      x1, x21
L0056  mov      x2, xzr
L0057  bl       FP::op_GreaterThan
L0058  tbnz     w0, #0, L0183
L0059  ldr      x8, [x28]
L0060  ldr      x0, [x22]
L0061  ldr      x20, [x19, #0x98]
L0062  ldr      x8, [x8, #0xb8]
L0063  ldr      w9, [x0, #0xe0]
L0064  ldr      x21, [x8, #0x88]
L0065  cbnz     w9, L0067
L0066  bl       ext_00016
L0067  mov      x0, x20
L0068  mov      x1, x21
L0069  mov      x2, xzr
L0070  bl       FP::op_LessThan
L0071  tbnz     w0, #0, L0183
L0072  ldr      x8, [x28]
L0073  ldr      x0, [x22]
L0074  ldr      x20, [x19, #0xa0]
L0075  ldr      x8, [x8, #0xb8]
L0076  ldr      w9, [x0, #0xe0]
L0077  ldr      x21, [x8, #0x90]
L0078  cbnz     w9, L0080
L0079  bl       ext_00016
L0080  mov      x0, x20
L0081  mov      x1, x21
L0082  mov      x2, xzr
L0083  bl       FP::op_LessThan
L0084  tbnz     w0, #0, L0183
L0085  adrp     x24, ext_00001
L0086  ldr      x24, [x24, #0x778]
L0087  ldp      x27, x26, [x19, #0x38]
L0088  ldp      x21, x20, [x19, #0x28]
L0089  ldr      x0, [x24]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  adrp     x22, ext_00000
L0094  ldrb     w8, [x22, #0x7c3]
L0095  cbnz     w8, L0101
L0096  adrp     x0, ext_00001
L0097  ldr      x0, [x0, #0x778]
L0098  bl       ext_00002
L0099  mov      w8, #1
L0100  strb     w8, [x22, #0x7c3]
L0101  ldr      x0, [x24]
L0102  ldr      w8, [x0, #0xe0]
L0103  cbnz     w8, L0106
L0104  bl       ext_00016
L0105  ldr      x0, [x24]
L0106  ldr      x8, [x0, #0xb8]
L0107  adrp     x25, ext_00000
L0108  ldrb     w9, [x25, #0x7c4]
L0109  ldp      x23, x22, [x8, #0x40]
L0110  cbnz     w9, L0116
L0111  mov      x0, x24
L0112  bl       ext_00002
L0113  ldr      x0, [x24]
L0114  mov      w8, #1
L0115  strb     w8, [x25, #0x7c4]
L0116  ldr      w8, [x0, #0xe0]
L0117  cbnz     w8, L0120
L0118  bl       ext_00016
L0119  ldr      x0, [x24]
L0120  ldr      x8, [x0, #0xb8]
L0121  add      x0, sp, #0x4a8
L0122  mov      w2, #0xa8
L0123  mov      x1, x19
L0124  ldp      x24, x25, [x8, #0x20]
L0125  bl       ext_00159
L0126  ldr      x8, [x28]
L0127  add      x0, sp, #0x400
L0128  mov      w2, #0xa8
L0129  ldr      x1, [x8, #0xb8]
L0130  bl       ext_00159
L0131  add      x0, sp, #0x4a8
L0132  add      x1, sp, #0x400
L0133  mov      x2, x27
L0134  mov      x3, x26
L0135  bl       ActorPhysics::CheckSatAxisOverlap
L0136  tbz      w0, #0, L0183
L0137  add      x0, sp, #0x358
L0138  mov      w2, #0xa8
L0139  mov      x1, x19
L0140  bl       ext_00159
L0141  ldr      x8, [x28]
L0142  add      x0, sp, #0x2b0
L0143  mov      w2, #0xa8
L0144  ldr      x1, [x8, #0xb8]
L0145  bl       ext_00159
L0146  add      x0, sp, #0x358
L0147  add      x1, sp, #0x2b0
L0148  mov      x2, x21
L0149  mov      x3, x20
L0150  bl       ActorPhysics::CheckSatAxisOverlap
L0151  tbz      w0, #0, L0183
L0152  add      x0, sp, #0x208
L0153  mov      w2, #0xa8
L0154  mov      x1, x19
L0155  bl       ext_00159
L0156  ldr      x8, [x28]
L0157  add      x0, sp, #0x160
L0158  mov      w2, #0xa8
L0159  ldr      x1, [x8, #0xb8]
L0160  bl       ext_00159
L0161  add      x0, sp, #0x208
L0162  add      x1, sp, #0x160
L0163  mov      x2, x23
L0164  mov      x3, x22
L0165  bl       ActorPhysics::CheckSatAxisOverlap
L0166  tbz      w0, #0, L0183
L0167  add      x0, sp, #0xb8
L0168  mov      w2, #0xa8
L0169  mov      x1, x19
L0170  bl       ext_00159
L0171  ldr      x8, [x28]
L0172  add      x0, sp, #0x10
L0173  mov      w2, #0xa8
L0174  ldr      x1, [x8, #0xb8]
L0175  bl       ext_00159
L0176  add      x0, sp, #0xb8
L0177  add      x1, sp, #0x10
L0178  mov      x2, x24
L0179  mov      x3, x25
L0180  bl       ActorPhysics::CheckSatAxisOverlap
L0181  and      w0, w0, #1
L0182  b        L0184
L0183  mov      w0, wzr
L0184  add      sp, sp, #0x550
L0185  ldp      x29, x30, [sp, #0x50]
L0186  ldp      x20, x19, [sp, #0x40]
L0187  ldp      x22, x21, [sp, #0x30]
L0188  ldp      x24, x23, [sp, #0x20]
L0189  ldp      x26, x25, [sp, #0x10]
L0190  ldp      x28, x27, [sp], #0x60
L0191  ret

; 98187  ActorPhysics::CheckSatAxisOverlap(box1, box2, axis)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x19, ext_00000
L0007  adrp     x28, ext_00001
L0008  ldrb     w8, [x19, #0x745]
L0009  ldr      x28, [x28, #0x778]
L0010  mov      x21, x3
L0011  mov      x22, x2
L0012  mov      x23, x1
L0013  mov      x20, x0
L0014  tbnz     w8, #0, L0023
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x778]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x19, #0x745]
L0023  ldr      x0, [x28]
L0024  adrp     x27, ext_00001
L0025  ldp      x24, x19, [x20, #0x48]
L0026  ldr      w8, [x0, #0xe0]
L0027  ldr      x27, [x27, #0x698]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  mov      x0, x22
L0031  mov      x1, x21
L0032  mov      x2, x24
L0033  mov      x3, x19
L0034  mov      x4, xzr
L0035  bl       TSVector2::Dot
L0036  ldp      x2, x3, [x20, #0x58]
L0037  mov      x19, x0
L0038  mov      x0, x22
L0039  mov      x1, x21
L0040  mov      x4, xzr
L0041  bl       TSVector2::Dot
L0042  ldp      x2, x3, [x20, #0x68]
L0043  mov      x26, x0
L0044  mov      x0, x22
L0045  mov      x1, x21
L0046  mov      x4, xzr
L0047  bl       TSVector2::Dot
L0048  ldp      x2, x3, [x20, #0x78]
L0049  mov      x25, x0
L0050  mov      x0, x22
L0051  mov      x1, x21
L0052  mov      x4, xzr
L0053  bl       TSVector2::Dot
L0054  ldr      x8, [x27]
L0055  mov      x24, x0
L0056  ldr      w9, [x8, #0xe0]
L0057  cbnz     w9, L0060
L0058  mov      x0, x8
L0059  bl       ext_00016
L0060  mov      x0, x26
L0061  mov      x1, x19
L0062  mov      x2, xzr
L0063  bl       FP::op_LessThan
L0064  tbz      w0, #0, L0068
L0065  mov      x20, x19
L0066  mov      x19, x26
L0067  b        L0078
L0068  ldr      x0, [x27]
L0069  ldr      w8, [x0, #0xe0]
L0070  cbnz     w8, L0072
L0071  bl       ext_00016
L0072  mov      x0, x26
L0073  mov      x1, x19
L0074  mov      x2, xzr
L0075  bl       FP::op_GreaterThan
L0076  tst      w0, #1
L0077  csel     x20, x26, x19, ne
L0078  ldr      x0, [x27]
L0079  ldr      w8, [x0, #0xe0]
L0080  cbnz     w8, L0082
L0081  bl       ext_00016
L0082  mov      x0, x25
L0083  mov      x1, x19
L0084  mov      x2, xzr
L0085  bl       FP::op_LessThan
L0086  tbz      w0, #0, L0089
L0087  mov      x19, x25
L0088  b        L0099
L0089  ldr      x0, [x27]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  mov      x0, x25
L0094  mov      x1, x20
L0095  mov      x2, xzr
L0096  bl       FP::op_GreaterThan
L0097  tst      w0, #1
L0098  csel     x20, x25, x20, ne
L0099  ldr      x0, [x27]
L0100  ldr      w8, [x0, #0xe0]
L0101  cbnz     w8, L0103
L0102  bl       ext_00016
L0103  mov      x0, x24
L0104  mov      x1, x19
L0105  mov      x2, xzr
L0106  bl       FP::op_LessThan
L0107  tbz      w0, #0, L0110
L0108  mov      x19, x24
L0109  b        L0120
L0110  ldr      x0, [x27]
L0111  ldr      w8, [x0, #0xe0]
L0112  cbnz     w8, L0114
L0113  bl       ext_00016
L0114  mov      x0, x24
L0115  mov      x1, x20
L0116  mov      x2, xzr
L0117  bl       FP::op_GreaterThan
L0118  tst      w0, #1
L0119  csel     x20, x24, x20, ne
L0120  ldr      x0, [x28]
L0121  ldp      x25, x24, [x23, #0x48]
L0122  ldr      w8, [x0, #0xe0]
L0123  cbnz     w8, L0125
L0124  bl       ext_00016
L0125  mov      x0, x22
L0126  mov      x1, x21
L0127  mov      x2, x25
L0128  mov      x3, x24
L0129  mov      x4, xzr
L0130  bl       TSVector2::Dot
L0131  ldp      x2, x3, [x23, #0x58]
L0132  mov      x24, x0
L0133  mov      x0, x22
L0134  mov      x1, x21
L0135  mov      x4, xzr
L0136  bl       TSVector2::Dot
L0137  ldp      x2, x3, [x23, #0x68]
L0138  mov      x25, x0
L0139  mov      x0, x22
L0140  mov      x1, x21
L0141  mov      x4, xzr
L0142  bl       TSVector2::Dot
L0143  ldp      x2, x3, [x23, #0x78]
L0144  mov      x23, x0
L0145  mov      x0, x22
L0146  mov      x1, x21
L0147  mov      x4, xzr
L0148  bl       TSVector2::Dot
L0149  ldr      x8, [x27]
L0150  mov      x22, x0
L0151  ldr      w9, [x8, #0xe0]
L0152  cbnz     w9, L0155
L0153  mov      x0, x8
L0154  bl       ext_00016
L0155  mov      x0, x25
L0156  mov      x1, x24
L0157  mov      x2, xzr
L0158  bl       FP::op_LessThan
L0159  tbz      w0, #0, L0163
L0160  mov      x21, x24
L0161  mov      x24, x25
L0162  b        L0173
L0163  ldr      x0, [x27]
L0164  ldr      w8, [x0, #0xe0]
L0165  cbnz     w8, L0167
L0166  bl       ext_00016
L0167  mov      x0, x25
L0168  mov      x1, x24
L0169  mov      x2, xzr
L0170  bl       FP::op_GreaterThan
L0171  tst      w0, #1
L0172  csel     x21, x25, x24, ne
L0173  ldr      x0, [x27]
L0174  ldr      w8, [x0, #0xe0]
L0175  cbnz     w8, L0177
L0176  bl       ext_00016
L0177  mov      x0, x23
L0178  mov      x1, x24
L0179  mov      x2, xzr
L0180  bl       FP::op_LessThan
L0181  tbz      w0, #0, L0184
L0182  mov      x24, x23
L0183  b        L0194
L0184  ldr      x0, [x27]
L0185  ldr      w8, [x0, #0xe0]
L0186  cbnz     w8, L0188
L0187  bl       ext_00016
L0188  mov      x0, x23
L0189  mov      x1, x21
L0190  mov      x2, xzr
L0191  bl       FP::op_GreaterThan
L0192  tst      w0, #1
L0193  csel     x21, x23, x21, ne
L0194  ldr      x0, [x27]
L0195  ldr      w8, [x0, #0xe0]
L0196  cbnz     w8, L0198
L0197  bl       ext_00016
L0198  mov      x0, x22
L0199  mov      x1, x24
L0200  mov      x2, xzr
L0201  bl       FP::op_LessThan
L0202  tbz      w0, #0, L0205
L0203  mov      x24, x22
L0204  b        L0215
L0205  ldr      x0, [x27]
L0206  ldr      w8, [x0, #0xe0]
L0207  cbnz     w8, L0209
L0208  bl       ext_00016
L0209  mov      x0, x22
L0210  mov      x1, x21
L0211  mov      x2, xzr
L0212  bl       FP::op_GreaterThan
L0213  tst      w0, #1
L0214  csel     x21, x22, x21, ne
L0215  ldr      x0, [x27]
L0216  ldr      w8, [x0, #0xe0]
L0217  cbnz     w8, L0219
L0218  bl       ext_00016
L0219  mov      x0, x20
L0220  mov      x1, x24
L0221  mov      x2, xzr
L0222  bl       FP::op_GreaterThanOrEqual
L0223  tbz      w0, #0, L0238
L0224  ldr      x0, [x27]
L0225  ldr      w8, [x0, #0xe0]
L0226  cbnz     w8, L0228
L0227  bl       ext_00016
L0228  mov      x0, x21
L0229  mov      x1, x19
L0230  ldp      x19, x30, [sp, #0x50]
L0231  ldp      x21, x20, [sp, #0x40]
L0232  ldp      x23, x22, [sp, #0x30]
L0233  ldp      x25, x24, [sp, #0x20]
L0234  ldp      x27, x26, [sp, #0x10]
L0235  mov      x2, xzr
L0236  ldr      x28, [sp], #0x60
L0237  b        FP::op_GreaterThanOrEqual
L0238  ldp      x19, x30, [sp, #0x50]
L0239  ldp      x21, x20, [sp, #0x40]
L0240  ldp      x23, x22, [sp, #0x30]
L0241  ldp      x25, x24, [sp, #0x20]
L0242  ldp      x27, x26, [sp, #0x10]
L0243  mov      w0, wzr
L0244  ldr      x28, [sp], #0x60
L0245  ret

; 98188  ActorPhysics::IsPosInAABBBox(pos, min, max)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x24, ext_00001
L0006  ldrb     w8, [x22, #0x746]
L0007  ldr      x24, [x24, #0x698]
L0008  mov      x19, x2
L0009  mov      x21, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0017
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  mov      w8, #1
L0016  strb     w8, [x22, #0x746]
L0017  ldr      x0, [x24]
L0018  ldr      x22, [x20]
L0019  ldr      x23, [x21]
L0020  ldr      w8, [x0, #0xe0]
L0021  cbnz     w8, L0023
L0022  bl       ext_00016
L0023  mov      x0, x22
L0024  mov      x1, x23
L0025  mov      x2, xzr
L0026  bl       FP::op_GreaterThan
L0027  tbz      w0, #0, L0064
L0028  ldr      x0, [x24]
L0029  ldr      x22, [x20]
L0030  ldr      x23, [x19]
L0031  ldr      w8, [x0, #0xe0]
L0032  cbnz     w8, L0034
L0033  bl       ext_00016
L0034  mov      x0, x22
L0035  mov      x1, x23
L0036  mov      x2, xzr
L0037  bl       FP::op_LessThan
L0038  tbz      w0, #0, L0064
L0039  ldr      x0, [x24]
L0040  ldr      x22, [x20, #8]
L0041  ldr      x21, [x21, #8]
L0042  ldr      w8, [x0, #0xe0]
L0043  cbnz     w8, L0045
L0044  bl       ext_00016
L0045  mov      x0, x22
L0046  mov      x1, x21
L0047  mov      x2, xzr
L0048  bl       FP::op_GreaterThan
L0049  tbz      w0, #0, L0064
L0050  ldr      x0, [x24]
L0051  ldr      x20, [x20, #8]
L0052  ldr      x19, [x19, #8]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x20
L0057  mov      x1, x19
L0058  ldp      x19, x30, [sp, #0x30]
L0059  ldp      x21, x20, [sp, #0x20]
L0060  ldp      x23, x22, [sp, #0x10]
L0061  mov      x2, xzr
L0062  ldr      x24, [sp], #0x40
L0063  b        FP::op_LessThan
L0064  ldp      x19, x30, [sp, #0x30]
L0065  ldp      x21, x20, [sp, #0x20]
L0066  ldp      x23, x22, [sp, #0x10]
L0067  mov      w0, wzr
L0068  ldr      x24, [sp], #0x40
L0069  ret

; 98189  ActorPhysics::GetAABBBoxVers(boxCenter, boxSize, boxVer)
L0000  sub      sp, sp, #0x50
L0001  stp      x23, x22, [sp, #0x20]
L0002  stp      x21, x20, [sp, #0x30]
L0003  stp      x19, x30, [sp, #0x40]
L0004  adrp     x23, ext_00000
L0005  adrp     x22, ext_00001
L0006  ldrb     w8, [x23, #0x747]
L0007  ldr      x22, [x22, #0x778]
L0008  mov      x19, x2
L0009  mov      x21, x1
L0010  mov      x20, x0
L0011  tbnz     w8, #0, L0020
L0012  adrp     x0, ext_00001
L0013  ldr      x0, [x0, #0x698]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x778]
L0017  bl       ext_00002
L0018  mov      w8, #1
L0019  strb     w8, [x23, #0x747]
L0020  mov      w8, #1
L0021  strb     w8, [x19]
L0022  ldr      q0, [x20]
L0023  stur     q0, [x19, #8]
L0024  ldr      q0, [x21]
L0025  stur     q0, [x19, #0x18]
L0026  ldr      x0, [x22]
L0027  ldr      w8, [x0, #0xe0]
L0028  cbnz     w8, L0030
L0029  bl       ext_00016
L0030  adrp     x23, ext_00000
L0031  ldrb     w8, [x23, #0x7c3]
L0032  cbnz     w8, L0038
L0033  adrp     x0, ext_00001
L0034  ldr      x0, [x0, #0x778]
L0035  bl       ext_00002
L0036  mov      w8, #1
L0037  strb     w8, [x23, #0x7c3]
L0038  ldr      x0, [x22]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0043
L0041  bl       ext_00016
L0042  ldr      x0, [x22]
L0043  ldr      x8, [x0, #0xb8]
L0044  adrp     x23, ext_00000
L0045  ldr      q0, [x8, #0x40]
L0046  stur     q0, [x19, #0x28]
L0047  ldrb     w8, [x23, #0x7c4]
L0048  cbnz     w8, L0054
L0049  mov      x0, x22
L0050  bl       ext_00002
L0051  ldr      x0, [x22]
L0052  mov      w8, #1
L0053  strb     w8, [x23, #0x7c4]
L0054  adrp     x23, ext_00001
L0055  ldr      w8, [x0, #0xe0]
L0056  ldr      x23, [x23, #0x698]
L0057  cbnz     w8, L0060
L0058  bl       ext_00016
L0059  ldr      x0, [x22]
L0060  ldr      x8, [x0, #0xb8]
L0061  ldr      q0, [x8, #0x20]
L0062  stur     q0, [x19, #0x38]
L0063  ldr      x0, [x23]
L0064  ldp      x22, x21, [x21]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0069
L0067  bl       ext_00016
L0068  ldr      x0, [x23]
L0069  ldr      x8, [x0, #0xb8]
L0070  mov      x0, x22
L0071  mov      x1, x21
L0072  mov      x3, xzr
L0073  ldr      x2, [x8, #0x28]
L0074  bl       TSVector2::op_Multiply
L0075  mov      x21, x0
L0076  ldp      x0, x8, [x20]
L0077  mov      x22, x1
L0078  mov      x2, x21
L0079  mov      x3, x22
L0080  mov      x1, x8
L0081  mov      x4, xzr
L0082  bl       TSVector2::op_Subtraction
L0083  mov      x23, x0
L0084  ldp      x0, x8, [x20]
L0085  mov      x20, x1
L0086  mov      x2, x21
L0087  mov      x3, x22
L0088  mov      x1, x8
L0089  mov      x4, xzr
L0090  bl       TSVector2::op_Addition
L0091  mov      x21, x0
L0092  mov      x22, x1
L0093  add      x0, sp, #0x10
L0094  mov      x1, x21
L0095  mov      x2, x20
L0096  mov      x3, xzr
L0097  stp      x23, x20, [x19, #0x48]
L0098  stp      xzr, xzr, [sp, #0x10]
L0099  bl       TSVector2::.ctor
L0100  ldr      q0, [sp, #0x10]
L0101  mov      x0, sp
L0102  mov      x1, x23
L0103  mov      x2, x22
L0104  mov      x3, xzr
L0105  stp      x21, x22, [x19, #0x68]
L0106  stur     q0, [x19, #0x58]
L0107  stp      xzr, xzr, [sp]
L0108  bl       TSVector2::.ctor
L0109  ldr      q0, [sp]
L0110  stp      x23, x20, [x19, #0x88]
L0111  stp      x21, x22, [x19, #0x98]
L0112  stur     q0, [x19, #0x78]
L0113  ldp      x19, x30, [sp, #0x40]
L0114  ldp      x21, x20, [sp, #0x30]
L0115  ldp      x23, x22, [sp, #0x20]
L0116  add      sp, sp, #0x50
L0117  ret

; 98190  ActorPhysics::CheckAABBOverlapCircle(boxCenter, halfW, halfH, circleCenter, radius)
L0000  stp      x27, x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x24, ext_00000
L0006  adrp     x26, ext_00001
L0007  ldrb     w8, [x24, #0x748]
L0008  ldr      x26, [x26, #0x698]
L0009  mov      x19, x4
L0010  mov      x22, x3
L0011  mov      x20, x2
L0012  mov      x21, x1
L0013  mov      x23, x0
L0014  tbnz     w8, #0, L0023
L0015  adrp     x0, ext_00001
L0016  ldr      x0, [x0, #0x698]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xaa0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x24, #0x748]
L0023  ldr      x0, [x26]
L0024  adrp     x27, ext_00001
L0025  ldr      x25, [x22]
L0026  ldr      x24, [x23]
L0027  ldr      w8, [x0, #0xe0]
L0028  ldr      x27, [x27, #0xaa0]
L0029  cbnz     w8, L0031
L0030  bl       ext_00016
L0031  mov      x0, x25
L0032  mov      x1, x24
L0033  mov      x2, xzr
L0034  bl       FP::op_Subtraction
L0035  ldr      x8, [x27]
L0036  mov      x24, x0
L0037  ldr      w9, [x8, #0xe0]
L0038  cbnz     w9, L0041
L0039  mov      x0, x8
L0040  bl       ext_00016
L0041  mov      x0, x24
L0042  mov      x1, xzr
L0043  bl       TSMath::Abs
L0044  ldr      x8, [x22, #8]
L0045  ldr      x1, [x23, #8]
L0046  mov      x22, x0
L0047  mov      x2, xzr
L0048  mov      x0, x8
L0049  bl       FP::op_Subtraction
L0050  mov      x1, xzr
L0051  bl       TSMath::Abs
L0052  mov      x23, x0
L0053  mov      x0, x21
L0054  mov      x1, x19
L0055  mov      x2, xzr
L0056  bl       FP::op_Addition
L0057  mov      x1, x0
L0058  mov      x0, x22
L0059  mov      x2, xzr
L0060  bl       FP::op_GreaterThan
L0061  tbnz     w0, #0, L0075
L0062  ldr      x0, [x26]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      x0, x20
L0067  mov      x1, x19
L0068  mov      x2, xzr
L0069  bl       FP::op_Addition
L0070  mov      x1, x0
L0071  mov      x0, x23
L0072  mov      x2, xzr
L0073  bl       FP::op_GreaterThan
L0074  tbz      w0, #0, L0077
L0075  mov      w0, wzr
L0076  b        L0096
L0077  ldr      x0, [x26]
L0078  ldr      w8, [x0, #0xe0]
L0079  cbnz     w8, L0081
L0080  bl       ext_00016
L0081  mov      x0, x22
L0082  mov      x1, x21
L0083  mov      x2, xzr
L0084  bl       FP::op_LessThanOrEqual
L0085  tbnz     w0, #0, L0095
L0086  ldr      x0, [x26]
L0087  ldr      w8, [x0, #0xe0]
L0088  cbnz     w8, L0090
L0089  bl       ext_00016
L0090  mov      x0, x23
L0091  mov      x1, x20
L0092  mov      x2, xzr
L0093  bl       FP::op_LessThanOrEqual
L0094  tbz      w0, #0, L0102
L0095  mov      w0, #1
L0096  ldp      x19, x30, [sp, #0x40]
L0097  ldp      x21, x20, [sp, #0x30]
L0098  ldp      x23, x22, [sp, #0x20]
L0099  ldp      x25, x24, [sp, #0x10]
L0100  ldp      x27, x26, [sp], #0x50
L0101  ret
L0102  ldr      x0, [x26]
L0103  ldr      w8, [x0, #0xe0]
L0104  cbnz     w8, L0106
L0105  bl       ext_00016
L0106  mov      x0, x22
L0107  mov      x1, x21
L0108  mov      x2, xzr
L0109  bl       FP::op_Subtraction
L0110  mov      x21, x0
L0111  mov      x0, x23
L0112  mov      x1, x20
L0113  mov      x2, xzr
L0114  bl       FP::op_Subtraction
L0115  mov      x20, x0
L0116  mov      x0, x21
L0117  mov      x1, x21
L0118  mov      x2, xzr
L0119  bl       FP::op_Multiply
L0120  mov      x21, x0
L0121  mov      x0, x20
L0122  mov      x1, x20
L0123  mov      x2, xzr
L0124  bl       FP::op_Multiply
L0125  mov      x1, x0
L0126  mov      x0, x21
L0127  mov      x2, xzr
L0128  bl       FP::op_Addition
L0129  mov      x20, x0
L0130  mov      x0, x19
L0131  mov      x1, x19
L0132  mov      x2, xzr
L0133  bl       FP::op_Multiply
L0134  mov      x1, x0
L0135  mov      x0, x20
L0136  ldp      x19, x30, [sp, #0x40]
L0137  ldp      x21, x20, [sp, #0x30]
L0138  ldp      x23, x22, [sp, #0x20]
L0139  ldp      x25, x24, [sp, #0x10]
L0140  mov      x2, xzr
L0141  ldp      x27, x26, [sp], #0x50
L0142  b        FP::op_LessThanOrEqual

; 98191  ActorPhysics::Cross(a, b)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0x749]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0x749]
L0015  ldr      x0, [x21]
L0016  ldr      x21, [x20]
L0017  ldr      x22, [x19, #8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x21
L0022  mov      x1, x22
L0023  mov      x2, xzr
L0024  bl       FP::op_Multiply
L0025  ldr      x8, [x20, #8]
L0026  ldr      x1, [x19]
L0027  mov      x19, x0
L0028  mov      x2, xzr
L0029  mov      x0, x8
L0030  bl       FP::op_Multiply
L0031  mov      x1, x0
L0032  mov      x0, x19
L0033  ldp      x19, x30, [sp, #0x20]
L0034  ldp      x21, x20, [sp, #0x10]
L0035  mov      x2, xzr
L0036  ldr      x22, [sp], #0x30
L0037  b        FP::op_Subtraction
