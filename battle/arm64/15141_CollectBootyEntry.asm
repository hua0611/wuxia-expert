; 101962  CollectBootyEntry::.ctor(bootyId, itemType, itemID, itemCnt)
L0000  stp      x23, x22, [sp, #-0x30]!
L0001  stp      x21, x20, [sp, #0x10]
L0002  stp      x19, x30, [sp, #0x20]
L0003  mov      w22, w1
L0004  mov      x1, xzr
L0005  mov      w19, w4
L0006  mov      w20, w3
L0007  mov      w21, w2
L0008  mov      x23, x0
L0009  bl       ext_00015
L0010  stp      w22, w21, [x23, #0x10]
L0011  stp      w20, w19, [x23, #0x18]
L0012  ldp      x19, x30, [sp, #0x20]
L0013  ldp      x21, x20, [sp, #0x10]
L0014  ldp      x23, x22, [sp], #0x30
L0015  ret
