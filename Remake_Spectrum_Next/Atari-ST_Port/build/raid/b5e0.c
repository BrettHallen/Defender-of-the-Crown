  G1408 = 0
  call $15c(a5)()
  call $5a(a5)(0x1e)
  L12 = ret
  call $5a(a5)(0x1b)
  L10 = ret
  call $168(a5)(L10)
  L92 = [&G1328+((L10 * 0x6))]
  call $19e(a5)(L10)
  Le = ret
  L8e = [&G1328+((Le * 0x6))]
  L4 = G1328
  call $17a(a5)(0x11)
  call $1c2(a5)(0x64, ret)
  G184 = ((a7)+ + 0x64)
  L70 = 0x0
  L6e = 0x0
  L1c = 0x0
  L1e = 0x0
  L18 = 0x0
  L16 = 0x0
  L72 = 0x78
  G188 = 0x78
  L86 = 0x0
  G17e = 0x0
  L7a = 0x0
  L88 = 0x0
  L84 = 0x0
  L74 = (([&G1962+((G1cf6 * 0x28))] / 0x2) + 0x1)
  call $17a(a5)(0x11)
  call $1c2(a5)(0x4, ret)
  L8a = ((a7)+ + 0x2)
  G186 = 0
  if G1ca != 0x1 goto b736
  L74 += 0x2
  G1ca = 0
  G186 = 0x1
  L82 = 0x0
  L22 = 0x0
  L7e = 0x3
  L28 = 0x3
  L80 = 0x2
  L7c = 0x5
  goto b75a
b736:
  L82 = 0x8
  L22 = 0x8
  L7e = 0xb
  L28 = 0xb
  L80 = 0xa
  L7c = 0xd
b75a:
  L24 = 0x12
  L2a = 0x15
  L48 = 0xa3
  L3c = 0x3c
  L66 = 0x10e
  L46 = 0xa1
  L3a = 0x1e
  L64 = 0x118
  L4c = 0x22
  L4e = 0x22
  L52 = 0x26
  L54 = 0x26
  L60 = 0x1
  L5a = 0x1
  L36 = 0x1
  L30 = 0x1
  L5e = 0x1
  L58 = 0x1
  L34 = 0x1
  L2e = 0x1
  call $c6(a5)(0x8d, 0x38, L4, L92)
  L14 = 0x1
  goto c216
b7ec:
  call $cc(a5)(0x8d, 0x38, L4, [&L92+((L14 << 0x2))])
  Lc = 0x1
  goto bc3e
b818:
  L42[c] = L3c[c]
  if Lc == 0 goto b862
  L18 += 0x1
  if L18 != 0x6 goto b85e
  if L3a >= 0x50 goto b85e
  L3a += 0x1
  L18 = 0
b85e:
  goto b8a8
b862:
  if L70 != 0 goto b892
  if G142e <= L3c goto b87e
  L3c += 0x1
  goto b88e
b87e:
  if G142e >= L3c goto b88e
  L3c -= 0x1
b88e:
  goto b8a8
b892:
  if L70 != 0 goto b8a8
  if L3c <= 0xa goto b8a8
  L3c -= 0x1
b8a8:
  if L3c <= 0xd2 goto b8c0
  if L6e != 0 goto b8c0
  L3c = 0xd2
b8c0:
  call $13e(a5)(L12, [&L10+((L14 << 0x1))], [&G1076+((L54[c] * 0xe))], [&G1074+((L54[c] * 0xe))], [&G1072+((L54[c] * 0xe))], [&G1070+((L54[c] * 0xe))], (L66[c] + [&G106e+((L54[c] * 0xe))]), (L48[c] + [&G106c+((L54[c] * 0xe))]))
  if L6e == 0 goto b9a6
  if Lc == 0 goto ba7c
b9a6:
  call $13e(a5)(L12, [&L10+((L14 << 0x1))], [&G1076+((L4e[c] * 0xe))], [&G1074+((L4e[c] * 0xe))], [&G1072+((L4e[c] * 0xe))], [&G1070+((L4e[c] * 0xe))], (L66[c] + [&G106e+((L4e[c] * 0xe))]), (L48[c] + [&G106c+((L4e[c] * 0xe))]))
ba7c:
  call $13e(a5)(L12, [&L10+((L14 << 0x1))], [&G1076+((L24[c] * 0xe))], [&G1074+((L24[c] * 0xe))], [&G1072+((L24[c] * 0xe))], [&G1070+((L24[c] * 0xe))], (L3c[c] + [&G106e+((L24[c] * 0xe))]), (L48[c] + [&G106c+((L24[c] * 0xe))]))
  call $13e(a5)(L12, [&L10+((L14 << 0x1))], [&G1076+((L2a[c] * 0xe))], [&G1074+((L2a[c] * 0xe))], [&G1072+((L2a[c] * 0xe))], [&G1070+((L2a[c] * 0xe))], (L3c[c] + [&G106e+((L2a[c] * 0xe))]), (L48[c] + [&G106c+((L2a[c] * 0xe))]))
  if G1d26 == 0 goto bc3a
  call $10598(pc)(0x1)
bc3a:
  Lc -= 0x1
