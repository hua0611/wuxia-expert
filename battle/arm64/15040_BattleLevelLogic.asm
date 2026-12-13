; 101250  BattleLevelLogic::get_LogicType()
L0000  ldr      w0, [x0, #0x68]
L0001  ret

; 101251  BattleLevelLogic::GetMapInfo()
L0000  ldr      x0, [x0, #0x50]
L0001  ret

; 101252  BattleLevelLogic::GetLevelBaseCfg()
L0000  ldr      x0, [x0, #0x60]
L0001  ret

; 101253  BattleLevelLogic::GetLevelID()
L0000  ldr      x8, [x0, #0x60]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x10]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101254  BattleLevelLogic::GetDoorID()
L0000  ldr      x8, [x0, #0x60]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0xa0]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101255  BattleLevelLogic::IsBulletInView(bulletCurrPos)
L0000  sub      sp, sp, #0x70
L0001  str      x26, [sp, #0x20]
L0002  stp      x25, x24, [sp, #0x30]
L0003  stp      x23, x22, [sp, #0x40]
L0004  stp      x21, x20, [sp, #0x50]
L0005  stp      x19, x30, [sp, #0x60]
L0006  adrp     x22, ext_00000
L0007  adrp     x26, ext_00001
L0008  ldrb     w8, [x22, #0x92a]
L0009  ldr      x26, [x26, #0x698]
L0010  mov      x19, x2
L0011  mov      x20, x1
L0012  mov      x21, x0
L0013  tbnz     w8, #0, L0040
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00017
L0018  ldr      x0, [x0, #0x958]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xed0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00017
L0024  ldr      x0, [x0, #0x980]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xed8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xee0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00017
L0033  ldr      x0, [x0, #0x960]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0x778]
L0037  bl       ext_00002
L0038  mov      w8, #1
L0039  strb     w8, [x22, #0x92a]
L0040  ldr      x0, [x26]
L0041  stp      xzr, xzr, [sp, #0x10]
L0042  stp      xzr, xzr, [sp]
L0043  adrp     x23, ext_00001
L0044  ldr      w8, [x0, #0xe0]
L0045  ldr      x22, [x21, #0x70]
L0046  ldr      x23, [x23, #0x778]
L0047  cbnz     w8, L0049
L0048  bl       ext_00016
L0049  mov      x0, x22
L0050  mov      x1, xzr
L0051  bl       FP::op_UnaryNegation
L0052  ldr      x8, [x21, #0x78]
L0053  mov      x22, x0
L0054  mov      x1, xzr
L0055  mov      x0, x8
L0056  bl       FP::op_UnaryNegation
L0057  ldr      x8, [x23]
L0058  mov      x23, x0
L0059  ldr      w9, [x8, #0xe0]
L0060  cbnz     w9, L0063
L0061  mov      x0, x8
L0062  bl       ext_00016
L0063  add      x0, sp, #0x10
L0064  mov      x1, x22
L0065  mov      x2, x23
L0066  mov      x3, xzr
L0067  bl       TSVector2::.ctor
L0068  ldp      x1, x2, [x21, #0x70]
L0069  mov      x0, sp
L0070  mov      x3, xzr
L0071  bl       TSVector2::.ctor
L0072  ldp      x25, x24, [sp]
L0073  ldr      x8, [x21, #0x60]
L0074  ldp      x23, x22, [sp, #0x10]
L0075  cbz      x8, L0100
L0076  adrp     x9, ext_00191
L0077  ldr      x9, [x9, #0xed8]
L0078  ldrb     w1, [x8, #0x20]
L0079  add      x0, sp, #0x28
L0080  strh     wzr, [sp, #0x28]
L0081  ldr      x2, [x9]
L0082  bl       ext_00256
L0083  ldrh     w8, [sp, #0x28]
L0084  tst      w8, #0xff
L0085  b.eq     L0100
L0086  adrp     x9, ext_00017
L0087  ldr      x9, [x9, #0x980]
L0088  lsr      w1, w8, #8
L0089  add      x0, sp, #0x28
L0090  str      xzr, [sp, #0x28]
L0091  ldr      x2, [x9]
L0092  bl       ext_00227
L0093  ldr      x8, [sp, #0x28]
L0094  lsr      x9, x8, #0x20
L0095  cmp      x9, #0xa
L0096  b.ne     L0100
L0097  tst      w8, #0xff
L0098  b.eq     L0100
L0099  ldr      x23, [x21, #0x80]
L0100  ldr      x0, [x26]
L0101  ldr      w8, [x0, #0xe0]
L0102  cbnz     w8, L0104
L0103  bl       ext_00016
L0104  mov      x0, x20
L0105  mov      x1, x25
L0106  mov      x2, xzr
L0107  bl       FP::op_LessThanOrEqual
L0108  tbz      w0, #0, L0138
L0109  ldr      x0, [x26]
L0110  ldr      w8, [x0, #0xe0]
L0111  cbnz     w8, L0113
L0112  bl       ext_00016
L0113  mov      x0, x19
L0114  mov      x1, x24
L0115  mov      x2, xzr
L0116  bl       FP::op_LessThanOrEqual
L0117  tbz      w0, #0, L0138
L0118  ldr      x0, [x26]
L0119  ldr      w8, [x0, #0xe0]
L0120  cbnz     w8, L0122
L0121  bl       ext_00016
L0122  mov      x0, x20
L0123  mov      x1, x23
L0124  mov      x2, xzr
L0125  bl       FP::op_GreaterThanOrEqual
L0126  tbz      w0, #0, L0138
L0127  ldr      x0, [x26]
L0128  ldr      w8, [x0, #0xe0]
L0129  cbnz     w8, L0131
L0130  bl       ext_00016
L0131  mov      x0, x19
L0132  mov      x1, x22
L0133  mov      x2, xzr
L0134  bl       FP::op_GreaterThanOrEqual
L0135  tbz      w0, #0, L0138
L0136  mov      w0, #1
L0137  b        L0139
L0138  mov      w0, wzr
L0139  ldp      x19, x30, [sp, #0x60]
L0140  ldp      x21, x20, [sp, #0x50]
L0141  ldp      x23, x22, [sp, #0x40]
L0142  ldp      x25, x24, [sp, #0x30]
L0143  ldr      x26, [sp, #0x20]
L0144  add      sp, sp, #0x70
L0145  ret

; 101256  BattleLevelLogic::GetChapterType()
L0000  ldr      x8, [x0, #0x60]
L0001  cbz      x8, L0004
L0002  ldrb     w0, [x8, #0x20]
L0003  ret
L0004  mov      w0, #1
L0005  ret

; 101257  BattleLevelLogic::GetIntersectionPoint(pointOne, pointTwo, reflectNormal)
L0000  sub      sp, sp, #0x150
L0001  stp      x28, x24, [sp, #0x110]
L0002  stp      x23, x22, [sp, #0x120]
L0003  stp      x21, x20, [sp, #0x130]
L0004  stp      x19, x30, [sp, #0x140]
L0005  adrp     x21, ext_00000
L0006  stp      x1, x2, [sp, #0x100]
L0007  stp      x3, x4, [sp, #0xf0]
L0008  adrp     x23, ext_00001
L0009  ldrb     w8, [x21, #0x92b]
L0010  ldr      x23, [x23, #0x698]
L0011  mov      x19, x5
L0012  mov      x20, x0
L0013  tbnz     w8, #0, L0043
L0014  adrp     x0, ext_00001
L0015  ldr      x0, [x0, #0x698]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00017
L0018  ldr      x0, [x0, #0x958]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xed0]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00017
L0024  ldr      x0, [x0, #0x980]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xed8]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xee0]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00017
L0033  ldr      x0, [x0, #0x960]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0x778]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00001
L0039  ldr      x0, [x0, #0x688]
L0040  bl       ext_00002
L0041  mov      w8, #1
L0042  strb     w8, [x21, #0x92b]
L0043  ldr      x0, [x23]
L0044  stp      xzr, xzr, [sp, #0xe0]
L0045  stp      xzr, xzr, [sp, #0xd0]
L0046  stp      xzr, xzr, [sp, #0xc0]
L0047  stp      xzr, xzr, [sp, #0xb0]
L0048  stp      xzr, xzr, [sp, #0xa0]
L0049  stp      xzr, xzr, [sp, #0x90]
L0050  stp      xzr, xzr, [sp, #0x78]
L0051  str      xzr, [sp, #0x70]
L0052  stp      xzr, xzr, [sp, #0x58]
L0053  str      xzr, [sp, #0x50]
L0054  stp      xzr, xzr, [sp, #0x38]
L0055  str      xzr, [sp, #0x30]
L0056  stp      xzr, xzr, [sp, #0x18]
L0057  str      xzr, [sp, #0x10]
L0058  adrp     x24, ext_00001
L0059  ldr      w8, [x0, #0xe0]
L0060  ldr      x21, [x20, #0x70]
L0061  ldr      x24, [x24, #0x778]
L0062  cbnz     w8, L0064
L0063  bl       ext_00016
L0064  mov      x0, x21
L0065  mov      x1, xzr
L0066  bl       FP::op_UnaryNegation
L0067  ldr      x8, [x20, #0x78]
L0068  mov      x21, x0
L0069  mov      x1, xzr
L0070  mov      x0, x8
L0071  bl       FP::op_UnaryNegation
L0072  ldr      x8, [x24]
L0073  mov      x22, x0
L0074  ldr      w9, [x8, #0xe0]
L0075  cbnz     w9, L0078
L0076  mov      x0, x8
L0077  bl       ext_00016
L0078  add      x0, sp, #0xe0
L0079  mov      x1, x21
L0080  mov      x2, x22
L0081  mov      x3, xzr
L0082  bl       TSVector2::.ctor
L0083  ldp      x1, x2, [x20, #0x70]
L0084  add      x0, sp, #0xd0
L0085  mov      x3, xzr
L0086  bl       TSVector2::.ctor
L0087  ldr      x8, [x20, #0x60]
L0088  cbz      x8, L0131
L0089  adrp     x9, ext_00191
L0090  ldr      x9, [x9, #0xed8]
L0091  ldrb     w1, [x8, #0x20]
L0092  add      x0, sp, #8
L0093  strh     wzr, [sp, #8]
L0094  ldr      x2, [x9]
L0095  bl       ext_00256
L0096  ldrh     w8, [sp, #8]
L0097  tst      w8, #0xff
L0098  b.eq     L0131
L0099  adrp     x9, ext_00017
L0100  ldr      x9, [x9, #0x980]
L0101  lsr      w1, w8, #8
L0102  add      x0, sp, #8
L0103  str      xzr, [sp, #8]
L0104  ldr      x2, [x9]
L0105  bl       ext_00227
L0106  ldr      x8, [sp, #8]
L0107  lsr      x9, x8, #0x20
L0108  cmp      x9, #0xa
L0109  b.ne     L0131
L0110  tst      w8, #0xff
L0111  b.eq     L0131
L0112  ldr      x0, [x23]
L0113  ldp      x21, x20, [x20, #0x78]
L0114  ldr      w8, [x0, #0xe0]
L0115  cbnz     w8, L0117
L0116  bl       ext_00016
L0117  mov      x0, x21
L0118  mov      x1, xzr
L0119  bl       FP::op_UnaryNegation
L0120  ldr      x8, [x24]
L0121  mov      x21, x0
L0122  ldr      w9, [x8, #0xe0]
L0123  cbnz     w9, L0126
L0124  mov      x0, x8
L0125  bl       ext_00016
L0126  add      x0, sp, #0xe0
L0127  mov      x1, x20
L0128  mov      x2, x21
L0129  mov      x3, xzr
L0130  bl       TSVector2::.ctor
L0131  ldr      x0, [x24]
L0132  adrp     x22, ext_00001
L0133  ldp      x21, x20, [sp, #0xe0]
L0134  ldr      w8, [x0, #0xe0]
L0135  ldr      x22, [x22, #0x688]
L0136  cbnz     w8, L0138
L0137  bl       ext_00016
L0138  add      x0, sp, #0xc0
L0139  mov      x1, x21
L0140  mov      x2, x20
L0141  mov      x3, xzr
L0142  bl       TSVector2::.ctor
L0143  ldp      x2, x1, [sp, #0xd8]
L0144  add      x0, sp, #0xb0
L0145  mov      x3, xzr
L0146  bl       TSVector2::.ctor
L0147  ldp      x1, x2, [sp, #0xd0]
L0148  add      x0, sp, #0xa0
L0149  mov      x3, xzr
L0150  bl       TSVector2::.ctor
L0151  ldr      x1, [sp, #0xd0]
L0152  ldr      x2, [sp, #0xe8]
L0153  add      x0, sp, #0x90
L0154  mov      x3, xzr
L0155  bl       TSVector2::.ctor
L0156  ldr      x0, [x22]
L0157  ldr      w8, [x0, #0xe0]
L0158  cbnz     w8, L0161
L0159  bl       ext_00016
L0160  ldr      x0, [x22]
L0161  ldr      x8, [x0, #0xb8]
L0162  ldp      x3, x4, [sp, #0xb0]
L0163  add      x0, sp, #0x100
L0164  add      x1, sp, #0xf0
L0165  ldr      x9, [x8, #0x78]
L0166  ldur     q0, [x8, #0x68]
L0167  add      x2, sp, #0xc0
L0168  mov      x5, xzr
L0169  str      x9, [sp, #0x80]
L0170  str      q0, [sp, #0x70]
L0171  ldr      x9, [x8, #0xc0]
L0172  ldr      q0, [x8, #0xb0]
L0173  str      x9, [sp, #0x60]
L0174  str      q0, [sp, #0x50]
L0175  ldr      x9, [x8, #0x60]
L0176  ldr      q0, [x8, #0x50]
L0177  str      x9, [sp, #0x40]
L0178  str      q0, [sp, #0x30]
L0179  ldur     q0, [x8, #0xc8]
L0180  ldr      x8, [x8, #0xd8]
L0181  str      q0, [sp, #0x10]
L0182  str      x8, [sp, #0x20]
L0183  bl       LevelMapHelper::IsLineIntersection
L0184  tbz      w0, #0, L0188
L0185  ldr      x8, [sp, #0x80]
L0186  ldr      q0, [sp, #0x70]
L0187  b        L0217
L0188  ldp      x3, x4, [sp, #0xa0]
L0189  add      x0, sp, #0x100
L0190  add      x1, sp, #0xf0
L0191  add      x2, sp, #0xb0
L0192  mov      x5, xzr
L0193  bl       LevelMapHelper::IsLineIntersection
L0194  tbz      w0, #0, L0198
L0195  ldr      x8, [sp, #0x60]
L0196  ldr      q0, [sp, #0x50]
L0197  b        L0217
L0198  ldp      x3, x4, [sp, #0x90]
L0199  add      x0, sp, #0x100
L0200  add      x1, sp, #0xf0
L0201  add      x2, sp, #0xa0
L0202  mov      x5, xzr
L0203  bl       LevelMapHelper::IsLineIntersection
L0204  tbz      w0, #0, L0208
L0205  ldr      x8, [sp, #0x40]
L0206  ldr      q0, [sp, #0x30]
L0207  b        L0217
L0208  ldp      x3, x4, [sp, #0xc0]
L0209  add      x0, sp, #0x100
L0210  add      x1, sp, #0xf0
L0211  add      x2, sp, #0x90
L0212  mov      x5, xzr
L0213  bl       LevelMapHelper::IsLineIntersection
L0214  tbz      w0, #0, L0225
L0215  ldr      x8, [sp, #0x20]
L0216  ldr      q0, [sp, #0x10]
L0217  str      x8, [x19, #0x10]
L0218  str      q0, [x19]
L0219  ldp      x19, x30, [sp, #0x140]
L0220  ldp      x21, x20, [sp, #0x130]
L0221  ldp      x23, x22, [sp, #0x120]
L0222  ldp      x28, x24, [sp, #0x110]
L0223  add      sp, sp, #0x150
L0224  ret
L0225  ldr      x0, [x22]
L0226  ldr      w8, [x0, #0xe0]
L0227  cbnz     w8, L0230
L0228  bl       ext_00016
L0229  ldr      x0, [x22]
L0230  ldr      x8, [x0, #0xb8]
L0231  ldr      x9, [x8, #0x48]
L0232  ldur     q0, [x8, #0x38]
L0233  str      x9, [x19, #0x10]
L0234  b        L0218

; 101258  BattleLevelLogic::.ctor(context)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x22, ext_00000
L0004  adrp     x21, ext_00191
L0005  adrp     x23, ext_00001
L0006  ldrb     w8, [x22, #0x92c]
L0007  ldr      x21, [x21, #0xee8]
L0008  ldr      x23, [x23, #0x698]
L0009  mov      x20, x1
L0010  mov      x19, x0
L0011  tbnz     w8, #0, L0023
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xee8]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xef0]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0x698]
L0020  bl       ext_00002
L0021  mov      w8, #1
L0022  strb     w8, [x22, #0x92c]
L0023  ldr      x0, [x21]
L0024  adrp     x22, ext_00191
L0025  ldr      x22, [x22, #0xef0]
L0026  bl       ext_00004
L0027  mov      x1, xzr
L0028  mov      x21, x0
L0029  bl       BattleGlobalEvent::.ctor
L0030  str      x21, [x19, #0x58]
L0031  ldr      x0, [x23]
L0032  ldr      w8, [x0, #0xe0]
L0033  cbnz     w8, L0035
L0034  bl       ext_00016
L0035  mov      w0, #0xc
L0036  mov      x1, xzr
L0037  bl       FP::op_Implicit
L0038  str      x0, [x19, #0x70]
L0039  mov      w0, #7
L0040  mov      x1, xzr
L0041  bl       FP::op_Implicit
L0042  str      x0, [x19, #0x78]
L0043  mov      w0, #-1
L0044  mov      x1, xzr
L0045  bl       FP::op_Implicit
L0046  str      x0, [x19, #0x80]
L0047  ldr      x0, [x22]
L0048  bl       ext_00004
L0049  mov      x1, xzr
L0050  mov      x21, x0
L0051  bl       ext_00015
L0052  adrp     x8, ext_00160
L0053  ldr      d0, [x8, #0xb38]
L0054  mov      x0, x19
L0055  mov      x1, xzr
L0056  str      wzr, [x21, #0x18]
L0057  str      d0, [x21, #0x10]
L0058  str      x21, [x19, #0x88]
L0059  bl       Entity::.ctor
L0060  mov      x0, x19
L0061  mov      x1, x20
L0062  mov      x2, xzr
L0063  bl       Entity::InitEntity
L0064  mov      x0, x19
L0065  ldp      x19, x30, [sp, #0x20]
L0066  ldp      x21, x20, [sp, #0x10]
L0067  mov      x1, xzr
L0068  ldp      x23, x22, [sp], #0x30
L0069  b        Entity::CreateVisual

; 101259  BattleLevelLogic::get_name()
L0000  ldr      x0, [x0, #0x90]
L0001  ret

; 101260  BattleLevelLogic::GetTypeId()
L0000  mov      w0, #0xa
L0001  ret

; 101261  BattleLevelLogic::Init(battle)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x88]
L0002  cbz      x8, L0011
L0003  adrp     x9, ext_00160
L0004  ldr      d0, [x9, #0xb38]
L0005  str      wzr, [x8, #0x18]
L0006  str      d0, [x8, #0x10]
L0007  ldr      x8, [x0]
L0008  ldp      x2, x1, [x8, #0x1e8]
L0009  ldr      x30, [sp], #0x10
L0010  br       x2
L0011  bl       ext_00011

; 101262  BattleLevelLogic::GetAllBattlePlayer()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x38]
L0004  cbz      x8, L0008
L0005  ldr      x0, [x8, #0x20]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 101263  BattleLevelLogic::GetPVPBattlePlayer()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0021
L0003  mov      x19, x0
L0004  ldr      x0, [x8, #0x38]
L0005  cbz      x0, L0021
L0006  mov      x1, xzr
L0007  bl       PlayerManager::GetPlayerCnt
L0008  cmp      w0, #2
L0009  b.lt     L0018
L0010  ldr      x8, [x19, #0x10]
L0011  cbz      x8, L0021
L0012  ldr      x0, [x8, #0x38]
L0013  cbz      x0, L0021
L0014  mov      w1, #1
L0015  mov      x2, xzr
L0016  ldp      x19, x30, [sp], #0x10
L0017  b        PlayerManager::GetPlayerByIdx
L0018  mov      x0, xzr
L0019  ldp      x19, x30, [sp], #0x10
L0020  ret
L0021  bl       ext_00011

; 101264  BattleLevelLogic::GetShowIllusionEquipID()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x92d]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa90]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00001
L0010  ldr      x0, [x0, #0xa98]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x92d]
L0014  ldr      x8, [x19, #0x48]
L0015  cbz      x8, L0035
L0016  adrp     x21, ext_00001
L0017  ldr      x21, [x21, #0xa98]
L0018  mov      w20, wzr
L0019  ldr      x0, [x8, #0x90]
L0020  cbz      x0, L0035
L0021  ldr      w8, [x0, #0x18]
L0022  cmp      w20, w8
L0023  b.ge     L0036
L0024  ldr      x2, [x21]
L0025  mov      w1, w20
L0026  bl       ext_00039
L0027  cbz      x0, L0035
L0028  ldr      x8, [x0, #0x118]
L0029  cbz      x8, L0035
L0030  ldr      w0, [x8, #0x10]
L0031  cbnz     w0, L0037
L0032  ldr      x8, [x19, #0x48]
L0033  add      w20, w20, #1
L0034  cbnz     x8, L0019
L0035  bl       ext_00011
L0036  mov      w0, wzr
L0037  ldp      x19, x30, [sp, #0x10]
L0038  ldp      x21, x20, [sp], #0x20
L0039  ret

; 101265  BattleLevelLogic::GetSelfPlayerShowData()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x92e]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00191
L0007  ldr      x0, [x0, #0xef8]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x92e]
L0011  ldr      x8, [x19, #0x48]
L0012  cbz      x8, L0022
L0013  ldr      x0, [x8, #0xa0]
L0014  cbz      x0, L0022
L0015  adrp     x8, ext_00191
L0016  ldr      x8, [x8, #0xef8]
L0017  ldp      x19, x30, [sp, #0x10]
L0018  mov      w1, wzr
L0019  ldr      x2, [x8]
L0020  ldr      x20, [sp], #0x20
L0021  b        ext_00039
L0022  bl       ext_00011

; 101266  BattleLevelLogic::GetPVPPlayerShowData()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x48]
L0002  cbz      x8, L0006
L0003  ldr      x0, [x8, #0xa8]
L0004  ldr      x30, [sp], #0x10
L0005  ret
L0006  bl       ext_00011

; 101267  BattleLevelLogic::Start(startParam)
L0000  sub      sp, sp, #0x40
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x22, ext_00000
L0005  adrp     x21, ext_00191
L0006  ldrb     w8, [x22, #0x92f]
L0007  ldr      x21, [x21, #0xf00]
L0008  mov      x19, x1
L0009  mov      x20, x0
L0010  tbnz     w8, #0, L0031
L0011  adrp     x0, ext_00023
L0012  ldr      x0, [x0, #0x498]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xf00]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00018
L0018  ldr      x0, [x0, #0xb58]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00137
L0021  ldr      x0, [x0, #0x148]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xf08]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xf10]
L0028  bl       ext_00002
L0029  mov      w8, #1
L0030  strb     w8, [x22, #0x92f]
L0031  str      x19, [x20, #0x48]
L0032  ldr      x0, [x21]
L0033  bl       ext_00030
L0034  cbz      x19, L0121
L0035  cbz      x0, L0121
L0036  ldr      w1, [x19, #0x18]
L0037  adrp     x23, ext_00018
L0038  adrp     x22, ext_00137
L0039  adrp     x21, ext_00023
L0040  ldr      x23, [x23, #0xb58]
L0041  ldr      x22, [x22, #0x148]
L0042  ldr      x21, [x21, #0x498]
L0043  mov      x2, xzr
L0044  bl       LevelCfgMgr::GetLevelBaseCfg
L0045  str      x0, [x20, #0x60]
L0046  cbz      x0, L0059
L0047  ldr      w0, [x19, #0x20]
L0048  bl       BattleMapHelper::GetMapInfo
L0049  str      x0, [x20, #0x50]
L0050  cbz      x0, L0095
L0051  ldr      x8, [x20]
L0052  mov      x0, x20
L0053  ldp      x19, x30, [sp, #0x30]
L0054  ldp      x21, x20, [sp, #0x20]
L0055  ldp      x2, x1, [x8, #0x1c8]
L0056  ldp      x23, x22, [sp, #0x10]
L0057  add      sp, sp, #0x40
L0058  br       x2
L0059  ldr      x0, [x23]
L0060  mov      w1, #1
L0061  bl       ext_00007
L0062  mov      x20, x0
L0063  ldr      w8, [x19, #0x18]
L0064  ldr      x0, [x22]
L0065  add      x1, sp, #0xc
L0066  str      w8, [sp, #0xc]
L0067  bl       ext_00040
L0068  cbz      x20, L0121
L0069  mov      x19, x0
L0070  cbz      x0, L0076
L0071  ldr      x8, [x20]
L0072  mov      x0, x19
L0073  ldr      x1, [x8, #0x40]
L0074  bl       ext_00019
L0075  cbz      x0, L0123
L0076  ldr      w8, [x20, #0x18]
L0077  cbz      w8, L0122
L0078  str      x19, [x20, #0x20]
L0079  ldr      x0, [x21]
L0080  adrp     x19, ext_00191
L0081  ldr      w8, [x0, #0xe0]
L0082  ldr      x19, [x19, #0xf08]
L0083  cbnz     w8, L0085
L0084  bl       ext_00016
L0085  ldr      x0, [x19]
L0086  mov      x1, x20
L0087  mov      x2, xzr
L0088  bl       ext_00262
L0089  ldp      x19, x30, [sp, #0x30]
L0090  ldp      x21, x20, [sp, #0x20]
L0091  ldp      x23, x22, [sp, #0x10]
L0092  mov      w0, wzr
L0093  add      sp, sp, #0x40
L0094  ret
L0095  ldr      x0, [x23]
L0096  mov      w1, #1
L0097  bl       ext_00007
L0098  mov      x20, x0
L0099  ldr      w8, [x19, #0x20]
L0100  ldr      x0, [x22]
L0101  add      x1, sp, #8
L0102  str      w8, [sp, #8]
L0103  bl       ext_00040
L0104  cbz      x20, L0121
L0105  mov      x19, x0
L0106  cbz      x0, L0112
L0107  ldr      x8, [x20]
L0108  mov      x0, x19
L0109  ldr      x1, [x8, #0x40]
L0110  bl       ext_00019
L0111  cbz      x0, L0123
L0112  ldr      w8, [x20, #0x18]
L0113  cbz      w8, L0122
L0114  str      x19, [x20, #0x20]
L0115  ldr      x0, [x21]
L0116  adrp     x19, ext_00191
L0117  ldr      w8, [x0, #0xe0]
L0118  ldr      x19, [x19, #0xf10]
L0119  cbnz     w8, L0085
L0120  b        L0084
L0121  bl       ext_00011
L0122  bl       ext_00012
L0123  bl       ext_00020
L0124  mov      x1, xzr
L0125  bl       ext_00021

; 101268  BattleLevelLogic::AfterCreateBattlePlayer()
L0000  ldr      x8, [x0]
L0001  ldp      x2, x1, [x8, #0x1d8]
L0002  br       x2

; 101269  BattleLevelLogic::StartSpawn()
L0000  ldr      x8, [x0]
L0001  ldr      x2, [x8, #0x268]
L0002  ldr      x1, [x8, #0x270]
L0003  br       x2

; 101270  BattleLevelLogic::Update()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       Entity::FlushVisualEvent
L0004  ldr      x8, [x19]
L0005  mov      x0, x19
L0006  ldr      x2, [x8, #0x208]
L0007  ldr      x1, [x8, #0x210]
L0008  ldp      x19, x30, [sp], #0x10
L0009  br       x2

; 101271  BattleLevelLogic::Destroy()
L0000  stp      x19, x30, [sp, #-0x10]!
L0001  mov      x1, xzr
L0002  mov      x19, x0
L0003  bl       Entity::DestoryVisual
L0004  ldr      x8, [x19]
L0005  mov      x0, x19
L0006  ldp      x9, x1, [x8, #0x1f8]
L0007  blr      x9
L0008  str      xzr, [x19, #0x98]
L0009  str      xzr, [x19, #0x60]
L0010  stp      xzr, xzr, [x19, #0x48]
L0011  ldp      x19, x30, [sp], #0x10
L0012  ret

; 101272  BattleLevelLogic::IsTimeOver()
L0000  mov      w0, #1
L0001  ret

; 101273  BattleLevelLogic::OnStart()
L0000  mov      w0, #1
L0001  ret

; 101274  BattleLevelLogic::OnAfterCreateBattlePlayer()
L0000  ret

; 101275  BattleLevelLogic::OnInit()
L0000  mov      w0, #1
L0001  ret

; 101276  BattleLevelLogic::OnDestroy()
L0000  ret

; 101277  BattleLevelLogic::OnUpdate()
L0000  ret

; 101278  BattleLevelLogic::OnBeforeBattleWin()
L0000  ret

; 101279  BattleLevelLogic::ProcessBattleFin()
L0000  ret

; 101280  BattleLevelLogic::BattleFinish(isReVive)
L0000  ret

; 101281  BattleLevelLogic::StartRandomSkillOperate()
L0000  ret

; 101282  BattleLevelLogic::SummonWave(waveID)
L0000  ret

; 101283  BattleLevelLogic::OnStartSpawn()
L0000  ret

; 101284  BattleLevelLogic::GetRefreshMonsterTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0x930]
L0005  ldr      x19, [x19, #0x698]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x930]
L0012  ldr      x0, [x19]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0017
L0015  bl       ext_00016
L0016  ldr      x0, [x19]
L0017  ldr      x8, [x0, #0xb8]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x0, [x8, #0x30]
L0020  ldr      x20, [sp], #0x20
L0021  ret

; 101285  BattleLevelLogic::GetKillMonsterNumber()
L0000  mov      w0, wzr
L0001  ret

; 101286  BattleLevelLogic::GetShowWaveTotalNum()
L0000  mov      w0, wzr
L0001  ret

; 101287  BattleLevelLogic::GetCurShowWaveNum()
L0000  mov      w0, wzr
L0001  ret

; 101288  BattleLevelLogic::GetKillBossNumber()
L0000  mov      w0, wzr
L0001  ret

; 101289  BattleLevelLogic::AddPlaySkillAction(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x931]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x368]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x931]
L0013  ldr      x0, [x19, #0x98]
L0014  cbz      x0, L0035
L0015  mov      x1, x20
L0016  mov      x2, xzr
L0017  bl       ext_00109
L0018  cbz      x0, L0037
L0019  adrp     x22, ext_00137
L0020  ldr      x22, [x22, #0x368]
L0021  mov      x20, x0
L0022  ldr      x21, [x22]
L0023  mov      x1, x21
L0024  bl       ext_00019
L0025  cbz      x0, L0042
L0026  str      x0, [x19, #0x98]
L0027  ldr      x19, [x22]
L0028  mov      x0, x20
L0029  mov      x1, x19
L0030  bl       ext_00019
L0031  cbnz     x0, L0038
L0032  mov      x0, x20
L0033  mov      x1, x19
L0034  bl       ext_00111
L0035  str      x20, [x19, #0x98]
L0036  b        L0038
L0037  str      xzr, [x19, #0x98]
L0038  ldp      x19, x30, [sp, #0x20]
L0039  ldp      x21, x20, [sp, #0x10]
L0040  ldr      x22, [sp], #0x30
L0041  ret
L0042  mov      x0, x20
L0043  mov      x1, x21
L0044  bl       ext_00111

; 101290  BattleLevelLogic::RemovePlaySkillAction(action)
L0000  str      x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x21, ext_00000
L0004  ldrb     w8, [x21, #0x932]
L0005  mov      x20, x1
L0006  mov      x19, x0
L0007  tbnz     w8, #0, L0013
L0008  adrp     x0, ext_00137
L0009  ldr      x0, [x0, #0x368]
L0010  bl       ext_00002
L0011  mov      w8, #1
L0012  strb     w8, [x21, #0x932]
L0013  ldr      x0, [x19, #0x98]
L0014  cbz      x0, L0036
L0015  mov      x1, x20
L0016  mov      x2, xzr
L0017  bl       ext_00112
L0018  cbz      x0, L0035
L0019  adrp     x22, ext_00137
L0020  ldr      x22, [x22, #0x368]
L0021  mov      x20, x0
L0022  ldr      x21, [x22]
L0023  mov      x1, x21
L0024  bl       ext_00019
L0025  cbz      x0, L0040
L0026  str      x0, [x19, #0x98]
L0027  ldr      x19, [x22]
L0028  mov      x0, x20
L0029  mov      x1, x19
L0030  bl       ext_00019
L0031  cbnz     x0, L0036
L0032  mov      x0, x20
L0033  mov      x1, x19
L0034  bl       ext_00111
L0035  str      xzr, [x19, #0x98]
L0036  ldp      x19, x30, [sp, #0x20]
L0037  ldp      x21, x20, [sp, #0x10]
L0038  ldr      x22, [sp], #0x30
L0039  ret
L0040  mov      x0, x20
L0041  mov      x1, x21
L0042  bl       ext_00111

; 101291  BattleLevelLogic::TriggerPlaySkillEvent(actror, skillId)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0]
L0003  mov      w19, w2
L0004  mov      x21, x0
L0005  mov      x20, x1
L0006  ldr      x9, [x8, #0x2d8]
L0007  ldr      x3, [x8, #0x2e0]
L0008  blr      x9
L0009  ldr      x8, [x21, #0x98]
L0010  cbz      x8, L0019
L0011  ldr      x4, [x8, #0x18]
L0012  ldr      x0, [x8, #0x40]
L0013  ldr      x3, [x8, #0x28]
L0014  mov      w2, w19
L0015  ldp      x19, x30, [sp, #0x10]
L0016  mov      x1, x20
L0017  ldp      x21, x20, [sp], #0x20
L0018  br       x4
L0019  ldp      x19, x30, [sp, #0x10]
L0020  ldp      x21, x20, [sp], #0x20
L0021  ret

; 101292  BattleLevelLogic::TriggerSkillEvent(actror, skill)
L0000  ret

; 101293  BattleLevelLogic::GetMonsterList()
L0000  mov      x0, xzr
L0001  ret

; 101294  BattleLevelLogic::GetCurMonsterNum()
L0000  mov      w0, wzr
L0001  ret

; 101295  BattleLevelLogic::IsGuide()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0006
L0002  ldrb     w8, [x8, #0x11]
L0003  cmp      w8, #0
L0004  cset     w0, ne
L0005  ret
L0006  mov      w0, wzr
L0007  ret

; 101296  BattleLevelLogic::GetSelectSkillID()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x50]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101297  BattleLevelLogic::GetMonsterBuffIdList()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0xd0]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 101298  BattleLevelLogic::GetBossBuffIdList()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0xd8]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 101299  BattleLevelLogic::GetClimbTowerBuffDay()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x68]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101300  BattleLevelLogic::GetBossRemainHp()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x933]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa50]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x933]
L0011  ldr      x8, [x19, #0x48]
L0012  cbz      x8, L0015
L0013  ldp      x0, x1, [x8, #0x70]
L0014  b        L0024
L0015  adrp     x8, ext_00001
L0016  ldr      x8, [x8, #0xa50]
L0017  ldr      x0, [x8]
L0018  ldr      w8, [x0, #0xe0]
L0019  cbnz     w8, L0021
L0020  bl       ext_00016
L0021  mov      w0, wzr
L0022  mov      x1, xzr
L0023  bl       Int128::op_Implicit
L0024  ldp      x19, x30, [sp, #0x10]
L0025  ldr      x20, [sp], #0x20
L0026  ret

; 101301  BattleLevelLogic::GetMosterFightBuffID()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x54]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101302  BattleLevelLogic::GetGrottoStartData()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0xb8]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 101303  BattleLevelLogic::GetSeasonPveStartData()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      x0, [x8, #0xc8]
L0003  ret
L0004  mov      x0, xzr
L0005  ret

; 101304  BattleLevelLogic::GetSvrOpenTimeDay()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x6c]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101305  BattleLevelLogic::GetBossBattleCountdown()
L0000  ldr      x8, [x0, #0x48]
L0001  cbz      x8, L0004
L0002  ldr      w0, [x8, #0x88]
L0003  ret
L0004  mov      w0, wzr
L0005  ret

; 101306  BattleLevelLogic::GetLevelTotalTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x19, #0x934]
L0005  ldr      x20, [x20, #0x698]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x934]
L0012  ldr      x0, [x20]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0016
L0015  bl       ext_00016
L0016  ldp      x19, x30, [sp, #0x10]
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  ldr      x20, [sp], #0x20
L0020  b        FP::op_Implicit

; 101307  BattleLevelLogic::GetShowWaveNum()
L0000  mov      w0, wzr
L0001  ret

; 101308  BattleLevelLogic::GetBattleLogicData()
L0000  ldr      x0, [x0, #0x88]
L0001  ret

; 101309  BattleLevelLogic::GetCurIntroduceMonsterID()
L0000  mov      w0, wzr
L0001  ret

; 101310  BattleLevelLogic::GetBattleMaxTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00191
L0004  ldrb     w8, [x19, #0x935]
L0005  ldr      x20, [x20, #0xb80]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xb80]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x935]
L0012  ldr      x0, [x20]
L0013  bl       ext_00030
L0014  cbz      x0, L0019
L0015  ldr      x0, [x0, #0x10]
L0016  ldp      x19, x30, [sp, #0x10]
L0017  ldr      x20, [sp], #0x20
L0018  ret
L0019  bl       ext_00011

; 101311  BattleLevelLogic::GetBattleFightTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  adrp     x19, ext_00001
L0004  ldrb     w8, [x20, #0x936]
L0005  ldr      x19, [x19, #0x698]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x20, #0x936]
L0012  ldr      x0, [x19]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0017
L0015  bl       ext_00016
L0016  ldr      x0, [x19]
L0017  ldr      x8, [x0, #0xb8]
L0018  ldp      x19, x30, [sp, #0x10]
L0019  ldr      x0, [x8, #0x30]
L0020  ldr      x20, [sp], #0x20
L0021  ret

; 101312  BattleLevelLogic::GetBattlePlayer(roleId)
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x0, [x8, #0x38]
L0004  cbz      x0, L0008
L0005  mov      x2, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        PlayerManager::GetPlayerByRoleID
L0008  bl       ext_00011

; 101313  BattleLevelLogic::CurBattleType()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0008
L0003  ldr      x8, [x8, #0x28]
L0004  cbz      x8, L0008
L0005  ldr      w0, [x8, #0x38]
L0006  ldr      x30, [sp], #0x10
L0007  ret
L0008  bl       ext_00011

; 101314  BattleLevelLogic::OnHeroSelected()
L0000  b        BattleLevelLogic::AddSeasonPveBuff

; 101315  BattleLevelLogic::OnSmallGameMoveWeapon(gid, isMoveToSelectArea, selectGridIDList)
L0000  ret

; 101316  BattleLevelLogic::OnSmallGameReRandomWeapon()
L0000  ret

; 101317  BattleLevelLogic::GameStart()
L0000  sub      sp, sp, #0x80
L0001  stp      x28, x27, [sp, #0x20]
L0002  stp      x26, x25, [sp, #0x30]
L0003  stp      x24, x23, [sp, #0x40]
L0004  stp      x22, x21, [sp, #0x50]
L0005  stp      x20, x19, [sp, #0x60]
L0006  stp      x29, x30, [sp, #0x70]
L0007  adrp     x20, ext_00000
L0008  ldrb     w8, [x20, #0x937]
L0009  mov      x19, x0
L0010  tbnz     w8, #0, L0073
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xf40]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xf48]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00191
L0018  ldr      x0, [x0, #0xf18]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xe70]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xf50]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xf58]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00191
L0030  ldr      x0, [x0, #0xf60]
L0031  bl       ext_00002
L0032  adrp     x0, ext_00001
L0033  ldr      x0, [x0, #0xa80]
L0034  bl       ext_00002
L0035  adrp     x0, ext_00001
L0036  ldr      x0, [x0, #0x9d8]
L0037  bl       ext_00002
L0038  adrp     x0, ext_00191
L0039  ldr      x0, [x0, #0xf68]
L0040  bl       ext_00002
L0041  adrp     x0, ext_00191
L0042  ldr      x0, [x0, #0xf70]
L0043  bl       ext_00002
L0044  adrp     x0, ext_00001
L0045  ldr      x0, [x0, #0xa88]
L0046  bl       ext_00002
L0047  adrp     x0, ext_00191
L0048  ldr      x0, [x0, #0xf78]
L0049  bl       ext_00002
L0050  adrp     x0, ext_00001
L0051  ldr      x0, [x0, #0x9e0]
L0052  bl       ext_00002
L0053  adrp     x0, ext_00017
L0054  ldr      x0, [x0, #0x958]
L0055  bl       ext_00002
L0056  adrp     x0, ext_00191
L0057  ldr      x0, [x0, #0xed0]
L0058  bl       ext_00002
L0059  adrp     x0, ext_00017
L0060  ldr      x0, [x0, #0x980]
L0061  bl       ext_00002
L0062  adrp     x0, ext_00191
L0063  ldr      x0, [x0, #0xed8]
L0064  bl       ext_00002
L0065  adrp     x0, ext_00191
L0066  ldr      x0, [x0, #0xee0]
L0067  bl       ext_00002
L0068  adrp     x0, ext_00017
L0069  ldr      x0, [x0, #0x960]
L0070  bl       ext_00002
L0071  mov      w8, #1
L0072  strb     w8, [x20, #0x937]
L0073  ldr      x8, [x19, #0x60]
L0074  cbz      x8, L0098
L0075  ldrb     w1, [x8, #0x20]
L0076  adrp     x8, ext_00191
L0077  ldr      x8, [x8, #0xed8]
L0078  add      x0, sp, #0x18
L0079  strh     wzr, [sp, #0x18]
L0080  ldr      x2, [x8]
L0081  bl       ext_00256
L0082  ldrh     w8, [sp, #0x18]
L0083  tst      w8, #0xff
L0084  b.eq     L0098
L0085  adrp     x9, ext_00017
L0086  ldr      x9, [x9, #0x980]
L0087  lsr      w1, w8, #8
L0088  add      x0, sp, #0x18
L0089  str      xzr, [sp, #0x18]
L0090  ldr      x2, [x9]
L0091  bl       ext_00227
L0092  ldr      x8, [sp, #0x18]
L0093  lsr      x9, x8, #0x20
L0094  cmp      x9, #0xa
L0095  b.ne     L0098
L0096  tst      w8, #0xff
L0097  b.ne     L0641
L0098  ldr      x8, [x19, #0x10]
L0099  cbz      x8, L0654
L0100  ldr      x0, [x8, #0x38]
L0101  cbz      x0, L0654
L0102  mov      x1, xzr
L0103  bl       PlayerManager::GetPlayerCnt
L0104  cmp      w0, #1
L0105  str      w0, [sp, #8]
L0106  b.lt     L0639
L0107  str      xzr, [sp, #0x10]
L0108  adrp     x20, ext_00001
L0109  adrp     x29, ext_00191
L0110  adrp     x21, ext_00191
L0111  adrp     x27, ext_00191
L0112  ldr      x20, [x20, #0x9e0]
L0113  ldr      x29, [x29, #0xe70]
L0114  ldr      x21, [x21, #0xf40]
L0115  ldr      x27, [x27, #0xf70]
L0116  mov      w23, wzr
L0117  ldr      x8, [x19, #0x10]
L0118  cbz      x8, L0654
L0119  ldr      x0, [x8, #0x38]
L0120  cbz      x0, L0654
L0121  mov      w1, w23
L0122  mov      x2, xzr
L0123  bl       PlayerManager::GetPlayerByIdx
L0124  cbz      x0, L0654
L0125  ldr      x8, [x0, #0x50]
L0126  mov      x22, x0
L0127  cbz      x8, L0654
L0128  strb     wzr, [x8, #0x98]
L0129  ldr      x8, [x19, #0x60]
L0130  str      w23, [sp, #0xc]
L0131  cbz      x8, L0167
L0132  ldrb     w8, [x8, #0x20]
L0133  cmp      w8, #0x19
L0134  b.ne     L0167
L0135  ldr      x23, [x22, #0x28]
L0136  cbz      x23, L0654
L0137  ldr      x0, [x23, #0x28]
L0138  cbz      x0, L0174
L0139  ldr      w8, [x0, #0x18]
L0140  cmp      w8, #1
L0141  b.lt     L0174
L0142  ldr      x2, [x20]
L0143  mov      w1, wzr
L0144  bl       ext_00039
L0145  cbz      x0, L0654
L0146  ldr      w1, [x0, #0x14]
L0147  mov      x0, x23
L0148  mov      x2, xzr
L0149  bl       BattleHeroMgr::OnSelectHero
L0150  ldr      x0, [x22, #0x28]
L0151  cbz      x0, L0654
L0152  mov      x1, xzr
L0153  bl       BattleHeroMgr::CreateOtherHeros
L0154  ldr      x8, [x19, #0x10]
L0155  cbz      x8, L0654
L0156  ldr      x0, [x8, #0x78]
L0157  cbz      x0, L0654
L0158  ldr      x8, [x0]
L0159  ldr      x9, [x8, #0x348]
L0160  ldr      x1, [x8, #0x350]
L0161  blr      x9
L0162  ldr      x8, [x22, #0x50]
L0163  cbz      x8, L0654
L0164  mov      w9, #1
L0165  strb     w9, [x8, #0x98]
L0166  b        L0174
L0167  ldr      w8, [x19, #0x68]
L0168  cmp      w8, #4
L0169  b.eq     L0174
L0170  ldr      x0, [x22, #0x28]
L0171  cbz      x0, L0654
L0172  mov      x1, xzr
L0173  bl       BattleHeroMgr::SelectHero
L0174  ldr      x8, [x22, #0xd8]
L0175  cbz      x8, L0654
L0176  ldr      x8, [x8, #0xb8]
L0177  cbz      x8, L0654
L0178  ldr      x23, [x8, #0x18]
L0179  cbz      x23, L0201
L0180  ldr      w8, [x23, #0x18]
L0181  cmp      w8, #1
L0182  b.lt     L0201
L0183  mov      x24, xzr
L0184  add      x25, x23, #0x20
L0185  ldr      x0, [x29]
L0186  bl       ext_00030
L0187  ldr      w8, [x23, #0x18]
L0188  cmp      x24, x8
L0189  b.hs     L0655
L0190  cbz      x0, L0654
L0191  ldr      w1, [x25, x24, lsl #2]
L0192  mov      x2, xzr
L0193  bl       HeroConfigMgr::TryGetSpecialTalentSkillConfig
L0194  mov      w1, w0
L0195  mov      x2, x22
L0196  bl       BattleLevelLogic::AddPlaySkillCfg
L0197  ldrsw    x8, [x23, #0x18]
L0198  add      x24, x24, #1
L0199  cmp      x24, x8
L0200  b.lt     L0185
L0201  adrp     x8, ext_00191
L0202  ldr      x8, [x8, #0xf18]
L0203  ldr      x0, [x8]
L0204  bl       ext_00030
L0205  ldr      x8, [x19, #0x48]
L0206  cbz      x8, L0210
L0207  ldr      w1, [x8, #0x50]
L0208  cbnz     x0, L0212
L0209  b        L0654
L0210  mov      w1, wzr
L0211  cbz      x0, L0654
L0212  mov      x2, xzr
L0213  bl       BattleConfigMgr::GetGamePlaySkillGroupCfg
L0214  cbz      x0, L0222
L0215  ldr      w1, [x0, #0x18]
L0216  mov      x2, x22
L0217  mov      x23, x0
L0218  bl       BattleLevelLogic::AddPlaySkillCfg
L0219  ldr      w1, [x23, #0x1c]
L0220  mov      x2, x22
L0221  bl       BattleLevelLogic::AddPlaySkillCfg
L0222  ldr      x24, [x19, #0x60]
L0223  cbz      x24, L0256
L0224  ldr      x8, [x24, #0xa8]
L0225  cbz      x8, L0654
L0226  mov      x25, xzr
L0227  ldr      w9, [x8, #0x18]
L0228  cmp      x25, w9, sxtw
L0229  b.ge     L0256
L0230  cmp      x25, x9
L0231  b.hs     L0655
L0232  add      x8, x8, x25, lsl #2
L0233  ldr      w23, [x8, #0x20]
L0234  cmp      w23, #1
L0235  b.lt     L0252
L0236  adrp     x8, ext_00191
L0237  ldr      x8, [x8, #0xf18]
L0238  ldr      x0, [x8]
L0239  bl       ext_00030
L0240  cbz      x0, L0654
L0241  mov      w1, w23
L0242  mov      x2, xzr
L0243  bl       BattleConfigMgr::GetGamePlaySkillGroupCfg
L0244  cbz      x0, L0252
L0245  ldr      w1, [x0, #0x18]
L0246  mov      x2, x22
L0247  mov      x23, x0
L0248  bl       BattleLevelLogic::AddPlaySkillCfg
L0249  ldr      w1, [x23, #0x1c]
L0250  mov      x2, x22
L0251  bl       BattleLevelLogic::AddPlaySkillCfg
L0252  ldr      x8, [x24, #0xa8]
L0253  add      x25, x25, #1
L0254  cbnz     x8, L0227
L0255  b        L0654
L0256  ldr      x8, [x19, #0x48]
L0257  cbz      x8, L0294
L0258  ldr      w8, [x8, #0x68]
L0259  sub      w23, w8, #1
L0260  cmp      w23, #2
L0261  b.hi     L0287
L0262  adrp     x8, ext_00191
L0263  ldr      x8, [x8, #0xf18]
L0264  ldr      x0, [x8]
L0265  bl       ext_00030
L0266  ldr      x8, [x19, #0x48]
L0267  cbz      x8, L0271
L0268  ldr      w1, [x8, #0x6c]
L0269  cbnz     x0, L0273
L0270  b        L0654
L0271  mov      w1, wzr
L0272  cbz      x0, L0654
L0273  mov      x2, xzr
L0274  bl       BattleConfigMgr::GetClimbTowerFaceDifficultCfg
L0275  cbz      x0, L0287
L0276  ldr      x8, [x0, #0x18]
L0277  cbz      x8, L0654
L0278  ldr      w9, [x8, #0x18]
L0279  cmp      w23, w9
L0280  b.hs     L0655
L0281  add      x8, x8, w23, sxtw #3
L0282  ldr      x8, [x8, #0x20]
L0283  cbz      x8, L0654
L0284  ldr      w1, [x8, #0x10]
L0285  mov      x2, x22
L0286  bl       BattleLevelLogic::AddPlaySkillCfg
L0287  ldr      x8, [x19, #0x48]
L0288  cbz      x8, L0294
L0289  ldr      w1, [x8, #0x54]
L0290  cmp      w1, #1
L0291  b.lt     L0294
L0292  mov      x2, x22
L0293  bl       BattleLevelLogic::AddPlaySkillCfg
L0294  ldr      x8, [x22, #0xd8]
L0295  cbz      x8, L0654
L0296  ldr      x23, [x8, #0xd8]
L0297  cbz      x23, L0317
L0298  ldr      w9, [x23, #0x18]
L0299  cmp      w9, #1
L0300  b.lt     L0317
L0301  adrp     x25, ext_00001
L0302  ldr      x25, [x25, #0xa88]
L0303  mov      w24, wzr
L0304  ldr      x2, [x25]
L0305  mov      x0, x23
L0306  mov      w1, w24
L0307  bl       ext_00038
L0308  mov      w1, w0
L0309  mov      x2, x22
L0310  bl       BattleLevelLogic::AddPlaySkillCfg
L0311  ldr      w8, [x23, #0x18]
L0312  add      w24, w24, #1
L0313  cmp      w24, w8
L0314  b.lt     L0304
L0315  ldr      x8, [x22, #0xd8]
L0316  cbz      x8, L0654
L0317  ldr      w9, [x19, #0x68]
L0318  cmp      w9, #4
L0319  b.ne     L0340
L0320  adrp     x25, ext_00001
L0321  ldr      x23, [x8, #0xe0]
L0322  ldr      x25, [x25, #0xa88]
L0323  cbz      x23, L0359
L0324  ldr      w8, [x23, #0x18]
L0325  cmp      w8, #1
L0326  b.lt     L0359
L0327  mov      w24, wzr
L0328  ldr      x2, [x25]
L0329  mov      x0, x23
L0330  mov      w1, w24
L0331  bl       ext_00038
L0332  mov      w1, w0
L0333  mov      x2, x22
L0334  bl       BattleLevelLogic::AddPlaySkillCfg
L0335  ldr      w8, [x23, #0x18]
L0336  add      w24, w24, #1
L0337  cmp      w24, w8
L0338  b.lt     L0328
L0339  b        L0359
L0340  adrp     x25, ext_00001
L0341  ldr      x23, [x8, #0xe8]
L0342  ldr      x25, [x25, #0xa88]
L0343  cbz      x23, L0359
L0344  ldr      w8, [x23, #0x18]
L0345  cmp      w8, #1
L0346  b.lt     L0359
L0347  mov      w24, wzr
L0348  ldr      x2, [x25]
L0349  mov      x0, x23
L0350  mov      w1, w24
L0351  bl       ext_00038
L0352  mov      w1, w0
L0353  mov      x2, x22
L0354  bl       BattleLevelLogic::AddPlaySkillCfg
L0355  ldr      w8, [x23, #0x18]
L0356  add      w24, w24, #1
L0357  cmp      w24, w8
L0358  b.lt     L0348
L0359  ldr      x8, [x19, #0x60]
L0360  ldr      x23, [sp, #0x10]
L0361  cmp      x8, #0
L0362  csel     x23, x23, x8, eq
L0363  str      x23, [sp, #0x10]
L0364  cbz      x8, L0392
L0365  cbz      x23, L0654
L0366  adrp     x8, ext_00191
L0367  ldrb     w1, [x23, #0x20]
L0368  ldr      x8, [x8, #0xed8]
L0369  add      x0, sp, #0x18
L0370  strh     wzr, [sp, #0x18]
L0371  ldr      x2, [x8]
L0372  bl       ext_00256
L0373  ldrh     w8, [sp, #0x18]
L0374  tst      w8, #0xff
L0375  b.eq     L0392
L0376  adrp     x9, ext_00017
L0377  ldr      x9, [x9, #0x980]
L0378  lsr      w1, w8, #8
L0379  add      x0, sp, #0x18
L0380  str      xzr, [sp, #0x18]
L0381  ldr      x2, [x9]
L0382  bl       ext_00227
L0383  ldr      x8, [sp, #0x18]
L0384  lsr      x9, x8, #0x20
L0385  cmp      x9, #0x12
L0386  b.ne     L0392
L0387  tst      w8, #0xff
L0388  b.eq     L0392
L0389  ldr      x8, [x22, #0xd8]
L0390  cbnz     x8, L0422
L0391  b        L0654
L0392  ldr      x8, [x22, #0xd8]
L0393  cbz      x8, L0654
L0394  mov      w23, wzr
L0395  ldr      x0, [x8, #0x30]
L0396  cbz      x0, L0654
L0397  ldr      w9, [x0, #0x18]
L0398  cmp      w23, w9
L0399  b.ge     L0422
L0400  ldr      x2, [x20]
L0401  mov      w1, w23
L0402  bl       ext_00039
L0403  ldr      x8, [x29]
L0404  mov      x24, x0
L0405  mov      x0, x8
L0406  bl       ext_00030
L0407  cbz      x24, L0654
L0408  cbz      x0, L0654
L0409  ldr      w2, [x24, #0x24]
L0410  ldr      w1, [x24, #0x14]
L0411  mov      x3, xzr
L0412  bl       HeroConfigMgr::GetHeroStarGrowUpConfig
L0413  cbz      x0, L0418
L0414  ldr      w1, [x0, #0x20]
L0415  cbz      w1, L0418
L0416  mov      x2, x22
L0417  bl       BattleLevelLogic::AddPlaySkillCfg
L0418  ldr      x8, [x22, #0xd8]
L0419  add      w23, w23, #1
L0420  cbnz     x8, L0395
L0421  b        L0654
L0422  mov      w23, wzr
L0423  ldr      x0, [x8, #0x38]
L0424  cbz      x0, L0654
L0425  ldr      w9, [x0, #0x18]
L0426  cmp      w23, w9
L0427  b.ge     L0450
L0428  ldr      x2, [x20]
L0429  mov      w1, w23
L0430  bl       ext_00039
L0431  ldr      x8, [x29]
L0432  mov      x24, x0
L0433  mov      x0, x8
L0434  bl       ext_00030
L0435  cbz      x24, L0654
L0436  cbz      x0, L0654
L0437  ldr      w2, [x24, #0x24]
L0438  ldr      w1, [x24, #0x14]
L0439  mov      x3, xzr
L0440  bl       HeroConfigMgr::GetHeroStarGrowUpConfig
L0441  cbz      x0, L0446
L0442  ldr      w1, [x0, #0x20]
L0443  cbz      w1, L0446
L0444  mov      x2, x22
L0445  bl       BattleLevelLogic::AddPlaySkillCfg
L0446  ldr      x8, [x22, #0xd8]
L0447  add      w23, w23, #1
L0448  cbnz     x8, L0423
L0449  b        L0654
L0450  mov      w23, wzr
L0451  ldr      x0, [x8, #0x60]
L0452  cbz      x0, L0654
L0453  ldr      w9, [x0, #0x18]
L0454  cmp      w23, w9
L0455  b.ge     L0535
L0456  adrp     x8, ext_00191
L0457  ldr      x8, [x8, #0xf68]
L0458  mov      w1, w23
L0459  ldr      x2, [x8]
L0460  bl       ext_00039
L0461  ldr      x8, [x21]
L0462  mov      x24, x0
L0463  mov      x0, x8
L0464  bl       ext_00030
L0465  cbz      x24, L0654
L0466  cbz      x0, L0654
L0467  ldp      w2, w3, [x24, #0x14]
L0468  ldr      w1, [x24, #0x10]
L0469  mov      x4, xzr
L0470  bl       WarPartnerConfigMgr::GetWarPartnerUpQualityConfig
L0471  cbz      x0, L0489
L0472  ldr      x8, [x0, #0x20]
L0473  mov      x25, x0
L0474  cbz      x8, L0654
L0475  mov      x26, xzr
L0476  ldr      w9, [x8, #0x18]
L0477  cmp      x26, w9, sxtw
L0478  b.ge     L0489
L0479  cmp      x26, x9
L0480  b.hs     L0655
L0481  add      x8, x8, x26, lsl #2
L0482  ldr      w1, [x8, #0x20]
L0483  mov      x2, x22
L0484  bl       BattleLevelLogic::AddPlaySkillCfg
L0485  ldr      x8, [x25, #0x20]
L0486  add      x26, x26, #1
L0487  cbnz     x8, L0476
L0488  b        L0654
L0489  ldr      x24, [x24, #0x20]
L0490  cbz      x24, L0654
L0491  ldr      w8, [x24, #0x18]
L0492  cmp      w8, #1
L0493  b.lt     L0531
L0494  mov      w25, wzr
L0495  ldr      x2, [x27]
L0496  mov      x0, x24
L0497  mov      w1, w25
L0498  bl       ext_00039
L0499  ldr      x8, [x21]
L0500  mov      x26, x0
L0501  mov      x0, x8
L0502  bl       ext_00030
L0503  cbz      x26, L0654
L0504  cbz      x0, L0654
L0505  ldp      w2, w3, [x26, #0x18]
L0506  ldr      w1, [x26, #0x14]
L0507  mov      x4, xzr
L0508  bl       WarPartnerConfigMgr::GetLinkSkillConfig
L0509  cbz      x0, L0527
L0510  ldr      x8, [x0, #0x28]
L0511  mov      x26, x0
L0512  cbz      x8, L0654
L0513  mov      x28, xzr
L0514  ldr      w9, [x8, #0x18]
L0515  cmp      x28, w9, sxtw
L0516  b.ge     L0527
L0517  cmp      x28, x9
L0518  b.hs     L0655
L0519  add      x8, x8, x28, lsl #2
L0520  ldr      w1, [x8, #0x20]
L0521  mov      x2, x22
L0522  bl       BattleLevelLogic::AddPlaySkillCfg
L0523  ldr      x8, [x26, #0x28]
L0524  add      x28, x28, #1
L0525  cbnz     x8, L0514
L0526  b        L0654
L0527  ldr      w8, [x24, #0x18]
L0528  add      w25, w25, #1
L0529  cmp      w25, w8
L0530  b.lt     L0495
L0531  ldr      x8, [x22, #0xd8]
L0532  add      w23, w23, #1
L0533  cbnz     x8, L0451
L0534  b        L0654
L0535  mov      w23, wzr
L0536  ldr      x9, [x8, #0x118]
L0537  cbz      x9, L0654
L0538  ldr      x0, [x9, #0x18]
L0539  cbz      x0, L0654
L0540  ldr      w9, [x0, #0x18]
L0541  cmp      w23, w9
L0542  b.ge     L0625
L0543  adrp     x8, ext_00191
L0544  ldr      x8, [x8, #0xf78]
L0545  mov      w1, w23
L0546  ldr      x2, [x8]
L0547  bl       ext_00039
L0548  adrp     x8, ext_00191
L0549  ldr      x8, [x8, #0xf48]
L0550  mov      x25, x0
L0551  ldr      x8, [x8]
L0552  mov      x0, x8
L0553  bl       ext_00030
L0554  cbz      x25, L0654
L0555  cbz      x0, L0654
L0556  ldr      w2, [x25, #0x18]
L0557  ldr      w1, [x25, #0x10]
L0558  mov      x3, xzr
L0559  bl       IllusionConfigMgr::GetIllusionUpStarConfig
L0560  cbz      x0, L0621
L0561  ldr      w8, [x19, #0x68]
L0562  mov      x24, x0
L0563  cmp      w8, #4
L0564  b.ne     L0581
L0565  ldr      x8, [x24, #0x28]
L0566  cbz      x8, L0654
L0567  mov      x25, xzr
L0568  ldr      w9, [x8, #0x18]
L0569  cmp      x25, w9, sxtw
L0570  b.ge     L0621
L0571  cmp      x25, x9
L0572  b.hs     L0655
L0573  add      x8, x8, x25, lsl #2
L0574  ldr      w1, [x8, #0x20]
L0575  mov      x2, x22
L0576  bl       BattleLevelLogic::AddPlaySkillCfg
L0577  ldr      x8, [x24, #0x28]
L0578  add      x25, x25, #1
L0579  cbnz     x8, L0568
L0580  b        L0654
L0581  ldr      x8, [x22, #0xd8]
L0582  cbz      x8, L0654
L0583  ldr      x8, [x8, #0x118]
L0584  cbz      x8, L0654
L0585  ldr      w9, [x25, #0x10]
L0586  ldr      w8, [x8, #0x10]
L0587  cmp      w9, w8
L0588  b.ne     L0605
L0589  ldr      x8, [x24, #0x20]
L0590  cbz      x8, L0654
L0591  mov      x25, xzr
L0592  ldr      w9, [x8, #0x18]
L0593  cmp      x25, w9, sxtw
L0594  b.ge     L0621
L0595  cmp      x25, x9
L0596  b.hs     L0655
L0597  add      x8, x8, x25, lsl #2
L0598  ldr      w1, [x8, #0x20]
L0599  mov      x2, x22
L0600  bl       BattleLevelLogic::AddPlaySkillCfg
L0601  ldr      x8, [x24, #0x20]
L0602  add      x25, x25, #1
L0603  cbnz     x8, L0592
L0604  b        L0654
L0605  ldr      x8, [x24, #0x18]
L0606  cbz      x8, L0654
L0607  mov      x25, xzr
L0608  ldr      w9, [x8, #0x18]
L0609  cmp      x25, w9, sxtw
L0610  b.ge     L0621
L0611  cmp      x25, x9
L0612  b.hs     L0655
L0613  add      x8, x8, x25, lsl #2
L0614  ldr      w1, [x8, #0x20]
L0615  mov      x2, x22
L0616  bl       BattleLevelLogic::AddPlaySkillCfg
L0617  ldr      x8, [x24, #0x18]
L0618  add      x25, x25, #1
L0619  cbnz     x8, L0608
L0620  b        L0654
L0621  ldr      x8, [x22, #0xd8]
L0622  add      w23, w23, #1
L0623  cbnz     x8, L0536
L0624  b        L0654
L0625  ldr      x2, [x8, #0x30]
L0626  mov      x0, x19
L0627  mov      x1, x22
L0628  bl       BattleLevelLogic::AddHeroGamePlaySkill
L0629  ldr      x8, [x22, #0xd8]
L0630  cbz      x8, L0654
L0631  ldr      x2, [x8, #0x38]
L0632  mov      x0, x19
L0633  mov      x1, x22
L0634  bl       BattleLevelLogic::AddHeroGamePlaySkill
L0635  ldp      w8, w23, [sp, #8]
L0636  add      w23, w23, #1
L0637  cmp      w23, w8
L0638  b.ne     L0117
L0639  mov      x0, x19
L0640  bl       BattleLevelLogic::InitSeasonAttrData
L0641  ldr      x8, [x19]
L0642  mov      x0, x19
L0643  ldr      x9, [x8, #0x388]
L0644  ldr      x1, [x8, #0x390]
L0645  blr      x9
L0646  ldp      x29, x30, [sp, #0x70]
L0647  ldp      x20, x19, [sp, #0x60]
L0648  ldp      x22, x21, [sp, #0x50]
L0649  ldp      x24, x23, [sp, #0x40]
L0650  ldp      x26, x25, [sp, #0x30]
L0651  ldp      x28, x27, [sp, #0x20]
L0652  add      sp, sp, #0x80
L0653  ret
L0654  bl       ext_00011
L0655  bl       ext_00012

; 101318  BattleLevelLogic::GetDelayStartTime()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x938]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0014
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0x698]
L0008  bl       ext_00002
L0009  adrp     x0, ext_00191
L0010  ldr      x0, [x0, #0xf48]
L0011  bl       ext_00002
L0012  mov      w8, #1
L0013  strb     w8, [x20, #0x938]
L0014  ldr      x8, [x19, #0x60]
L0015  cbz      x8, L0017
L0016  ldrb     w8, [x8, #0x20]
L0017  ldr      w9, [x19, #0x68]
L0018  adrp     x20, ext_00001
L0019  ldr      x20, [x20, #0x698]
L0020  cmp      w9, #4
L0021  b.eq     L0040
L0022  cmp      w8, #0x12
L0023  b.eq     L0040
L0024  cmp      w8, #5
L0025  b.eq     L0040
L0026  mov      x0, x19
L0027  bl       BattleLevelLogic::GetShowIllusionEquipID
L0028  cbz      w0, L0040
L0029  adrp     x8, ext_00191
L0030  ldr      x8, [x8, #0xf48]
L0031  mov      w19, w0
L0032  ldr      x0, [x8]
L0033  bl       ext_00030
L0034  cbz      x0, L0050
L0035  mov      w1, w19
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x2, xzr
L0038  ldr      x20, [sp], #0x20
L0039  b        IllusionConfigMgr::GetOpenAnimTime
L0040  ldr      x0, [x20]
L0041  ldr      w8, [x0, #0xe0]
L0042  cbnz     w8, L0045
L0043  bl       ext_00016
L0044  ldr      x0, [x20]
L0045  ldr      x8, [x0, #0xb8]
L0046  ldp      x19, x30, [sp, #0x10]
L0047  ldr      x0, [x8, #0x30]
L0048  ldr      x20, [sp], #0x20
L0049  ret
L0050  bl       ext_00011

; 101319  BattleLevelLogic::AddHeroGamePlaySkill(player, heroBaseDataList)
L0000  stp      x28, x27, [sp, #-0x60]!
L0001  stp      x26, x25, [sp, #0x10]
L0002  stp      x24, x23, [sp, #0x20]
L0003  stp      x22, x21, [sp, #0x30]
L0004  stp      x20, x19, [sp, #0x40]
L0005  stp      x29, x30, [sp, #0x50]
L0006  adrp     x22, ext_00000
L0007  ldrb     w8, [x22, #0x939]
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  mov      x21, x0
L0011  tbnz     w8, #0, L0032
L0012  adrp     x0, ext_00191
L0013  ldr      x0, [x0, #0xf18]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00191
L0016  ldr      x0, [x0, #0xe70]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00001
L0019  ldr      x0, [x0, #0xa80]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00001
L0022  ldr      x0, [x0, #0x9d8]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00001
L0025  ldr      x0, [x0, #0xa88]
L0026  bl       ext_00002
L0027  adrp     x0, ext_00001
L0028  ldr      x0, [x0, #0x9e0]
L0029  bl       ext_00002
L0030  mov      w8, #1
L0031  strb     w8, [x22, #0x939]
L0032  cbz      x19, L0144
L0033  ldr      w8, [x19, #0x18]
L0034  cmp      w8, #1
L0035  b.lt     L0137
L0036  adrp     x28, ext_00001
L0037  adrp     x29, ext_00191
L0038  adrp     x27, ext_00191
L0039  ldr      x28, [x28, #0xa88]
L0040  ldr      x29, [x29, #0xe70]
L0041  ldr      x27, [x27, #0xf18]
L0042  mov      w22, wzr
L0043  adrp     x8, ext_00001
L0044  ldr      x8, [x8, #0x9e0]
L0045  mov      x0, x19
L0046  mov      w1, w22
L0047  ldr      x2, [x8]
L0048  bl       ext_00039
L0049  cbz      x0, L0144
L0050  mov      x23, x0
L0051  ldr      x0, [x0, #0x48]
L0052  cbz      x0, L0144
L0053  mov      w24, wzr
L0054  ldr      w8, [x0, #0x18]
L0055  cmp      w24, w8
L0056  b.ge     L0094
L0057  ldr      x2, [x28]
L0058  mov      w1, w24
L0059  bl       ext_00038
L0060  cbz      w0, L0090
L0061  mov      w25, w0
L0062  ldr      x0, [x29]
L0063  bl       ext_00030
L0064  cbz      x0, L0144
L0065  ldr      w1, [x23, #0x14]
L0066  mov      x2, xzr
L0067  bl       HeroConfigMgr::GetHeroConfig
L0068  cbz      x0, L0090
L0069  mov      x26, x0
L0070  ldr      x0, [x27]
L0071  bl       ext_00030
L0072  cbz      x0, L0144
L0073  mov      w1, w25
L0074  mov      x2, xzr
L0075  bl       BattleConfigMgr::GetWeaponSkillConfig
L0076  cbz      x0, L0090
L0077  ldrsw    x8, [x0, #0x14]
L0078  cmp      w8, #6
L0079  b.eq     L0083
L0080  ldr      w9, [x26, #0x20]
L0081  cmp      x9, x8
L0082  b.ne     L0090
L0083  ldr      x8, [x21, #0x10]
L0084  cbz      x8, L0144
L0085  ldr      x8, [x8, #0x78]
L0086  cbz      x8, L0144
L0087  ldr      w1, [x0, #0x20]
L0088  mov      x2, x20
L0089  bl       BattleLevelLogic::AddPlaySkillCfg
L0090  ldr      x0, [x23, #0x48]
L0091  add      w24, w24, #1
L0092  cbnz     x0, L0054
L0093  b        L0144
L0094  ldr      x0, [x29]
L0095  bl       ext_00030
L0096  cbz      x0, L0144
L0097  ldp      w2, w3, [x23, #0x18]
L0098  ldr      w1, [x23, #0x14]
L0099  mov      x4, xzr
L0100  bl       HeroConfigMgr::GetHeroModelId
L0101  ldr      x8, [x29]
L0102  mov      w24, w0
L0103  mov      x0, x8
L0104  bl       ext_00030
L0105  cbz      x0, L0144
L0106  ldr      w3, [x23, #0x40]
L0107  ldr      w1, [x23, #0x14]
L0108  mov      w2, w24
L0109  mov      x4, xzr
L0110  bl       HeroConfigMgr::GetHeroSpSkillCfgByStage
L0111  cbz      x0, L0133
L0112  ldr      x8, [x0, #0x20]
L0113  mov      x23, x0
L0114  cbz      x8, L0144
L0115  mov      x24, xzr
L0116  ldr      w9, [x8, #0x18]
L0117  cmp      x24, w9, sxtw
L0118  b.ge     L0133
L0119  cmp      x24, x9
L0120  b.hs     L0145
L0121  ldr      x9, [x21, #0x10]
L0122  cbz      x9, L0144
L0123  ldr      x9, [x9, #0x78]
L0124  cbz      x9, L0144
L0125  add      x8, x8, x24, lsl #2
L0126  ldr      w1, [x8, #0x20]
L0127  mov      x2, x20
L0128  bl       BattleLevelLogic::AddPlaySkillCfg
L0129  ldr      x8, [x23, #0x20]
L0130  add      x24, x24, #1
L0131  cbnz     x8, L0116
L0132  b        L0144
L0133  ldr      w8, [x19, #0x18]
L0134  add      w22, w22, #1
L0135  cmp      w22, w8
L0136  b.lt     L0043
L0137  ldp      x29, x30, [sp, #0x50]
L0138  ldp      x20, x19, [sp, #0x40]
L0139  ldp      x22, x21, [sp, #0x30]
L0140  ldp      x24, x23, [sp, #0x20]
L0141  ldp      x26, x25, [sp, #0x10]
L0142  ldp      x28, x27, [sp], #0x60
L0143  ret
L0144  bl       ext_00011
L0145  bl       ext_00012

; 101320  BattleLevelLogic::AddSeasonPveBuff()
L0000  stp      x25, x24, [sp, #-0x40]!
L0001  stp      x23, x22, [sp, #0x10]
L0002  stp      x21, x20, [sp, #0x20]
L0003  stp      x19, x30, [sp, #0x30]
L0004  adrp     x19, ext_00000
L0005  ldrb     w8, [x19, #0x93a]
L0006  mov      x20, x0
L0007  tbnz     w8, #0, L0019
L0008  adrp     x0, ext_00191
L0009  ldr      x0, [x0, #0xf28]
L0010  bl       ext_00002
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xf30]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xf38]
L0016  bl       ext_00002
L0017  mov      w8, #1
L0018  strb     w8, [x19, #0x93a]
L0019  ldr      x8, [x20, #0x48]
L0020  cbz      x8, L0079
L0021  ldr      x19, [x8, #0xc8]
L0022  cbz      x19, L0079
L0023  ldr      x8, [x20, #0x10]
L0024  cbz      x8, L0084
L0025  ldr      x0, [x8, #0x38]
L0026  cbz      x0, L0084
L0027  mov      w1, wzr
L0028  mov      x2, xzr
L0029  bl       PlayerManager::GetPlayerByIdx
L0030  cbz      x0, L0079
L0031  mov      x20, x0
L0032  mov      x0, x19
L0033  mov      x1, xzr
L0034  bl       SeasonPveStartData::GetWeaponIDInfoList
L0035  mov      x1, x20
L0036  mov      x2, x0
L0037  mov      x21, x0
L0038  bl       BattleLevelLogic::AddSeasonPveBuff
L0039  cbz      x21, L0069
L0040  ldr      w8, [x21, #0x18]
L0041  cmp      w8, #1
L0042  b.lt     L0069
L0043  adrp     x24, ext_00191
L0044  adrp     x25, ext_00191
L0045  ldr      x24, [x24, #0xf38]
L0046  ldr      x25, [x25, #0xf28]
L0047  mov      w22, wzr
L0048  ldr      x2, [x24]
L0049  mov      x0, x21
L0050  mov      w1, w22
L0051  bl       ext_00039
L0052  ldr      x8, [x25]
L0053  mov      x23, x0
L0054  mov      x0, x8
L0055  bl       ext_00030
L0056  cbz      x23, L0084
L0057  cbz      x0, L0084
L0058  ldp      w1, w2, [x23, #0x10]
L0059  mov      x3, xzr
L0060  bl       SeasonPveConfigMgr::GetSeasonPveItemFuncConfig
L0061  cbz      x0, L0065
L0062  ldrb     w8, [x0, #0x18]
L0063  cmp      w8, #4
L0064  b.eq     L0079
L0065  ldr      w8, [x21, #0x18]
L0066  add      w22, w22, #1
L0067  cmp      w22, w8
L0068  b.lt     L0048
L0069  mov      x0, x19
L0070  mov      x1, xzr
L0071  bl       SeasonPveStartData::GetCurseIDInfoList
L0072  mov      x1, x20
L0073  ldp      x19, x30, [sp, #0x30]
L0074  ldp      x21, x20, [sp, #0x20]
L0075  ldp      x23, x22, [sp, #0x10]
L0076  mov      x2, x0
L0077  ldp      x25, x24, [sp], #0x40
L0078  b        BattleLevelLogic::AddSeasonPveBuff
L0079  ldp      x19, x30, [sp, #0x30]
L0080  ldp      x21, x20, [sp, #0x20]
L0081  ldp      x23, x22, [sp, #0x10]
L0082  ldp      x25, x24, [sp], #0x40
L0083  ret
L0084  bl       ext_00011

; 101321  BattleLevelLogic::AddSeasonPveBuff(player, idInfoList)
L0000  str      x28, [sp, #-0x60]!
L0001  stp      x27, x26, [sp, #0x10]
L0002  stp      x25, x24, [sp, #0x20]
L0003  stp      x23, x22, [sp, #0x30]
L0004  stp      x21, x20, [sp, #0x40]
L0005  stp      x19, x30, [sp, #0x50]
L0006  adrp     x21, ext_00000
L0007  ldrb     w8, [x21, #0x93b]
L0008  mov      x19, x2
L0009  mov      x20, x1
L0010  tbnz     w8, #0, L0034
L0011  adrp     x0, ext_00191
L0012  ldr      x0, [x0, #0xf28]
L0013  bl       ext_00002
L0014  adrp     x0, ext_00191
L0015  ldr      x0, [x0, #0xd60]
L0016  bl       ext_00002
L0017  adrp     x0, ext_00001
L0018  ldr      x0, [x0, #0xa08]
L0019  bl       ext_00002
L0020  adrp     x0, ext_00191
L0021  ldr      x0, [x0, #0xf30]
L0022  bl       ext_00002
L0023  adrp     x0, ext_00191
L0024  ldr      x0, [x0, #0xf38]
L0025  bl       ext_00002
L0026  adrp     x0, ext_00191
L0027  ldr      x0, [x0, #0xe68]
L0028  bl       ext_00002
L0029  adrp     x0, ext_00001
L0030  ldr      x0, [x0, #0xa10]
L0031  bl       ext_00002
L0032  mov      w8, #1
L0033  strb     w8, [x21, #0x93b]
L0034  cbz      x19, L0129
L0035  ldr      w8, [x19, #0x18]
L0036  cmp      w8, #1
L0037  b.lt     L0129
L0038  adrp     x25, ext_00191
L0039  adrp     x26, ext_00191
L0040  adrp     x27, ext_00191
L0041  adrp     x28, ext_00001
L0042  ldr      x25, [x25, #0xf38]
L0043  ldr      x26, [x26, #0xf28]
L0044  ldr      x27, [x27, #0xe68]
L0045  ldr      x28, [x28, #0xa10]
L0046  mov      w21, wzr
L0047  ldr      x2, [x25]
L0048  mov      x0, x19
L0049  mov      w1, w21
L0050  bl       ext_00039
L0051  ldr      x8, [x26]
L0052  mov      x22, x0
L0053  mov      x0, x8
L0054  bl       ext_00030
L0055  cbz      x22, L0136
L0056  cbz      x0, L0136
L0057  ldp      w1, w2, [x22, #0x10]
L0058  mov      x3, xzr
L0059  bl       SeasonPveConfigMgr::GetSeasonPveItemFuncConfig
L0060  cbz      x0, L0125
L0061  ldrb     w8, [x0, #0x18]
L0062  mov      x22, x0
L0063  cmp      w8, #4
L0064  b.eq     L0067
L0065  cmp      w8, #1
L0066  b.ne     L0125
L0067  ldr      x8, [x22, #0x20]
L0068  cbz      x8, L0136
L0069  mov      x23, xzr
L0070  ldr      w9, [x8, #0x18]
L0071  cmp      x23, w9, sxtw
L0072  b.ge     L0083
L0073  cmp      x23, x9
L0074  b.hs     L0137
L0075  add      x8, x8, x23, lsl #2
L0076  ldr      w1, [x8, #0x20]
L0077  mov      x2, x20
L0078  bl       BattleLevelLogic::AddPlaySkillCfg
L0079  ldr      x8, [x22, #0x20]
L0080  add      x23, x23, #1
L0081  cbnz     x8, L0070
L0082  b        L0136
L0083  cbz      x20, L0136
L0084  ldr      x8, [x20, #0x28]
L0085  cbz      x8, L0136
L0086  ldr      x23, [x8, #0x40]
L0087  cbz      x23, L0136
L0088  ldr      w8, [x23, #0x18]
L0089  ldr      x22, [x22, #0x28]
L0090  cmp      w8, #1
L0091  b.lt     L0105
L0092  mov      w24, wzr
L0093  ldr      x2, [x27]
L0094  mov      x0, x23
L0095  mov      w1, w24
L0096  bl       ext_00039
L0097  cbz      x0, L0136
L0098  mov      x1, x22
L0099  mov      x2, xzr
L0100  bl       ActorEntity::AddAttr
L0101  ldr      w8, [x23, #0x18]
L0102  add      w24, w24, #1
L0103  cmp      w24, w8
L0104  b.lt     L0093
L0105  ldr      x8, [x20, #0x30]
L0106  cbz      x8, L0136
L0107  ldr      x23, [x8, #0x30]
L0108  cbz      x23, L0136
L0109  ldr      w8, [x23, #0x18]
L0110  cmp      w8, #1
L0111  b.lt     L0125
L0112  mov      w24, wzr
L0113  ldr      x2, [x28]
L0114  mov      x0, x23
L0115  mov      w1, w24
L0116  bl       ext_00039
L0117  cbz      x0, L0136
L0118  mov      x1, x22
L0119  mov      x2, xzr
L0120  bl       ActorEntity::AddAttr
L0121  ldr      w8, [x23, #0x18]
L0122  add      w24, w24, #1
L0123  cmp      w24, w8
L0124  b.lt     L0113
L0125  ldr      w8, [x19, #0x18]
L0126  add      w21, w21, #1
L0127  cmp      w21, w8
L0128  b.lt     L0047
L0129  ldp      x19, x30, [sp, #0x50]
L0130  ldp      x21, x20, [sp, #0x40]
L0131  ldp      x23, x22, [sp, #0x30]
L0132  ldp      x25, x24, [sp, #0x20]
L0133  ldp      x27, x26, [sp, #0x10]
L0134  ldr      x28, [sp], #0x60
L0135  ret
L0136  bl       ext_00011
L0137  bl       ext_00012

; 101322  BattleLevelLogic::AddPlaySkillCfg(skillId, player)
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x21, ext_00000
L0003  ldrb     w8, [x21, #0x93c]
L0004  mov      x19, x2
L0005  mov      w20, w1
L0006  tbnz     w8, #0, L0015
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xf80]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00191
L0011  ldr      x0, [x0, #0xf88]
L0012  bl       ext_00002
L0013  mov      w8, #1
L0014  strb     w8, [x21, #0x93c]
L0015  cbz      w20, L0059
L0016  adrp     x8, ext_00191
L0017  ldr      x8, [x8, #0xf80]
L0018  ldr      x0, [x8]
L0019  bl       ext_00030
L0020  cbz      x0, L0069
L0021  mov      w1, w20
L0022  mov      x2, xzr
L0023  bl       GamePlaySkillCfgMgr::GetGamePlaySkillCfg
L0024  cbz      x0, L0059
L0025  mov      x21, x0
L0026  ldr      w0, [x0, #0x14]
L0027  bl       GamePlaySkillFactory::CreateGPSkillByType
L0028  cbz      x0, L0059
L0029  ldr      x8, [x0]
L0030  stp      x19, x21, [x0, #0x10]
L0031  mov      x20, x0
L0032  ldp      x9, x1, [x8, #0x178]
L0033  blr      x9
L0034  ldr      x8, [x20]
L0035  mov      x0, x20
L0036  ldp      x9, x1, [x8, #0x188]
L0037  blr      x9
L0038  cbz      x19, L0069
L0039  ldr      x8, [x19, #0x58]
L0040  cbz      x8, L0069
L0041  ldr      x0, [x8, #0x40]
L0042  cbz      x0, L0069
L0043  adrp     x9, ext_00191
L0044  ldr      x9, [x9, #0xf88]
L0045  ldr      w10, [x0, #0x1c]
L0046  ldr      x8, [x0, #0x10]
L0047  ldr      x9, [x9]
L0048  add      w10, w10, #1
L0049  str      w10, [x0, #0x1c]
L0050  cbz      x8, L0069
L0051  ldrsw    x10, [x0, #0x18]
L0052  ldr      w11, [x8, #0x18]
L0053  cmp      w10, w11
L0054  b.hs     L0062
L0055  add      w9, w10, #1
L0056  add      x8, x8, x10, lsl #3
L0057  str      w9, [x0, #0x18]
L0058  str      x20, [x8, #0x20]
L0059  ldp      x19, x30, [sp, #0x10]
L0060  ldp      x21, x20, [sp], #0x20
L0061  ret
L0062  ldr      x8, [x9, #0x20]
L0063  ldp      x19, x30, [sp, #0x10]
L0064  mov      x1, x20
L0065  ldr      x8, [x8, #0xc0]
L0066  ldr      x2, [x8, #0x70]
L0067  ldp      x21, x20, [sp], #0x20
L0068  b        ext_00075
L0069  bl       ext_00011

; 101323  BattleLevelLogic::GetMonsterMgr()
L0000  mov      x0, xzr
L0001  ret

; 101324  BattleLevelLogic::InitSeasonAttrData()
L0000  stp      x21, x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  ldr      x8, [x0, #0x10]
L0003  cbz      x8, L0070
L0004  mov      x20, x0
L0005  ldr      x0, [x8, #0x38]
L0006  cbz      x0, L0070
L0007  ldr      w19, [x20, #0x68]
L0008  mov      w1, wzr
L0009  mov      x2, xzr
L0010  bl       PlayerManager::GetPlayerByIdx
L0011  cmp      w19, #4
L0012  mov      x19, x0
L0013  b.ne     L0041
L0014  cbz      x19, L0067
L0015  ldrb     w8, [x19, #0x9c]
L0016  cbz      w8, L0067
L0017  ldr      x8, [x20, #0x10]
L0018  cbz      x8, L0070
L0019  ldr      x0, [x8, #0x38]
L0020  cbz      x0, L0070
L0021  mov      w1, #1
L0022  mov      x2, xzr
L0023  bl       PlayerManager::GetPlayerByIdx
L0024  cbz      x0, L0067
L0025  ldrb     w2, [x0, #0x9c]
L0026  mov      x20, x0
L0027  cbz      w2, L0067
L0028  ldrb     w1, [x19, #0x9c]
L0029  bl       BattleLevelLogic::GetSeasonAddAttr
L0030  mov      x1, x0
L0031  mov      x0, x19
L0032  bl       BattlePlayer::AddCreateAttr
L0033  ldrb     w2, [x19, #0x9c]
L0034  ldrb     w1, [x20, #0x9c]
L0035  bl       BattleLevelLogic::GetSeasonAddAttr
L0036  ldp      x19, x30, [sp, #0x10]
L0037  mov      x1, x0
L0038  mov      x0, x20
L0039  ldp      x21, x20, [sp], #0x20
L0040  b        BattlePlayer::AddCreateAttr
L0041  cbz      x19, L0067
L0042  ldrb     w21, [x19, #0x9c]
L0043  cbz      w21, L0067
L0044  ldr      x8, [x20]
L0045  mov      x0, x20
L0046  ldr      x9, [x8, #0x378]
L0047  ldr      x1, [x8, #0x380]
L0048  blr      x9
L0049  cbz      x0, L0067
L0050  ldrb     w2, [x0, #0xd8]
L0051  mov      x20, x0
L0052  cbz      w2, L0067
L0053  mov      w1, w21
L0054  bl       BattleLevelLogic::GetSeasonAddAttr
L0055  mov      x1, x0
L0056  mov      x0, x19
L0057  bl       BattlePlayer::AddCreateAttr
L0058  ldrb     w1, [x20, #0xd8]
L0059  mov      w2, w21
L0060  bl       BattleLevelLogic::GetSeasonAddAttr
L0061  ldp      x19, x30, [sp, #0x10]
L0062  mov      x1, x0
L0063  mov      x0, x20
L0064  mov      x2, xzr
L0065  ldp      x21, x20, [sp], #0x20
L0066  b        LevelMonsterMgr::AddCreateAttr
L0067  ldp      x19, x30, [sp, #0x10]
L0068  ldp      x21, x20, [sp], #0x20
L0069  ret
L0070  bl       ext_00011

; 101325  BattleLevelLogic::GetSeasonAddAttr(mySeasonProf, targetSeasonProf)
L0000  str      x26, [sp, #-0x50]!
L0001  stp      x25, x24, [sp, #0x10]
L0002  stp      x23, x22, [sp, #0x20]
L0003  stp      x21, x20, [sp, #0x30]
L0004  stp      x19, x30, [sp, #0x40]
L0005  adrp     x21, ext_00000
L0006  adrp     x22, ext_00202
L0007  ldrb     w8, [x21, #0x93d]
L0008  ldr      x22, [x22, #0x40]
L0009  mov      w19, w2
L0010  mov      w20, w1
L0011  tbnz     w8, #0, L0029
L0012  adrp     x0, ext_00202
L0013  ldr      x0, [x0, #0x40]
L0014  bl       ext_00002
L0015  adrp     x0, ext_00202
L0016  ldr      x0, [x0, #0x48]
L0017  bl       ext_00002
L0018  adrp     x0, ext_00202
L0019  ldr      x0, [x0, #0x50]
L0020  bl       ext_00002
L0021  adrp     x0, ext_00202
L0022  ldr      x0, [x0, #0x58]
L0023  bl       ext_00002
L0024  adrp     x0, ext_00202
L0025  ldr      x0, [x0, #0x60]
L0026  bl       ext_00002
L0027  mov      w8, #1
L0028  strb     w8, [x21, #0x93d]
L0029  ldr      x0, [x22]
L0030  bl       ext_00030
L0031  cbz      x0, L0104
L0032  and      w1, w20, #0xff
L0033  mov      x2, xzr
L0034  bl       SeasonConfigMgr::GetSeasonProfessionConfig
L0035  cbz      x0, L0105
L0036  adrp     x8, ext_00202
L0037  ldr      x8, [x8, #0x58]
L0038  mov      x20, x0
L0039  adrp     x21, ext_00202
L0040  ldr      x0, [x8]
L0041  ldr      x21, [x21, #0x50]
L0042  bl       ext_00004
L0043  ldr      x1, [x21]
L0044  mov      x21, x0
L0045  bl       ext_00055
L0046  ldr      x8, [x20, #0x18]
L0047  cbz      x8, L0104
L0048  adrp     x24, ext_00202
L0049  adrp     x25, ext_00202
L0050  ldr      x24, [x24, #0x60]
L0051  ldr      x25, [x25, #0x48]
L0052  mov      x23, xzr
L0053  ldr      w9, [x8, #0x18]
L0054  cmp      w23, w9
L0055  b.ge     L0106
L0056  cmp      w23, w9
L0057  b.hs     L0113
L0058  add      x8, x8, x23, lsl #3
L0059  ldr      x26, [x8, #0x20]
L0060  cbz      x26, L0104
L0061  ldrsh    w8, [x26, #0x12]
L0062  cmp      w8, #1
L0063  b.lt     L0101
L0064  ldrb     w8, [x26, #0x10]
L0065  cmp      w8, w19, uxtb
L0066  b.ne     L0101
L0067  ldr      x0, [x24]
L0068  bl       ext_00004
L0069  mov      x1, xzr
L0070  mov      x22, x0
L0071  bl       ResAttrImpactData::.ctor
L0072  cbz      x22, L0104
L0073  ldrh     w8, [x26, #0x12]
L0074  strh     w8, [x22, #0x10]
L0075  ldrb     w8, [x26, #0x14]
L0076  strb     w8, [x22, #0x12]
L0077  ldr      x8, [x26, #0x18]
L0078  str      x8, [x22, #0x18]
L0079  cbz      x21, L0104
L0080  ldr      w10, [x21, #0x1c]
L0081  ldr      x8, [x21, #0x10]
L0082  ldr      x9, [x25]
L0083  add      w10, w10, #1
L0084  str      w10, [x21, #0x1c]
L0085  cbz      x8, L0104
L0086  ldrsw    x10, [x21, #0x18]
L0087  ldr      w11, [x8, #0x18]
L0088  cmp      w10, w11
L0089  b.hs     L0095
L0090  add      w9, w10, #1
L0091  add      x8, x8, x10, lsl #3
L0092  str      w9, [x21, #0x18]
L0093  str      x22, [x8, #0x20]
L0094  b        L0101
L0095  ldr      x8, [x9, #0x20]
L0096  mov      x0, x21
L0097  mov      x1, x22
L0098  ldr      x8, [x8, #0xc0]
L0099  ldr      x2, [x8, #0x70]
L0100  bl       ext_00075
L0101  ldr      x8, [x20, #0x18]
L0102  add      x23, x23, #1
L0103  cbnz     x8, L0053
L0104  bl       ext_00011
L0105  mov      x21, xzr
L0106  mov      x0, x21
L0107  ldp      x19, x30, [sp, #0x40]
L0108  ldp      x21, x20, [sp, #0x30]
L0109  ldp      x23, x22, [sp, #0x20]
L0110  ldp      x25, x24, [sp, #0x10]
L0111  ldr      x26, [sp], #0x50
L0112  ret
L0113  bl       ext_00012

; 101326  BattleLevelLogic::OnGameStart()
L0000  ret

; 101327  BattleLevelLogic::GetActorById(actorID, dummyPoint, pos, forward)
L0000  sub      sp, sp, #0x80
L0001  str      x24, [sp, #0x40]
L0002  stp      x23, x22, [sp, #0x50]
L0003  stp      x21, x20, [sp, #0x60]
L0004  stp      x19, x30, [sp, #0x70]
L0005  adrp     x24, ext_00000
L0006  ldrb     w8, [x24, #0x93e]
L0007  mov      x20, x4
L0008  mov      x21, x3
L0009  mov      w19, w2
L0010  mov      w22, w1
L0011  mov      x23, x0
L0012  tbnz     w8, #0, L0018
L0013  adrp     x0, ext_00202
L0014  ldr      x0, [x0, #0x70]
L0015  bl       ext_00002
L0016  mov      w8, #1
L0017  strb     w8, [x24, #0x93e]
L0018  ldr      x8, [x23, #0x10]
L0019  cbz      x8, L0050
L0020  ldr      x0, [x8, #0x40]
L0021  cbz      x0, L0050
L0022  mov      w1, w22
L0023  mov      x2, xzr
L0024  bl       ActorEntityMgr::GetActorByID
L0025  cbz      x0, L0044
L0026  adrp     x8, ext_00202
L0027  ldr      x8, [x8, #0x70]
L0028  ldr      x1, [x8]
L0029  bl       ext_00051
L0030  cbz      x0, L0044
L0031  ldr      x8, [x21, #0x10]
L0032  ldr      q0, [x21]
L0033  add      x2, sp, #0x20
L0034  mov      x3, sp
L0035  str      x8, [sp, #0x30]
L0036  str      q0, [sp, #0x20]
L0037  ldr      x8, [x20, #0x10]
L0038  ldr      q0, [x20]
L0039  mov      w1, w19
L0040  mov      x4, xzr
L0041  str      x8, [sp, #0x10]
L0042  str      q0, [sp]
L0043  bl       EntityDummyPoint::OnGetDummyPoint
L0044  ldp      x19, x30, [sp, #0x70]
L0045  ldp      x21, x20, [sp, #0x60]
L0046  ldp      x23, x22, [sp, #0x50]
L0047  ldr      x24, [sp, #0x40]
L0048  add      sp, sp, #0x80
L0049  ret
L0050  bl       ext_00011

; 101328  BattleLevelLogic::GetSmallGameEquipLeftCD(equipGID)
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x19, ext_00000
L0003  adrp     x20, ext_00001
L0004  ldrb     w8, [x19, #0x93f]
L0005  ldr      x20, [x20, #0x698]
L0006  tbnz     w8, #0, L0012
L0007  adrp     x0, ext_00001
L0008  ldr      x0, [x0, #0x698]
L0009  bl       ext_00002
L0010  mov      w8, #1
L0011  strb     w8, [x19, #0x93f]
L0012  ldr      x0, [x20]
L0013  ldr      w8, [x0, #0xe0]
L0014  cbnz     w8, L0016
L0015  bl       ext_00016
L0016  ldp      x19, x30, [sp, #0x10]
L0017  mov      w0, wzr
L0018  mov      x1, xzr
L0019  ldr      x20, [sp], #0x20
L0020  b        FP::op_Implicit

; 101329  BattleLevelLogic::GetPVPJueGongFaList()
L0000  str      x30, [sp, #-0x10]!
L0001  ldr      x8, [x0, #0x10]
L0002  cbz      x8, L0014
L0003  ldr      x0, [x8, #0x38]
L0004  cbz      x0, L0014
L0005  mov      w1, #1
L0006  mov      x2, xzr
L0007  bl       PlayerManager::GetPlayerBySide
L0008  cbz      x0, L0012
L0009  ldr      x8, [x0, #0xd8]
L0010  cbz      x8, L0014
L0011  ldr      x0, [x8, #0x98]
L0012  ldr      x30, [sp], #0x10
L0013  ret
L0014  bl       ext_00011

; 101330  BattleLevelLogic::HavePVPJueGongFa()
L0000  str      x20, [sp, #-0x20]!
L0001  stp      x19, x30, [sp, #0x10]
L0002  adrp     x20, ext_00000
L0003  ldrb     w8, [x20, #0x940]
L0004  mov      x19, x0
L0005  tbnz     w8, #0, L0011
L0006  adrp     x0, ext_00001
L0007  ldr      x0, [x0, #0xa80]
L0008  bl       ext_00002
L0009  mov      w8, #1
L0010  strb     w8, [x20, #0x940]
L0011  mov      x0, x19
L0012  bl       BattleLevelLogic::GetPVPJueGongFaList
L0013  cbz      x0, L0017
L0014  ldr      w8, [x0, #0x18]
L0015  cmp      w8, #0
L0016  cset     w0, gt
L0017  ldp      x19, x30, [sp, #0x10]
L0018  ldr      x20, [sp], #0x20
L0019  ret
