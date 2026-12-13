; 99876  SkillBulletHandle::.ctor(elemData)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00001
L0006  ldrb     w8, [x22, #0xfa2]
L0007  ldr      x21, [x21, #0x698]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0025
L0011  adrp     x0, ext_00001
L0012  ldr      x0, [x0, #0x698]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0x9b0]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0x9a8]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xdc8]
L0022  bl       ext_00002
L0023  mov      w8, #1
L0024  strb     w8, [x22, #0xfa2]
L0025  ldr      x0, [x21]
L0026  adrp     x24, ext_00241
L0027  adrp     x23, ext_00241
L0028  adrp     x22, ext_00241
L0029  ldr      w8, [x0, #0xe0]
L0030  ldr      x24, [x24, #0x9a8]
L0031  ldr      x23, [x23, #0x9b0]
L0032  ldr      x22, [x22, #0xdc8]
L0033  cbnz     w8, L0036
L0034  bl       ext_00016
L0035  ldr      x0, [x21]
L0036  ldr      x8, [x0, #0xb8]
L0037  mov      w0, wzr
L0038  mov      x1, xzr
L0039  ldr      x8, [x8, #0x18]
L0040  str      x8, [x20, #0x58]
L0041  bl       FP::op_Implicit
L0042  str      x0, [x20, #0x60]
L0043  ldr      x0, [x24]
L0044  bl       ext_00004
L0045  ldr      x1, [x23]
L0046  mov      x21, x0
L0047  bl       ext_00055
L0048  str      x21, [x20, #0x68]
L0049  ldr      x2, [x22]
L0050  mov      x0, x20
L0051  mov      x1, x19
L0052  ldp      x19, x30, [sp, #0x30]
L0053  ldp      x21, x20, [sp, #0x20]
L0054  ldp      x23, x22, [sp, #0x10]
L0055  ldr      x24, [sp], #0x40
L0056  b        ext_00329

; 99877  SkillBulletHandle::OnInit()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfa3]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x978]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xfa3]
L0014  ldr      x8, [x19, #0x68]
L0015  str      wzr, [x19, #0x48]
L0016  cbz      x8, L0039
L0017  ldp      w2, w9, [x8, #0x18]
L0018  adrp     x20, ext_00001
L0019  ldr      x20, [x20, #0x698]
L0020  add      w9, w9, #1
L0021  cmp      w2, #1
L0022  stp      wzr, w9, [x8, #0x18]
L0023  b.lt     L0028
L0024  ldr      x0, [x8, #0x10]
L0025  mov      w1, wzr
L0026  mov      x3, xzr
L0027  bl       ext_00059
L0028  ldr      x0, [x20]
L0029  ldr      w8, [x0, #0xe0]
L0030  cbnz     w8, L0033
L0031  bl       ext_00016
L0032  ldr      x0, [x20]
L0033  ldr      x8, [x0, #0xb8]
L0034  ldr      x8, [x8, #0x18]
L0035  str      x8, [x19, #0x58]
L0036  ldp      x19, x30, [sp, #0x10]
L0037  ldr      x20, [sp], #0x20
L0038  ret
L0039  bl       ext_00011

; 99878  SkillBulletHandle::OnStart(playData, eventType)
L0000  str      x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x22, ext_00241
L0006  ldrb     w8, [x20, #0xfa4]
L0007  ldr      x22, [x22, #0xec0]
L0008  mov      x21, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0028
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xec8]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00241
L0018  ldr      x0, [x0, #0xed0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xed8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0xec0]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x20, #0xfa4]
L0028  ldr      x0, [x22]
L0029  bl       ext_00004
L0030  mov      x1, xzr
L0031  mov      x20, x0
L0032  bl       <>c__DisplayClass7_0::.ctor
L0033  cbz      x20, L0087
L0034  stp      x19, x21, [x20, #0x10]
L0035  ldr      x8, [x19, #0x40]
L0036  cbz      x8, L0087
L0037  ldr      x8, [x8, #0x60]
L0038  str      x8, [x20, #0x20]
L0039  cbz      x8, L0087
L0040  ldr      x8, [x8, #0x70]
L0041  cbz      x8, L0087
L0042  ldr      x21, [x8, #0x88]
L0043  adrp     x22, ext_00001
L0044  ldr      x22, [x22, #0x698]
L0045  str      x21, [x19, #0x60]
L0046  ldr      x0, [x22]
L0047  ldr      w8, [x0, #0xe0]
L0048  cbnz     w8, L0050
L0049  bl       ext_00016
L0050  adrp     x24, ext_00241
L0051  adrp     x23, ext_00241
L0052  ldr      x24, [x24, #0xec8]
L0053  ldr      x23, [x23, #0xed8]
L0054  mov      w0, wzr
L0055  mov      x1, xzr
L0056  bl       FP::op_Implicit
L0057  mov      x1, x0
L0058  mov      x0, x21
L0059  mov      x2, xzr
L0060  bl       FP::op_LessThanOrEqual
L0061  tbz      w0, #0, L0070
L0062  ldr      x0, [x22]
L0063  ldr      w8, [x0, #0xe0]
L0064  cbnz     w8, L0066
L0065  bl       ext_00016
L0066  mov      w0, #0x64
L0067  mov      x1, xzr
L0068  bl       FP::op_Implicit
L0069  str      x0, [x19, #0x60]
L0070  ldr      x0, [x24]
L0071  ldp      x21, x22, [x20, #0x18]
L0072  bl       ext_00004
L0073  ldr      x2, [x23]
L0074  mov      x1, x20
L0075  mov      x3, xzr
L0076  mov      x23, x0
L0077  bl       ext_00330
L0078  mov      x0, x19
L0079  mov      x1, x21
L0080  mov      x2, x22
L0081  mov      x3, x23
L0082  ldp      x19, x30, [sp, #0x30]
L0083  ldp      x21, x20, [sp, #0x20]
L0084  ldp      x23, x22, [sp, #0x10]
L0085  ldr      x24, [sp], #0x40
L0086  b        SkillBulletHandle::GetFirePosition
L0087  bl       ext_00011

; 99879  SkillBulletHandle::FireForFullSeq()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfa5]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xec8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xef0]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xed0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xfa5]
L0018  ldr      x8, [x19, #0x40]
L0019  cbz      x8, L0041
L0020  adrp     x9, ext_00241
L0021  ldr      x9, [x9, #0xec8]
L0022  adrp     x22, ext_00241
L0023  ldr      x20, [x19, #0x38]
L0024  ldr      x21, [x8, #0x60]
L0025  ldr      x0, [x9]
L0026  ldr      x22, [x22, #0xef0]
L0027  bl       ext_00004
L0028  ldr      x2, [x22]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x22, x0
L0032  bl       ext_00330
L0033  mov      x0, x19
L0034  mov      x1, x20
L0035  mov      x2, x21
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  mov      x3, x22
L0039  ldr      x22, [sp], #0x30
L0040  b        SkillBulletHandle::GetFirePosition
L0041  bl       ext_00011

; 99880  SkillBulletHandle::FireForDirSeq()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfa6]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xec8]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xef8]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00241
L0014  ldr      x0, [x0, #0xed0]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xfa6]
L0018  ldr      x8, [x19, #0x40]
L0019  cbz      x8, L0041
L0020  adrp     x9, ext_00241
L0021  ldr      x9, [x9, #0xec8]
L0022  adrp     x22, ext_00241
L0023  ldr      x20, [x19, #0x38]
L0024  ldr      x21, [x8, #0x60]
L0025  ldr      x0, [x9]
L0026  ldr      x22, [x22, #0xef8]
L0027  bl       ext_00004
L0028  ldr      x2, [x22]
L0029  mov      x1, x19
L0030  mov      x3, xzr
L0031  mov      x22, x0
L0032  bl       ext_00330
L0033  mov      x0, x19
L0034  mov      x1, x20
L0035  mov      x2, x21
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  mov      x3, x22
L0039  ldr      x22, [sp], #0x30
L0040  b        SkillBulletHandle::GetFirePosition
L0041  bl       ext_00011

; 99881  SkillBulletHandle::OnStop()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       SkillBulletHandle::DestroySeqTimer
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        SkillBulletHandle::DestoryBindBullet

; 99882  SkillBulletHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x19, x0
L0002  bl       SkillBulletHandle::DestroySeqTimer
L0003  mov      x0, x19
L0004  ldp      x19, x30, [sp], #0x10
L0005  b        SkillBulletHandle::DestoryBindBullet

; 99883  SkillBulletHandle::DestroySeqTimer()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       SkillElementHandle::get_Context
L0004  cbz      x0, L0011
L0005  ldr      x0, [x0, #0x58]
L0006  cbz      x0, L0011
L0007  add      x1, x19, #0x50
L0008  mov      x2, xzr
L0009  ldp      x19, x30, [sp], #0x10
L0010  b        FTimerMgr::DestroyTimer
L0011  bl       ext_00011

; 99884  SkillBulletHandle::DestoryBindBullet()
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xfa7]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0018
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0x978]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xb70]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xb78]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x20, #0xfa7]
L0018  ldr      x20, [x19, #0x68]
L0019  cbz      x20, L0062
L0020  ldr      w8, [x20, #0x18]
L0021  cmp      w8, #1
L0022  b.lt     L0044
L0023  adrp     x23, ext_00191
L0024  ldr      x23, [x23, #0xb78]
L0025  mov      w21, wzr
L0026  mov      x0, x19
L0027  mov      x1, xzr
L0028  bl       SkillElementHandle::get_Context
L0029  cbz      x0, L0062
L0030  ldr      x2, [x23]
L0031  ldr      x22, [x0, #0x70]
L0032  mov      x0, x20
L0033  mov      w1, w21
L0034  bl       ext_00039
L0035  cbz      x22, L0062
L0036  mov      x1, x0
L0037  mov      x0, x22
L0038  mov      x2, xzr
L0039  bl       BulletMgr::DestoryBindNormalBullet
L0040  ldr      w8, [x20, #0x18]
L0041  add      w21, w21, #1
L0042  cmp      w21, w8
L0043  b.lt     L0026
L0044  ldr      x8, [x19, #0x68]
L0045  cbz      x8, L0062
L0046  ldp      w2, w9, [x8, #0x18]
L0047  add      w9, w9, #1
L0048  cmp      w2, #1
L0049  stp      wzr, w9, [x8, #0x18]
L0050  b.lt     L0058
L0051  ldr      x0, [x8, #0x10]
L0052  ldp      x19, x30, [sp, #0x20]
L0053  ldp      x21, x20, [sp, #0x10]
L0054  mov      w1, wzr
L0055  mov      x3, xzr
L0056  ldp      x23, x22, [sp], #0x30
L0057  b        ext_00059
L0058  ldp      x19, x30, [sp, #0x20]
L0059  ldp      x21, x20, [sp, #0x10]
L0060  ldp      x23, x22, [sp], #0x30
L0061  ret
L0062  bl       ext_00011

; 99885  SkillBulletHandle::GetFirePosition(playData, bulletData, onGetPos)
L0000  sub      sp, sp, #0x140
L0001  stp      x28, x24, [sp, #0x100]
L0002  stp      x23, x22, [sp, #0x110]
L0003  stp      x21, x20, [sp, #0x120]
L0004  stp      x19, x30, [sp, #0x130]
L0005  adrp     x24, ext_00000
L0006  adrp     x19, ext_00241
L0007  ldrb     w8, [x24, #0xfa8]
L0008  ldr      x19, [x19, #0xee0]
L0009  mov      x23, x3
L0010  mov      x22, x2
L0011  mov      x21, x1
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00241
L0015  ldr      x0, [x0, #0xb68]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x688]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xee8]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0xee0]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x24, #0xfa8]
L0028  ldr      x0, [x19]
L0029  stp      xzr, xzr, [sp, #0x88]
L0030  str      xzr, [sp, #0x80]
L0031  bl       ext_00004
L0032  mov      x1, xzr
L0033  mov      x19, x0
L0034  bl       <>c__DisplayClass14_0::.ctor
L0035  cbz      x19, L0202
L0036  stp      x20, x21, [x19, #0x40]
L0037  str      x23, [x19, #0x50]
L0038  cbz      x22, L0202
L0039  ldr      x8, [x22, #0x70]
L0040  str      x8, [x19, #0x10]
L0041  cbz      x8, L0202
L0042  ldr      w9, [x8, #0x38]
L0043  ldr      w22, [x8, #0x10]
L0044  str      w9, [x19, #0x30]
L0045  cbz      x21, L0202
L0046  ldr      x0, [x21, #0x20]
L0047  mov      x1, xzr
L0048  mov      x2, xzr
L0049  str      x0, [x19, #0x38]
L0050  bl       ActorEntity::op_Inequality
L0051  tbz      w0, #0, L0057
L0052  ldr      x0, [x19, #0x38]
L0053  mov      x1, xzr
L0054  bl       ActorEntityHelper::IsDied
L0055  tbz      w0, #0, L0057
L0056  str      xzr, [x19, #0x38]
L0057  cmp      w22, #1
L0058  b.eq     L0062
L0059  cbnz     w22, L0066
L0060  ldr      x21, [x20, #0x18]
L0061  b        L0067
L0062  ldr      x8, [x19, #0x48]
L0063  cbz      x8, L0202
L0064  ldr      x21, [x8, #0x20]
L0065  b        L0067
L0066  mov      x21, xzr
L0067  adrp     x23, ext_00001
L0068  ldr      x23, [x23, #0x688]
L0069  ldr      x0, [x23]
L0070  ldr      w8, [x0, #0xe0]
L0071  cbnz     w8, L0074
L0072  bl       ext_00016
L0073  ldr      x0, [x23]
L0074  ldr      x8, [x0, #0xb8]
L0075  mov      x0, x21
L0076  mov      x1, xzr
L0077  mov      x2, xzr
L0078  ldr      x9, [x8, #0xd8]
L0079  ldur     q0, [x8, #0xc8]
L0080  str      x9, [x19, #0x28]
L0081  stur     q0, [x19, #0x18]
L0082  bl       ActorEntity::op_Equality
L0083  tbz      w0, #0, L0158
L0084  ldr      x0, [x23]
L0085  ldr      w8, [x0, #0xe0]
L0086  cbnz     w8, L0089
L0087  bl       ext_00016
L0088  ldr      x0, [x23]
L0089  ldr      x8, [x0, #0xb8]
L0090  add      x21, x19, #0x18
L0091  cmp      w22, #3
L0092  ldr      x9, [x8, #0x48]
L0093  ldur     q0, [x8, #0x38]
L0094  str      x9, [sp, #0x90]
L0095  str      q0, [sp, #0x80]
L0096  b.ne     L0138
L0097  ldr      q0, [sp, #0x80]
L0098  ldr      x8, [sp, #0x90]
L0099  str      q0, [sp, #0xe0]
L0100  str      x8, [sp, #0xf0]
L0101  ldr      x8, [x19, #0x10]
L0102  cbz      x8, L0202
L0103  ldr      x9, [x8, #0x28]
L0104  ldur     q0, [x8, #0x18]
L0105  str      x9, [sp, #0xd0]
L0106  str      q0, [sp, #0xc0]
L0107  ldr      w8, [x0, #0xe0]
L0108  cbnz     w8, L0110
L0109  bl       ext_00016
L0110  ldr      x8, [sp, #0xf0]
L0111  ldr      q0, [sp, #0xe0]
L0112  ldr      q1, [sp, #0xc0]
L0113  ldr      x9, [sp, #0xd0]
L0114  str      x8, [sp, #0x70]
L0115  add      x8, sp, #0xa0
L0116  add      x0, sp, #0x60
L0117  add      x1, sp, #0x40
L0118  mov      x2, xzr
L0119  str      q0, [sp, #0x60]
L0120  str      q1, [sp, #0x40]
L0121  str      x9, [sp, #0x50]
L0122  bl       TSVector::op_Addition
L0123  ldr      x8, [sp, #0xb0]
L0124  ldr      q0, [sp, #0xa0]
L0125  add      x5, sp, #0x20
L0126  mov      x0, x20
L0127  str      x8, [sp, #0x90]
L0128  str      q0, [sp, #0x80]
L0129  ldr      x1, [x19, #0x48]
L0130  ldr      x2, [x19, #0x10]
L0131  ldr      w3, [x19, #0x30]
L0132  ldr      x4, [x19, #0x38]
L0133  mov      x6, x21
L0134  str      q0, [sp, #0x20]
L0135  str      x8, [sp, #0x30]
L0136  bl       SkillBulletHandle::GetFireForward
L0137  str      x0, [x19, #0x38]
L0138  ldr      x8, [x19, #0x50]
L0139  cbz      x8, L0196
L0140  ldr      x9, [x21, #0x10]
L0141  ldr      q0, [x21]
L0142  ldr      q1, [sp, #0x80]
L0143  ldr      x10, [sp, #0x90]
L0144  ldr      x3, [x19, #0x38]
L0145  str      x9, [sp, #0xb0]
L0146  str      q0, [sp, #0xa0]
L0147  ldr      x11, [x8, #0x18]
L0148  ldr      x0, [x8, #0x40]
L0149  str      q1, [sp, #0xe0]
L0150  str      x10, [sp, #0xf0]
L0151  str      q0, [sp, #0xc0]
L0152  str      x9, [sp, #0xd0]
L0153  ldr      x4, [x8, #0x28]
L0154  add      x1, sp, #0xe0
L0155  add      x2, sp, #0xc0
L0156  blr      x11
L0157  b        L0196
L0158  cbz      x21, L0202
L0159  ldr      x8, [x19, #0x10]
L0160  cbz      x8, L0202
L0161  adrp     x9, ext_00241
L0162  ldr      x9, [x9, #0xb68]
L0163  ldr      x10, [x8, #0x28]
L0164  ldur     q0, [x8, #0x18]
L0165  adrp     x22, ext_00241
L0166  ldr      x0, [x9]
L0167  ldr      x20, [x21, #0xb0]
L0168  ldr      w21, [x8, #0x14]
L0169  ldr      x22, [x22, #0xee8]
L0170  str      x10, [sp, #0xf0]
L0171  str      q0, [sp, #0xe0]
L0172  bl       ext_00004
L0173  ldr      x2, [x22]
L0174  mov      x1, x19
L0175  mov      x3, xzr
L0176  mov      x22, x0
L0177  bl       ext_00316
L0178  ldr      x8, [x19, #0x10]
L0179  cbz      x8, L0202
L0180  cbz      x20, L0202
L0181  ldr      w9, [x8, #0x38]
L0182  ldr      q0, [sp, #0xe0]
L0183  ldr      x10, [sp, #0xf0]
L0184  ldrb     w5, [x8, #0x5a]
L0185  ldrb     w4, [x8, #0x80]
L0186  cmp      w9, #8
L0187  cset     w6, eq
L0188  mov      x2, sp
L0189  mov      x0, x20
L0190  mov      w1, w21
L0191  mov      x3, x22
L0192  mov      x7, xzr
L0193  str      q0, [sp]
L0194  str      x10, [sp, #0x10]
L0195  bl       EntityDummyPoint::GetDummyPosition
L0196  ldp      x19, x30, [sp, #0x130]
L0197  ldp      x21, x20, [sp, #0x120]
L0198  ldp      x23, x22, [sp, #0x110]
L0199  ldp      x28, x24, [sp, #0x100]
L0200  add      sp, sp, #0x140
L0201  ret
L0202  bl       ext_00011

; 99886  SkillBulletHandle::GetFireForward(playData, posData, dirType, lockTargetActor, initPos, initRot)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x420
L0007  adrp     x26, ext_00000
L0008  ldrb     w8, [x26, #0xfa9]
L0009  mov      x19, x6
L0010  mov      x21, x5
L0011  mov      x20, x4
L0012  mov      w25, w3
L0013  mov      x23, x2
L0014  mov      x24, x1
L0015  mov      x22, x0
L0016  tbnz     w8, #0, L0034
L0017  adrp     x0, ext_00184
L0018  ldr      x0, [x0, #0x860]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00001
L0021  ldr      x0, [x0, #0x698]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x9c8]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00001
L0027  ldr      x0, [x0, #0x688]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xf08]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x26, #0xfa9]
L0034  cmp      w25, #6
L0035  str      xzr, [sp, #0x410]
L0036  str      xzr, [sp, #0x408]
L0037  str      xzr, [sp, #0x400]
L0038  str      xzr, [sp, #0x3f0]
L0039  str      xzr, [sp, #0x3e8]
L0040  str      xzr, [sp, #0x3e0]
L0041  str      xzr, [sp, #0x3d0]
L0042  str      xzr, [sp, #0x3c8]
L0043  str      xzr, [sp, #0x3c0]
L0044  str      xzr, [sp, #0x3b0]
L0045  str      xzr, [sp, #0x3a8]
L0046  str      xzr, [sp, #0x3a0]
L0047  str      xzr, [sp, #0x390]
L0048  str      xzr, [sp, #0x388]
L0049  str      xzr, [sp, #0x380]
L0050  strb     wzr, [sp, #0x37c]
L0051  strb     wzr, [sp, #0x378]
L0052  str      xzr, [sp, #0x370]
L0053  str      xzr, [sp, #0x368]
L0054  str      xzr, [sp, #0x360]
L0055  str      xzr, [sp, #0x350]
L0056  str      xzr, [sp, #0x348]
L0057  str      xzr, [sp, #0x340]
L0058  b.eq     L0205
L0059  adrp     x27, ext_00001
L0060  ldr      x27, [x27, #0x688]
L0061  add      x26, sp, #0x228
L0062  cmp      w25, #1
L0063  b.eq     L0160
L0064  cbnz     w25, L0467
L0065  mov      x0, x20
L0066  mov      x1, xzr
L0067  mov      x2, xzr
L0068  bl       ActorEntity::op_Equality
L0069  tbz      w0, #0, L0237
L0070  cbz      x23, L0486
L0071  ldr      w8, [x23, #0x68]
L0072  ldr      x0, [x22, #0x18]
L0073  cbz      w8, L0309
L0074  mov      x1, xzr
L0075  bl       ActorEntityHelper::GetEnemySide
L0076  ldr      x8, [x21, #0x10]
L0077  ldr      q0, [x21]
L0078  mov      x5, x0
L0079  and      x2, x1, #0xffffffff
L0080  str      x8, [sp, #0x330]
L0081  str      q0, [sp, #0x320]
L0082  ldr      x4, [x23, #0x78]
L0083  ldr      w7, [x23, #0x68]
L0084  add      x3, sp, #0x320
L0085  mov      x0, x22
L0086  mov      x1, x5
L0087  mov      x5, xzr
L0088  mov      x6, x19
L0089  bl       SkillBulletHandle::FindNearEnemyDir
L0090  mov      x1, xzr
L0091  mov      x2, xzr
L0092  mov      x21, x0
L0093  bl       ActorEntity::op_Inequality
L0094  ldr      x9, [x22, #0x18]
L0095  cbz      x9, L0486
L0096  add      x8, sp, #0x2e0
L0097  tbz      w0, #0, L0312
L0098  mov      x0, x9
L0099  mov      x1, xzr
L0100  bl       ActorEntity::get_Position
L0101  ldr      q0, [sp, #0x2e0]
L0102  ldr      x8, [sp, #0x2f0]
L0103  ldr      x0, [x27]
L0104  str      q0, [sp, #0x300]
L0105  str      x8, [sp, #0x310]
L0106  ldr      x8, [x23, #0x28]
L0107  ldur     q0, [x23, #0x18]
L0108  str      x8, [sp, #0x2f0]
L0109  str      q0, [sp, #0x2e0]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  ldr      x8, [sp, #0x310]
L0114  ldr      q0, [sp, #0x300]
L0115  ldr      q1, [sp, #0x2e0]
L0116  ldr      x9, [sp, #0x2f0]
L0117  str      x8, [sp, #0x2b0]
L0118  add      x8, sp, #0x2c0
L0119  add      x0, sp, #0x2a0
L0120  add      x1, sp, #0x280
L0121  mov      x2, xzr
L0122  str      q0, [sp, #0x2a0]
L0123  str      q1, [sp, #0x280]
L0124  str      x9, [sp, #0x290]
L0125  bl       TSVector::op_Addition
L0126  ldr      q0, [sp, #0x2c0]
L0127  ldr      x8, [sp, #0x2d0]
L0128  str      q0, [sp, #0x400]
L0129  str      x8, [sp, #0x410]
L0130  cbz      x21, L0486
L0131  add      x8, sp, #0x2c0
L0132  mov      x0, x21
L0133  mov      x1, xzr
L0134  bl       ActorEntity::get_Position
L0135  ldr      x8, [sp, #0x2d0]
L0136  ldr      q0, [sp, #0x2c0]
L0137  ldr      q1, [sp, #0x400]
L0138  ldr      x9, [sp, #0x410]
L0139  str      x8, [sp, #0x270]
L0140  add      x8, sp, #0x2c0
L0141  add      x0, sp, #0x260
L0142  add      x1, sp, #0x240
L0143  mov      x2, xzr
L0144  str      q0, [sp, #0x260]
L0145  str      q1, [sp, #0x240]
L0146  str      x9, [sp, #0x250]
L0147  bl       TSVector::op_Subtraction
L0148  ldr      x8, [sp, #0x2d0]
L0149  ldr      q0, [sp, #0x2c0]
L0150  add      x0, sp, #0x3e0
L0151  mov      x1, xzr
L0152  str      x8, [sp, #0x3f0]
L0153  add      x8, sp, #0x228
L0154  str      q0, [sp, #0x3e0]
L0155  bl       TSVector::get_normalized
L0156  ldr      x8, [sp, #0x238]
L0157  ldr      q0, [x26]
L0158  mov      x20, x21
L0159  b        L0463
L0160  ldr      x25, [x22, #0x18]
L0161  cbz      x25, L0186
L0162  adrp     x9, ext_00001
L0163  ldr      x9, [x9, #0x9c8]
L0164  ldr      x8, [x25]
L0165  ldr      x10, [x9]
L0166  ldrb     w9, [x8, #0x130]
L0167  ldrb     w11, [x10, #0x130]
L0168  cmp      w9, w11
L0169  b.lo     L0175
L0170  ldr      x12, [x8, #0xc8]
L0171  add      x11, x12, x11, lsl #3
L0172  ldur     x11, [x11, #-8]
L0173  cmp      x11, x10
L0174  b.eq     L0320
L0175  adrp     x10, ext_00001
L0176  ldr      x10, [x10, #0xf08]
L0177  ldr      x10, [x10]
L0178  ldrb     w11, [x10, #0x130]
L0179  cmp      w9, w11
L0180  b.lo     L0186
L0181  ldr      x9, [x8, #0xc8]
L0182  add      x9, x9, x11, lsl #3
L0183  ldur     x9, [x9, #-8]
L0184  cmp      x9, x10
L0185  b.eq     L0370
L0186  cbz      x24, L0486
L0187  cbz      x23, L0486
L0188  ldrb     w8, [x23, #0x90]
L0189  cbz      w8, L0266
L0190  adrp     x8, ext_00184
L0191  ldr      x8, [x8, #0x860]
L0192  ldr      w20, [x24, #0x14]
L0193  ldr      x0, [x8]
L0194  ldr      w8, [x0, #0xe0]
L0195  cbnz     w8, L0197
L0196  bl       ext_00016
L0197  add      x2, sp, #0x37c
L0198  add      x3, sp, #0x378
L0199  mov      x0, x25
L0200  mov      w1, w20
L0201  mov      x4, xzr
L0202  bl       EntitySelectTargetHelper::FindTarget
L0203  mov      x20, x0
L0204  b        L0267
L0205  ldr      x0, [x22, #0x18]
L0206  cbz      x0, L0486
L0207  add      x8, sp, #0x300
L0208  mov      x1, xzr
L0209  bl       ActorEntity::get_Forward
L0210  ldr      q0, [sp, #0x300]
L0211  ldr      x8, [sp, #0x310]
L0212  mov      x1, xzr
L0213  str      q0, [sp, #0x340]
L0214  str      x8, [sp, #0x350]
L0215  ldr      x0, [x22, #0x18]
L0216  bl       ActorEntityHelper::GetEnemySide
L0217  ldr      q0, [x21]
L0218  ldr      x8, [x21, #0x10]
L0219  mov      x5, x0
L0220  and      x2, x1, #0xffffffff
L0221  str      q0, [sp, #0x10]
L0222  str      x8, [sp, #0x20]
L0223  ldr      x4, [x22, #0x60]
L0224  add      x3, sp, #0x10
L0225  add      x6, sp, #0x340
L0226  mov      x0, x22
L0227  mov      x1, x5
L0228  mov      x5, xzr
L0229  mov      w7, wzr
L0230  bl       SkillBulletHandle::FindNearEnemyDir
L0231  ldr      q0, [sp, #0x340]
L0232  ldr      x8, [sp, #0x350]
L0233  mov      x20, x0
L0234  str      q0, [x19]
L0235  str      x8, [x19, #0x10]
L0236  b        L0467
L0237  cbz      x20, L0486
L0238  add      x8, sp, #0x2e0
L0239  mov      x0, x20
L0240  mov      x1, xzr
L0241  bl       ActorEntity::get_Position
L0242  ldr      q0, [sp, #0x2e0]
L0243  ldr      x8, [sp, #0x2f0]
L0244  ldr      x0, [x27]
L0245  str      q0, [sp, #0x300]
L0246  str      x8, [sp, #0x310]
L0247  ldr      x8, [x21, #0x10]
L0248  ldr      q0, [x21]
L0249  str      x8, [sp, #0x2f0]
L0250  str      q0, [sp, #0x2e0]
L0251  ldr      w8, [x0, #0xe0]
L0252  cbnz     w8, L0254
L0253  bl       ext_00016
L0254  ldr      x8, [sp, #0x310]
L0255  ldr      q0, [sp, #0x300]
L0256  ldr      q1, [sp, #0x2e0]
L0257  ldr      x9, [sp, #0x2f0]
L0258  str      x8, [sp, #0x220]
L0259  add      x8, sp, #0x228
L0260  add      x0, sp, #0x210
L0261  add      x1, sp, #0x1f0
L0262  str      q0, [sp, #0x210]
L0263  str      q1, [sp, #0x1f0]
L0264  str      x9, [sp, #0x200]
L0265  b        L0459
L0266  ldr      x20, [x24, #0x20]
L0267  mov      x0, x20
L0268  mov      x1, xzr
L0269  bl       ActorEntityHelper::IsDied
L0270  tst      w0, #1
L0271  csel     x20, xzr, x20, ne
L0272  mov      x0, x20
L0273  mov      x1, xzr
L0274  mov      x2, xzr
L0275  bl       ActorEntity::op_Inequality
L0276  tbz      w0, #0, L0308
L0277  cbz      x20, L0486
L0278  add      x8, sp, #0x300
L0279  mov      x0, x20
L0280  mov      x1, xzr
L0281  bl       ActorEntity::get_Position
L0282  ldr      q0, [sp, #0x300]
L0283  ldr      x8, [sp, #0x310]
L0284  ldr      x0, [x27]
L0285  str      q0, [sp, #0x360]
L0286  str      x8, [sp, #0x370]
L0287  str      q0, [sp, #0x300]
L0288  str      x8, [sp, #0x310]
L0289  ldr      x8, [x21, #0x10]
L0290  ldr      q0, [x21]
L0291  str      x8, [sp, #0x2f0]
L0292  str      q0, [sp, #0x2e0]
L0293  ldr      w8, [x0, #0xe0]
L0294  cbnz     w8, L0296
L0295  bl       ext_00016
L0296  ldr      q0, [sp, #0x300]
L0297  ldr      x8, [sp, #0x310]
L0298  ldr      q1, [sp, #0x2e0]
L0299  ldr      x9, [sp, #0x2f0]
L0300  str      q0, [sp, #0x50]
L0301  str      x8, [sp, #0x60]
L0302  str      q1, [sp, #0x30]
L0303  str      x9, [sp, #0x40]
L0304  add      x8, sp, #0x228
L0305  add      x0, sp, #0x50
L0306  add      x1, sp, #0x30
L0307  b        L0459
L0308  ldr      x0, [x22, #0x18]
L0309  cbz      x0, L0486
L0310  add      x8, sp, #0x2e0
L0311  b        L0313
L0312  mov      x0, x9
L0313  mov      x1, xzr
L0314  bl       ActorEntity::get_Forward
L0315  ldr      x8, [sp, #0x2f0]
L0316  ldr      q0, [sp, #0x2e0]
L0317  str      x8, [sp, #0x310]
L0318  str      q0, [sp, #0x300]
L0319  b        L0465
L0320  mov      x0, x22
L0321  mov      x1, xzr
L0322  bl       SkillElementHandle::get_Context
L0323  cbz      x0, L0486
L0324  ldrb     w8, [x0, #0x50]
L0325  cbz      w8, L0414
L0326  ldr      x0, [x22, #0x18]
L0327  cbz      x0, L0486
L0328  add      x8, sp, #0x2e0
L0329  mov      x1, xzr
L0330  bl       ActorEntity::get_Forward
L0331  ldr      q0, [sp, #0x2e0]
L0332  ldr      x8, [sp, #0x2f0]
L0333  str      q0, [sp, #0x300]
L0334  str      x8, [sp, #0x310]
L0335  cbz      x23, L0486
L0336  ldr      x8, [x23, #0x50]
L0337  ldr      q0, [x23, #0x40]
L0338  ldr      x0, [x27]
L0339  str      x8, [sp, #0x2f0]
L0340  str      q0, [sp, #0x2e0]
L0341  ldr      w8, [x0, #0xe0]
L0342  cbnz     w8, L0344
L0343  bl       ext_00016
L0344  ldr      x8, [sp, #0x310]
L0345  ldr      q0, [sp, #0x300]
L0346  ldr      q1, [sp, #0x2e0]
L0347  ldr      x9, [sp, #0x2f0]
L0348  str      x8, [sp, #0x1e0]
L0349  add      x8, sp, #0x2c0
L0350  add      x0, sp, #0x1d0
L0351  add      x1, sp, #0x1b0
L0352  mov      x2, xzr
L0353  str      q0, [sp, #0x1d0]
L0354  str      q1, [sp, #0x1b0]
L0355  str      x9, [sp, #0x1c0]
L0356  bl       TSVector::op_Addition
L0357  ldr      x8, [sp, #0x2d0]
L0358  ldr      q0, [sp, #0x2c0]
L0359  add      x0, sp, #0x190
L0360  add      x1, sp, #0x170
L0361  str      x8, [sp, #0x3d0]
L0362  str      q0, [sp, #0x3c0]
L0363  str      q0, [sp, #0x190]
L0364  str      x8, [sp, #0x1a0]
L0365  ldr      q0, [x21]
L0366  ldr      x8, [x21, #0x10]
L0367  str      q0, [sp, #0x170]
L0368  str      x8, [sp, #0x180]
L0369  b        L0458
L0370  ldr      x9, [x8, #0x288]
L0371  ldr      x1, [x8, #0x290]
L0372  add      x8, sp, #0x2e0
L0373  mov      x0, x25
L0374  blr      x9
L0375  ldr      q0, [sp, #0x2e0]
L0376  ldr      x8, [sp, #0x2f0]
L0377  str      q0, [sp, #0x300]
L0378  str      x8, [sp, #0x310]
L0379  cbz      x23, L0486
L0380  ldr      x8, [x23, #0x50]
L0381  ldr      q0, [x23, #0x40]
L0382  ldr      x0, [x27]
L0383  str      x8, [sp, #0x2f0]
L0384  str      q0, [sp, #0x2e0]
L0385  ldr      w8, [x0, #0xe0]
L0386  cbnz     w8, L0388
L0387  bl       ext_00016
L0388  ldr      x8, [sp, #0x310]
L0389  ldr      q0, [sp, #0x300]
L0390  ldr      q1, [sp, #0x2e0]
L0391  ldr      x9, [sp, #0x2f0]
L0392  str      x8, [sp, #0xe0]
L0393  add      x8, sp, #0x2c0
L0394  add      x0, sp, #0xd0
L0395  add      x1, sp, #0xb0
L0396  mov      x2, xzr
L0397  str      q0, [sp, #0xd0]
L0398  str      q1, [sp, #0xb0]
L0399  str      x9, [sp, #0xc0]
L0400  bl       TSVector::op_Addition
L0401  ldr      x8, [sp, #0x2d0]
L0402  ldr      q0, [sp, #0x2c0]
L0403  add      x0, sp, #0x90
L0404  add      x1, sp, #0x70
L0405  str      x8, [sp, #0x390]
L0406  str      q0, [sp, #0x380]
L0407  str      q0, [sp, #0x90]
L0408  str      x8, [sp, #0xa0]
L0409  ldr      q0, [x21]
L0410  ldr      x8, [x21, #0x10]
L0411  str      q0, [sp, #0x70]
L0412  str      x8, [sp, #0x80]
L0413  b        L0458
L0414  ldr      x8, [x25]
L0415  mov      x0, x25
L0416  ldr      x9, [x8, #0x288]
L0417  ldr      x1, [x8, #0x290]
L0418  add      x8, sp, #0x2e0
L0419  blr      x9
L0420  ldr      q0, [sp, #0x2e0]
L0421  ldr      x8, [sp, #0x2f0]
L0422  str      q0, [sp, #0x300]
L0423  str      x8, [sp, #0x310]
L0424  cbz      x23, L0486
L0425  ldr      x8, [x23, #0x50]
L0426  ldr      q0, [x23, #0x40]
L0427  ldr      x0, [x27]
L0428  str      x8, [sp, #0x2f0]
L0429  str      q0, [sp, #0x2e0]
L0430  ldr      w8, [x0, #0xe0]
L0431  cbnz     w8, L0433
L0432  bl       ext_00016
L0433  ldr      x8, [sp, #0x310]
L0434  ldr      q0, [sp, #0x300]
L0435  ldr      q1, [sp, #0x2e0]
L0436  ldr      x9, [sp, #0x2f0]
L0437  str      x8, [sp, #0x160]
L0438  add      x8, sp, #0x2c0
L0439  add      x0, sp, #0x150
L0440  add      x1, sp, #0x130
L0441  mov      x2, xzr
L0442  str      q0, [sp, #0x150]
L0443  str      q1, [sp, #0x130]
L0444  str      x9, [sp, #0x140]
L0445  bl       TSVector::op_Addition
L0446  ldr      x8, [sp, #0x2d0]
L0447  ldr      q0, [sp, #0x2c0]
L0448  add      x0, sp, #0x110
L0449  add      x1, sp, #0xf0
L0450  str      x8, [sp, #0x3b0]
L0451  str      q0, [sp, #0x3a0]
L0452  str      q0, [sp, #0x110]
L0453  str      x8, [sp, #0x120]
L0454  ldr      q0, [x21]
L0455  ldr      x8, [x21, #0x10]
L0456  str      q0, [sp, #0xf0]
L0457  str      x8, [sp, #0x100]
L0458  add      x8, sp, #0x228
L0459  mov      x2, xzr
L0460  bl       TSVector::op_Subtraction
L0461  ldr      x8, [sp, #0x238]
L0462  ldr      q0, [x26]
L0463  str      x8, [sp, #0x2d0]
L0464  str      q0, [sp, #0x2c0]
L0465  str      x8, [x19, #0x10]
L0466  str      q0, [x19]
L0467  adrp     x8, ext_00001
L0468  ldr      x8, [x8, #0x698]
L0469  ldr      x0, [x8]
L0470  ldr      w8, [x0, #0xe0]
L0471  cbnz     w8, L0473
L0472  bl       ext_00016
L0473  mov      w0, wzr
L0474  mov      x1, xzr
L0475  bl       FP::op_Implicit
L0476  str      x0, [x19, #8]
L0477  mov      x0, x20
L0478  add      sp, sp, #0x420
L0479  ldp      x19, x30, [sp, #0x50]
L0480  ldp      x21, x20, [sp, #0x40]
L0481  ldp      x23, x22, [sp, #0x30]
L0482  ldp      x25, x24, [sp, #0x20]
L0483  ldp      x27, x26, [sp, #0x10]
L0484  ldr      x28, [sp], #0x60
L0485  ret
L0486  bl       ext_00011

; 99887  SkillBulletHandle::FindNearEnemyDir(battleSide, centerPos, maxDistance, ignorActor, forward, type)
L0000  sub      sp, sp, #0x140
L0001  str      x28, [sp, #0xe0]
L0002  stp      x27, x26, [sp, #0xf0]
L0003  stp      x25, x24, [sp, #0x100]
L0004  stp      x23, x22, [sp, #0x110]
L0005  stp      x21, x20, [sp, #0x120]
L0006  stp      x19, x30, [sp, #0x130]
L0007  adrp     x27, ext_00000
L0008  ldrb     w8, [x27, #0xfaa]
L0009  mov      w21, w7
L0010  mov      x19, x6
L0011  mov      x22, x5
L0012  mov      x23, x4
L0013  mov      x20, x3
L0014  mov      x25, x2
L0015  mov      x24, x1
L0016  mov      x26, x0
L0017  tbnz     w8, #0, L0026
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x688]
L0023  bl       ext_00002
L0024  mov      w8, #1
L0025  strb     w8, [x27, #0xfaa]
L0026  mov      x0, x26
L0027  mov      x1, xzr
L0028  bl       SkillElementHandle::get_Context
L0029  cbz      x0, L0113
L0030  ldr      x0, [x0, #0x40]
L0031  ldr      x8, [x20, #0x10]
L0032  ldr      q0, [x20]
L0033  str      x8, [sp, #0xd0]
L0034  str      q0, [sp, #0xc0]
L0035  cbz      x0, L0113
L0036  ldr      q0, [sp, #0xc0]
L0037  ldr      x8, [sp, #0xd0]
L0038  and      x3, x25, #0xffffffff
L0039  add      x1, sp, #0xa0
L0040  mov      w5, #1
L0041  mov      x2, x24
L0042  mov      x4, x23
L0043  mov      x6, x22
L0044  mov      w7, w21
L0045  str      q0, [sp, #0xa0]
L0046  str      x8, [sp, #0xb0]
L0047  str      xzr, [sp]
L0048  bl       ActorEntityMgr::FindNearActorBySide
L0049  mov      x1, xzr
L0050  mov      x2, xzr
L0051  mov      x21, x0
L0052  bl       ActorEntity::op_Inequality
L0053  mov      w8, w0
L0054  mov      x0, xzr
L0055  tbz      w8, #0, L0105
L0056  cbz      x21, L0113
L0057  adrp     x23, ext_00001
L0058  adrp     x22, ext_00001
L0059  ldr      x23, [x23, #0x688]
L0060  ldr      x22, [x22, #0x698]
L0061  add      x8, sp, #0x80
L0062  mov      x0, x21
L0063  mov      x1, xzr
L0064  bl       ActorEntity::get_Position
L0065  ldr      q0, [sp, #0x80]
L0066  ldr      x8, [sp, #0x90]
L0067  ldr      x0, [x23]
L0068  str      q0, [sp, #0xc0]
L0069  str      x8, [sp, #0xd0]
L0070  ldr      x8, [x20, #0x10]
L0071  ldr      q0, [x20]
L0072  str      x8, [sp, #0x90]
L0073  str      q0, [sp, #0x80]
L0074  ldr      w8, [x0, #0xe0]
L0075  cbnz     w8, L0077
L0076  bl       ext_00016
L0077  ldr      x8, [sp, #0xd0]
L0078  ldr      q0, [sp, #0xc0]
L0079  ldr      q1, [sp, #0x80]
L0080  ldr      x9, [sp, #0x90]
L0081  str      x8, [sp, #0x40]
L0082  add      x8, sp, #0x48
L0083  add      x0, sp, #0x30
L0084  add      x1, sp, #0x10
L0085  mov      x2, xzr
L0086  str      q0, [sp, #0x30]
L0087  str      q1, [sp, #0x10]
L0088  str      x9, [sp, #0x20]
L0089  bl       TSVector::op_Subtraction
L0090  ldr      x8, [sp, #0x58]
L0091  ldur     q0, [sp, #0x48]
L0092  str      x8, [sp, #0x70]
L0093  str      q0, [sp, #0x60]
L0094  str      x8, [x19, #0x10]
L0095  str      q0, [x19]
L0096  ldr      x0, [x22]
L0097  ldr      w8, [x0, #0xe0]
L0098  cbnz     w8, L0100
L0099  bl       ext_00016
L0100  mov      w0, wzr
L0101  mov      x1, xzr
L0102  bl       FP::op_Implicit
L0103  str      x0, [x19, #8]
L0104  mov      x0, x21
L0105  ldp      x19, x30, [sp, #0x130]
L0106  ldp      x21, x20, [sp, #0x120]
L0107  ldp      x23, x22, [sp, #0x110]
L0108  ldp      x25, x24, [sp, #0x100]
L0109  ldp      x27, x26, [sp, #0xf0]
L0110  ldr      x28, [sp, #0xe0]
L0111  add      sp, sp, #0x140
L0112  ret
L0113  bl       ext_00011

; 99888  SkillBulletHandle::OnCreateBullet(bulletType, bullet)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  ldrb     w8, [x22, #0xfab]
L0005  mov      x19, x2
L0006  mov      w21, w1
L0007  mov      x20, x0
L0008  tbnz     w8, #0, L0014
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0x968]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x22, #0xfab]
L0014  cmp      w21, #1
L0015  b.ne     L0034
L0016  ldr      x0, [x20, #0x68]
L0017  cbz      x0, L0046
L0018  adrp     x9, ext_00241
L0019  ldr      x9, [x9, #0x968]
L0020  ldr      w10, [x0, #0x1c]
L0021  ldr      x8, [x0, #0x10]
L0022  ldr      x9, [x9]
L0023  add      w10, w10, #1
L0024  str      w10, [x0, #0x1c]
L0025  cbz      x8, L0046
L0026  ldrsw    x10, [x0, #0x18]
L0027  ldr      w11, [x8, #0x18]
L0028  cmp      w10, w11
L0029  b.hs     L0038
L0030  add      w9, w10, #1
L0031  add      x8, x8, x10, lsl #3
L0032  str      w9, [x0, #0x18]
L0033  str      x19, [x8, #0x20]
L0034  ldp      x19, x30, [sp, #0x20]
L0035  ldp      x21, x20, [sp, #0x10]
L0036  ldr      x22, [sp], #0x30
L0037  ret
L0038  ldr      x8, [x9, #0x20]
L0039  mov      x1, x19
L0040  ldp      x19, x30, [sp, #0x20]
L0041  ldp      x21, x20, [sp, #0x10]
L0042  ldr      x8, [x8, #0xc0]
L0043  ldr      x2, [x8, #0x70]
L0044  ldr      x22, [sp], #0x30
L0045  b        ext_00075
L0046  bl       ext_00011

; 99889  SkillBulletHandle::CreateBulletInst(playData, damageAttr, damageRate, bulletIndex, initPos, initRot, lockTargetActor)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0x260
L0007  mrs      x21, tpidr_el0
L0008  ldr      x8, [x21, #0x28]
L0009  adrp     x20, ext_00000
L0010  mov      x28, x7
L0011  mov      x22, x6
L0012  str      x8, [sp, #0x258]
L0013  ldrb     w8, [x20, #0xfac]
L0014  mov      x23, x5
L0015  mov      w27, w4
L0016  mov      x24, x3
L0017  mov      x25, x2
L0018  mov      x26, x1
L0019  mov      x19, x0
L0020  add      x29, sp, #0x1f8
L0021  tbnz     w8, #0, L0036
L0022  adrp     x0, ext_00241
L0023  ldr      x0, [x0, #0xf00]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00001
L0026  ldr      x0, [x0, #0x698]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00241
L0029  ldr      x0, [x0, #0xf08]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00241
L0032  ldr      x0, [x0, #0xed0]
L0033  bl       ext_00002
L0034  mov      w8, #1
L0035  strb     w8, [x20, #0xfac]
L0036  movi     v0.2d, #0000000000000000
L0037  str      xzr, [sp, #0x208]
L0038  stp      xzr, xzr, [sp, #0x1f8]
L0039  str      xzr, [sp, #0x1f0]
L0040  str      xzr, [sp, #0x1b0]
L0041  stur     xzr, [x29, #0x4f]
L0042  str      xzr, [sp, #0x240]
L0043  str      xzr, [sp, #0x238]
L0044  str      xzr, [sp, #0x230]
L0045  str      xzr, [sp, #0x218]
L0046  str      xzr, [sp, #0x210]
L0047  stp      q0, q0, [sp, #0x1d0]
L0048  str      q0, [sp, #0x1c0]
L0049  stp      q0, q0, [sp, #0x180]
L0050  str      q0, [sp, #0x1a0]
L0051  stur     xzr, [x29, #0x27]
L0052  ldr      x8, [x19, #0x40]
L0053  cbz      x8, L0186
L0054  str      x28, [sp, #8]
L0055  str      w27, [sp, #0x14]
L0056  cbz      x26, L0186
L0057  ldr      x28, [x8, #0x60]
L0058  add      x1, sp, #0x1f8
L0059  mov      x0, x26
L0060  bl       SkillPlayData::TryGetDestPosition
L0061  mov      w27, w0
L0062  mov      x0, x19
L0063  mov      x1, xzr
L0064  bl       SkillElementHandle::get_Context
L0065  cbz      x0, L0186
L0066  ldr      x0, [x0, #0x70]
L0067  str      x21, [sp, #0x18]
L0068  cbz      x0, L0186
L0069  ldr      w5, [x26, #0x10]
L0070  ldr      w2, [x19, #0x20]
L0071  ldr      x1, [x19, #0x18]
L0072  adrp     x21, ext_00241
L0073  ldr      x21, [x21, #0xf00]
L0074  add      x8, sp, #0xf0
L0075  mov      x3, x25
L0076  mov      x4, x24
L0077  mov      x6, xzr
L0078  add      x20, sp, #0xf0
L0079  and      w26, w27, #1
L0080  bl       BulletMgr::CreateBaseParam
L0081  ldp      q1, q0, [sp, #0xf0]
L0082  ldr      q2, [sp, #0x110]
L0083  ldr      x8, [sp, #0x120]
L0084  mov      x1, xzr
L0085  stp      q1, q0, [sp, #0x1c0]
L0086  str      q2, [sp, #0x1e0]
L0087  str      x8, [sp, #0x1f0]
L0088  ldr      x0, [x19, #0x40]
L0089  add      x8, sp, #0xf0
L0090  mov      x2, xzr
L0091  bl       CreatFlyBulletParam::CreateParam
L0092  ldur     q0, [x20, #0x39]
L0093  ldr      x8, [sp, #0xf0]
L0094  ldur     q1, [x20, #0x48]
L0095  ldr      x9, [sp, #0x208]
L0096  str      q0, [sp, #0x230]
L0097  ldur     q0, [x20, #0x79]
L0098  str      x8, [sp, #0x180]
L0099  ldr      x8, [sp, #0x178]
L0100  stur     q1, [x29, #0x47]
L0101  str      q0, [sp, #0x210]
L0102  ldr      q1, [x29]
L0103  stur     x8, [x29, #0x27]
L0104  ldr      x8, [x23, #0x10]
L0105  ldr      q0, [x23]
L0106  ldr      x0, [x21]
L0107  ldr      x24, [sp, #0x150]
L0108  str      x8, [sp, #0x198]
L0109  stur     q0, [x20, #0x98]
L0110  ldr      q0, [x22]
L0111  ldr      x8, [x22, #0x10]
L0112  stur     q1, [x29, #0x3f]
L0113  ldr      q1, [sp, #0x1c0]
L0114  stur     x9, [x29, #0x4f]
L0115  str      x8, [sp, #0x1b0]
L0116  str      q0, [sp, #0x1a0]
L0117  ldr      x20, [x19, #0x58]
L0118  str      q1, [sp, #0xb0]
L0119  ldp      q1, q0, [sp, #0x1d0]
L0120  ldr      x8, [sp, #0x1f0]
L0121  ldr      x25, [sp, #0x160]
L0122  stp      q1, q0, [sp, #0xc0]
L0123  str      x8, [sp, #0xe0]
L0124  bl       ext_00004
L0125  adrp     x8, ext_00241
L0126  ldr      x8, [x8, #0xf08]
L0127  mov      x1, x19
L0128  mov      x3, xzr
L0129  mov      x22, x0
L0130  ldr      x2, [x8]
L0131  bl       CreateBulletCallBack::.ctor
L0132  ldp      q1, q0, [sp, #0x180]
L0133  ldr      x9, [sp, #8]
L0134  ldr      q2, [sp, #0x1a0]
L0135  ldr      x8, [sp, #0x1b0]
L0136  stp      q1, q0, [sp, #0x20]
L0137  ldr      q0, [sp, #0x230]
L0138  ldur     x10, [x29, #0x27]
L0139  ldr      w3, [sp, #0x14]
L0140  stp      x9, x24, [sp, #0x78]
L0141  stur     q0, [sp, #0x59]
L0142  ldur     q0, [x29, #0x47]
L0143  mov      w9, #1
L0144  add      x0, sp, #0xb0
L0145  add      x1, sp, #0x20
L0146  stur     q0, [sp, #0x68]
L0147  ldr      q0, [sp, #0x210]
L0148  mov      x2, x22
L0149  str      q2, [sp, #0x40]
L0150  strb     w26, [sp, #0x58]
L0151  stp      x20, x25, [sp, #0x88]
L0152  strb     w9, [sp, #0x98]
L0153  str      x8, [sp, #0x50]
L0154  stur     q0, [sp, #0x99]
L0155  str      x10, [sp, #0xa8]
L0156  bl       SkillBulletHandle::CreateBullet
L0157  cbz      x28, L0186
L0158  adrp     x8, ext_00001
L0159  ldr      x8, [x8, #0x698]
L0160  mov      w20, w0
L0161  ldr      x21, [x19, #0x58]
L0162  ldr      x22, [x28, #0xe0]
L0163  ldr      x0, [x8]
L0164  ldr      w8, [x0, #0xe0]
L0165  cbnz     w8, L0167
L0166  bl       ext_00016
L0167  mov      x0, x21
L0168  mov      x1, x22
L0169  mov      x2, xzr
L0170  bl       FP::op_Multiply
L0171  ldr      x8, [sp, #0x18]
L0172  str      x0, [x19, #0x58]
L0173  ldr      x8, [x8, #0x28]
L0174  ldr      x9, [sp, #0x258]
L0175  cmp      x8, x9
L0176  b.ne     L0187
L0177  mov      w0, w20
L0178  add      sp, sp, #0x260
L0179  ldp      x29, x30, [sp, #0x50]
L0180  ldp      x20, x19, [sp, #0x40]
L0181  ldp      x22, x21, [sp, #0x30]
L0182  ldp      x24, x23, [sp, #0x20]
L0183  ldp      x26, x25, [sp, #0x10]
L0184  ldp      x28, x27, [sp], #0x60
L0185  ret
L0186  bl       ext_00011
L0187  bl       ext_00158

; 99890  SkillBulletHandle::CreateBullet(baseParam, flyParam, callback, currBulletIndex)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  sub      sp, sp, #0xa20
L0007  adrp     x19, ext_00000
L0008  ldrb     w8, [x19, #0xfad]
L0009  mov      w26, w3
L0010  mov      x20, x1
L0011  mov      x21, x0
L0012  str      x2, [sp, #0x78]
L0013  tbnz     w8, #0, L0028
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xaa0]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x488]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00001
L0024  ldr      x0, [x0, #0x688]
L0025  bl       ext_00002
L0026  mov      w8, #1
L0027  strb     w8, [x19, #0xfad]
L0028  movi     v0.2d, #0000000000000000
L0029  str      xzr, [sp, #0xa10]
L0030  str      xzr, [sp, #0xa08]
L0031  str      xzr, [sp, #0xa00]
L0032  str      xzr, [sp, #0x9f0]
L0033  str      xzr, [sp, #0x9e8]
L0034  str      xzr, [sp, #0x9e0]
L0035  str      xzr, [sp, #0x9d8]
L0036  str      xzr, [sp, #0x9d0]
L0037  str      xzr, [sp, #0x9c8]
L0038  str      xzr, [sp, #0x9c0]
L0039  str      xzr, [sp, #0x9b8]
L0040  str      xzr, [sp, #0x9b0]
L0041  str      xzr, [sp, #0x9a8]
L0042  str      xzr, [sp, #0x9a0]
L0043  str      xzr, [sp, #0x998]
L0044  str      xzr, [sp, #0x990]
L0045  str      xzr, [sp, #0x988]
L0046  str      xzr, [sp, #0x980]
L0047  str      xzr, [sp, #0x950]
L0048  str      xzr, [sp, #0x948]
L0049  str      xzr, [sp, #0x940]
L0050  str      xzr, [sp, #0x930]
L0051  str      xzr, [sp, #0x928]
L0052  str      xzr, [sp, #0x920]
L0053  str      xzr, [sp, #0x918]
L0054  str      xzr, [sp, #0x910]
L0055  str      q0, [sp, #0x970]
L0056  str      q0, [sp, #0x960]
L0057  str      xzr, [sp, #0x908]
L0058  ldr      x27, [x20]
L0059  cbz      x27, L1118
L0060  ldr      x19, [x27, #0x60]
L0061  cbz      x19, L1118
L0062  ldr      x29, [x19, #0xe8]
L0063  cbz      x29, L1118
L0064  adrp     x25, ext_00001
L0065  ldr      x24, [x21]
L0066  ldr      x23, [x19, #0xc8]
L0067  ldr      x22, [x29, #0x80]
L0068  ldr      x25, [x25, #0x688]
L0069  add      x0, sp, #0x870
L0070  mov      w2, #0x90
L0071  mov      x1, x20
L0072  add      x28, sp, #0x870
L0073  bl       ext_00159
L0074  ldur     q0, [x28, #8]
L0075  ldr      x8, [sp, #0x888]
L0076  add      x0, sp, #0x838
L0077  mov      x1, xzr
L0078  str      q0, [sp, #0xa00]
L0079  str      x8, [sp, #0xa10]
L0080  ldp      x9, x8, [x20, #0x20]
L0081  ldr      x10, [x20, #0x30]
L0082  str      x8, [sp, #0x840]
L0083  add      x8, sp, #0x850
L0084  stp      x10, x9, [sp, #0x68]
L0085  str      x9, [sp, #0x838]
L0086  str      x10, [sp, #0x848]
L0087  bl       TSQuaternionUtil::LookRotation
L0088  ldr      w8, [x29, #0x14]
L0089  cmp      w8, #1
L0090  b.ne     L0100
L0091  ldr      x0, [x25]
L0092  ldr      w8, [x0, #0xe0]
L0093  cbnz     w8, L0096
L0094  bl       ext_00016
L0095  ldr      x0, [x25]
L0096  ldr      x8, [x0, #0xb8]
L0097  ldr      x9, [x8, #0xc8]
L0098  ldr      x8, [x8, #0xd8]
L0099  stp      x8, x9, [sp, #0x68]
L0100  adrp     x8, ext_00001
L0101  ldr      x8, [x8, #0x698]
L0102  ldr      x0, [x8]
L0103  ldr      w8, [x0, #0xe0]
L0104  cbnz     w8, L0106
L0105  bl       ext_00016
L0106  mov      w0, wzr
L0107  mov      x1, xzr
L0108  bl       FP::op_Implicit
L0109  ldr      x8, [sp, #0x70]
L0110  str      x0, [sp, #0x60]
L0111  str      x0, [sp, #0x828]
L0112  add      x0, sp, #0x820
L0113  str      x8, [sp, #0x820]
L0114  ldr      x8, [sp, #0x68]
L0115  mov      x1, xzr
L0116  str      x8, [sp, #0x830]
L0117  bl       TSQuaternionUtil::DirToYAxisDegree
L0118  ldr      x8, [x20, #0x60]
L0119  ldrb     w28, [x29, #0x70]
L0120  mov      x25, x0
L0121  str      x8, [sp, #0x58]
L0122  ldrb     w8, [x29, #0x18]
L0123  cbz      w8, L0136
L0124  cbz      x24, L1118
L0125  mov      x0, x24
L0126  mov      x1, xzr
L0127  bl       BattleSystem::get_Context
L0128  cbz      x0, L1118
L0129  ldr      x1, [x21, #8]
L0130  mov      x2, xzr
L0131  bl       BattleContext::NeedMirrorByActorSide
L0132  tst      w0, #1
L0133  mov      w8, #-1
L0134  cneg     w8, w8, eq
L0135  b        L0138
L0136  cbz      x24, L1118
L0137  mov      w8, #1
L0138  mov      x0, x24
L0139  mov      x1, xzr
L0140  str      w8, [sp, #0x50]
L0141  bl       BattleSystem::get_Context
L0142  cbz      x0, L1118
L0143  ldr      w8, [x29, #0x10]
L0144  cmp      w8, #3
L0145  b.hi     L0817
L0146  adrp     x9, ext_00114
L0147  str      w28, [sp, #0xc]
L0148  add      x9, x9, #0xd2e
L0149  adrp     x28, ext_00001
L0150  ldr      x12, [x0, #0x30]
L0151  adr      x10, L0156
L0152  ldrh     w11, [x9, x8, lsl #1]
L0153  add      x10, x10, x11, lsl #2
L0154  ldr      x28, [x28, #0xaa0]
L0155  br       x10
L0156  str      x12, [sp, #0x28]
L0157  adrp     x8, ext_00001
L0158  ldr      x8, [x8, #0x698]
L0159  ldp      x19, x24, [x29, #0x60]
L0160  ldr      x0, [x8]
L0161  ldr      w8, [x0, #0xe0]
L0162  cbnz     w8, L0164
L0163  bl       ext_00016
L0164  mov      x0, x24
L0165  mov      x1, x19
L0166  mov      x2, xzr
L0167  stp      x24, x19, [sp, #0x18]
L0168  bl       FP::op_Subtraction
L0169  ldr      x8, [x28]
L0170  mov      x24, x0
L0171  ldr      w9, [x8, #0xe0]
L0172  cbnz     w9, L0175
L0173  mov      x0, x8
L0174  bl       ext_00016
L0175  mov      x0, x24
L0176  mov      x1, xzr
L0177  bl       TSMath::Abs
L0178  adrp     x8, ext_00001
L0179  ldr      x8, [x8, #0x698]
L0180  mov      x2, xzr
L0181  ldr      x8, [x8]
L0182  ldr      x8, [x8, #0xb8]
L0183  ldr      x1, [x8, #0x50]
L0184  bl       FP::op_GreaterThan
L0185  ldr      w24, [x29, #0x58]
L0186  ldr      w19, [x29, #0x48]
L0187  ldr      x27, [x29, #0x50]
L0188  str      w0, [sp, #0x48]
L0189  mov      w0, #-1
L0190  mov      x1, xzr
L0191  bl       FP::op_Implicit
L0192  mov      x1, x0
L0193  mov      x0, x27
L0194  mov      x2, xzr
L0195  str      x27, [sp, #0x50]
L0196  bl       FP::op_Multiply
L0197  mov      x27, x0
L0198  sub      w0, w19, #1
L0199  mov      x1, xzr
L0200  bl       FP::op_Implicit
L0201  mov      x1, x0
L0202  mov      x0, x27
L0203  mov      x2, xzr
L0204  bl       FP::op_Multiply
L0205  mov      x27, x0
L0206  mov      w0, #2
L0207  mov      x1, xzr
L0208  bl       FP::op_Implicit
L0209  mov      x1, x0
L0210  mov      x0, x27
L0211  mov      x2, xzr
L0212  bl       FP::op_Division
L0213  str      x0, [sp, #0x40]
L0214  sub      w0, w24, #1
L0215  mov      x1, xzr
L0216  str      w24, [sp, #0x58]
L0217  bl       FP::op_Implicit
L0218  mov      x1, xzr
L0219  bl       FP::op_UnaryNegation
L0220  mov      x27, x0
L0221  mov      w0, #2
L0222  mov      x1, xzr
L0223  bl       FP::op_Implicit
L0224  mov      x1, x0
L0225  mov      x0, x27
L0226  mov      x2, xzr
L0227  bl       FP::op_Division
L0228  mov      x1, x23
L0229  mov      x2, xzr
L0230  bl       FP::op_Multiply
L0231  ldr      w8, [sp, #0xc]
L0232  str      x0, [sp, #0x10]
L0233  cmp      w8, #0
L0234  csinc    w8, w19, w26, eq
L0235  cmp      w8, w19
L0236  csel     w8, w19, w8, gt
L0237  cmp      w8, w26
L0238  sub      w0, w19, w8
L0239  str      w8, [sp, #0x38]
L0240  b.le     L1110
L0241  add      x8, x20, #0x20
L0242  str      w0, [sp, #0xc]
L0243  str      x8, [sp, #0x30]
L0244  adrp     x29, ext_00001
L0245  ldr      x29, [x29, #0x698]
L0246  add      x24, x20, #8
L0247  ldr      w8, [sp, #0x48]
L0248  tbz      w8, #0, L0255
L0249  ldr      x0, [sp, #0x28]
L0250  cbz      x0, L1118
L0251  ldp      x2, x1, [sp, #0x18]
L0252  mov      x3, xzr
L0253  bl       TSRandom::Next
L0254  b        L0262
L0255  ldr      x0, [x29]
L0256  ldr      w8, [x0, #0xe0]
L0257  cbnz     w8, L0259
L0258  bl       ext_00016
L0259  mov      w0, wzr
L0260  mov      x1, xzr
L0261  bl       FP::op_Implicit
L0262  mov      x27, x0
L0263  ldr      x0, [x29]
L0264  ldr      w8, [x0, #0xe0]
L0265  cbnz     w8, L0267
L0266  bl       ext_00016
L0267  mov      w0, w26
L0268  mov      x1, xzr
L0269  bl       FP::op_Implicit
L0270  mov      x1, x0
L0271  ldr      x0, [sp, #0x50]
L0272  mov      x2, xzr
L0273  bl       FP::op_Multiply
L0274  mov      x1, x0
L0275  ldr      x0, [sp, #0x40]
L0276  mov      x2, xzr
L0277  bl       FP::op_Addition
L0278  mov      x1, x27
L0279  mov      x2, xzr
L0280  bl       FP::op_Addition
L0281  ldr      x8, [sp, #0x70]
L0282  mov      x28, x0
L0283  add      x0, sp, #0x808
L0284  mov      x1, x28
L0285  str      x8, [sp, #0x808]
L0286  ldr      x8, [sp, #0x68]
L0287  mov      x2, xzr
L0288  str      x8, [sp, #0x818]
L0289  ldr      x8, [sp, #0x60]
L0290  str      x8, [sp, #0x810]
L0291  add      x8, sp, #0x870
L0292  bl       TSQuaternionUtil::RotateYAxis
L0293  ldr      w9, [sp, #0x58]
L0294  ldr      x8, [sp, #0x880]
L0295  ldr      q0, [sp, #0x870]
L0296  cmp      w9, #1
L0297  ldr      x9, [sp, #0x30]
L0298  str      x8, [sp, #0x9f0]
L0299  str      q0, [sp, #0x9e0]
L0300  str      x8, [x9, #0x10]
L0301  str      q0, [x9]
L0302  b.gt     L0314
L0303  ldr      x0, [x29]
L0304  ldr      w8, [x0, #0xe0]
L0305  cbnz     w8, L0308
L0306  bl       ext_00016
L0307  ldr      x0, [x29]
L0308  ldr      x8, [x0, #0xb8]
L0309  mov      x0, x22
L0310  mov      x2, xzr
L0311  ldr      x1, [x8, #0x58]
L0312  bl       FP::op_GreaterThan
L0313  tbz      w0, #0, L0402
L0314  ldr      w8, [sp, #0x58]
L0315  cmp      w8, #1
L0316  b.lt     L0417
L0317  ldr      w19, [sp, #0x58]
L0318  ldr      x27, [sp, #0x10]
L0319  ldr      x0, [x29]
L0320  ldr      w8, [x0, #0xe0]
L0321  cbnz     w8, L0323
L0322  bl       ext_00016
L0323  mov      w0, wzr
L0324  mov      x1, xzr
L0325  bl       FP::op_Implicit
L0326  adrp     x8, ext_00001
L0327  ldr      x8, [x8, #0x688]
L0328  mov      x29, x0
L0329  ldr      x8, [x8]
L0330  ldr      w9, [x8, #0xe0]
L0331  cbnz     w9, L0334
L0332  mov      x0, x8
L0333  bl       ext_00016
L0334  add      x0, sp, #0x9c8
L0335  mov      x1, x27
L0336  mov      x2, x29
L0337  mov      x3, x22
L0338  mov      x4, xzr
L0339  bl       TSVector::.ctor
L0340  add      x8, sp, #0x998
L0341  ldr      q0, [x8, #0x30]
L0342  ldr      x8, [sp, #0x9d8]
L0343  mov      x0, x28
L0344  mov      x1, x25
L0345  mov      x2, xzr
L0346  str      q0, [sp, #0x870]
L0347  str      x8, [sp, #0x880]
L0348  bl       FP::op_Addition
L0349  ldr      x8, [sp, #0x880]
L0350  ldr      q0, [sp, #0x870]
L0351  mov      x1, x0
L0352  add      x0, sp, #0x7f0
L0353  str      x8, [sp, #0x800]
L0354  add      x8, sp, #0x850
L0355  mov      x2, xzr
L0356  str      q0, [sp, #0x7f0]
L0357  bl       TSQuaternionUtil::RotateYAxis
L0358  ldr      x8, [sp, #0x860]
L0359  ldr      q0, [sp, #0x850]
L0360  ldr      q1, [sp, #0xa00]
L0361  ldr      x9, [sp, #0xa10]
L0362  str      x8, [sp, #0x7c0]
L0363  add      x8, sp, #0x850
L0364  add      x0, sp, #0x7d0
L0365  add      x1, sp, #0x7b0
L0366  mov      x2, xzr
L0367  str      q0, [sp, #0x7b0]
L0368  str      q1, [sp, #0x7d0]
L0369  str      x9, [sp, #0x7e0]
L0370  bl       TSVector::op_Addition
L0371  ldr      x8, [sp, #0x860]
L0372  ldr      q0, [sp, #0x850]
L0373  add      x0, sp, #0x6e0
L0374  mov      w2, #0x90
L0375  str      x8, [sp, #0x9c0]
L0376  str      q0, [sp, #0x9b0]
L0377  str      x8, [x24, #0x10]
L0378  str      q0, [x24]
L0379  ldr      x8, [x21, #0x30]
L0380  ldp      q1, q0, [x21, #0x10]
L0381  ldr      q2, [x21]
L0382  mov      x1, x20
L0383  str      x8, [sp, #0x7a0]
L0384  str      q0, [sp, #0x790]
L0385  str      q1, [sp, #0x780]
L0386  str      q2, [sp, #0x770]
L0387  bl       ext_00159
L0388  ldr      x2, [sp, #0x78]
L0389  add      x0, sp, #0x770
L0390  add      x1, sp, #0x6e0
L0391  bl       SkillBulletHandle::CreateBulletByType
L0392  mov      x0, x27
L0393  mov      x1, x23
L0394  mov      x2, xzr
L0395  bl       FP::op_Addition
L0396  adrp     x29, ext_00001
L0397  ldr      x29, [x29, #0x698]
L0398  subs     w19, w19, #1
L0399  mov      x27, x0
L0400  b.ne     L0319
L0401  b        L0417
L0402  ldr      x8, [x21, #0x30]
L0403  ldp      q1, q0, [x21, #0x10]
L0404  ldr      q2, [x21]
L0405  add      x0, sp, #0x610
L0406  mov      w2, #0x90
L0407  mov      x1, x20
L0408  str      x8, [sp, #0x6d0]
L0409  str      q0, [sp, #0x6c0]
L0410  str      q1, [sp, #0x6b0]
L0411  str      q2, [sp, #0x6a0]
L0412  bl       ext_00159
L0413  ldr      x2, [sp, #0x78]
L0414  add      x0, sp, #0x6a0
L0415  add      x1, sp, #0x610
L0416  bl       SkillBulletHandle::CreateBulletByType
L0417  ldr      w8, [sp, #0x38]
L0418  add      w26, w26, #1
L0419  cmp      w26, w8
L0420  b.lt     L0247
L0421  b        L1109
L0422  ldr      x19, [x29, #0x30]
L0423  ldr      x8, [x29, #0x20]
L0424  str      x12, [sp, #0x28]
L0425  str      x8, [sp, #0x48]
L0426  cbz      x19, L0819
L0427  ldrsw    x8, [x19, #0x18]
L0428  str      x8, [sp, #0x38]
L0429  b        L0820
L0430  ldr      x8, [x19, #0xe8]
L0431  cbz      x8, L1118
L0432  adrp     x9, ext_00001
L0433  ldr      x9, [x9, #0x698]
L0434  adrp     x23, ext_00001
L0435  ldr      w29, [x8, #0x74]
L0436  ldr      x19, [x8, #0x78]
L0437  ldr      x0, [x9]
L0438  ldr      w9, [x0, #0xe0]
L0439  ldr      x23, [x23, #0x688]
L0440  cbnz     w9, L0442
L0441  bl       ext_00016
L0442  subs     w0, w29, #1
L0443  mov      x1, xzr
L0444  bl       FP::op_Implicit
L0445  mov      x1, xzr
L0446  bl       FP::op_UnaryNegation
L0447  mov      x24, x0
L0448  mov      w0, #2
L0449  mov      x1, xzr
L0450  bl       FP::op_Implicit
L0451  mov      x1, x0
L0452  mov      x0, x24
L0453  mov      x2, xzr
L0454  bl       FP::op_Division
L0455  mov      x1, x19
L0456  mov      x2, xzr
L0457  bl       FP::op_Multiply
L0458  cmp      w29, #1
L0459  b.lt     L0817
L0460  mov      x25, x0
L0461  add      x8, x20, #0x20
L0462  add      x28, x20, #8
L0463  str      x8, [sp, #0x70]
L0464  ldr      x0, [x23]
L0465  mov      x24, x19
L0466  ldr      w8, [x0, #0xe0]
L0467  cbnz     w8, L0469
L0468  bl       ext_00016
L0469  ldr      x0, [sp, #0x70]
L0470  add      x8, sp, #0x870
L0471  mov      x1, xzr
L0472  bl       TSVector::get_normalized
L0473  ldr      x8, [x23]
L0474  ldr      x26, [sp, #0x870]
L0475  ldr      x27, [sp, #0x880]
L0476  ldr      x19, [sp, #0x878]
L0477  ldr      x8, [x8, #0xb8]
L0478  add      x0, sp, #0x2e8
L0479  add      x1, sp, #0x2d0
L0480  mov      x2, xzr
L0481  ldr      x9, [x8, #0xd8]
L0482  ldur     q0, [x8, #0xc8]
L0483  str      x26, [sp, #0x2e8]
L0484  str      x27, [sp, #0x2f8]
L0485  str      x9, [sp, #0x2e0]
L0486  str      q0, [sp, #0x2d0]
L0487  str      x19, [sp, #0x2f0]
L0488  bl       TSVector::op_Equality
L0489  tbnz     w0, #0, L0525
L0490  ldr      x0, [x23]
L0491  ldr      w8, [x0, #0xe0]
L0492  cbnz     w8, L0495
L0493  bl       ext_00016
L0494  ldr      x0, [x23]
L0495  ldr      x8, [x0, #0xb8]
L0496  add      x0, sp, #0x2b8
L0497  add      x1, sp, #0x2a0
L0498  mov      x2, xzr
L0499  ldr      x9, [x8, #0xc0]
L0500  ldr      q0, [x8, #0xb0]
L0501  str      x26, [sp, #0x2b8]
L0502  str      x27, [sp, #0x2c8]
L0503  str      x9, [sp, #0x2b0]
L0504  str      q0, [sp, #0x2a0]
L0505  str      x19, [sp, #0x2c0]
L0506  bl       TSVector::op_Equality
L0507  tbnz     w0, #0, L0525
L0508  adrp     x23, ext_00001
L0509  ldr      x23, [x23, #0x698]
L0510  ldr      x0, [x23]
L0511  ldr      w8, [x0, #0xe0]
L0512  cbnz     w8, L0514
L0513  bl       ext_00016
L0514  mov      x0, x26
L0515  mov      x1, xzr
L0516  bl       FP::Abs
L0517  ldr      x8, [x23]
L0518  mov      x2, xzr
L0519  ldr      x8, [x8, #0xb8]
L0520  ldr      x1, [x8, #0x58]
L0521  bl       FP::op_LessThanOrEqual
L0522  adrp     x23, ext_00001
L0523  ldr      x23, [x23, #0x688]
L0524  tbz      w0, #0, L0601
L0525  adrp     x9, ext_00001
L0526  ldr      q0, [sp, #0xa00]
L0527  ldr      x8, [sp, #0xa10]
L0528  ldr      x9, [x9, #0x698]
L0529  str      q0, [sp, #0x870]
L0530  str      x8, [sp, #0x880]
L0531  ldr      x0, [x9]
L0532  ldr      w8, [x0, #0xe0]
L0533  cbnz     w8, L0535
L0534  bl       ext_00016
L0535  mov      w0, wzr
L0536  mov      x1, xzr
L0537  bl       FP::op_Implicit
L0538  mov      x2, x0
L0539  add      x0, sp, #0x850
L0540  mov      x1, x25
L0541  mov      x3, x22
L0542  mov      x4, xzr
L0543  str      xzr, [sp, #0x860]
L0544  str      xzr, [sp, #0x858]
L0545  str      xzr, [sp, #0x850]
L0546  bl       TSVector::.ctor
L0547  ldr      x0, [x23]
L0548  mov      x19, x24
L0549  ldr      w8, [x0, #0xe0]
L0550  cbnz     w8, L0552
L0551  bl       ext_00016
L0552  ldr      x8, [sp, #0x880]
L0553  ldr      q0, [sp, #0x870]
L0554  ldr      q1, [sp, #0x850]
L0555  ldr      x9, [sp, #0x860]
L0556  str      x8, [sp, #0x280]
L0557  add      x8, sp, #0x288
L0558  add      x0, sp, #0x270
L0559  add      x1, sp, #0x250
L0560  str      q0, [sp, #0x270]
L0561  str      q1, [sp, #0x250]
L0562  str      x9, [sp, #0x260]
L0563  mov      x2, xzr
L0564  bl       TSVector::op_Addition
L0565  add      x8, sp, #0x288
L0566  ldr      q0, [x8]
L0567  ldr      x8, [sp, #0x298]
L0568  str      q0, [sp, #0x920]
L0569  ldr      q0, [sp, #0x920]
L0570  str      x8, [sp, #0x930]
L0571  str      x8, [x28, #0x10]
L0572  add      x0, sp, #0x80
L0573  str      q0, [x28]
L0574  ldr      x8, [x21, #0x30]
L0575  ldp      q1, q0, [x21, #0x10]
L0576  ldr      q2, [x21]
L0577  mov      w2, #0x90
L0578  mov      x1, x20
L0579  str      x8, [sp, #0x140]
L0580  stp      q1, q0, [sp, #0x120]
L0581  str      q2, [sp, #0x110]
L0582  bl       ext_00159
L0583  ldr      x2, [sp, #0x78]
L0584  add      x0, sp, #0x110
L0585  add      x1, sp, #0x80
L0586  bl       SkillBulletHandle::CreateBulletByType
L0587  adrp     x8, ext_00001
L0588  ldr      x8, [x8, #0x698]
L0589  ldr      x0, [x8]
L0590  ldr      w8, [x0, #0xe0]
L0591  cbnz     w8, L0593
L0592  bl       ext_00016
L0593  mov      x0, x25
L0594  mov      x1, x19
L0595  mov      x2, xzr
L0596  bl       FP::op_Addition
L0597  subs     w29, w29, #1
L0598  mov      x25, x0
L0599  b.ne     L0464
L0600  b        L0817
L0601  ldr      x0, [x23]
L0602  ldr      w8, [x0, #0xe0]
L0603  cbnz     w8, L0606
L0604  bl       ext_00016
L0605  ldr      x0, [x23]
L0606  ldr      x8, [x0, #0xb8]
L0607  add      x0, sp, #0x238
L0608  add      x1, sp, #0x220
L0609  mov      x2, xzr
L0610  ldr      x9, [x8, #0x60]
L0611  ldr      q0, [x8, #0x50]
L0612  str      x26, [sp, #0x238]
L0613  str      x27, [sp, #0x248]
L0614  str      x9, [sp, #0x230]
L0615  str      q0, [sp, #0x220]
L0616  str      x19, [sp, #0x240]
L0617  bl       TSVector::op_Equality
L0618  tbnz     w0, #0, L0652
L0619  ldr      x0, [x23]
L0620  ldr      w8, [x0, #0xe0]
L0621  cbnz     w8, L0624
L0622  bl       ext_00016
L0623  ldr      x0, [x23]
L0624  ldr      x8, [x0, #0xb8]
L0625  add      x0, sp, #0x208
L0626  add      x1, sp, #0x1f0
L0627  mov      x2, xzr
L0628  ldr      x9, [x8, #0x78]
L0629  ldur     q0, [x8, #0x68]
L0630  str      x26, [sp, #0x208]
L0631  str      x27, [sp, #0x218]
L0632  str      x9, [sp, #0x200]
L0633  str      q0, [sp, #0x1f0]
L0634  str      x19, [sp, #0x210]
L0635  bl       TSVector::op_Equality
L0636  tbnz     w0, #0, L0652
L0637  adrp     x19, ext_00001
L0638  ldr      x19, [x19, #0x698]
L0639  ldr      x0, [x19]
L0640  ldr      w8, [x0, #0xe0]
L0641  cbnz     w8, L0643
L0642  bl       ext_00016
L0643  mov      x0, x27
L0644  mov      x1, xzr
L0645  bl       FP::Abs
L0646  ldr      x8, [x19]
L0647  mov      x2, xzr
L0648  ldr      x8, [x8, #0xb8]
L0649  ldr      x1, [x8, #0x58]
L0650  bl       FP::op_LessThanOrEqual
L0651  tbz      w0, #0, L0700
L0652  adrp     x9, ext_00001
L0653  ldr      q0, [sp, #0xa00]
L0654  ldr      x8, [sp, #0xa10]
L0655  ldr      x9, [x9, #0x698]
L0656  str      q0, [sp, #0x870]
L0657  str      x8, [sp, #0x880]
L0658  ldr      x0, [x9]
L0659  ldr      w8, [x0, #0xe0]
L0660  cbnz     w8, L0662
L0661  bl       ext_00016
L0662  mov      w0, wzr
L0663  mov      x1, xzr
L0664  bl       FP::op_Implicit
L0665  mov      x26, x0
L0666  mov      w0, wzr
L0667  mov      x1, xzr
L0668  bl       FP::op_Implicit
L0669  mov      x27, x0
L0670  mov      x0, x25
L0671  mov      x1, x22
L0672  mov      x2, xzr
L0673  bl       FP::op_Addition
L0674  mov      x3, x0
L0675  add      x0, sp, #0x850
L0676  mov      x1, x26
L0677  mov      x2, x27
L0678  mov      x4, xzr
L0679  str      xzr, [sp, #0x860]
L0680  str      xzr, [sp, #0x858]
L0681  str      xzr, [sp, #0x850]
L0682  bl       TSVector::.ctor
L0683  ldr      x0, [x23]
L0684  mov      x19, x24
L0685  ldr      w8, [x0, #0xe0]
L0686  cbnz     w8, L0688
L0687  bl       ext_00016
L0688  ldr      q0, [sp, #0x870]
L0689  ldr      x8, [sp, #0x880]
L0690  ldr      q1, [sp, #0x850]
L0691  ldr      x9, [sp, #0x860]
L0692  str      q0, [sp, #0x1d0]
L0693  str      x8, [sp, #0x1e0]
L0694  str      q1, [sp, #0x1b0]
L0695  str      x9, [sp, #0x1c0]
L0696  add      x8, sp, #0x288
L0697  add      x0, sp, #0x1d0
L0698  add      x1, sp, #0x1b0
L0699  b        L0563
L0700  adrp     x8, ext_00001
L0701  ldr      x8, [x8, #0x698]
L0702  ldr      x0, [x8]
L0703  ldr      w8, [x0, #0xe0]
L0704  cbnz     w8, L0706
L0705  bl       ext_00016
L0706  mov      w0, wzr
L0707  mov      x1, xzr
L0708  bl       FP::op_Implicit
L0709  str      x0, [sp, #0x68]
L0710  mov      x0, x27
L0711  mov      x1, xzr
L0712  bl       FP::op_UnaryNegation
L0713  ldr      x8, [x23]
L0714  mov      x27, x0
L0715  mov      x19, x24
L0716  ldr      w9, [x8, #0xe0]
L0717  cbnz     w9, L0720
L0718  mov      x0, x8
L0719  bl       ext_00016
L0720  ldr      x2, [sp, #0x68]
L0721  add      x0, sp, #0x908
L0722  mov      x1, x26
L0723  mov      x3, x27
L0724  mov      x4, xzr
L0725  bl       TSVector::.ctor
L0726  add      x8, sp, #0x870
L0727  ldur     q0, [x8, #0x98]
L0728  ldr      x8, [sp, #0x918]
L0729  add      x0, sp, #0x190
L0730  mov      x1, x25
L0731  mov      x2, xzr
L0732  str      x8, [sp, #0x1a0]
L0733  add      x8, sp, #0x870
L0734  str      q0, [sp, #0x190]
L0735  bl       TSVector::op_Multiply
L0736  ldr      x8, [sp, #0x880]
L0737  ldr      q0, [sp, #0x870]
L0738  ldr      q1, [sp, #0xa00]
L0739  ldr      x9, [sp, #0xa10]
L0740  str      x8, [sp, #0x160]
L0741  add      x8, sp, #0x870
L0742  add      x0, sp, #0x170
L0743  add      x1, sp, #0x150
L0744  mov      x2, xzr
L0745  str      q0, [sp, #0x150]
L0746  str      q1, [sp, #0x170]
L0747  str      x9, [sp, #0x180]
L0748  bl       TSVector::op_Addition
L0749  ldr      q0, [sp, #0x870]
L0750  ldr      x8, [sp, #0x880]
L0751  b        L0568
L0752  ldp      x22, x8, [x29, #0x38]
L0753  adrp     x19, ext_00137
L0754  str      x8, [x20, #0x60]
L0755  adrp     x8, ext_00001
L0756  ldr      x8, [x8, #0x698]
L0757  ldr      x0, [x8]
L0758  ldr      w8, [x0, #0xe0]
L0759  ldr      x19, [x19, #0x488]
L0760  cbnz     w8, L0762
L0761  bl       ext_00016
L0762  mov      w0, wzr
L0763  mov      x1, xzr
L0764  bl       FP::op_Implicit
L0765  mov      x23, x0
L0766  mov      w0, wzr
L0767  mov      x1, xzr
L0768  bl       FP::op_Implicit
L0769  ldr      x8, [x19]
L0770  mov      x24, x0
L0771  ldr      w9, [x8, #0xe0]
L0772  cbnz     w9, L0775
L0773  mov      x0, x8
L0774  bl       ext_00016
L0775  add      x8, sp, #0x870
L0776  mov      x0, x23
L0777  mov      x1, x22
L0778  mov      x2, x24
L0779  mov      x3, xzr
L0780  bl       TSQuaternion::Euler
L0781  ldr      x8, [sp, #0x70]
L0782  ldr      q0, [sp, #0x880]
L0783  ldr      q1, [sp, #0x870]
L0784  add      x0, sp, #0x3e0
L0785  str      x8, [sp, #0x3c8]
L0786  ldr      x8, [sp, #0x68]
L0787  add      x1, sp, #0x3c8
L0788  mov      x2, xzr
L0789  str      q0, [sp, #0x970]
L0790  str      x8, [sp, #0x3d8]
L0791  ldr      x8, [sp, #0x60]
L0792  str      q1, [sp, #0x960]
L0793  stp      q1, q0, [sp, #0x3e0]
L0794  str      x8, [sp, #0x3d0]
L0795  add      x8, sp, #0x870
L0796  bl       TSQuaternion::op_Multiply
L0797  ldr      x8, [sp, #0x880]
L0798  ldr      q0, [sp, #0x870]
L0799  add      x0, sp, #0x300
L0800  mov      w2, #0x90
L0801  str      x8, [sp, #0x950]
L0802  str      q0, [sp, #0x940]
L0803  str      x8, [x20, #0x30]
L0804  str      q0, [x20, #0x20]
L0805  ldr      x8, [x21, #0x30]
L0806  ldp      q1, q0, [x21, #0x10]
L0807  ldr      q2, [x21]
L0808  mov      x1, x20
L0809  str      x8, [sp, #0x3c0]
L0810  stp      q1, q0, [sp, #0x3a0]
L0811  str      q2, [sp, #0x390]
L0812  bl       ext_00159
L0813  ldr      x2, [sp, #0x78]
L0814  add      x0, sp, #0x390
L0815  add      x1, sp, #0x300
L0816  bl       SkillBulletHandle::CreateBulletByType
L0817  mov      w0, wzr
L0818  b        L1110
L0819  str      xzr, [sp, #0x38]
L0820  adrp     x8, ext_00001
L0821  ldr      x8, [x8, #0x698]
L0822  ldp      x1, x29, [x29, #0x60]
L0823  str      x19, [sp, #0x18]
L0824  ldr      x0, [x8]
L0825  ldr      w8, [x0, #0xe0]
L0826  cbnz     w8, L0830
L0827  mov      x19, x1
L0828  bl       ext_00016
L0829  mov      x1, x19
L0830  mov      x0, x29
L0831  mov      x2, xzr
L0832  str      x29, [sp, #0x40]
L0833  str      x1, [sp, #0x30]
L0834  bl       FP::op_Subtraction
L0835  ldr      x8, [x28]
L0836  mov      x29, x0
L0837  ldr      w9, [x8, #0xe0]
L0838  cbnz     w9, L0841
L0839  mov      x0, x8
L0840  bl       ext_00016
L0841  mov      x0, x29
L0842  mov      x1, xzr
L0843  bl       TSMath::Abs
L0844  adrp     x29, ext_00001
L0845  ldr      x29, [x29, #0x698]
L0846  mov      x2, xzr
L0847  ldr      x8, [x29]
L0848  ldr      x8, [x8, #0xb8]
L0849  ldr      x1, [x8, #0x50]
L0850  bl       FP::op_GreaterThan
L0851  ldr      w28, [sp, #0xc]
L0852  tbz      w0, #0, L0860
L0853  ldr      x0, [sp, #0x28]
L0854  cbz      x0, L1118
L0855  ldr      x1, [sp, #0x30]
L0856  ldr      x2, [sp, #0x40]
L0857  mov      x3, xzr
L0858  bl       TSRandom::Next
L0859  b        L0867
L0860  ldr      x0, [x29]
L0861  ldr      w8, [x0, #0xe0]
L0862  cbnz     w8, L0864
L0863  bl       ext_00016
L0864  mov      w0, wzr
L0865  mov      x1, xzr
L0866  bl       FP::op_Implicit
L0867  ldr      x9, [sp, #0x48]
L0868  str      x0, [sp, #0x30]
L0869  cbz      w28, L0873
L0870  cbz      x9, L1118
L0871  add      w8, w26, #1
L0872  b        L0875
L0873  cbz      x9, L1118
L0874  ldr      w8, [x9, #0x18]
L0875  ldr      x0, [x29]
L0876  ldr      w28, [x9, #0x18]
L0877  ldr      w9, [x0, #0xe0]
L0878  cmp      w8, w28
L0879  csel     w19, w28, w8, gt
L0880  cbnz     w9, L0883
L0881  bl       ext_00016
L0882  ldr      x0, [x29]
L0883  ldr      x8, [x27, #0x60]
L0884  cbz      x8, L1118
L0885  ldr      x8, [x8, #0x70]
L0886  cbz      x8, L1118
L0887  ldr      x9, [x0, #0xb8]
L0888  ldrb     w8, [x8, #0x5a]
L0889  ldr      x9, [x9, #0x30]
L0890  str      x9, [sp, #0x40]
L0891  cbz      w8, L0908
L0892  mov      x0, x24
L0893  mov      x1, xzr
L0894  bl       BattleSystem::get_Context
L0895  cbz      x0, L1118
L0896  ldr      x1, [x21, #8]
L0897  mov      x2, xzr
L0898  bl       BattleContext::NeedMirrorByActorForward
L0899  tbz      w0, #0, L0908
L0900  ldr      x0, [x29]
L0901  ldr      w8, [x0, #0xe0]
L0902  cbnz     w8, L0904
L0903  bl       ext_00016
L0904  mov      w0, #0xb4
L0905  mov      x1, xzr
L0906  bl       FP::op_Implicit
L0907  str      x0, [sp, #0x40]
L0908  cmp      w19, w26
L0909  sub      w8, w28, w19
L0910  str      w8, [sp, #0xc]
L0911  b.le     L1109
L0912  add      x8, x20, #0x20
L0913  str      x8, [sp, #0x28]
L0914  add      x27, x20, #8
L0915  sxtw     x28, w26
L0916  sxtw     x8, w19
L0917  str      x8, [sp, #0x20]
L0918  ldr      x9, [sp, #0x48]
L0919  ldr      w8, [x9, #0x18]
L0920  cmp      w28, w8
L0921  b.hs     L1119
L0922  ldr      x0, [x29]
L0923  add      x8, x9, x28, lsl #2
L0924  ldr      w19, [x8, #0x20]
L0925  ldr      w9, [x0, #0xe0]
L0926  cbnz     w9, L0928
L0927  bl       ext_00016
L0928  ldr      w8, [sp, #0x50]
L0929  mov      x1, xzr
L0930  mul      w0, w19, w8
L0931  bl       FP::op_Implicit
L0932  ldr      x1, [sp, #0x30]
L0933  mov      x2, xzr
L0934  bl       FP::op_Addition
L0935  ldr      x1, [sp, #0x40]
L0936  mov      x2, xzr
L0937  bl       FP::op_Addition
L0938  ldr      x8, [sp, #0x38]
L0939  mov      x24, x0
L0940  cmp      x28, x8
L0941  b.ge     L0950
L0942  ldr      x9, [sp, #0x18]
L0943  cbz      x9, L1118
L0944  ldr      w8, [x9, #0x18]
L0945  cmp      w28, w8
L0946  b.hs     L1119
L0947  add      x8, x9, x28, lsl #2
L0948  ldr      w19, [x8, #0x20]
L0949  b        L0951
L0950  mov      w19, #1
L0951  ldr      x8, [sp, #0x58]
L0952  str      x8, [x20, #0x60]
L0953  ldr      x0, [x29]
L0954  ldr      w8, [x0, #0xe0]
L0955  cbnz     w8, L0957
L0956  bl       ext_00016
L0957  subs     w0, w19, #1
L0958  mov      x1, xzr
L0959  bl       FP::op_Implicit
L0960  mov      x1, xzr
L0961  bl       FP::op_UnaryNegation
L0962  mov      x26, x0
L0963  mov      w0, #2
L0964  mov      x1, xzr
L0965  bl       FP::op_Implicit
L0966  mov      x1, x0
L0967  mov      x0, x26
L0968  mov      x2, xzr
L0969  bl       FP::op_Division
L0970  mov      x1, x23
L0971  mov      x2, xzr
L0972  bl       FP::op_Multiply
L0973  ldr      x8, [sp, #0x70]
L0974  mov      x26, x0
L0975  add      x0, sp, #0x5f8
L0976  mov      x1, x24
L0977  str      x8, [sp, #0x5f8]
L0978  ldr      x8, [sp, #0x68]
L0979  mov      x2, xzr
L0980  str      x8, [sp, #0x608]
L0981  ldr      x8, [sp, #0x60]
L0982  str      x8, [sp, #0x600]
L0983  add      x8, sp, #0x850
L0984  bl       TSQuaternionUtil::RotateYAxis
L0985  ldr      x8, [sp, #0x860]
L0986  ldr      q0, [sp, #0x850]
L0987  ldr      x9, [sp, #0x28]
L0988  cmp      w19, #1
L0989  str      x8, [sp, #0x880]
L0990  str      q0, [sp, #0x870]
L0991  str      x8, [x9, #0x10]
L0992  str      q0, [x9]
L0993  b.gt     L1007
L0994  ldr      x0, [x29]
L0995  ldr      w8, [x0, #0xe0]
L0996  cbnz     w8, L0999
L0997  bl       ext_00016
L0998  ldr      x0, [x29]
L0999  ldr      x8, [x0, #0xb8]
L1000  mov      x0, x22
L1001  mov      x2, xzr
L1002  ldr      x1, [x8, #0x58]
L1003  bl       FP::op_GreaterThan
L1004  tbz      w0, #0, L1090
L1005  cmp      w19, #1
L1006  b.lt     L1105
L1007  ldr      x0, [x29]
L1008  ldr      w8, [x0, #0xe0]
L1009  cbnz     w8, L1011
L1010  bl       ext_00016
L1011  mov      w0, wzr
L1012  mov      x1, xzr
L1013  bl       FP::op_Implicit
L1014  adrp     x8, ext_00001
L1015  ldr      x8, [x8, #0x688]
L1016  mov      x29, x0
L1017  ldr      x8, [x8]
L1018  ldr      w9, [x8, #0xe0]
L1019  cbnz     w9, L1022
L1020  mov      x0, x8
L1021  bl       ext_00016
L1022  add      x0, sp, #0x998
L1023  mov      x1, x26
L1024  mov      x2, x29
L1025  mov      x3, x22
L1026  mov      x4, xzr
L1027  bl       TSVector::.ctor
L1028  add      x8, sp, #0x998
L1029  ldr      q0, [x8]
L1030  ldr      x8, [sp, #0x9a8]
L1031  mov      x0, x24
L1032  mov      x1, x25
L1033  mov      x2, xzr
L1034  str      q0, [sp, #0x870]
L1035  str      x8, [sp, #0x880]
L1036  bl       FP::op_Addition
L1037  ldr      x8, [sp, #0x880]
L1038  ldr      q0, [sp, #0x870]
L1039  mov      x1, x0
L1040  add      x0, sp, #0x5e0
L1041  str      x8, [sp, #0x5f0]
L1042  add      x8, sp, #0x850
L1043  mov      x2, xzr
L1044  str      q0, [sp, #0x5e0]
L1045  bl       TSQuaternionUtil::RotateYAxis
L1046  ldr      x8, [sp, #0x860]
L1047  ldr      q0, [sp, #0x850]
L1048  ldr      q1, [sp, #0xa00]
L1049  ldr      x9, [sp, #0xa10]
L1050  str      x8, [sp, #0x5b0]
L1051  add      x8, sp, #0x850
L1052  add      x0, sp, #0x5c0
L1053  add      x1, sp, #0x5a0
L1054  mov      x2, xzr
L1055  str      q0, [sp, #0x5a0]
L1056  str      q1, [sp, #0x5c0]
L1057  str      x9, [sp, #0x5d0]
L1058  bl       TSVector::op_Addition
L1059  ldr      x8, [sp, #0x860]
L1060  ldr      q0, [sp, #0x850]
L1061  add      x0, sp, #0x4d0
L1062  mov      w2, #0x90
L1063  str      x8, [sp, #0x990]
L1064  str      q0, [sp, #0x980]
L1065  str      x8, [x27, #0x10]
L1066  str      q0, [x27]
L1067  ldr      x8, [x21, #0x30]
L1068  ldp      q1, q0, [x21, #0x10]
L1069  ldr      q2, [x21]
L1070  mov      x1, x20
L1071  str      x8, [sp, #0x590]
L1072  str      q0, [sp, #0x580]
L1073  str      q1, [sp, #0x570]
L1074  str      q2, [sp, #0x560]
L1075  bl       ext_00159
L1076  ldr      x2, [sp, #0x78]
L1077  add      x0, sp, #0x560
L1078  add      x1, sp, #0x4d0
L1079  bl       SkillBulletHandle::CreateBulletByType
L1080  mov      x0, x26
L1081  mov      x1, x23
L1082  mov      x2, xzr
L1083  bl       FP::op_Addition
L1084  adrp     x29, ext_00001
L1085  ldr      x29, [x29, #0x698]
L1086  subs     w19, w19, #1
L1087  mov      x26, x0
L1088  b.ne     L1007
L1089  b        L1105
L1090  ldr      x8, [x21, #0x30]
L1091  ldp      q1, q0, [x21, #0x10]
L1092  ldr      q2, [x21]
L1093  add      x0, sp, #0x400
L1094  mov      w2, #0x90
L1095  mov      x1, x20
L1096  str      x8, [sp, #0x4c0]
L1097  str      q0, [sp, #0x4b0]
L1098  str      q1, [sp, #0x4a0]
L1099  str      q2, [sp, #0x490]
L1100  bl       ext_00159
L1101  ldr      x2, [sp, #0x78]
L1102  add      x0, sp, #0x490
L1103  add      x1, sp, #0x400
L1104  bl       SkillBulletHandle::CreateBulletByType
L1105  ldr      x8, [sp, #0x20]
L1106  add      x28, x28, #1
L1107  cmp      x28, x8
L1108  b.lt     L0918
L1109  ldr      w0, [sp, #0xc]
L1110  add      sp, sp, #0xa20
L1111  ldp      x29, x30, [sp, #0x50]
L1112  ldp      x20, x19, [sp, #0x40]
L1113  ldp      x22, x21, [sp, #0x30]
L1114  ldp      x24, x23, [sp, #0x20]
L1115  ldp      x26, x25, [sp, #0x10]
L1116  ldp      x28, x27, [sp], #0x60
L1117  ret
L1118  bl       ext_00011
L1119  bl       ext_00012

; 99891  SkillBulletHandle::CreateBulletByType(baseParam, flyParam, callback)
L0000  str      x28, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  sub      sp, sp, #0x330
L0005  mrs      x21, tpidr_el0
L0006  ldr      x9, [x21, #0x28]
L0007  add      x8, sp, #0x2e0
L0008  str      x9, [sp, #0x328]
L0009  str      xzr, [sp, #0x280]
L0010  str      xzr, [sp, #0x290]
L0011  str      xzr, [sp, #0x288]
L0012  str      xzr, [sp, #0x260]
L0013  str      xzr, [sp, #0x270]
L0014  str      xzr, [sp, #0x268]
L0015  str      xzr, [sp, #0x2e0]
L0016  str      xzr, [sp, #0x2f0]
L0017  str      xzr, [sp, #0x2e8]
L0018  stur     xzr, [x8, #0x17]
L0019  ldr      x9, [x1]
L0020  cbz      x9, L0156
L0021  ldr      x10, [x9, #0x60]
L0022  cbz      x10, L0156
L0023  ldr      w10, [x10, #0x10]
L0024  ldr      x20, [x0]
L0025  mov      x19, x2
L0026  add      x23, sp, #0x1d0
L0027  cmp      w10, #1
L0028  add      x22, sp, #0x70
L0029  b.eq     L0058
L0030  cbnz     w10, L0146
L0031  ldr      x8, [x0, #0x30]
L0032  ldp      q2, q0, [x0, #0x10]
L0033  ldr      q1, [x0]
L0034  add      x0, sp, #0x1d0
L0035  mov      w2, #0x90
L0036  str      x8, [sp, #0x2d0]
L0037  stp      q2, q0, [x23, #0xe0]
L0038  str      q1, [x23, #0xd0]
L0039  bl       ext_00159
L0040  cbz      x20, L0156
L0041  ldp      q0, q1, [x23, #0xd0]
L0042  ldr      q2, [x23, #0xf0]
L0043  ldr      x8, [sp, #0x2d0]
L0044  add      x0, sp, #0x100
L0045  add      x1, sp, #0x1d0
L0046  mov      w2, #0x90
L0047  stp      q0, q1, [x22, #0x120]
L0048  str      q2, [x22, #0x140]
L0049  str      x8, [sp, #0x1c0]
L0050  bl       ext_00159
L0051  add      x1, sp, #0x190
L0052  add      x2, sp, #0x100
L0053  mov      x0, x20
L0054  mov      x3, x19
L0055  mov      x4, xzr
L0056  bl       BulletMgr::CreateFlyBullet
L0057  b        L0146
L0058  ldur     q0, [x1, #0x28]
L0059  ldur     q1, [x1, #8]
L0060  ldur     q2, [x1, #0x18]
L0061  str      q1, [x22, #0x60]
L0062  stp      q2, q0, [x22, #0x70]
L0063  ldrb     w11, [x1, #0x38]
L0064  ldr      x10, [x1, #0x58]
L0065  ldrb     w12, [x1, #0x88]
L0066  str      xzr, [sp, #0x2a8]
L0067  str      xzr, [sp, #0x2a0]
L0068  stur     xzr, [x23, #0xe7]
L0069  str      xzr, [sp, #0x2b0]
L0070  stp      q1, q2, [x22, #0x160]
L0071  str      q0, [x22, #0x180]
L0072  ldur     q0, [x1, #0x48]
L0073  ldur     q1, [x1, #0x39]
L0074  stur     q0, [x8, #0x2f]
L0075  str      q1, [x8, #0x20]
L0076  ldur     x13, [x8, #0x37]
L0077  ldur     q0, [x8, #0x27]
L0078  ldur     q1, [x23, #0x18]
L0079  stur     x13, [x23, #0xe7]
L0080  stur     q0, [x23, #0xd7]
L0081  ldr      x13, [sp, #0x1f8]
L0082  ldur     q0, [x1, #8]
L0083  ldr      x14, [x1, #0x18]
L0084  str      q1, [x23, #0x90]
L0085  ldr      q1, [x23, #0xd0]
L0086  ldur     q2, [x23, #0xdf]
L0087  str      x13, [sp, #0x270]
L0088  str      q0, [x23, #0xb0]
L0089  str      x14, [sp, #0x290]
L0090  str      q1, [x8]
L0091  stur     q2, [x8, #0xf]
L0092  ldr      q3, [x23, #0x90]
L0093  ldp      q0, q1, [x0]
L0094  ldr      q2, [x0, #0x20]
L0095  ldr      x14, [x0, #0x30]
L0096  str      q3, [x22, #0x40]
L0097  ldr      q3, [x23, #0xb0]
L0098  ldr      x15, [sp, #0x290]
L0099  stp      q1, q2, [x23, #0x10]
L0100  ldr      q2, [x8]
L0101  str      q0, [x23]
L0102  ldur     q0, [x8, #0xf]
L0103  str      x13, [sp, #0xc0]
L0104  str      wzr, [sp, #0xa8]
L0105  str      x14, [sp, #0x200]
L0106  str      q3, [x8, #0x20]
L0107  str      x15, [sp, #0x310]
L0108  str      q2, [x23, #0xd0]
L0109  stur     q0, [x23, #0xdf]
L0110  stur     wzr, [x22, #0x3b]
L0111  cbz      x20, L0156
L0112  ldp      q0, q1, [x23]
L0113  ldr      q2, [x23, #0x20]
L0114  ldr      q3, [x8, #0x20]
L0115  and      w8, w12, #1
L0116  stp      q0, q1, [sp, #0x70]
L0117  ldr      q0, [x22, #0x40]
L0118  ldr      x12, [sp, #0x200]
L0119  str      x9, [sp, #8]
L0120  ldr      x9, [sp, #0x310]
L0121  stur     q0, [sp, #0x28]
L0122  ldr      q0, [x23, #0xd0]
L0123  ldr      x13, [sp, #0xc0]
L0124  str      x10, [sp, #0x60]
L0125  ldr      w10, [sp, #0xa8]
L0126  stur     q0, [sp, #0x41]
L0127  ldur     q0, [x23, #0xdf]
L0128  ldur     w14, [x22, #0x3b]
L0129  and      w11, w11, #1
L0130  add      x1, sp, #0x70
L0131  add      x2, sp, #8
L0132  mov      x0, x20
L0133  mov      x3, x19
L0134  mov      x4, xzr
L0135  str      q2, [x22, #0x20]
L0136  stur     q3, [sp, #0x10]
L0137  strb     w11, [sp, #0x40]
L0138  strb     w8, [sp, #0x68]
L0139  str      x12, [sp, #0xa0]
L0140  str      x9, [sp, #0x20]
L0141  str      x13, [sp, #0x38]
L0142  stur     q0, [sp, #0x50]
L0143  stur     w10, [sp, #0x69]
L0144  str      w14, [sp, #0x6c]
L0145  bl       BulletMgr::CreateRayBullet
L0146  ldr      x8, [x21, #0x28]
L0147  ldr      x9, [sp, #0x328]
L0148  cmp      x8, x9
L0149  b.ne     L0157
L0150  add      sp, sp, #0x330
L0151  ldp      x19, x30, [sp, #0x30]
L0152  ldp      x21, x20, [sp, #0x20]
L0153  ldp      x23, x22, [sp, #0x10]
L0154  ldr      x28, [sp], #0x40
L0155  ret
L0156  bl       ext_00011
L0157  bl       ext_00158

; 99892  SkillBulletHandle::<FireForFullSeq>b__8_0(initPos, initRot, lockTargetActor)
L0000  sub      sp, sp, #0x80
L0001  stp      x23, x22, [sp, #0x50]
L0002  stp      x21, x20, [sp, #0x60]
L0003  stp      x19, x30, [sp, #0x70]
L0004  adrp     x23, ext_00000
L0005  ldrb     w8, [x23, #0xfae]
L0006  mov      x20, x3
L0007  mov      x21, x2
L0008  mov      x22, x1
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0016
L0011  adrp     x0, ext_00241
L0012  ldr      x0, [x0, #0xed0]
L0013  bl       ext_00002
L0014  mov      w8, #1
L0015  strb     w8, [x23, #0xfae]
L0016  ldr      x8, [x22, #0x10]
L0017  ldr      q0, [x22]
L0018  ldp      x3, x1, [x19, #0x30]
L0019  ldr      x2, [x19, #0x28]
L0020  str      x8, [sp, #0x40]
L0021  str      q0, [sp, #0x30]
L0022  ldr      x8, [x21, #0x10]
L0023  ldr      q0, [x21]
L0024  add      x5, sp, #0x30
L0025  add      x6, sp, #0x10
L0026  mov      x0, x19
L0027  mov      w4, wzr
L0028  mov      x7, x20
L0029  str      x8, [sp, #0x20]
L0030  str      q0, [sp, #0x10]
L0031  bl       SkillBulletHandle::CreateBulletInst
L0032  ldr      w8, [x19, #0x48]
L0033  ldr      x9, [x19, #0x40]
L0034  add      w8, w8, #1
L0035  str      w8, [x19, #0x48]
L0036  cbz      x9, L0053
L0037  ldr      x9, [x9, #0x60]
L0038  cbz      x9, L0053
L0039  ldr      w9, [x9, #0xd0]
L0040  cmp      w8, w9
L0041  b.ge     L0047
L0042  ldp      x19, x30, [sp, #0x70]
L0043  ldp      x21, x20, [sp, #0x60]
L0044  ldp      x23, x22, [sp, #0x50]
L0045  add      sp, sp, #0x80
L0046  ret
L0047  mov      x0, x19
L0048  ldp      x19, x30, [sp, #0x70]
L0049  ldp      x21, x20, [sp, #0x60]
L0050  ldp      x23, x22, [sp, #0x50]
L0051  add      sp, sp, #0x80
L0052  b        SkillBulletHandle::DestroySeqTimer
L0053  bl       ext_00011

; 99893  SkillBulletHandle::<FireForDirSeq>b__9_0(initPos, initRot, lockTargetActor)
L0000  sub      sp, sp, #0x60
L0001  stp      x19, x30, [sp, #0x50]
L0002  ldr      q0, [x1]
L0003  ldr      x10, [x1, #0x10]
L0004  mov      x7, x3
L0005  ldp      x3, x8, [x0, #0x30]
L0006  ldr      x9, [x0, #0x28]
L0007  ldr      w4, [x0, #0x48]
L0008  str      x10, [sp, #0x40]
L0009  str      q0, [sp, #0x30]
L0010  ldr      x10, [x2, #0x10]
L0011  ldr      q0, [x2]
L0012  add      x5, sp, #0x30
L0013  add      x6, sp, #0x10
L0014  mov      x1, x8
L0015  mov      x2, x9
L0016  mov      x19, x0
L0017  str      x10, [sp, #0x20]
L0018  str      q0, [sp, #0x10]
L0019  bl       SkillBulletHandle::CreateBulletInst
L0020  ldr      w8, [x19, #0x48]
L0021  cmp      w0, #0
L0022  add      w8, w8, #1
L0023  str      w8, [x19, #0x48]
L0024  b.le     L0028
L0025  ldp      x19, x30, [sp, #0x50]
L0026  add      sp, sp, #0x60
L0027  ret
L0028  mov      x0, x19
L0029  ldp      x19, x30, [sp, #0x50]
L0030  add      sp, sp, #0x60
L0031  b        SkillBulletHandle::DestroySeqTimer
