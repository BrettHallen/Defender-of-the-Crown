  goto b4c8
b4c8:
  if d0 == 0x1 goto b4d4
  goto b548
b4d4:
  call $aedc(pc)(G1cf6)
  L2 = ret
  call $abdc(pc)(L2)
  call $1ce(a5)(G1352, &D750, [&G1972+((Pc * 0x28))], ret)
  call $f0(a5)(G1352, &D80e)
  call $348(a5)(0)
  if G17a == 0 goto b540
  if Pa == 0xffff goto b540
  call $ae70(pc)(Pa)
b540:
  goto b5d4
  goto b554
b548:
  if d0 == 0x2 goto b554
  goto b5b8
b554:
  call $1ce(a5)(G1352, &D85c)
  if G17a == 0 goto b5a8
  if Pa == 0xffff goto b5a8
  L6 = &[G1352]
  goto b586
b582:
  L6 += 0x1
b586:
  if [L6] != 0 goto b582
  call $1ce(a5)(L6, &D91e)
  call $ae70(pc)(Pa)
b5a8:
  call $348(a5)(0)
  goto b5d4
  goto b5c4
b5b8:
  if d0 == 0x3 goto b5c4
  goto b5d0
b5c4:
  goto b5d4
  goto b5cc
b5cc:
  goto b5d4
b5d0:
  goto b5cc
b5d4:
  goto b5dc
b5dc:
  return d0
