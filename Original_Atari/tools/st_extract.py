#!/usr/bin/env python3
"""List and extract files from a raw Atari ST .ST disk image (GEMDOS FAT12).
usage: st_extract.py image.st [outdir]"""
import sys,os,struct
img=open(sys.argv[1],'rb').read()
bps=struct.unpack_from('<H',img,11)[0];spc=img[13];res=struct.unpack_from('<H',img,14)[0];nf=img[16]
nroot=struct.unpack_from('<H',img,17)[0];spf=struct.unpack_from('<H',img,22)[0]
spt,heads=struct.unpack_from('<HH',img,24)
root_off=(res+nf*spf)*bps;data_off=root_off+nroot*32;fat=img[res*bps:res*bps+spf*bps];csz=spc*bps
def nxt(c):
    v=fat[c*3//2]|fat[c*3//2+1]<<8;return v>>4 if c&1 else v&0xfff
def read(c,size=None):
    out=[];seen=set()
    while 2<=c<0xff0 and c not in seen: seen.add(c);out.append(img[data_off+(c-2)*csz:data_off+(c-1)*csz]);c=nxt(c)
    b=b''.join(out);return b if size is None else b[:size]
def entries(raw):
    for i in range(len(raw)//32):
        e=raw[i*32:i*32+32]
        if e[0]==0:return
        if e[0]==0xe5 or e[11]&8:continue
        n=e[:8].decode('latin1').rstrip();x=e[8:11].decode('latin1').rstrip();fn=n+('.'+x if x else '')
        if fn in('.','..'):continue
        yield fn,e[11],struct.unpack_from('<H',e,26)[0],struct.unpack_from('<I',e,28)[0],struct.unpack_from('<H',e,24)[0]
def walk(raw,path):
    for fn,attr,c,sz,d in entries(raw):
        p=path+'/'+fn;date='%04d-%02d-%02d'%(1980+(d>>9),(d>>5)&15,d&31)
        if attr&0x10: print('%-34s <DIR>            %s'%(p,date));yield from walk(read(c),p)
        else: print('%-34s %8d clu %4d %s'%(p,sz,c,date));yield p,c,sz
print('%d bytes/sector, %d sectors/track, %d sides, %d tracks'%(bps,spt,heads,len(img)//(bps*spt*heads)))
files=list(walk(img[root_off:data_off],''))
if len(sys.argv)>2:
    for p,c,sz in files:
        dst=os.path.join(sys.argv[2],p.lstrip('/'));os.makedirs(os.path.dirname(dst),exist_ok=True)
        open(dst,'wb').write(read(c,sz))
