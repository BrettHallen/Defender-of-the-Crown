#!/usr/bin/env python3
"""Decode Atari ST Defender of the Crown .NQO pictures (Cinemaware/Mindscape 1987).
Format reverse-engineered from DOC.TOS routine at text+$4108:
  byte 0      mode: 1 = column-major (160 byte columns x 200 rows); else plane-major
  byte 1      flag byte (copied to screen+$7D20; used by the game after Setpalette)
  bytes 2-33  16 palette words, ST format 0x0RGB (3 bits/gun)
  rest        RLE: $00 or $FF followed by count (0=256) -> run of that byte; other bytes literal
Output buffer is a 32000-byte ST low-res screen (320x200x4 interleaved bitplanes)."""
import sys,os,struct
from PIL import Image
def unpack(data):
    mode,flag=data[0],data[1]
    pal=struct.unpack('>16H',data[2:34]);src=34;scr=bytearray(32000)
    def runs():
        nonlocal src
        while src<len(data):
            b=data[src];src+=1
            if b in(0,0xff):
                n=data[src] if src<len(data) else 1;src+=1
                yield b,(n or 256)
            else: yield b,1
    it=runs()
    if mode==1:
        for col in range(160):
            row=0
            while row<200:
                b,n=next(it,(0,200))
                for _ in range(n):
                    if row==200:break
                    scr[col+row*160]=b;row+=1
    else:
        for plane in range(4):
            pos=plane*2;step=1;cnt=0
            while cnt<8000:
                b,n=next(it,(0,8000))
                for _ in range(n):
                    if cnt==8000:break
                    scr[pos]=b;pos+=step;step^=6;cnt+=1
    return mode,flag,pal,bytes(scr),src
def to_image(scr,pal):
    rgb=[(((c>>8)&7)*255//7,((c>>4)&7)*255//7,(c&7)*255//7) for c in pal]
    img=Image.new('P',(320,200));img.putpalette([v for c in rgb for v in c])
    px=bytearray(64000)
    for y in range(200):
        for g in range(20):
            o=y*160+g*8;w=struct.unpack('>4H',scr[o:o+8])
            for x in range(16):
                bit=15-x
                px[y*320+g*16+x]=((w[0]>>bit)&1)|(((w[1]>>bit)&1)<<1)|(((w[2]>>bit)&1)<<2)|(((w[3]>>bit)&1)<<3)
    img.putdata(px);return img
if __name__=='__main__':
    src,dst=sys.argv[1],sys.argv[2];os.makedirs(dst,exist_ok=True)
    files=[os.path.join(src,f) for f in sorted(os.listdir(src)) if f.upper().endswith('.NQO')] if os.path.isdir(src) else [src]
    for f in files:
        d=open(f,'rb').read();mode,flag,pal,scr,used=unpack(d)
        to_image(scr,pal).save(os.path.join(dst,os.path.basename(f).rsplit('.',1)[0]+'.png'))
        print('%-13s mode %d flag %02x  consumed %6d of %6d'%(os.path.basename(f),mode,flag,used,len(d)))
