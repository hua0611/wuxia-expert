; 101963  DropBootyItemEntity::.ctor(context)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00001
L0005  ldrb     w8, [x22, #0xa89]
L0006  ldr      x21, [x21, #0x698]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00001
L0011  ldr      x0, [x0, #0x698]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x22, #0xa89]
L0015  ldr      x0, [x21]
L0016  ldr      w8, [x0, #0xe0]
L0017  cbnz     w8, L0020
L0018  bl       ext_00016
L0019  ldr      x0, [x21]
L0020  ldr      x8, [x0, #0xb8]
L0021  mov      x0, x20
L0022  mov      x1, x19
L0023  ldr      x8, [x8, #0x30]
L0024  str      x8, [x20, #0xc8]
L0025  ldp      x19, x30, [sp, #0x20]
L0026  ldp      x21, x20, [sp, #0x10]
L0027  ldr      x22, [sp], #0x30
L0028  b        DropItemEntity::.ctor

; 101964  DropBootyItemEntity::OnInit()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa8a]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00202
L0008  ldr      x0, [x0, #0xaf8]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xa8a]
L0012  ldr      x1, [x19, #0x58]
L0013  cbz      x1, L0035
L0014  ldr      x8, [x19, #0x78]
L0015  cbz      x8, L0035
L0016  ldr      x0, [x8, #0x68]
L0017  cbz      x0, L0039
L0018  mov      x2, xzr
L0019  bl       BattlePlayerBootyData::OnBootyDrop
L0020  ldr      x8, [x19, #0x58]
L0021  cbz      x8, L0039
L0022  adrp     x9, ext_00202
L0023  ldr      x9, [x9, #0xaf8]
L0024  ldr      w21, [x8, #0x10]
L0025  ldrb     w22, [x8, #0x22]
L0026  ldur     x23, [x8, #0x24]
L0027  ldr      x0, [x9]
L0028  bl       ext_00004
L0029  mov      x1, xzr
L0030  mov      x20, x0
L0031  bl       ext_00015
L0032  stp      w21, w22, [x20, #0x10]
L0033  str      x23, [x20, #0x18]
L0034  str      x20, [x19, #0xe0]
L0035  ldp      x19, x30, [sp, #0x20]
L0036  ldp      x21, x20, [sp, #0x10]
L0037  ldp      x23, x22, [sp], #0x30
L0038  ret
L0039  bl       ext_00011

; 101965  DropBootyItemEntity::SetVisualTime()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa8b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xa8b]
L0012  ldr      x8, [x19, #0x40]
L0013  cbz      x8, L0073
L0014  adrp     x22, ext_00001
L0015  ldr      x22, [x22, #0x698]
L0016  ldr      x20, [x8, #0x30]
L0017  ldr      x0, [x22]
L0018  ldr      w9, [x0, #0xe0]
L0019  cbnz     w9, L0022
L0020  bl       ext_00016
L0021  ldr      x0, [x22]
L0022  ldr      x8, [x0, #0xb8]
L0023  mov      w0, #0x190
L0024  mov      x1, xzr
L0025  ldr      x21, [x8, #0x18]
L0026  bl       FP::op_Implicit
L0027  mov      x1, x0
L0028  mov      x0, x21
L0029  mov      x2, xzr
L0030  bl       FP::op_Multiply
L0031  ldr      x8, [x22]
L0032  mov      x21, x0
L0033  mov      w0, #0x1f4
L0034  mov      x1, xzr
L0035  ldr      x8, [x8, #0xb8]
L0036  ldr      x22, [x8, #0x18]
L0037  bl       FP::op_Implicit
L0038  mov      x1, x0
L0039  mov      x0, x22
L0040  mov      x2, xzr
L0041  bl       FP::op_Multiply
L0042  cbz      x20, L0073
L0043  mov      x2, x0
L0044  mov      x0, x20
L0045  mov      x1, x21
L0046  mov      x3, xzr
L0047  bl       TSRandom::Next
L0048  mov      x20, x0
L0049  mov      w0, #0x3e8
L0050  mov      x1, xzr
L0051  bl       FP::op_Implicit
L0052  mov      x1, x0
L0053  mov      x0, x20
L0054  mov      x2, xzr
L0055  bl       FP::op_Division
L0056  ldr      x8, [x19, #0x48]
L0057  str      x0, [x19, #0xd8]
L0058  cbz      x8, L0073
L0059  mov      x1, x0
L0060  ldr      x8, [x8, #0x20]
L0061  ldr      x0, [x19, #0xc0]
L0062  mov      x2, xzr
L0063  str      x8, [x19, #0xd0]
L0064  bl       FP::op_Addition
L0065  ldr      x1, [x19, #0xd0]
L0066  mov      x2, xzr
L0067  bl       FP::op_Addition
L0068  str      x0, [x19, #0xc8]
L0069  ldp      x19, x30, [sp, #0x20]
L0070  ldp      x21, x20, [sp, #0x10]
L0071  ldr      x22, [sp], #0x30
L0072  ret
L0073  bl       ext_00011

; 101966  DropBootyItemEntity::UpdateState()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa8c]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0xa8c]
L0011  ldr      x8, [x19, #0x40]
L0012  cbz      x8, L0030
L0013  adrp     x9, ext_00001
L0014  ldr      x9, [x9, #0x698]
L0015  ldr      x20, [x8, #0x20]
L0016  ldr      x21, [x19, #0xa0]
L0017  ldr      x0, [x9]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      x0, x20
L0022  mov      x1, x21
L0023  mov      x2, xzr
L0024  bl       FP::op_Subtraction
L0025  ldr      x1, [x19, #0xc8]
L0026  ldp      x19, x30, [sp, #0x10]
L0027  mov      x2, xzr
L0028  ldp      x21, x20, [sp], #0x20
L0029  b        FP::op_LessThanOrEqual
L0030  bl       ext_00011

; 101967  DropBootyItemEntity::OnDestroy()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x1, [x0, #0x58]
L0002  cbz      x1, L0010
L0003  ldr      x8, [x0, #0x78]
L0004  cbz      x8, L0010
L0005  ldr      x0, [x8, #0x68]
L0006  cbz      x0, L0012
L0007  mov      x2, xzr
L0008  ldr      x30, [sp], #0x10
L0009  b        BattlePlayerBootyData::OnActorDropEvent
L0010  ldr      x30, [sp], #0x10
L0011  ret
L0012  bl       ext_00011
