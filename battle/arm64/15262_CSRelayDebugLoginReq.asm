; 102653  CSRelayDebugLoginReq::create()
L0000  ret

; 102654  CSRelayDebugLoginReq::pack(destBuf, cutVer, stack)
L0000  str      x30, [sp, #-0x10]!
L0001  cbz      x1, L0008
L0002  mov      x8, x1
L0003  ldr      x1, [x0, #0x10]
L0004  mov      x0, x8
L0005  mov      x2, xzr
L0006  ldr      x30, [sp], #0x10
L0007  b        ext_00567
L0008  bl       ext_00011

; 102655  CSRelayDebugLoginReq::unpack(srcBuf, cutVer, stack)
L0000  cbz      x1, L0006
L0001  mov      x8, x1
L0002  add      x1, x0, #0x10
L0003  mov      x0, x8
L0004  mov      x2, xzr
L0005  b        ext_00568
L0006  str      x30, [sp, #-0x10]!
L0007  bl       ext_00011

; 102656  CSRelayDebugLoginReq::.ctor()
L0000  mov      x1, xzr
L0001  b        ext_00015