bc3e:
  if Lc > 0xffff goto b818
  call $13e(a5)(L12, [&L10+((L14 << 0x1))], Gd2e, Gd2c, Gd2a, Gd28, Gd26, Gd24)
  call $c294(pc)(G188, L72, [&L92+((L14 << 0x2))])
  call $c31c(pc)(L12, [&L10+((L14 << 0x1))], [&L10+(((L14 ^ 0x1) << 0x1))])
  call $17a(a5)(0x5, [&L92+((L14 << 0x2))], [&L92+((L14 << 0x2))], 0xffff)
  call $17a(a5)(0x25)
  L14 ^= 0x1
  call $114(a5)()
  if G1432 <= 0x1 goto bd16
  L24 = 0x13
  goto bd78
bd16:
  if G1432 == 0 goto bd56
  if L70 != 0 goto bd56
  if L76 != 0 goto bd56
  L86 = 0x1
  if G1432 != 0x1 goto bd52
  if L76 != 0 goto bd52
  L24 = 0x14
  L76 = 0x1
bd52:
  goto bd78
bd56:
  if L86 != 0 goto bd74
  L24 = 0x12
  if G1432 != 0 goto bd70
  L76 = 0
bd70:
  goto bd78
bd74:
  L86 -= 0x1
bd78:
  Lc = 0
  goto c13e
bd80:
  if L3c[c] == L42[c] goto be5c
  L2a[c] = (L2a[c] + L36[c])
  if Lc == 0 goto be16
  if L2a[c] == L7e goto bdf4
  if L2a[c] != L7c goto be12
bdf4:
  L36[c] = -L36[c]
be12:
  goto be5c
be16:
  if L2a[c] == 0x15 goto be3e
  if L2a[c] != 0x17 goto be5c
be3e:
  L36[c] = -L36[c]
be5c:
  L6c[c] = L66[c]
  La[c] = (L3c[c] + 0x32)
  if L6e == 0 goto bea8
  if Lc == 0 goto c11c
bea8:
  if La[c] >= L66[c] goto beda
  L66[c] -= 0x1
  goto bf08
beda:
  if La[c] <= L66[c] goto bf08
  L66[c] += 0x1
bf08:
  if La[c] != L66[c] goto c092
  if Lc != 0 goto bfb4
  if L88 != 0 goto bfac
  if L4e != 0x25 goto bf52
  L88 = 0x1
  L4e = 0x24
  goto bfa8
bf52:
  call $17a(a5)(0x11)
  L7a = (ret & 0x7)
  if L24 != 0x14 goto bf84
  if L7a >= 0x5 goto bf84
  L4e = 0x23
  goto bfa8
bf84:
  L88 = 0x2
  if L7a >= 0x5 goto bfa2
  L4e = 0x25
  L88 += 0x2
  goto bfa8
bfa2:
  L4e = 0x22
bfa8:
  goto bfb0
bfac:
  L88 -= 0x1
bfb0:
  goto c092
bfb4:
  L84 ^= 0x1
  if L84 == 0 goto c092
  L4e[c] = (L4e[c] + L5a[c])
  if L4e[c] == 0x22 goto c00a
  if L4e[c] != 0x24 goto c028
c00a:
  L5a[c] = -L5a[c]
c028:
  L24[c] = (L24[c] + L30[c])
  if L24[c] == L82 goto c074
  if L24[c] != L80 goto c092
c074:
  L30[c] = -L30[c]
c092:
  if L66[c] == L6c[c] goto c118
  L54[c] = (L54[c] + L60[c])
  if L54[c] == 0x26 goto c0fa
  if L54[c] != 0x28 goto c118
c0fa:
  L60[c] = -L60[c]
c118:
  goto c13a
c11c:
  if L6e != 0x1 goto c134
  L54 = 0x2a
  L6e += 0x1
  goto c13a
c134:
  L54 = 0x2b
c13a:
  Lc += 0x1
c13e:
  if Lc < 0x2 goto bd80
  if La != L66 goto c1e6
  if L6e != 0 goto c190
  if L4e != 0x24 goto c190
  if L24 == 0x13 goto c190
  G188 -= L8a
  call $10536(pc)(0xa)
  if L3c <= 0x8 goto c190
  L3c -= 0x8
c190:
  if L24 != 0x14 goto c1ca
  if L4e == 0x23 goto c1ca
  if L86 != 0 goto c1ca
  if L6e != 0 goto c1ca
  L72 -= L74
  call $10536(pc)(0x4)
  L66 += 0x8
c1ca:
  if L24 != 0x14 goto c1e6
  if L4e != 0x24 goto c1e6
  call $10536(pc)(0)
c1e6:
  if L70 != 0 goto c1fe
  if G188 >= 0x1 goto c1fe
  L70 = 0x1
c1fe:
  if L6e != 0 goto c216
  if L72 >= 0x1 goto c216
  L6e = 0x1
c216:
  if L3c >= 0x122 goto c232
  if L70 != 0 goto c232
  if L3c > 0x0 goto b7ec
c232:
  call $10598(pc)(0)
  call $168(a5)(L10)
  call $132(a5)(0x2c)
  call $132(a5)(0x1e)
  G1408 = 0x1
  if L70 == 0 goto c272
  goto c290
  goto c290
c272:
  if L3c >= 0xa goto c288
  goto c290
  goto c290
c288:
  goto c290
c290:
  return d0
