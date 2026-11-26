import struct
W,H,N,FPS,AUD=320,150,6,15,2048
def pal(f):
    # 16 entries of 6 bit R,G,B
    return b''.join(bytes([(i*4+f*3)%64,(63-i*4)%64,(i*8+f*5)%64]) for i in range(16))
def idx(x,y,f):  # pattern: vertical bars, shifted per frame, plus row marker
    return ((x//20)+f+(1 if y==0 else 0))%16
def planes(f):
    pb=(W//8)*H
    out=[bytearray(pb) for _ in range(4)]
    for y in range(H):
        for xb in range(W//8):
            for k in range(8):
                v=idx(xb*8+k,y,f)
                for p in range(4):
                    if v>>p&1: out[p][y*(W//8)+xb]|=0x80>>k
    return b''.join(bytes(o) for o in out)
hdr=b'SPRV'+bytes([88,4,FPS,0,0])+struct.pack('<HHI',W,H,N)+b'W'+bytes([0])+struct.pack('<H',AUD)+b' '+bytes([0])+struct.pack('<H',0)+bytes(6)+b' '
assert len(hdr)==32,len(hdr)
data=hdr+bytes(512-32)
# leading audio chunk (silence, unsigned), then per frame: audio, planes, palette
data+=bytes([0x80])*AUD
for f in range(N):
    data+=bytes([0x80])*AUD+planes(f)+pal(f)
open('T88B4.SPV','wb').write(data)
print(len(data))
