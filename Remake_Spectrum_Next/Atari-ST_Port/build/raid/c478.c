  G1408 = 0
  call $15c(a5)()
  call $5a(a5)(0x1e)
  Le = ret
  call $5a(a5)(0x1d)
  L18 = ret
  call $5a(a5)(0x1c)
  Lc = ret
  call $168(a5)(Lc)
  L60 = [&G1328+((Lc * 0x6))]
  call $19e(a5)(Lc)
  La = ret
  L5c = [&G1328+((La * 0x6))]
  L4 = G1328
  L44 = 0x0
  L42 = 0x0
  L3a = 0x0
  L24 = 0x0
  L16 = 0x0
  L16 = 0x0
  L14 = 0x0
  L12 = 0x0
  L56 = 0x0
  L54 = 0x0
  L4a = 0x0
  L48 = 0x0
  L1a = 0x12
  L1c = 0x15
  L26 = 0xa3
  L22 = 0x14
  L38 = 0x10e
  L3c = 0x85
  L30 = 0x22
  L32 = 0x26
  L40 = 0x1
  L3e = 0x1
  L36 = 0x1
  L34 = 0x1
  L20 = 0x1
  L1e = 0x1
  L50 = 0x1
  L4e = 0x1
  call $c6(a5)(0x58, 0x6b, L4, L60)
  L46 = (([&G1962+((G1cf6 * 0x28))] / 0x3) + 0x1)
  call $17a(a5)(0x11)
  call $1c2(a5)(0x4, ret)
  L58 = ((a7)+ + 0x3)
  if G186 == 0 goto c5e2
  L46 += 0x2
c5e2:
  G186 = 0
  call $17a(a5)(0x11)
  call $1c2(a5)(0x32, ret)
  L52 = ((a7)+ + 0x3c)
  L10 = 0x1
  goto d0e0
c616:
  call $cc(a5)(0x58, 0x6b, L4, [&L60+((L10 << 0x2))])
  L24 = L22
  if L4e != 0x1 goto c6c4
  if L42 != 0 goto c69e
  if L44 != 0 goto c66e
  if (L22 + 0x32) >= (L38 - L40) goto c69e
c66e:
  if G142e <= L22 goto c686
  L22 += L3e
  goto c69a
c686:
  if G142e >= L22 goto c69a
  L22 -= L3e
c69a:
  goto c6c0
c69e:
  if L42 != 0 goto c6c0
  if L22 <= (0xa + L3e) goto c6c0
  L22 -= L3e
c6c0:
  goto c6c8
c6c4:
  L4e -= 0x1
c6c8:
  L2c = (L30 + 0xa)
  L28 = (L1a + 0x21)
  if L32 >= 0x29 goto c6fa
  L2e = (L32 + 0xa)
  goto c700
c6fa:
  L2e = 0x32
c700:
  if L32 < 0x26 goto c714
  if L32 <= 0x29 goto c734
c714:
  if L44 != 0 goto c734
  L32 = 0x26
  L36 = 0x1
  L2e = (L32 + 0xa)
c734:
  if L1c >= 0x18 goto c74e
  L2a = (L1c + 0x21)
  goto c754
c74e:
  L2a = 0x38
c754:
  if L1c < 0x15 goto c768
  if L1c <= 0x19 goto c780
c768:
  L1c = 0x15
  L20 = 0x1
  L2a = (L1c + 0x21)
c780:
  if L22 <= 0xd2 goto c798
  if L44 != 0 goto c798
  L22 = 0xd2
c798:
  if L22 >= 0x6c goto c8c4
  if L26 != 0xa3 goto c8c4
  call $150(a5)(L18, [&Lc+((L10 << 0x1))], [&G1076+((L28 * 0xe))], [&G1074+((L28 * 0xe))], [&G1072+((L28 * 0xe))], [&G1070+((L28 * 0xe))], (L22 + [&G106e+((L28 * 0xe))]), ((L26 + 0x2) + [&G106c+((L28 * 0xe))]), 0, 0)
  call $150(a5)(L18, [&Lc+((L10 << 0x1))], [&G1076+((L2a * 0xe))], [&G1074+((L2a * 0xe))], [&G1072+((L2a * 0xe))], [&G1070+((L2a * 0xe))], (L22 + [&G106e+((L2a * 0xe))]), ((L26 + 0x2) + [&G106c+((L2a * 0xe))]), 0, 0)
