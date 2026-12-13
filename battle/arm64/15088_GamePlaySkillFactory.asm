; 101643  GamePlaySkillFactory::CreateGPSkillByType(type)
L0000  sub      sp, sp, #0x30
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  adrp     x20, ext_00000
L0004  ldrb     w8, [x20, #0x9b8]
L0005  mov      w19, w0
L0006  tbnz     w8, #0, L0081
L0007  adrp     x0, ext_00191
L0008  ldr      x0, [x0, #0xf90]
L0009  bl       ext_00002
L0010  adrp     x0, ext_00023
L0011  ldr      x0, [x0, #0x498]
L0012  bl       ext_00002
L0013  adrp     x0, ext_00191
L0014  ldr      x0, [x0, #0xf98]
L0015  bl       ext_00002
L0016  adrp     x0, ext_00191
L0017  ldr      x0, [x0, #0xfa0]
L0018  bl       ext_00002
L0019  adrp     x0, ext_00191
L0020  ldr      x0, [x0, #0xfa8]
L0021  bl       ext_00002
L0022  adrp     x0, ext_00191
L0023  ldr      x0, [x0, #0xfb0]
L0024  bl       ext_00002
L0025  adrp     x0, ext_00191
L0026  ldr      x0, [x0, #0xfb8]
L0027  bl       ext_00002
L0028  adrp     x0, ext_00191
L0029  ldr      x0, [x0, #0xfc0]
L0030  bl       ext_00002
L0031  adrp     x0, ext_00191
L0032  ldr      x0, [x0, #0xfc8]
L0033  bl       ext_00002
L0034  adrp     x0, ext_00191
L0035  ldr      x0, [x0, #0xfd0]
L0036  bl       ext_00002
L0037  adrp     x0, ext_00191
L0038  ldr      x0, [x0, #0xfd8]
L0039  bl       ext_00002
L0040  adrp     x0, ext_00191
L0041  ldr      x0, [x0, #0xfe0]
L0042  bl       ext_00002
L0043  adrp     x0, ext_00191
L0044  ldr      x0, [x0, #0xfe8]
L0045  bl       ext_00002
L0046  adrp     x0, ext_00191
L0047  ldr      x0, [x0, #0xff0]
L0048  bl       ext_00002
L0049  adrp     x0, ext_00191
L0050  ldr      x0, [x0, #0xff8]
L0051  bl       ext_00002
L0052  adrp     x0, ext_00202
L0053  ldr      x0, [x0]
L0054  bl       ext_00002
L0055  adrp     x0, ext_00202
L0056  ldr      x0, [x0, #8]
L0057  bl       ext_00002
L0058  adrp     x0, ext_00202
L0059  ldr      x0, [x0, #0x10]
L0060  bl       ext_00002
L0061  adrp     x0, ext_00202
L0062  ldr      x0, [x0, #0x18]
L0063  bl       ext_00002
L0064  adrp     x0, ext_00202
L0065  ldr      x0, [x0, #0x20]
L0066  bl       ext_00002
L0067  adrp     x0, ext_00202
L0068  ldr      x0, [x0, #0x28]
L0069  bl       ext_00002
L0070  adrp     x0, ext_00018
L0071  ldr      x0, [x0, #0xb58]
L0072  bl       ext_00002
L0073  adrp     x0, ext_00202
L0074  ldr      x0, [x0, #0x30]
L0075  bl       ext_00002
L0076  adrp     x0, ext_00202
L0077  ldr      x0, [x0, #0x38]
L0078  bl       ext_00002
L0079  mov      w8, #1
L0080  strb     w8, [x20, #0x9b8]
L0081  sub      w8, w19, #1
L0082  cmp      w8, #0x14
L0083  b.hi     L0148
L0084  adrp     x9, ext_00114
L0085  add      x9, x9, #0x7c0
L0086  adr      x10, L0090
L0087  ldrb     w11, [x9, x8]
L0088  add      x10, x10, x11, lsl #2
L0089  br       x10
L0090  adrp     x8, ext_00191
L0091  ldr      x8, [x8, #0xf98]
L0092  ldr      x0, [x8]
L0093  bl       ext_00004
L0094  mov      x19, x0
L0095  bl       GPSkillAddBuffToDesignatedOccupation::.ctor
L0096  b        L0251
L0097  adrp     x8, ext_00202
L0098  ldr      x8, [x8, #0x30]
L0099  ldr      x0, [x8]
L0100  bl       ext_00004
L0101  mov      x1, xzr
L0102  mov      x19, x0
L0103  bl       SFECountDownReduceTorch::.ctor
L0104  b        L0251
L0105  adrp     x8, ext_00191
L0106  ldr      x8, [x8, #0xfd8]
L0107  ldr      x0, [x8]
L0108  bl       ext_00004
L0109  mov      x19, x0
L0110  bl       GPSkillChangeHeroAddBuff::.ctor
L0111  b        L0251
L0112  adrp     x8, ext_00191
L0113  ldr      x8, [x8, #0xfb0]
L0114  ldr      x0, [x8]
L0115  bl       ext_00004
L0116  mov      x19, x0
L0117  bl       GPSkillAddBuffWhoReachLvl::.ctor
L0118  b        L0251
L0119  adrp     x8, ext_00202
L0120  ldr      x8, [x8, #8]
L0121  ldr      x0, [x8]
L0122  bl       ext_00004
L0123  mov      x1, xzr
L0124  mov      x19, x0
L0125  bl       GPSkillSeasonPveItemCountAddBuff::.ctor
L0126  b        L0251
L0127  adrp     x8, ext_00191
L0128  ldr      x8, [x8, #0xf90]
L0129  b        L0246
L0130  adrp     x8, ext_00191
L0131  ldr      x8, [x8, #0xfc0]
L0132  ldr      x0, [x8]
L0133  bl       ext_00004
L0134  mov      x19, x0
L0135  bl       GPSkillAddFeatherWhenStart::.ctor
L0136  b        L0251
L0137  adrp     x8, ext_00191
L0138  ldr      x8, [x8, #0xfc8]
L0139  b        L0246
L0140  adrp     x8, ext_00202
L0141  ldr      x8, [x8, #0x20]
L0142  ldr      x0, [x8]
L0143  bl       ext_00004
L0144  mov      x1, xzr
L0145  mov      x19, x0
L0146  bl       GPSkillTargetProfSelfActorAddBuff::.ctor
L0147  b        L0251
L0148  adrp     x8, ext_00018
L0149  ldr      x8, [x8, #0xb58]
L0150  adrp     x21, ext_00202
L0151  mov      w1, #1
L0152  ldr      x0, [x8]
L0153  ldr      x21, [x21, #0x28]
L0154  bl       ext_00007
L0155  mov      x20, x0
L0156  ldr      x0, [x21]
L0157  add      x1, sp, #0xc
L0158  str      w19, [sp, #0xc]
L0159  bl       ext_00040
L0160  cbz      x20, L0264
L0161  mov      x19, x0
L0162  cbz      x0, L0168
L0163  ldr      x8, [x20]
L0164  mov      x0, x19
L0165  ldr      x1, [x8, #0x40]
L0166  bl       ext_00019
L0167  cbz      x0, L0266
L0168  ldr      w8, [x20, #0x18]
L0169  cbz      w8, L0265
L0170  adrp     x8, ext_00023
L0171  ldr      x8, [x8, #0x498]
L0172  str      x19, [x20, #0x20]
L0173  adrp     x19, ext_00202
L0174  ldr      x0, [x8]
L0175  ldr      w8, [x0, #0xe0]
L0176  ldr      x19, [x19, #0x38]
L0177  cbnz     w8, L0179
L0178  bl       ext_00016
L0179  ldr      x0, [x19]
L0180  mov      x1, x20
L0181  mov      x2, xzr
L0182  bl       ext_00262
L0183  mov      x19, xzr
L0184  b        L0251
L0185  adrp     x8, ext_00191
L0186  ldr      x8, [x8, #0xfa8]
L0187  b        L0246
L0188  adrp     x8, ext_00191
L0189  ldr      x8, [x8, #0xfd0]
L0190  b        L0246
L0191  adrp     x8, ext_00191
L0192  ldr      x8, [x8, #0xff0]
L0193  ldr      x0, [x8]
L0194  bl       ext_00004
L0195  mov      x1, xzr
L0196  mov      x19, x0
L0197  bl       GPSkillHeroAwakening::.ctor
L0198  b        L0251
L0199  adrp     x8, ext_00202
L0200  ldr      x8, [x8, #0x18]
L0201  ldr      x0, [x8]
L0202  bl       ext_00004
L0203  mov      x1, xzr
L0204  mov      x19, x0
L0205  bl       GPSkillSlaveTeamHeroCountAddBuff::.ctor
L0206  b        L0251
L0207  adrp     x8, ext_00191
L0208  ldr      x8, [x8, #0xff8]
L0209  ldr      x0, [x8]
L0210  bl       ext_00004
L0211  mov      x1, xzr
L0212  mov      x19, x0
L0213  bl       GPSkillIntervalAddBuffToTarget::.ctor
L0214  b        L0251
L0215  adrp     x8, ext_00191
L0216  ldr      x8, [x8, #0xfa0]
L0217  ldr      x0, [x8]
L0218  bl       ext_00004
L0219  mov      x19, x0
L0220  bl       GPSkillAddBuffToMonster::.ctor
L0221  b        L0251
L0222  adrp     x8, ext_00202
L0223  ldr      x8, [x8, #0x10]
L0224  ldr      x0, [x8]
L0225  bl       ext_00004
L0226  mov      x1, xzr
L0227  mov      x19, x0
L0228  bl       GPSkillSetFeatherDropRadio::.ctor
L0229  b        L0251
L0230  adrp     x8, ext_00191
L0231  ldr      x8, [x8, #0xfb8]
L0232  ldr      x0, [x8]
L0233  bl       ext_00004
L0234  mov      x19, x0
L0235  bl       GPSkillAddBuffWhoReachStar::.ctor
L0236  b        L0251
L0237  adrp     x8, ext_00191
L0238  ldr      x8, [x8, #0xfe8]
L0239  ldr      x0, [x8]
L0240  bl       ext_00004
L0241  mov      x19, x0
L0242  bl       GPSkillHeroAddBuffOrPlaySkill::.ctor
L0243  b        L0251
L0244  adrp     x8, ext_00191
L0245  ldr      x8, [x8, #0xfe0]
L0246  ldr      x0, [x8]
L0247  bl       ext_00004
L0248  mov      x1, xzr
L0249  mov      x19, x0
L0250  bl       ext_00015
L0251  mov      x0, x19
L0252  ldp      x19, x30, [sp, #0x20]
L0253  ldp      x21, x20, [sp, #0x10]
L0254  add      sp, sp, #0x30
L0255  ret
L0256  adrp     x8, ext_00202
L0257  ldr      x8, [x8]
L0258  ldr      x0, [x8]
L0259  bl       ext_00004
L0260  mov      x1, xzr
L0261  mov      x19, x0
L0262  bl       GPSkillMonsterCountAddBuff::.ctor
L0263  b        L0251
L0264  bl       ext_00011
L0265  bl       ext_00012
L0266  bl       ext_00020
L0267  mov      x1, xzr
L0268  bl       ext_00021
