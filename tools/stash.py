# Pone un Stash en la pared de cada edificio comercial y crea la plantilla vacía de las pruebas.
# Uso único: python3 tools/stash.py
import gzip, struct, pathlib
D = pathlib.Path('src/main/resources/data/bazarchino/structure')
def rd(b,p,t):
    if t in (1,2,3,4,5,6):
        f='>'+'bhiqfd'[t-1]; return struct.unpack_from(f,b,p)[0], p+struct.calcsize(f)
    if t in (7,11,12):
        n=struct.unpack_from('>i',b,p)[0]; s={7:1,11:4,12:8}[t]; return b[p+4:p+4+n*s], p+4+n*s
    if t==8:
        n=struct.unpack_from('>H',b,p)[0]; return b[p+2:p+2+n], p+2+n
    if t==9:
        et=b[p]; n=struct.unpack_from('>i',b,p+1)[0]; p+=5; l=[]
        for _ in range(n): v,p=rd(b,p,et); l.append(v)
        return (et,l), p
    d={}
    while True:
        tt=b[p]; p+=1
        if tt==0: return d,p
        k,p=rd(b,p,8); v,p=rd(b,p,tt); d[k.decode()]=(tt,v)
def wr(t,v):
    if t in (1,2,3,4,5,6): return struct.pack('>'+'bhiqfd'[t-1], v)
    if t in (7,11,12): return struct.pack('>i', len(v)//{7:1,11:4,12:8}[t])+v
    if t==8: return struct.pack('>H',len(v))+v
    if t==9: return bytes([v[0]])+struct.pack('>i',len(v[1]))+b''.join(wr(v[0],x) for x in v[1])
    return b''.join(bytes([tt])+wr(8,k.encode())+wr(tt,x) for k,(tt,x) in v.items())+b'\0'
def load(p):
    b=gzip.decompress(p.read_bytes()); root,_=rd(b,3,10); return root
def save(p, root): p.write_bytes(gzip.compress(b'\x0a\0\0'+wr(10,root), mtime=0))
def S(s): return (8, s.encode())
def ints(a): return (9,(3,list(a)))

SIDES = {'north':(0,0,-1), 'south':(0,0,1), 'west':(-1,0,0), 'east':(1,0,0)}
OPEN = ('minecraft:air','minecraft:cave_air',None)
for name in ('bazar','xinxin','ciudad'):
    root = load(D/f'{name}.nbt')
    pal = root['palette'][1][1]; blocks = root['blocks'][1][1]
    at = {tuple(b['pos'][1][1]): b for b in blocks}
    def bname(pos):
        return pal[at[pos]['state'][1]]['Name'][1].decode() if pos in at else None
    def wall(pos):
        n = bname(pos)
        return n is not None and not any(w in n for w in ('air','glass','barrier','bars','door','shulker','barrel','candle','potted','lantern','slab','stairs','fence','carpet','trapdoor','leaves','grass'))
    targets = []
    for e in root['entities'][1][1]:
        tags = [t.decode() for t in e['nbt'][1].get('Tags',(9,(8,[])))[1][1]]
        if any(t=='chino' or t.startswith('bz_npc') for t in tags):
            targets.append(tuple(e['blockPos'][1][1]))
    placed = []
    for t in targets:
        if any(abs(t[0]-q[0])+abs(t[2]-q[2]) < 9 for q in placed): continue
        best = None
        for pos in at:
            if pos[1] != t[1] or not wall(pos): continue
            for face,(dx,_,dz) in SIDES.items():
                out = (pos[0]+dx, pos[1], pos[2]+dz); inn = (pos[0]-dx, pos[1], pos[2]-dz)
                if bname(out) not in OPEN or bname(inn) not in OPEN: continue
                # la boca mira a la calle: hacia fuera se está más lejos del vendedor
                if abs(out[0]-t[0])+abs(out[2]-t[2]) <= abs(inn[0]-t[0])+abs(inn[2]-t[2]): continue
                dist = abs(pos[0]-t[0])+abs(pos[2]-t[2])
                if dist <= 10 and (best is None or dist < best[0]): best = (dist,pos,face)
        if best is None:
            print(name, 'sin pared libre para', t); continue
        _,pos,face = best
        state = {'Name':S('bazarchino:stash'), 'Properties':(10,{'facing':S(face),'lit':S('false')})}
        if state not in pal: pal.append(state)
        at[pos]['state'] = (3, pal.index(state)); at[pos].pop('nbt', None)
        placed.append(pos); print(name, 'stash en', pos, face, 'vendedor en', t)
    save(D/f'{name}.nbt', root)

air = {'Name':S('minecraft:air')}; floor = {'Name':S('minecraft:smooth_stone')}
size = (9,5,9)
cells = [{'pos':ints((x,y,z)), 'state':(3, 1 if y==0 else 0)} for x in range(9) for y in range(5) for z in range(9)]
save(D/'empty.nbt', {'DataVersion':(3,3955), 'size':ints(size), 'palette':(9,(10,[air,floor])),
                     'blocks':(9,(10,cells)), 'entities':(9,(10,[]))})
