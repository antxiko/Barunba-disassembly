import sys; sys.path.insert(0,'tools')
import figuras as F, disco as D, pantalla_g3 as G
from maquina import Maquina
from cobertura import fuerza_fase
fs=D.ficheros()
for fase in (1,3):
    m=Maquina(); m.arranca(); fuerza_fase(m,fase)
    while m.cuadros<2000:
        m.maq.teclado[8]=0xFE if (1250<m.cuadros<1260) else 0xFF
        m.cuadro(1)
    r=m.vdp.r if hasattr(m.vdp,'r') else m.vdp.regs
    idx=G.fondo(m.vdp.vram,r)
    est=dict(barra=m.ram[0x6538],energia=m.ram[0x6989],velocidad=m.ram[0x64DC],direccion=m.ram[0x64DA],arma=m.ram[0x699A])
    im=F.marcador(fase,est,fs).load()
    malos=0; total=0
    for y in range(16):
        for x in range(256):
            c=idx[176+y][x]; rgb=F.PALETA[c]
            p=im[x,y][:3]
            total+=1
            if p!=rgb and not (p==F.PALETA[0] and c==(r[7]&15)): malos+=1
    print('fase',fase,est,'R23',r[23],'pixeles distintos',malos,'de',total, flush=True)
