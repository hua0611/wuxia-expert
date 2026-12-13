; 101747  SFECountDownReduceTorch::get_CountDownTime()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x21, ext_00001
L0004  ldrb     w8, [x20, #0xa09]
L0005  ldr      x21, [x21, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x20, #0xa09]
L0013  ldr      x0, [x21]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x21]
L0018  ldrb     w8, [x19, #0x48]
L0019  cbz      w8, L0022
L0020  ldr      x20, [x19, #0x28]
L0021  b        L0023
L0022  ldr      x20, [x19, #0x20]
L0023  ldr      w8, [x0, #0xe0]
L0024  ldr      x19, [x19, #0x40]
L0025  cbnz     w8, L0027
L0026  bl       ext_00016
L0027  mov      x0, x20
L0028  mov      x1, x19
L0029  mov      x2, xzr
L0030  bl       FP::op_Subtraction
L0031  mov      x19, x0
L0032  ldr      x0, [x21]
L0033  ldr      w8, [x0, #0xe0]
L0034  cbnz     w8, L0037
L0035  bl       ext_00016
L0036  ldr      x0, [x21]
L0037  ldr      x8, [x0, #0xb8]
L0038  mov      x0, x19
L0039  mov      x2, xzr
L0040  ldr      x1, [x8, #0x30]
L0041  bl       FP::op_LessThan
L0042  tbz      w0, #0, L0050
L0043  ldr      x0, [x21]
L0044  ldr      w8, [x0, #0xe0]
L0045  cbnz     w8, L0048
L0046  bl       ext_00016
L0047  ldr      x0, [x21]
L0048  ldr      x8, [x0, #0xb8]
L0049  ldr      x19, [x8, #0x30]
L0050  mov      x0, x19
L0051  ldp      x19, x30, [sp, #0x10]
L0052  ldp      x21, x20, [sp], #0x20
L0053  ret

; 101748  SFECountDownReduceTorch::get_TotalCountDownTime()
L0000  ldrb     w8, [x0, #0x48]
L0001  mov      w9, #0x28
L0002  cmp      w8, #0
L0003  mov      w8, #0x20
L0004  csel     x8, x8, x9, eq
L0005  ldr      x0, [x0, x8]
L0006  ret

; 101749  SFECountDownReduceTorch::OnInit()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0xa0a]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0023
L0006  adrp     x0, ext_00023
L0007  ldr      x0, [x0, #0xb28]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0x698]
L0011  bl       ext_00002
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x5d0]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x5d8]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x5e0]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x20, #0xa0a]
L0023  ldr      x8, [x19, #0x18]
L0024  cbz      x8, L0106
L0025  ldr      x9, [x8, #0x18]
L0026  cbz      x9, L0106
L0027  ldr      w10, [x9, #0x18]
L0028  cbz      w10, L0107
L0029  ldr      x9, [x9, #0x20]
L0030  str      x9, [x19, #0x20]
L0031  ldr      x9, [x8, #0x18]
L0032  cbz      x9, L0106
L0033  ldr      w10, [x9, #0x18]
L0034  cmp      w10, #1
L0035  b.ls     L0107
L0036  ldr      x9, [x9, #0x28]
L0037  str      x9, [x19, #0x28]
L0038  ldr      x20, [x8, #0x18]
L0039  cbz      x20, L0106
L0040  adrp     x8, ext_00001
L0041  ldr      x8, [x8, #0x698]
L0042  ldr      x0, [x8]
L0043  ldr      w8, [x0, #0xe0]
L0044  cbnz     w8, L0046
L0045  bl       ext_00016
L0046  ldr      w8, [x20, #0x18]
L0047  cmp      w8, #2
L0048  b.ls     L0107
L0049  add      x0, x20, #0x30
L0050  mov      x1, xzr
L0051  bl       FP::AsInt
L0052  ldr      x8, [x19, #0x18]
L0053  str      w0, [x19, #0x30]
L0054  cbz      x8, L0106
L0055  ldr      x8, [x8, #0x18]
L0056  cbz      x8, L0106
L0057  ldr      w9, [x8, #0x18]
L0058  cmp      w9, #3
L0059  b.ls     L0107
L0060  add      x0, x8, #0x38
L0061  mov      x1, xzr
L0062  bl       FP::AsInt
L0063  ldr      x8, [x19, #0x10]
L0064  str      w0, [x19, #0x34]
L0065  cbz      x8, L0103
L0066  adrp     x8, ext_00202
L0067  ldr      x8, [x8, #0x5d8]
L0068  strb     wzr, [x19, #0x48]
L0069  ldr      x0, [x8]
L0070  bl       ext_00004
L0071  mov      x1, xzr
L0072  mov      x20, x0
L0073  bl       ext_00015
L0074  ldr      x0, [x19, #0x10]
L0075  str      x20, [x19, #0x50]
L0076  cbz      x0, L0106
L0077  mov      x1, xzr
L0078  bl       BattlePlayer::get_Context
L0079  cbz      x0, L0106
L0080  adrp     x8, ext_00023
L0081  ldr      x8, [x8, #0xb28]
L0082  ldr      x20, [x0, #0x58]
L0083  adrp     x21, ext_00202
L0084  ldr      x0, [x8]
L0085  ldr      x21, [x21, #0x5d0]
L0086  bl       ext_00004
L0087  ldr      x2, [x21]
L0088  mov      x1, x19
L0089  mov      x3, xzr
L0090  mov      x21, x0
L0091  bl       ext_00024
L0092  cbz      x20, L0106
L0093  adrp     x8, ext_00202
L0094  ldr      x8, [x8, #0x5e0]
L0095  add      x1, x19, #0x38
L0096  ldp      x19, x30, [sp, #0x10]
L0097  mov      x0, x20
L0098  ldr      x2, [x8]
L0099  mov      x3, x21
L0100  mov      x4, xzr
L0101  ldp      x21, x20, [sp], #0x20
L0102  b        FTimerMgr::CreateLoopFrameTimer
L0103  ldp      x19, x30, [sp, #0x10]
L0104  ldp      x21, x20, [sp], #0x20
L0105  ret
L0106  bl       ext_00011
L0107  bl       ext_00012

; 101750  SFECountDownReduceTorch::Update()
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0xa0b]
L0005  mov      x19, x0
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0xa0b]
L0012  ldr      x0, [x19, #0x10]
L0013  cbz      x0, L0121
L0014  ldr      x20, [x19, #0x40]
L0015  mov      x1, xzr
L0016  bl       BattlePlayer::get_Context
L0017  cbz      x0, L0125
L0018  adrp     x22, ext_00001
L0019  ldr      x22, [x22, #0x698]
L0020  ldr      x21, [x0, #0x10]
L0021  ldr      x8, [x22]
L0022  ldr      w9, [x8, #0xe0]
L0023  cbnz     w9, L0026
L0024  mov      x0, x8
L0025  bl       ext_00016
L0026  mov      x0, x20
L0027  mov      x1, x21
L0028  mov      x2, xzr
L0029  bl       FP::op_Addition
L0030  ldrb     w8, [x19, #0x48]
L0031  mov      x20, x0
L0032  str      x0, [x19, #0x40]
L0033  cbz      w8, L0069
L0034  ldr      x0, [x22]
L0035  ldr      x21, [x19, #0x28]
L0036  ldr      w8, [x0, #0xe0]
L0037  cbnz     w8, L0039
L0038  bl       ext_00016
L0039  mov      x0, x20
L0040  mov      x1, x21
L0041  mov      x2, xzr
L0042  bl       FP::op_GreaterThanOrEqual
L0043  tbz      w0, #0, L0121
L0044  ldr      x8, [x19, #0x10]
L0045  cbz      x8, L0125
L0046  ldr      w9, [x8, #0x98]
L0047  ldr      w10, [x19, #0x34]
L0048  sub      w9, w9, w10
L0049  str      w9, [x8, #0x98]
L0050  ldr      x0, [x22]
L0051  ldr      x20, [x19, #0x40]
L0052  ldr      x21, [x19, #0x28]
L0053  ldr      w8, [x0, #0xe0]
L0054  cbnz     w8, L0056
L0055  bl       ext_00016
L0056  mov      x0, x20
L0057  mov      x1, x21
L0058  mov      x2, xzr
L0059  bl       FP::op_Subtraction
L0060  ldr      x8, [x19, #0x10]
L0061  str      x0, [x19, #0x40]
L0062  cbz      x8, L0125
L0063  ldr      x9, [x19, #0x50]
L0064  cbz      x9, L0125
L0065  ldr      x10, [x8, #0x18]
L0066  str      x10, [x9, #0x10]
L0067  ldr      w10, [x19, #0x34]
L0068  b        L0105
L0069  ldr      x0, [x22]
L0070  ldr      x21, [x19, #0x20]
L0071  ldr      w8, [x0, #0xe0]
L0072  cbnz     w8, L0074
L0073  bl       ext_00016
L0074  mov      x0, x20
L0075  mov      x1, x21
L0076  mov      x2, xzr
L0077  bl       FP::op_GreaterThanOrEqual
L0078  tbz      w0, #0, L0121
L0079  ldr      x8, [x19, #0x10]
L0080  mov      w9, #1
L0081  strb     w9, [x19, #0x48]
L0082  cbz      x8, L0125
L0083  ldr      w9, [x8, #0x98]
L0084  ldr      w10, [x19, #0x30]
L0085  sub      w9, w9, w10
L0086  str      w9, [x8, #0x98]
L0087  ldr      x0, [x22]
L0088  ldr      x20, [x19, #0x40]
L0089  ldr      x21, [x19, #0x20]
L0090  ldr      w8, [x0, #0xe0]
L0091  cbnz     w8, L0093
L0092  bl       ext_00016
L0093  mov      x0, x20
L0094  mov      x1, x21
L0095  mov      x2, xzr
L0096  bl       FP::op_Subtraction
L0097  ldr      x8, [x19, #0x10]
L0098  str      x0, [x19, #0x40]
L0099  cbz      x8, L0125
L0100  ldr      x9, [x19, #0x50]
L0101  cbz      x9, L0125
L0102  ldr      x10, [x8, #0x18]
L0103  str      x10, [x9, #0x10]
L0104  ldr      w10, [x19, #0x30]
L0105  mov      x0, x8
L0106  mov      x1, xzr
L0107  str      w10, [x9, #0x18]
L0108  bl       BattlePlayer::get_Context
L0109  cbz      x0, L0125
L0110  ldr      x0, [x0, #0x78]
L0111  cbz      x0, L0125
L0112  ldr      x2, [x19, #0x50]
L0113  ldp      x19, x30, [sp, #0x20]
L0114  ldp      x21, x20, [sp, #0x10]
L0115  mov      w1, #0x428
L0116  mov      w3, #1
L0117  mov      w4, wzr
L0118  mov      x5, xzr
L0119  ldr      x22, [sp], #0x30
L0120  b        Entity::SendVisualEvent
L0121  ldp      x19, x30, [sp, #0x20]
L0122  ldp      x21, x20, [sp, #0x10]
L0123  ldr      x22, [sp], #0x30
L0124  ret
L0125  bl       ext_00011

; 101751  SFECountDownReduceTorch::OnDestroy()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  mov      x19, x0
L0003  ldr      x0, [x0, #0x10]
L0004  cbz      x0, L0020
L0005  mov      x1, xzr
L0006  bl       BattlePlayer::get_Context
L0007  cbz      x0, L0020
L0008  ldr      x0, [x19, #0x10]
L0009  cbz      x0, L0024
L0010  mov      x1, xzr
L0011  bl       BattlePlayer::get_Context
L0012  cbz      x0, L0024
L0013  ldr      x0, [x0, #0x58]
L0014  cbz      x0, L0024
L0015  add      x20, x19, #0x38
L0016  mov      x1, x20
L0017  mov      x2, xzr
L0018  bl       FTimerMgr::DestroyTimer
L0019  str      xzr, [x20]
L0020  str      xzr, [x19, #0x50]
L0021  ldp      x19, x30, [sp, #0x10]
L0022  ldr      x20, [sp], #0x20
L0023  ret
L0024  bl       ext_00011

; 101752  SFECountDownReduceTorch::.ctor()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x21, #0xa0c]
L0005  ldr      x20, [x20, #0x698]
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00001
L0009  ldr      x0, [x0, #0x698]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0xa0c]
L0013  ldr      x0, [x20]
L0014  ldr      w8, [x0, #0xe0]
L0015  cbnz     w8, L0018
L0016  bl       ext_00016
L0017  ldr      x0, [x20]
L0018  ldr      x8, [x0, #0xb8]
L0019  mov      x0, x19
L0020  mov      x1, xzr
L0021  ldr      x8, [x8, #0x30]
L0022  str      x8, [x19, #0x40]
L0023  ldp      x19, x30, [sp, #0x10]
L0024  ldp      x21, x20, [sp], #0x20
L0025  b        GamePlaySkillBase::.ctor
