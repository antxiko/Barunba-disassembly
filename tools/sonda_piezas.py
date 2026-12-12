import sys; sys.path.insert(0,'tools')
from maquina import Maquina
from cobertura import fuerza_fase, inmortal
muere=int(sys.argv[4]) if len(sys.argv)>4 else 0
fase=int(sys.argv[1]); final=int(sys.argv[2]) if len(sys.argv)>2 else 0; n=int(sys.argv[3]) if len(sys.argv)>3 else 3000
m=Maquina(); m.arranca()
if fase: fuerza_fase(m,fase)
if fase and not muere: inmortal(m)
def toca(mq):
    tabla=[mq.ram[0xB000+2*k]|mq.ram[0xB001+2*k]<<8 for k in range(16)]
    k=tabla.index(mq.hl) if mq.hl in tabla else None
    bgm=[c[0] for c in mq.cargas if c[0].startswith('BGM')]
    print('cuadro',mq.cuadros,'toca HL %04X'%mq.hl,'pieza',k,bgm[-1:] ,'desde %04X'%(mq.ram[mq.sp]|mq.ram[mq.sp+1]<<8),flush=True)
    return False
m.trampas[0xC009]=toca; m.trampas[0xC00C]=toca; m.trampas[0xC012]=toca
while m.cuadros<n:
    if final and m.cuadros==final: m._escribir(0x6540,1)
    if muere and m.cuadros==muere: m._escribir(0x6541,1)
    m.maq.teclado[8]=0xFE if (m.cuadros%400<8 and m.cuadros>1200 and (not final or m.cuadros<final)) else 0xFF
    m.cuadro(1)
