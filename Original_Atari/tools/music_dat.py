#!/usr/bin/env python3
"""Decrypt Atari ST Defender of the Crown MUSIC.DAT and export its digitised samples as WAV.
DOC.TOS (text+$10438) loads $CD00 bytes and EORs every longword with the key that the
protection program "P" leaves in system variable $43A ($46DE4E55 on this disk).
usage: music_dat.py MUSIC.DAT out_decrypted.bin [wav_dir]"""
import sys,os,struct,wave
KEY=0x46DE4E55
d=open(sys.argv[1],'rb').read();n=len(d)//4
dec=b''.join(struct.pack('>I',struct.unpack_from('>I',d,i*4)[0]^KEY) for i in range(n))+d[n*4:]
open(sys.argv[2],'wb').write(dec)
if len(sys.argv)>3:
    os.makedirs(sys.argv[3],exist_ok=True)
    MFP=2457600;timers=[(5,64),(4,64),(0x1f,4)]   # (data, prescale) pairs at $12E
    BASE=0x1BF4
    for i in range(12):
        a,b=struct.unpack_from('>II',dec,0xA66+i*8)
        data,pre=timers[dec[0x137+i]];rate=round(MFP/pre/data);loop=dec[0x143+i]
        pcm=bytes(255-x for x in dec[BASE+a:BASE+b])   # unsigned 8-bit; driver's volume table ($1C6) is inverted
        with wave.open(os.path.join(sys.argv[3],'sample%02d.wav'%i),'wb') as w:
            w.setnchannels(1);w.setsampwidth(1);w.setframerate(rate);w.writeframes(pcm)
        print('sample %2d  %5d bytes  %5d Hz  %s'%(i,b-a,rate,'loop' if loop else ''))
