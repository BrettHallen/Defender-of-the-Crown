  if G17e == 0 goto c3e0
  call $156(a5)(Pa, Pc, G180, G182, 0x9, 0x5, G180, G182)
  G180 += 0x9
  G182 += 0x5
  call $13e(a5)(P8, Pa, 0, 0x75, 0x9, 0x5, G180, G182)
  if G182 <= 0x4f goto c3b6
  G17e = 0
  call $156(a5)(Pc, Pa, G180, G182, 0x9, 0x5, G180, G182)
c3b6:
  call $13e(a5)(P8, Pa, 0, 0x4c, 0x39, 0x27, 0x67, 0x2c)
  goto c474
c3e0:
  G184 -= 0x1
  if G184 != 0x0 goto c474
  call $17a(a5)(0x11)
  call $1c2(a5)(0x12c, ret)
  G184 = ((a7)+ + 0x190)
  G182 = 0
  G17e = 0x1
  call $17a(a5)(0x11)
  call $1c2(a5)(0x3c, ret)
  La = (a7)+
  G180 = (0xf + La)
  call $13e(a5)(P8, Pa, 0, 0x75, 0x9, 0x5, G180, G182)
c474:
  return d0