c8c4:
  if L38 >= 0x6c goto c9f8
  if L44 != 0 goto c9f8
  if L3c != 0xa3 goto c9f8
  call $150(a5)(L18, [&Lc+((L10 << 0x1))], [&G1076+((L2c * 0xe))], [&G1074+((L2c * 0xe))], [&G1072+((L2c * 0xe))], [&G1070+((L2c * 0xe))], (L38 + [&G106e+((L2c * 0xe))]), ((L3c + 0x2) + [&G106c+((L2c * 0xe))]), 0, 0)
  call $150(a5)(L18, [&Lc+((L10 << 0x1))], [&G1076+((L2e * 0xe))], [&G1074+((L2e * 0xe))], [&G1072+((L2e * 0xe))], [&G1070+((L2e * 0xe))], (L38 + [&G106e+((L2e * 0xe))]), ((L3c + 0x2) + [&G106c+((L2e * 0xe))]), 0, 0)
c9f8:
  call $13e(a5)(L18, [&Lc+((L10 << 0x1))], Gd12, Gd10, Gd0e, Gd0c, Gd0a, Gd08)
  call $13e(a5)(Le, [&Lc+((L10 << 0x1))], [&G1076+((L32 * 0xe))], [&G1074+((L32 * 0xe))], [&G1072+((L32 * 0xe))], [&G1070+((L32 * 0xe))], (L38 + [&G106e+((L32 * 0xe))]), (L3c + [&G106c+((L32 * 0xe))]))
  if L44 != 0 goto cb3e
  call $13e(a5)(Le, [&Lc+((L10 << 0x1))], [&G1076+((L30 * 0xe))], [&G1074+((L30 * 0xe))], [&G1072+((L30 * 0xe))], [&G1070+((L30 * 0xe))], (L38 + [&G106e+((L30 * 0xe))]), (L3c + [&G106c+((L30 * 0xe))]))
cb3e:
  if G1d26 == 0 goto cb50
  call $10598(pc)(0x1)
cb50:
  call $13e(a5)(Le, [&Lc+((L10 << 0x1))], [&G1076+((L1a * 0xe))], [&G1074+((L1a * 0xe))], [&G1072+((L1a * 0xe))], [&G1070+((L1a * 0xe))], (L22 + [&G106e+((L1a * 0xe))]), (L26 + [&G106c+((L1a * 0xe))]))
  call $13e(a5)(Le, [&Lc+((L10 << 0x1))], [&G1076+((L1c * 0xe))], [&G1074+((L1c * 0xe))], [&G1072+((L1c * 0xe))], [&G1070+((L1c * 0xe))], (L22 + [&G106e+((L1c * 0xe))]), (L26 + [&G106c+((L1c * 0xe))]))
  call $13e(a5)(L18, [&Lc+((L10 << 0x1))], Gd20, Gd1e, Gd1c, Gd1a, Gd18, Gd16)
  call $c294(pc)(G188, L52, [&L60+((L10 << 0x2))])
  call $17a(a5)(0x5, [&L60+((L10 << 0x2))], [&L60+((L10 << 0x2))], 0xffff)
  call $17a(a5)(0x25)
  L10 ^= 0x1
  call $114(a5)()
  if G1432 <= 0x1 goto ccfe
  L1a = 0x13
  goto cd60
ccfe:
  if G1432 == 0 goto cd3e
  if L42 != 0 goto cd3e
  if L48 != 0 goto cd3e
  L54 = 0x1
  if G1432 != 0x1 goto cd3a
  if L48 != 0 goto cd3a
  L1a = 0x14
  L48 = 0x1
cd3a:
  goto cd60
cd3e:
  if L54 != 0 goto cd5c
  L1a = 0x12
  if G1432 != 0 goto cd58
  L48 = 0
cd58:
  goto cd60
cd5c:
  L54 -= 0x1
cd60:
  if L22 == L24 goto cdfc
  if L22 < 0x70 goto cd80
  if L22 <= 0xd2 goto cdd6
cd80:
  L3e = 0x1
  L4e = 0x1
  if L1c == 0x18 goto cda0
  if L1c != 0x19 goto cdac
cda0:
  L1c = 0x15
  L20 = 0x1
