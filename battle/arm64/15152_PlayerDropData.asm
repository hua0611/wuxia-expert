; 102073  PlayerDropData::Destroy()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  str      wzr, [x0, #0x20]
L0002  ret

; 102074  PlayerDropData::InitFromPool()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  str      wzr, [x0, #0x20]
L0002  ret

; 102075  PlayerDropData::SetPlayerID(playerID, extraFeatherNum)
L0000  str      x1, [x0, #0x10]
L0001  str      w2, [x0, #0x20]
L0002  ret

; 102076  PlayerDropData::SetDropData(eggNum, featherNum, extraFeatherNum)
L0000  stp      w1, w2, [x0, #0x18]
L0001  str      w3, [x0, #0x20]
L0002  ret

; 102077  PlayerDropData::ResetData()
L0000  stp      xzr, xzr, [x0, #0x10]
L0001  str      wzr, [x0, #0x20]
L0002  ret

; 102078  PlayerDropData::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
