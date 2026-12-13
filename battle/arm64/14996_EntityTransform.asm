; 100987  EntityTransform::get_SourcePosition()
L0000  ldr      x9, [x0, #0x20]
L0001  ldr      q0, [x0, #0x10]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 100988  EntityTransform::set_SourcePosition(value)
L0000  sub      sp, sp, #0xb0
L0001  str      x22, [sp, #0x80]
L0002  stp      x21, x20, [sp, #0x90]
L0003  stp      x19, x30, [sp, #0xa0]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0x891]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x891]
L0016  ldr      x8, [x19, #0x20]
L0017  ldr      q0, [x19, #0x10]
L0018  ldr      x0, [x21]
L0019  str      x8, [sp, #0x70]
L0020  str      q0, [sp, #0x60]
L0021  ldr      x8, [x20, #0x10]
L0022  ldr      q0, [x20]
L0023  str      x8, [sp, #0x50]
L0024  str      q0, [sp, #0x40]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  ldr      q0, [sp, #0x60]
L0029  ldr      x8, [sp, #0x70]
L0030  ldr      q1, [sp, #0x40]
L0031  ldr      x9, [sp, #0x50]
L0032  add      x0, sp, #0x20
L0033  mov      x1, sp
L0034  mov      x2, xzr
L0035  str      q0, [sp, #0x20]
L0036  str      x8, [sp, #0x30]
L0037  str      q1, [sp]
L0038  str      x9, [sp, #0x10]
L0039  bl       TSVector::op_Inequality
L0040  tbz      w0, #0, L0053
L0041  ldr      x8, [x20, #0x10]
L0042  ldr      q0, [x20]
L0043  add      x9, x19, #0x10
L0044  str      x8, [x9, #0x10]
L0045  str      q0, [x9]
L0046  ldr      x0, [x19, #0x90]
L0047  cbz      x0, L0058
L0048  mov      w1, #1
L0049  mov      w3, #1
L0050  mov      x2, xzr
L0051  mov      w4, wzr
L0052  bl       Entity::SendVisualEvent
L0053  ldp      x19, x30, [sp, #0xa0]
L0054  ldp      x21, x20, [sp, #0x90]
L0055  ldr      x22, [sp, #0x80]
L0056  add      sp, sp, #0xb0
L0057  ret
L0058  bl       ext_00011

; 100989  EntityTransform::get_position()
L0000  ldr      x9, [x0, #0x48]
L0001  ldur     q0, [x0, #0x38]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 100990  EntityTransform::set_position(value)
L0000  sub      sp, sp, #0xc0
L0001  stp      x23, x22, [sp, #0x90]
L0002  stp      x21, x20, [sp, #0xa0]
L0003  stp      x19, x30, [sp, #0xb0]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0x892]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0019
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x778]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x688]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x22, #0x892]
L0019  stp      xzr, xzr, [sp, #0x80]
L0020  ldr      x8, [x19, #0x48]
L0021  ldur     q0, [x19, #0x38]
L0022  ldr      x0, [x21]
L0023  str      x8, [sp, #0x70]
L0024  str      q0, [sp, #0x60]
L0025  ldr      x8, [x20, #0x10]
L0026  ldr      q0, [x20]
L0027  str      x8, [sp, #0x50]
L0028  str      q0, [sp, #0x40]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0032
L0031  bl       ext_00016
L0032  ldr      q0, [sp, #0x60]
L0033  ldr      x8, [sp, #0x70]
L0034  ldr      q1, [sp, #0x40]
L0035  ldr      x9, [sp, #0x50]
L0036  add      x0, sp, #0x20
L0037  mov      x1, sp
L0038  mov      x2, xzr
L0039  str      q0, [sp, #0x20]
L0040  str      x8, [sp, #0x30]
L0041  str      q1, [sp]
L0042  str      x9, [sp, #0x10]
L0043  bl       TSVector::op_Inequality
L0044  tbz      w0, #0, L0083
L0045  ldr      x9, [x20, #0x10]
L0046  ldr      q0, [x20]
L0047  add      x8, x19, #0x38
L0048  ldp      x22, x21, [x19, #0x28]
L0049  str      x9, [x8, #0x10]
L0050  str      q0, [x8]
L0051  ldr      x1, [x20]
L0052  ldr      x2, [x20, #0x10]
L0053  adrp     x20, ext_00001
L0054  ldr      x20, [x20, #0x778]
L0055  add      x0, sp, #0x60
L0056  mov      x3, xzr
L0057  stp      xzr, xzr, [sp, #0x60]
L0058  bl       TSVector2::.ctor
L0059  ldr      q0, [sp, #0x60]
L0060  stur     q0, [x19, #0x28]
L0061  ldr      x0, [x20]
L0062  ldp      x23, x20, [x19, #0x28]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      x0, x23
L0067  mov      x1, x20
L0068  mov      x2, x22
L0069  mov      x3, x21
L0070  mov      x4, xzr
L0071  bl       TSVector2::op_Subtraction
L0072  stp      x0, x1, [sp, #0x80]
L0073  add      x1, sp, #0x80
L0074  mov      x0, x19
L0075  bl       EntityTransform::NotifyActorPositionChanged
L0076  ldr      x0, [x19, #0x90]
L0077  cbz      x0, L0088
L0078  mov      w1, #1
L0079  mov      w3, #1
L0080  mov      x2, xzr
L0081  mov      w4, wzr
L0082  bl       Entity::SendVisualEvent
L0083  ldp      x19, x30, [sp, #0xb0]
L0084  ldp      x21, x20, [sp, #0xa0]
L0085  ldp      x23, x22, [sp, #0x90]
L0086  add      sp, sp, #0xc0
L0087  ret
L0088  bl       ext_00011

; 100991  EntityTransform::get_position2d()
L0000  ldp      x8, x1, [x0, #0x28]
L0001  mov      x0, x8
L0002  ret

; 100992  EntityTransform::get_rotation()
L0000  sub      sp, sp, #0x60
L0001  str      x20, [sp, #0x40]
L0002  stp      x19, x30, [sp, #0x50]
L0003  ldrb     w9, [x0, #0x70]
L0004  mov      x20, x0
L0005  mov      x19, x8
L0006  cbz      w9, L0017
L0007  ldr      x8, [x20, #0x88]
L0008  ldur     q0, [x20, #0x78]
L0009  mov      x0, sp
L0010  str      x8, [sp, #0x10]
L0011  add      x8, sp, #0x20
L0012  str      q0, [sp]
L0013  bl       TSQuaternionUtil::LookRotation
L0014  ldp      q0, q1, [sp, #0x20]
L0015  strb     wzr, [x20, #0x70]
L0016  stp      q0, q1, [x20, #0x50]
L0017  ldp      q0, q1, [x20, #0x50]
L0018  ldr      x20, [sp, #0x40]
L0019  stp      q0, q1, [x19]
L0020  ldp      x19, x30, [sp, #0x50]
L0021  add      sp, sp, #0x60
L0022  ret

; 100993  EntityTransform::SetForwardNormal(forwardNormal)
L0000  sub      sp, sp, #0xb0
L0001  str      x22, [sp, #0x80]
L0002  stp      x21, x20, [sp, #0x90]
L0003  stp      x19, x30, [sp, #0xa0]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0x893]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x893]
L0016  ldr      x8, [x19, #0x88]
L0017  ldur     q0, [x19, #0x78]
L0018  ldr      x0, [x21]
L0019  str      x8, [sp, #0x70]
L0020  str      q0, [sp, #0x60]
L0021  ldr      x8, [x20, #0x10]
L0022  ldr      q0, [x20]
L0023  str      x8, [sp, #0x50]
L0024  str      q0, [sp, #0x40]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  ldr      q0, [sp, #0x60]
L0029  ldr      x8, [sp, #0x70]
L0030  ldr      q1, [sp, #0x40]
L0031  ldr      x9, [sp, #0x50]
L0032  add      x0, sp, #0x20
L0033  mov      x1, sp
L0034  mov      x2, xzr
L0035  str      q0, [sp, #0x20]
L0036  str      x8, [sp, #0x30]
L0037  str      q1, [sp]
L0038  str      x9, [sp, #0x10]
L0039  bl       TSVector::op_Inequality
L0040  tbz      w0, #0, L0055
L0041  ldr      x8, [x20, #0x10]
L0042  ldr      q0, [x20]
L0043  add      x9, x19, #0x78
L0044  str      x8, [x9, #0x10]
L0045  str      q0, [x9]
L0046  ldr      x0, [x19, #0x90]
L0047  mov      w8, #1
L0048  strb     w8, [x19, #0x70]
L0049  cbz      x0, L0060
L0050  mov      w1, #1
L0051  mov      w3, #1
L0052  mov      x2, xzr
L0053  mov      w4, wzr
L0054  bl       Entity::SendVisualEvent
L0055  ldp      x19, x30, [sp, #0xa0]
L0056  ldp      x21, x20, [sp, #0x90]
L0057  ldr      x22, [sp, #0x80]
L0058  add      sp, sp, #0xb0
L0059  ret
L0060  bl       ext_00011

; 100994  EntityTransform::get_forward()
L0000  ldr      x9, [x0, #0x88]
L0001  ldur     q0, [x0, #0x78]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 100995  EntityTransform::get_Scale()
L0000  ldr      x9, [x0, #0xa8]
L0001  ldur     q0, [x0, #0x98]
L0002  str      x9, [x8, #0x10]
L0003  str      q0, [x8]
L0004  ret

; 100996  EntityTransform::set_Scale(value)
L0000  sub      sp, sp, #0xb0
L0001  str      x22, [sp, #0x80]
L0002  stp      x21, x20, [sp, #0x90]
L0003  stp      x19, x30, [sp, #0xa0]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0x894]
L0007  ldr      x21, [x21, #0x688]
L0008  mov      x20, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x688]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x22, #0x894]
L0016  ldr      x8, [x19, #0xa8]
L0017  ldur     q0, [x19, #0x98]
L0018  ldr      x0, [x21]
L0019  str      x8, [sp, #0x70]
L0020  str      q0, [sp, #0x60]
L0021  ldr      x8, [x20, #0x10]
L0022  ldr      q0, [x20]
L0023  str      x8, [sp, #0x50]
L0024  str      q0, [sp, #0x40]
L0025  ldr      w8, [x0, #0xe0]
L0026  cbnz     w8, L0028
L0027  bl       ext_00016
L0028  ldr      q0, [sp, #0x60]
L0029  ldr      x8, [sp, #0x70]
L0030  ldr      q1, [sp, #0x40]
L0031  ldr      x9, [sp, #0x50]
L0032  add      x0, sp, #0x20
L0033  mov      x1, sp
L0034  mov      x2, xzr
L0035  str      q0, [sp, #0x20]
L0036  str      x8, [sp, #0x30]
L0037  str      q1, [sp]
L0038  str      x9, [sp, #0x10]
L0039  bl       TSVector::op_Inequality
L0040  tbz      w0, #0, L0053
L0041  ldr      x8, [x20, #0x10]
L0042  ldr      q0, [x20]
L0043  add      x9, x19, #0x98
L0044  str      x8, [x9, #0x10]
L0045  str      q0, [x9]
L0046  ldr      x0, [x19, #0x90]
L0047  cbz      x0, L0058
L0048  mov      w1, #1
L0049  mov      w3, #1
L0050  mov      x2, xzr
L0051  mov      w4, wzr
L0052  bl       Entity::SendVisualEvent
L0053  ldp      x19, x30, [sp, #0xa0]
L0054  ldp      x21, x20, [sp, #0x90]
L0055  ldr      x22, [sp, #0x80]
L0056  add      sp, sp, #0xb0
L0057  ret
L0058  bl       ext_00011

; 100997  EntityTransform::SetInitPos(pos, initForward)
L0000  sub      sp, sp, #0x90
L0001  stp      x25, x24, [sp, #0x50]
L0002  stp      x23, x22, [sp, #0x60]
L0003  stp      x21, x20, [sp, #0x70]
L0004  stp      x19, x30, [sp, #0x80]
L0005  adrp     x21, ext_00000
L0006  adrp     x24, ext_00001
L0007  ldrb     w8, [x21, #0x895]
L0008  ldr      x24, [x24, #0x778]
L0009  mov      x20, x2
L0010  mov      x23, x1
L0011  mov      x19, x0
L0012  tbnz     w8, #0, L0021
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x778]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00001
L0017  ldr      x0, [x0, #0x688]
L0018  bl       ext_00002
L0019  mov      w8, #1
L0020  strb     w8, [x21, #0x895]
L0021  stp      xzr, xzr, [sp, #0x40]
L0022  ldr      q0, [x23]
L0023  ldr      x8, [x23, #0x10]
L0024  adrp     x25, ext_00001
L0025  ldp      x22, x21, [x19, #0x28]
L0026  stur     q0, [x19, #0x38]
L0027  str      x8, [x19, #0x48]
L0028  ldr      x1, [x23]
L0029  ldr      x2, [x23, #0x10]
L0030  ldr      x25, [x25, #0x688]
L0031  add      x0, sp, #0x30
L0032  mov      x3, xzr
L0033  stp      xzr, xzr, [sp, #0x30]
L0034  bl       TSVector2::.ctor
L0035  ldr      q0, [sp, #0x30]
L0036  stur     q0, [x19, #0x28]
L0037  ldr      x0, [x24]
L0038  ldp      x24, x23, [x19, #0x28]
L0039  ldr      w8, [x0, #0xe0]
L0040  cbnz     w8, L0042
L0041  bl       ext_00016
L0042  mov      x0, x24
L0043  mov      x1, x23
L0044  mov      x2, x22
L0045  mov      x3, x21
L0046  mov      x4, xzr
L0047  bl       TSVector2::op_Subtraction
L0048  stp      x0, x1, [sp, #0x40]
L0049  add      x1, sp, #0x40
L0050  mov      x0, x19
L0051  bl       EntityTransform::NotifyActorPositionChanged
L0052  ldr      x0, [x25]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  add      x8, sp, #0x18
L0057  mov      x0, x20
L0058  mov      x1, xzr
L0059  bl       TSVector::get_normalized
L0060  ldur     q0, [sp, #0x18]
L0061  ldr      x8, [sp, #0x28]
L0062  mov      x1, sp
L0063  mov      x0, x19
L0064  str      q0, [sp]
L0065  str      x8, [sp, #0x10]
L0066  bl       EntityTransform::SetForwardNormal
L0067  ldr      x0, [x19, #0x90]
L0068  cbz      x0, L0080
L0069  mov      w1, #3
L0070  mov      w3, #1
L0071  mov      w4, #1
L0072  mov      x2, xzr
L0073  bl       Entity::SendVisualEvent
L0074  ldp      x19, x30, [sp, #0x80]
L0075  ldp      x21, x20, [sp, #0x70]
L0076  ldp      x23, x22, [sp, #0x60]
L0077  ldp      x25, x24, [sp, #0x50]
L0078  add      sp, sp, #0x90
L0079  ret
L0080  bl       ext_00011

; 100998  EntityTransform::NotifyActorPositionChanged(displacement)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x896]
L0004  mov      x19, x1
L0005  mov      x20, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xa80]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x21, #0x896]
L0012  ldr      x8, [x20, #0x90]
L0013  cbz      x8, L0022
L0014  adrp     x9, ext_00191
L0015  ldr      x9, [x9, #0xa80]
L0016  ldr      x10, [x8]
L0017  ldr      x9, [x9]
L0018  ldrb     w12, [x10, #0x130]
L0019  ldrb     w11, [x9, #0x130]
L0020  cmp      w12, w11
L0021  b.hs     L0024
L0022  mov      x20, xzr
L0023  b        L0029
L0024  ldr      x10, [x10, #0xc8]
L0025  add      x10, x10, x11, lsl #3
L0026  ldur     x10, [x10, #-8]
L0027  cmp      x10, x9
L0028  csel     x20, x8, xzr, eq
L0029  mov      x0, x20
L0030  mov      x1, xzr
L0031  mov      x2, xzr
L0032  bl       ActorEntity::op_Inequality
L0033  tbz      w0, #0, L0041
L0034  cbz      x20, L0044
L0035  mov      x1, x19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x0, x20
L0038  mov      x2, xzr
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        ActorEntity::OnPhysicsPositionChanged
L0041  ldp      x19, x30, [sp, #0x10]
L0042  ldp      x21, x20, [sp], #0x20
L0043  ret
L0044  bl       ext_00011

; 100999  EntityTransform::.ctor(_entity)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00137
L0005  ldrb     w8, [x21, #0x897]
L0006  ldr      x22, [x22, #0x488]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0018
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x488]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x688]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x21, #0x897]
L0018  ldr      x0, [x22]
L0019  adrp     x21, ext_00001
L0020  ldr      w8, [x0, #0xe0]
L0021  ldr      x21, [x21, #0x688]
L0022  cbnz     w8, L0025
L0023  bl       ext_00016
L0024  ldr      x0, [x22]
L0025  ldr      x8, [x0, #0xb8]
L0026  ldp      q0, q1, [x8]
L0027  stp      q0, q1, [x20, #0x50]
L0028  ldr      x0, [x21]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x21]
L0033  ldr      x8, [x0, #0xb8]
L0034  mov      x1, xzr
L0035  ldr      x9, [x8, #0xd8]
L0036  ldur     q0, [x8, #0xc8]
L0037  str      x9, [x20, #0x88]
L0038  stur     q0, [x20, #0x78]
L0039  ldr      x8, [x0, #0xb8]
L0040  mov      x0, x20
L0041  ldr      x9, [x8, #0xf0]
L0042  ldr      q0, [x8, #0xe0]
L0043  str      x9, [x20, #0xa8]
L0044  stur     q0, [x20, #0x98]
L0045  bl       ext_00015
L0046  str      x19, [x20, #0x90]
L0047  ldp      x19, x30, [sp, #0x20]
L0048  ldp      x21, x20, [sp, #0x10]
L0049  ldr      x22, [sp], #0x30
L0050  ret

; 101000  EntityTransform::TransformPoint(point)
L0000  sub      sp, sp, #0x150
L0001  stp      x28, x22, [sp, #0x120]
L0002  stp      x21, x20, [sp, #0x130]
L0003  stp      x19, x30, [sp, #0x140]
L0004  adrp     x22, ext_00000
L0005  ldrb     w9, [x22, #0x898]
L0006  mov      x20, x1
L0007  mov      x21, x0
L0008  mov      x19, x8
L0009  tbnz     w9, #0, L0018
L0010  adrp     x0, ext_00137
L0011  ldr      x0, [x0, #0x488]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00001
L0014  ldr      x0, [x0, #0x688]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x22, #0x898]
L0018  ldr      x8, [x21, #0x48]
L0019  ldur     q0, [x21, #0x38]
L0020  adrp     x22, ext_00137
L0021  str      x8, [sp, #0xd0]
L0022  str      q0, [sp, #0xc0]
L0023  ldrb     w8, [x21, #0x70]
L0024  ldr      x22, [x22, #0x488]
L0025  cbz      w8, L0036
L0026  ldr      x8, [x21, #0x88]
L0027  ldur     q0, [x21, #0x78]
L0028  add      x0, sp, #0xe0
L0029  str      x8, [sp, #0xf0]
L0030  add      x8, sp, #0x100
L0031  str      q0, [sp, #0xe0]
L0032  bl       TSQuaternionUtil::LookRotation
L0033  ldp      q0, q1, [sp, #0x100]
L0034  strb     wzr, [x21, #0x70]
L0035  stp      q0, q1, [x21, #0x50]
L0036  ldp      q1, q0, [x21, #0x50]
L0037  ldr      x0, [x22]
L0038  adrp     x21, ext_00001
L0039  stp      q1, q0, [sp, #0x100]
L0040  ldr      x8, [x20, #0x10]
L0041  ldr      q0, [x20]
L0042  add      x20, sp, #0x88
L0043  str      x8, [sp, #0xf0]
L0044  str      q0, [sp, #0xe0]
L0045  ldr      w8, [x0, #0xe0]
L0046  ldr      x21, [x21, #0x688]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  ldr      x8, [sp, #0xf0]
L0050  ldp      q0, q1, [sp, #0x100]
L0051  ldr      q2, [sp, #0xe0]
L0052  add      x0, sp, #0x60
L0053  str      x8, [sp, #0x50]
L0054  add      x8, sp, #0x88
L0055  add      x1, sp, #0x40
L0056  mov      x2, xzr
L0057  stp      q0, q1, [sp, #0x60]
L0058  str      q2, [sp, #0x40]
L0059  bl       TSQuaternion::op_Multiply
L0060  ldr      q0, [x20]
L0061  ldr      x8, [sp, #0x98]
L0062  ldr      x0, [x21]
L0063  str      q0, [sp, #0xa0]
L0064  str      x8, [sp, #0xb0]
L0065  ldr      w8, [x0, #0xe0]
L0066  cbnz     w8, L0068
L0067  bl       ext_00016
L0068  ldr      x8, [sp, #0xd0]
L0069  ldr      q0, [sp, #0xc0]
L0070  ldr      q1, [sp, #0xa0]
L0071  ldr      x9, [sp, #0xb0]
L0072  str      x8, [sp, #0x30]
L0073  add      x8, sp, #0x88
L0074  add      x0, sp, #0x20
L0075  mov      x1, sp
L0076  mov      x2, xzr
L0077  str      q0, [sp, #0x20]
L0078  str      q1, [sp]
L0079  str      x9, [sp, #0x10]
L0080  bl       TSVector::op_Addition
L0081  ldr      x8, [sp, #0x98]
L0082  ldr      q0, [x20]
L0083  ldp      x21, x20, [sp, #0x130]
L0084  ldp      x28, x22, [sp, #0x120]
L0085  str      x8, [x19, #0x10]
L0086  str      q0, [x19]
L0087  ldp      x19, x30, [sp, #0x140]
L0088  add      sp, sp, #0x150
L0089  ret

; 101001  EntityTransform::SetScale(scale)
L0000  sub      sp, sp, #0x40
L0001  stp      x19, x30, [sp, #0x30]
L0002  mov      x19, x0
L0003  add      x0, sp, #0x18
L0004  mov      x2, x1
L0005  mov      x3, x1
L0006  mov      x4, xzr
L0007  stp      xzr, xzr, [sp, #0x20]
L0008  str      xzr, [sp, #0x18]
L0009  bl       TSVector::.ctor
L0010  ldur     q0, [sp, #0x18]
L0011  ldr      x8, [sp, #0x28]
L0012  mov      x1, sp
L0013  mov      x0, x19
L0014  str      q0, [sp]
L0015  str      x8, [sp, #0x10]
L0016  bl       EntityTransform::set_Scale
L0017  ldp      x19, x30, [sp, #0x30]
L0018  add      sp, sp, #0x40
L0019  ret

; 101002  EntityTransform::SetScale(scaleX, scaleY, scaleZ)
L0000  sub      sp, sp, #0x40
L0001  stp      x19, x30, [sp, #0x30]
L0002  mov      x19, x0
L0003  add      x0, sp, #0x18
L0004  mov      x4, xzr
L0005  stp      xzr, xzr, [sp, #0x20]
L0006  str      xzr, [sp, #0x18]
L0007  bl       TSVector::.ctor
L0008  ldur     q0, [sp, #0x18]
L0009  ldr      x8, [sp, #0x28]
L0010  mov      x1, sp
L0011  mov      x0, x19
L0012  str      q0, [sp]
L0013  str      x8, [sp, #0x10]
L0014  bl       EntityTransform::set_Scale
L0015  ldp      x19, x30, [sp, #0x30]
L0016  add      sp, sp, #0x40
L0017  ret