cdac:
  L1c += L20
  if L1c == 0x15 goto cdc8
  if L1c != 0x17 goto cdd2
cdc8:
  L20 = -L20
cdd2:
  goto cdfc
cdd6:
  L3e = 0x7
  L4e = 0x4
  if L1c != 0x18 goto cdf6
  L1c = 0x19
  goto cdfc
cdf6:
  L1c = 0x18
cdfc:
  L3a = L38
  L6 = (L22 + 0x32)
  if L50 != 0x1 goto ce5c
  if L44 != 0 goto ce5c
  if L6 >= (L38 + L40) goto ce3e
  L38 -= L40
  goto ce58
ce3e:
  if L6 <= (L38 - L40) goto ce58
  L38 += L40
ce58:
  goto ce60
ce5c:
  L50 -= 0x1
ce60:
  if L44 != 0 goto cf94
  if (L6 + L3e) <= (L38 - L40) goto cefe
  if L56 != 0 goto cefa
  if L30 != 0x25 goto cea0
  L56 = 0x1
  L30 = 0x24
  goto cef6
cea0:
  call $17a(a5)(0x11)
  L4c = (ret & 0x7)
  if L1a != 0x14 goto ced2
  if L4c >= 0x5 goto ced2
  L30 = 0x23
  goto cef6
ced2:
  L56 = 0x2
  if L4c >= 0x6 goto cef0
  L30 = 0x25
  L56 += 0x2
  goto cef6
cef0:
  L30 = 0x22
cef6:
  goto cefe
cefa:
  L56 -= 0x1
cefe:
  if L38 == L3a goto cf90
  if L38 < 0x70 goto cf1e
  if L38 <= 0xd2 goto cf6a
cf1e:
  L40 = 0x1
  L50 = 0x1
  if L32 != 0x29 goto cf40
  L32 = 0x26
  L36 = 0x1
cf40:
  L32 += L36
  if L32 == 0x26 goto cf5c
  if L32 != 0x28 goto cf66
cf5c:
  L36 = -L36
cf66:
  goto cf90
cf6a:
  L40 = 0x7
  L50 = 0x4
  if L32 == 0x29 goto cf8a
  L32 = 0x29
  goto cf90
cf8a:
  L32 = 0x26
cf90:
  goto cfb2
cf94:
  if L44 != 0x1 goto cfac
  L32 = 0x2a
  L44 += 0x1
  goto cfb2
cfac:
  L32 = 0x2b
cfb2:
  L26 = [&G172+(((L22 / 0xe) << 0x1))]
  if L44 == 0 goto cff2
  if L3c <= 0x83 goto cfee
  if L3c >= 0xa3 goto cfee
  L3c += 0x4
  L32 = 0x2a
cfee:
  goto d008
cff2:
  L3c = [&G172+(((L38 / 0xe) << 0x1))]
d008:
  if (L6 + L3e) <= (L38 - L40) goto d0b0
  if L44 != 0 goto d05a
  if L30 != 0x24 goto d05a
  if L1a == 0x13 goto d05a
  G188 -= L58
  call $10536(pc)(0xa)
  if L22 <= 0x8 goto d05a
  L22 -= 0x8
d05a:
  if L1a != 0x14 goto d094
  if L30 == 0x23 goto d094
  if L54 != 0 goto d094
  if L44 != 0 goto d094
  L52 -= L46
  call $10536(pc)(0x4)
  L38 += 0x8
d094:
  if L1a != 0x14 goto d0b0
  if L30 != 0x24 goto d0b0
  call $10536(pc)(0)
d0b0:
  if L42 != 0 goto d0c8
  if G188 >= 0x1 goto d0c8
  L42 = 0x1
d0c8:
  if L44 != 0 goto d0e0
  if L52 >= 0x1 goto d0e0
  L44 = 0x1
d0e0:
  if L22 >= 0x122 goto d0fc
  if L42 != 0 goto d0fc
  if L22 > 0x0 goto c616
d0fc:
  call $10598(pc)(0)
  call $168(a5)(Lc)
  call $132(a5)(0x2c)
  call $132(a5)(0x1e)
  call $132(a5)(0x1d)
  G1408 = 0x1
  if L42 == 0 goto d146
  goto d164
  goto d164
d146:
  if L22 >= 0xa goto d15c
  goto d164
  goto d164
d15c:
  goto d164
d164:
  return d0
