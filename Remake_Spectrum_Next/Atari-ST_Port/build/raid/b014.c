  L6 = [&G1cd8+((P8 * 0x2e))]
  if G17a == 0 goto b044
  call $12c(a5)(P8)
  L2 = ret
  goto b04a
b044:
  L2 = 0xffff
b04a:
  call $30c(a5)()
  call $28e(a5)(L6)
  call $1ce(a5)(G1352, &Da2, [&G1972+((L6 * 0x28))])
  call $2fa(a5)(0)
  call $fc(a5)(L6, G1cf6, 0x1)
  call $b5e0(pc)(L2, L6)
  call $b4bc(pc)(ret)
  if ret == 0x3 goto b0b2
  goto b2b8
b0b2:
  call $c478(pc)(L2, L2, L6)
  call $b4bc(pc)(ret)
  if ret == 0x3 goto b0d8
  goto b2b8
b0d8:
  if L2 == 0xffff goto b25c
  G17c = (G107a + 0x8)
  L4 = [&G1532+((L2 * 0x22))]
  if [&G196e+((G1cf6 * 0x28))] != 0xffff goto b18e
  call $31e(a5)(L2)
  call $24(a5)(L2, G1cf6, 0x2)
  call $18(a5)(L4, G1cf6)
  call $1ce(a5)(G1352, &D14c, [&G1536+((L2 * 0x22))], [&G1972+((L4 * 0x28))])
  call $f0(a5)(G1352, &D1d2)
  call $f0(a5)(G1352, &D210)
  goto b248
b18e:
  if L2 != [&G196e+((G1cf6 * 0x28))] goto b1f2
  call $1ce(a5)(G1352, &D26c, [&G1972+((L6 * 0x28))], [&G1536+((L2 * 0x22))])
  call $f0(a5)(G1352, &D2e4)
  call $90(a5)(L2)
  goto b248
b1f2:
  call $1ce(a5)(G1352, &D360, [&G1972+((L6 * 0x28))], [&G1536+((L2 * 0x22))])
  call $f0(a5)(G1352, &D3c8)
  call $90(a5)(L2)
  call $b344(pc)(L2, L4)
b248:
  call $348(a5)(0)
  call $104f6(pc)()
  G17a = 0
  goto b2b4
b25c:
  G17c -= 0x2
  call $d2fa(pc)(G1cf6, L6)
  L8 = ret
  call $abdc(pc)(L8, [&G1972+((L6 * 0x28))])
  call $1ce(a5)(G1352, &D43a, ret)
  call $f0(a5)(G1352, &D518)
  call $348(a5)(0)
b2b4:
  call $15c(a5)()
b2b8:
  return d0
