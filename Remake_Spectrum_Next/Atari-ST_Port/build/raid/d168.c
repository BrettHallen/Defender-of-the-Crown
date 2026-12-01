  L4 = 0
  goto d24e
d174:
  call $192(a5)(0x1)
  L2 = ret
  if L2 != 0xffff goto d19a
  call $306(a5)()
  L4 = 0x1
  goto d24e
d19a:
  if L2 != 0x0 goto d1b6
  call $300(a5)()
  call $d550(pc)(0x3)
  goto d24e
d1b6:
  if [&G1cd8+((L2 * 0x2e))] != G1cf6 goto d200
  call $306(a5)()
  call $1ce(a5)(G1352, &D972, [&G1972+((G1cf6 * 0x28))])
  call $2fa(a5)(0x1)
  goto d24e
d200:
  if [&G196c+(([&G1cd8+((L2 * 0x2e))] * 0x28))] == L2 goto d244
  call $306(a5)()
  call $1ce(a5)(G1352, &D9b0)
  call $2fa(a5)(0x1)
  goto d24e
d244:
  call $300(a5)()
  L4 = 0x1
d24e:
  if L4 == 0 goto d174
  goto d25e
d25e:
  return d0
