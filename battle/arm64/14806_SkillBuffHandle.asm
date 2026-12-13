; 99869  SkillBuffHandle::.ctor(elemData)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  adrp     x22, ext_00241
L0005  ldrb     w8, [x21, #0xf9e]
L0006  ldr      x22, [x22, #0xdd0]
L0007  mov      x19, x1
L0008  mov      x20, x0
L0009  tbnz     w8, #0, L0015
L0010  adrp     x0, ext_00241
L0011  ldr      x0, [x0, #0xdd0]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0xf9e]
L0015  ldr      x2, [x22]
L0016  mov      x0, x20
L0017  mov      x1, x19
L0018  ldp      x19, x30, [sp, #0x20]
L0019  ldp      x21, x20, [sp, #0x10]
L0020  ldr      x22, [sp], #0x30
L0021  b        ext_00022

; 99870  SkillBuffHandle::OnStart(playData, eventType)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xf9f]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00241
L0008  ldr      x0, [x0, #0xea0]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xf9f]
L0012  mov      x0, x19
L0013  mov      x1, xzr
L0014  bl       SkillElementHandle::get_Context
L0015  cbz      x0, L0128
L0016  ldr      x8, [x19, #0x40]
L0017  cbz      x8, L0128
L0018  ldr      x0, [x0, #0x60]
L0019  cbz      x0, L0128
L0020  ldr      x1, [x8, #0x78]
L0021  bl       SkillDamageHelper::TestRate
L0022  tbz      w0, #0, L0124
L0023  mov      x0, x19
L0024  bl       SkillBuffHandle::GetBuffId
L0025  cbz      w0, L0124
L0026  ldr      x8, [x19, #0x40]
L0027  cbz      x8, L0128
L0028  ldr      x9, [x8, #0x60]
L0029  cbz      x9, L0128
L0030  ldrb     w10, [x9, #0x10]
L0031  mov      w20, w0
L0032  cbz      w10, L0038
L0033  ldr      w10, [x9, #0x14]
L0034  cmp      w10, #1
L0035  b.ne     L0038
L0036  ldr      w21, [x9, #0x18]
L0037  b        L0039
L0038  mov      w21, wzr
L0039  ldr      w8, [x8, #0x58]
L0040  cmp      w8, #3
L0041  b.eq     L0058
L0042  cmp      w8, #2
L0043  b.eq     L0100
L0044  cbnz     w8, L0124
L0045  cbz      w21, L0054
L0046  ldr      x8, [x19, #0x18]
L0047  cbz      x8, L0128
L0048  ldr      x0, [x8, #0xa0]
L0049  cbz      x0, L0128
L0050  mov      w1, w21
L0051  mov      x2, xzr
L0052  bl       BuffManger::IsBuffStateSet
L0053  tbz      w0, #0, L0124
L0054  ldr      x1, [x19, #0x18]
L0055  mov      x0, x19
L0056  mov      x2, x1
L0057  b        L0118
L0058  ldr      x0, [x19, #0x18]
L0059  cbz      x0, L0128
L0060  ldr      x8, [x0]
L0061  ldr      x9, [x8, #0x2d8]
L0062  ldr      x1, [x8, #0x2e0]
L0063  blr      x9
L0064  mov      x22, x0
L0065  cbz      w21, L0080
L0066  ldr      x8, [x19, #0x18]
L0067  cbz      x8, L0128
L0068  ldr      x0, [x8, #0xa0]
L0069  cbz      x0, L0128
L0070  mov      w1, w21
L0071  mov      x2, xzr
L0072  bl       BuffManger::IsBuffStateSet
L0073  tbz      w0, #0, L0080
L0074  ldr      x1, [x19, #0x18]
L0075  mov      x0, x19
L0076  mov      w3, w20
L0077  mov      w4, wzr
L0078  mov      x2, x1
L0079  bl       SkillBuffHandle::AddBuff
L0080  cbz      x22, L0128
L0081  ldr      x8, [x22]
L0082  ldr      x1, [x19, #0x18]
L0083  mov      x0, x22
L0084  ldp      x9, x2, [x8, #0x138]
L0085  blr      x9
L0086  cbz      w21, L0124
L0087  tbnz     w0, #0, L0124
L0088  ldr      x8, [x19, #0x18]
L0089  cbz      x8, L0128
L0090  ldr      x0, [x8, #0xa0]
L0091  cbz      x0, L0128
L0092  mov      w1, w21
L0093  mov      x2, xzr
L0094  bl       BuffManger::IsBuffStateSet
L0095  tbz      w0, #0, L0124
L0096  ldr      x2, [x19, #0x18]
L0097  mov      x0, x19
L0098  mov      x1, x22
L0099  b        L0118
L0100  cbz      w21, L0109
L0101  ldr      x8, [x19, #0x18]
L0102  cbz      x8, L0128
L0103  ldr      x0, [x8, #0xa0]
L0104  cbz      x0, L0128
L0105  mov      w1, w21
L0106  mov      x2, xzr
L0107  bl       BuffManger::IsBuffStateSet
L0108  tbz      w0, #0, L0124
L0109  ldr      x0, [x19, #0x18]
L0110  cbz      x0, L0128
L0111  ldr      x8, [x0]
L0112  ldr      x9, [x8, #0x2d8]
L0113  ldr      x1, [x8, #0x2e0]
L0114  blr      x9
L0115  ldr      x2, [x19, #0x18]
L0116  mov      x1, x0
L0117  mov      x0, x19
L0118  mov      w3, w20
L0119  ldp      x19, x30, [sp, #0x20]
L0120  ldp      x21, x20, [sp, #0x10]
L0121  mov      w4, wzr
L0122  ldr      x22, [sp], #0x30
L0123  b        SkillBuffHandle::AddBuff
L0124  ldp      x19, x30, [sp, #0x20]
L0125  ldp      x21, x20, [sp, #0x10]
L0126  ldr      x22, [sp], #0x30
L0127  ret
L0128  bl       ext_00011

; 99871  SkillBuffHandle::AddBuff(target, caster, buffId, buffStackCount)
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x20, ext_00000
L0005  adrp     x25, ext_00241
L0006  ldrb     w8, [x20, #0xfa0]
L0007  ldr      x25, [x25, #0xea8]
L0008  mov      w21, w4
L0009  mov      w22, w3
L0010  mov      x23, x2
L0011  mov      x24, x1
L0012  mov      x19, x0
L0013  tbnz     w8, #0, L0034
L0014  adrp     x0, ext_00023
L0015  ldr      x0, [x0, #0xb28]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0x698]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00241
L0021  ldr      x0, [x0, #0xea0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00241
L0024  ldr      x0, [x0, #0xeb0]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00241
L0027  ldr      x0, [x0, #0xea8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00241
L0030  ldr      x0, [x0, #0xeb8]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x20, #0xfa0]
L0034  ldr      x0, [x25]
L0035  bl       ext_00004
L0036  mov      x1, xzr
L0037  mov      x20, x0
L0038  bl       ext_00015
L0039  cbz      x20, L0114
L0040  stp      x19, x24, [x20, #0x10]
L0041  str      x23, [x20, #0x20]
L0042  stp      w22, w21, [x20, #0x28]
L0043  ldr      x8, [x19, #0x40]
L0044  cbz      x8, L0114
L0045  adrp     x22, ext_00001
L0046  ldr      x22, [x22, #0x698]
L0047  ldr      x21, [x8, #0x80]
L0048  ldr      x0, [x22]
L0049  ldr      w9, [x0, #0xe0]
L0050  cbnz     w9, L0053
L0051  bl       ext_00016
L0052  ldr      x0, [x22]
L0053  ldr      x8, [x0, #0xb8]
L0054  mov      x0, x21
L0055  mov      x2, xzr
L0056  ldr      x1, [x8, #0x30]
L0057  bl       FP::op_LessThanOrEqual
L0058  mov      w21, w0
L0059  mov      x0, x19
L0060  mov      x1, xzr
L0061  bl       SkillElementHandle::get_Context
L0062  cbz      x0, L0114
L0063  tbz      w21, #0, L0074
L0064  ldr      x8, [x0, #0x60]
L0065  cbz      x8, L0114
L0066  ldp      w3, w5, [x20, #0x28]
L0067  ldr      w4, [x19, #0x20]
L0068  ldp      x1, x2, [x20, #0x18]
L0069  ldp      x19, x30, [sp, #0x30]
L0070  ldp      x21, x20, [sp, #0x20]
L0071  ldp      x23, x22, [sp, #0x10]
L0072  ldp      x25, x24, [sp], #0x40
L0073  b        SkillDamageHelper::AddBuff
L0074  ldr      x0, [x0, #0x58]
L0075  cbz      x0, L0114
L0076  add      x21, x19, #0x48
L0077  mov      x1, x21
L0078  mov      x2, xzr
L0079  bl       FTimerMgr::DestroyTimer
L0080  mov      x0, x19
L0081  mov      x1, xzr
L0082  bl       SkillElementHandle::get_Context
L0083  cbz      x0, L0114
L0084  ldr      x8, [x19, #0x40]
L0085  cbz      x8, L0114
L0086  adrp     x9, ext_00023
L0087  ldr      x9, [x9, #0xb28]
L0088  ldr      x19, [x0, #0x58]
L0089  adrp     x23, ext_00241
L0090  ldr      x22, [x8, #0x80]
L0091  ldr      x0, [x9]
L0092  ldr      x23, [x23, #0xeb0]
L0093  bl       ext_00004
L0094  ldr      x2, [x23]
L0095  mov      x1, x20
L0096  mov      x3, xzr
L0097  mov      x23, x0
L0098  bl       ext_00024
L0099  cbz      x19, L0114
L0100  adrp     x8, ext_00241
L0101  ldr      x8, [x8, #0xeb8]
L0102  mov      x0, x19
L0103  mov      x2, x22
L0104  mov      x3, x23
L0105  ldr      x1, [x8]
L0106  mov      x4, xzr
L0107  bl       FTimerMgr::CreateOnceTimer
L0108  str      x0, [x21]
L0109  ldp      x19, x30, [sp, #0x30]
L0110  ldp      x21, x20, [sp, #0x20]
L0111  ldp      x23, x22, [sp, #0x10]
L0112  ldp      x25, x24, [sp], #0x40
L0113  ret
L0114  bl       ext_00011

; 99872  SkillBuffHandle::GetBuffId()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xfa1]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xc40]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00241
L0010  ldr      x0, [x0, #0xea0]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0xfa1]
L0014  ldr      x8, [x19, #0x40]
L0015  cbz      x8, L0047
L0016  ldr      w9, [x8, #0x68]
L0017  cbz      w9, L0043
L0018  adrp     x8, ext_00001
L0019  ldr      x8, [x8, #0xc40]
L0020  ldr      x0, [x8]
L0021  bl       ext_00030
L0022  cbz      x0, L0047
L0023  ldr      w1, [x19, #0x20]
L0024  mov      x2, xzr
L0025  bl       SkillConfigMgr::GetSkillBaseConfig
L0026  ldr      x8, [x19, #0x40]
L0027  cbz      x8, L0047
L0028  ldrsw    x8, [x8, #0x70]
L0029  tbnz     w8, #0x1f, L0041
L0030  cbz      x0, L0047
L0031  ldr      x9, [x0, #0x60]
L0032  cbz      x9, L0047
L0033  ldr      w10, [x9, #0x18]
L0034  cmp      w8, w10
L0035  b.ge     L0041
L0036  cmp      w8, w10
L0037  b.hs     L0048
L0038  add      x8, x9, x8, lsl #2
L0039  ldr      w0, [x8, #0x20]
L0040  b        L0044
L0041  mov      w0, wzr
L0042  b        L0044
L0043  ldr      w0, [x8, #0x6c]
L0044  ldp      x19, x30, [sp, #0x10]
L0045  ldr      x20, [sp], #0x20
L0046  ret
L0047  bl       ext_00011
L0048  bl       ext_00012

; 99873  SkillBuffHandle::OnDestroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       SkillElementHandle::OnDestroy
L0004  mov      x0, x19
L0005  mov      x1, xzr
L0006  bl       SkillElementHandle::get_Context
L0007  cbz      x0, L0014
L0008  ldr      x0, [x0, #0x58]
L0009  cbz      x0, L0014
L0010  add      x1, x19, #0x48
L0011  mov      x2, xzr
L0012  ldp      x19, x30, [sp], #0x10
L0013  b        FTimerMgr::DestroyTimer
L0014  bl       ext_00011
