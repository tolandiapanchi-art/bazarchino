# Genera texturas, modelos, listas y coloca los Stash. Uso: python3 tools/assets.py (desde la raíz)
import json, re, math, gzip, struct, pathlib, random
from PIL import Image, ImageDraw

R = pathlib.Path('src/main/resources')
A = R/'assets/bazarchino'; D = R/'data/bazarchino'
def put(path, text):
    path.parent.mkdir(parents=True, exist_ok=True); path.write_text(text, encoding='utf8')
def js(path, obj): put(path, json.dumps(obj, ensure_ascii=False, indent=1))
def png(path, img):
    path.parent.mkdir(parents=True, exist_ok=True); img.save(path)
random.seed(7)

# ---------- texturas de bloques (16x16) ----------
def metal(base, rivets=True):
    img = Image.new('RGBA', (16,16)); px = img.load()
    for y in range(16):
        for x in range(16):
            n = random.randint(-7,7) + (8 if (x+y*3)%11==0 else 0)
            px[x,y] = tuple(max(0,min(255,c+n)) for c in base)+(255,)
    d = ImageDraw.Draw(img)
    light = tuple(min(255,c+40) for c in base); dark = tuple(max(0,c-45) for c in base)
    d.line([(0,0),(15,0)], fill=light); d.line([(0,0),(0,15)], fill=light)
    d.line([(0,15),(15,15)], fill=dark); d.line([(15,0),(15,15)], fill=dark)
    if rivets:
        for x,y in [(2,2),(13,2),(2,13),(13,13)]:
            px[x,y] = light+(255,); px[x+1,y+1 if y<8 else y] = dark+(255,)
    return img
copper = (184,108,74); steel = (112,116,126); purple = (112,62,158); brass = (190,158,86)
T = A/'textures/block'
png(T/'copper.png', metal(copper)); png(T/'steel.png', metal(steel)); png(T/'purple.png', metal(purple)); png(T/'brass.png', metal(brass))
glass = Image.new('RGBA',(16,16),(28,38,46,120)); d = ImageDraw.Draw(glass)
for x in (0,15): d.line([(x,0),(x,15)], fill=(70,40,30,230))
for i in range(3,9): glass.putpixel((i,12-i), (170,200,215,150))
for i in range(7,12): glass.putpixel((i,19-i), (170,200,215,110))
png(T/'glass.png', glass)
def glow(on):
    img = metal(purple, False); d = ImageDraw.Draw(img)
    d.rectangle([3,3,12,12], outline=(70,30,100,255), fill=(225,160,255,255) if on else (60,28,90,255))
    d.rectangle([6,6,9,9], fill=(255,235,255,255) if on else (150,90,200,255))
    return img
png(T/'receptor_core.png', glow(False)); png(T/'receptor_core_on.png', glow(True))
hatch = metal(steel); d = ImageDraw.Draw(hatch)
for i in range(-16,32,5): d.line([(i,3),(i+3,6)], fill=(220,180,40,255))
d.rectangle([3,7,12,13], outline=(40,42,48,255)); d.line([(4,9),(11,9)], fill=(40,42,48,255)); d.line([(4,11),(11,11)], fill=(40,42,48,255))
d.rectangle([7,4,8,6], fill=brass+(255,))
png(T/'hatch.png', hatch)
hole = Image.new('RGBA',(16,16),(14,12,16,255)); d = ImageDraw.Draw(hole)
d.rectangle([2,2,13,13], outline=(52,44,58,255)); d.rectangle([5,5,10,10], outline=(34,28,40,255))
png(T/'hole.png', hole)

# ---------- modelos ----------
def box(a, b, tex, rot=None, faces=None):
    e = {"from":a, "to":b, "faces":{f:{"texture":"#"+tex} for f in (faces or ['north','south','east','west','up','down'])}}
    if rot: e["rotation"] = rot
    return e
def model(name, textures, elements, translucent=False):
    m = {"parent":"minecraft:block/block", "textures":{k:"bazarchino:block/"+v for k,v in textures.items()}, "elements":elements}
    m["textures"]["particle"] = m["textures"][next(iter(textures))]
    if translucent: m["render_type"] = "minecraft:translucent"
    js(A/f'models/block/{name}.json', m)
# brazo hacia el norte: cristal oscuro, cuatro varillas y una brida de cobre
arm = [box([5,5,0],[11,11,4],'g', faces=['east','west','up','down']),
       box([4,4,0],[12,5,2],'c'), box([4,11,0],[12,12,2],'c'), box([4,5,0],[5,11,2],'c'), box([11,5,0],[12,11,2],'c')]
arm += [box([x,y,2],[x+1,y+1,4],'c') for x in (4.5,10.5) for y in (4.5,10.5)]
model('tube_arm', {'c':'copper','g':'glass'}, arm, True)
def frame(tex):
    out = []
    for x in (4,11):
        for y in (4,11): out.append(box([x,y,4],[x+1,y+1,12],tex))
        for z in (4,11): out.append(box([x,5,z],[x+1,11,z+1],tex))
    for y in (4,11):
        for z in (4,11): out.append(box([5,y,z],[11,y+1,z+1],tex))
        for x in (4,11): pass
    for y in (4,11):
        out += [box([5,y,4],[11,y+1,5],tex), box([5,y,11],[11,y+1,12],tex)]
    seen, uniq = set(), []
    for e in out:
        k = (tuple(e['from']), tuple(e['to']))
        if k not in seen: seen.add(k); uniq.append(e)
    return uniq
model('tube_core', {'c':'copper','g':'glass'}, frame('c') + [box([4.5,4.5,4.5],[11.5,11.5,11.5],'g')], True)
model('traveler_core', {'c':'brass','g':'glass'}, frame('c') + [box([4.5,4.5,4.5],[11.5,11.5,11.5],'g')], True)
# engranaje (eje Y), lo dibuja el renderizador para que gire
cog = [box([6.5,0,6.5],[9.5,4,9.5],'s'), box([6.5,12,6.5],[9.5,16,9.5],'s'), box([3,12.5,3],[13,14.5,13],'b'),
       box([7,12.6,0.5],[9,14.4,15.5],'b'), box([0.5,12.6,7],[15.5,14.4,9],'b'),
       box([7,12.7,0.5],[9,14.3,15.5],'b', {"origin":[8,13.5,8],"axis":"y","angle":45}),
       box([0.5,12.7,7],[15.5,14.3,9],'b', {"origin":[8,13.5,8],"axis":"y","angle":45}),
       box([6,14.5,6],[10,15.5,10],'s')]
model('traveler_cog', {'b':'brass','s':'steel'}, cog)
# embudo (boca hacia arriba)
funnel = [box([4,2,4],[12,6,12],'c'), box([3,6,3],[13,8,13],'s'), box([2,8,2],[14,14,4],'c'), box([2,8,12],[14,14,14],'c'),
          box([2,8,4],[4,14,12],'c'), box([12,8,4],[14,14,12],'c'), box([4,8,4],[12,8.5,12],'h'),
          box([1,14,1],[15,16,3],'s'), box([1,14,13],[15,16,15],'s'), box([1,14,3],[3,16,13],'s'), box([13,14,3],[15,16,13],'s')]
model('deal_funnel', {'c':'copper','s':'steel','h':'hole'}, funnel)
for suffix, core in (('', 'receptor_core'), ('_on', 'receptor_core_on')):
    els = [box([0,0,0],[16,3,16],'s'), box([1,3,1],[15,13,15],'p'), box([0,13,0],[16,16,16],'s'),
           box([4,4,0],[12,12,1],'k'), box([4,4,15],[12,12,16],'k'), box([0,4,4],[1,12,12],'k'), box([15,4,4],[16,12,12],'k'),
           box([4,16,4],[12,16.5,12],'k')]
    els += [box([x,3,z],[x+2,13,z+2],'s') for x in (0,14) for z in (0,14)]
    model('deal_receptor'+suffix, {'p':'purple','s':'steel','k':core}, els)
    # trampilla industrial (frente al norte); abierta cuando recibe
    els = [box([0,0,3],[16,16,16],'s'), box([1,1,1],[3,15,3],'c'), box([13,1,1],[15,15,3],'c'), box([3,13,1],[13,15,3],'c'),
           box([3,1,1],[13,3,3],'c'), box([3,3,2.8],[13,13,3],'h')]
    if suffix:
        els += [box([3,1,-3],[13,3,1],'t')]
    else:
        els += [box([3,3,1.5],[13,13,2.8],'t'), box([4,11,0.8],[6,12,1.5],'c'), box([10,11,0.8],[12,12,1.5],'c')]
    model('stash'+suffix, {'s':'steel','c':'copper','t':'hatch','h':'hole'}, els)

# ---------- blockstates ----------
rot = {'north':{}, 'south':{'y':180}, 'east':{'y':90}, 'west':{'y':270}, 'up':{'x':270}, 'down':{'x':90}}
def arms(): return [{"when":{d:"true"}, "apply":{"model":"bazarchino:block/tube_arm", **r}} for d,r in rot.items()]
js(A/'blockstates/deal_tube.json', {"multipart":[{"apply":{"model":"bazarchino:block/tube_core"}}]+arms()})
js(A/'blockstates/deal_traveler_tube.json', {"multipart":[{"apply":{"model":"bazarchino:block/traveler_core"}}]+arms()})
frot = {'up':{}, 'down':{'x':180}, 'north':{'x':90}, 'south':{'x':90,'y':180}, 'east':{'x':90,'y':90}, 'west':{'x':90,'y':270}}
js(A/'blockstates/deal_funnel.json', {"variants":{f"facing={d}":{"model":"bazarchino:block/deal_funnel", **r} for d,r in frot.items()}})
for name in ('deal_receptor','stash'):
    js(A/f'blockstates/{name}.json', {"variants":{f"facing={d},lit={str(l).lower()}":{"model":f"bazarchino:block/{name}{'_on' if l else ''}", **rot[d]}
        for d in ('north','south','east','west') for l in (False,True)}})
for name, parent in (('deal_funnel','deal_funnel'),('deal_receptor','deal_receptor'),('stash','stash')):
    js(A/f'models/item/{name}.json', {"parent":f"bazarchino:block/{parent}"})
def turn(e, dz):
    return {**e, "from":[e["from"][0],e["from"][1],e["from"][2]+dz], "to":[e["to"][0],e["to"][1],e["to"][2]+dz]}
core = json.loads((A/'models/block/tube_core.json').read_text())['elements']
item_tube = core + arm + [box([5,5,12],[11,11,16],'g', faces=['east','west','up','down'])] + [turn(e,14) for e in arm[1:5]]
model('tube_item', {'c':'copper','g':'glass'}, item_tube, True)
js(A/'models/item/deal_tube.json', {"parent":"bazarchino:block/tube_item"})
model('traveler_item', {'b':'brass','s':'steel','g':'glass'},
      json.loads((A/'models/block/traveler_cog.json').read_text())['elements'] + [box([4,4,4],[12,12,12],'g')], True)
js(A/'models/item/deal_traveler_tube.json', {"parent":"bazarchino:block/traveler_item"})

# ---------- idiomas, botín, recetas, etiquetas ----------
blocks = {'deal_tube':'Deal Tube','deal_traveler_tube':'Deal Traveler Tube','deal_funnel':'Deal Funnel','deal_receptor':'Deal Receptor','stash':'Stash'}
es = {**{'block.bazarchino.'+k:v for k,v in blocks.items()}, 'itemGroup.bazarchino':'Bazar Chino',
      'bazarchino.filter':'El receptor solo hará tratos que den: %s', 'bazarchino.cleared':'Filtro quitado y mercancía devuelta',
      'bazarchino.collected':'Has recogido %s objetos', 'bazarchino.jei.trades':'Tratos del Bazar'}
en = {**es, 'bazarchino.filter':'This receptor will only trade for: %s', 'bazarchino.cleared':'Filter cleared and goods returned',
      'bazarchino.collected':'Collected %s items', 'bazarchino.jei.trades':'Bazaar Trades'}
for lang in ('es_es','es_mx','es_ar'): js(A/f'lang/{lang}.json', es)
js(A/'lang/en_us.json', en)
for k in blocks:
    js(D/f'loot_table/blocks/{k}.json', {"type":"minecraft:block","pools":[{"rolls":1,"entries":[{"type":"minecraft:item","name":"bazarchino:"+k}],
        "conditions":[{"condition":"minecraft:survives_explosion"}]}]})
js(R/'data/minecraft/tags/block/mineable/pickaxe.json', {"values":["bazarchino:"+k for k in blocks]})
def recipe(name, pattern, key, out, n):
    js(D/f'recipe/{name}.json', {"type":"minecraft:crafting_shaped","pattern":pattern,
        "key":{k:{"item":v} for k,v in key.items()},"result":{"id":"bazarchino:"+out,"count":n}})
C,G,I = 'minecraft:copper_ingot','minecraft:glass','minecraft:iron_ingot'
recipe('deal_tube', ["CGC"], {'C':C,'G':G}, 'deal_tube', 8)
recipe('deal_traveler_tube', [" S ","STS"," S "], {'S':'create:shaft','T':'bazarchino:deal_tube'}, 'deal_traveler_tube', 1)
recipe('deal_funnel', ["C C","CTC"], {'C':C,'T':'bazarchino:deal_tube'}, 'deal_funnel', 1)
recipe('deal_receptor', ["IAI","ATA","IAI"], {'I':I,'A':'minecraft:amethyst_shard','T':'bazarchino:deal_tube'}, 'deal_receptor', 1)
recipe('stash', ["III","ITI","III"], {'I':I,'T':'minecraft:copper_trapdoor'}, 'stash', 1)

# ---------- móvil ----------
def phone(wall):
    S = 4; W,H = 110*S, 200*S
    img = Image.new('RGBA',(W,H),(0,0,0,0)); d = ImageDraw.Draw(img)
    d.rounded_rectangle([0,0,W-1,H-1], 18*S, fill=(190,196,206,255))
    d.rounded_rectangle([1*S,1*S,W-1*S,H-1*S], 17*S, fill=(120,126,138,255))
    d.rounded_rectangle([2*S,2*S,W-2*S,H-2*S], 16*S, fill=(12,12,16,255))
    scr = Image.new('RGBA',(W,H),(0,0,0,0))
    if wall:
        px = scr.load()
        for y in range(H):
            for x in range(W):
                v = math.sin(x/47+math.sin(y/61)*3) + math.sin((x+y)/83+math.sin(x/31))
                t = max(0,min(1,(v+2)/4))
                px[x,y] = (int(10+110*t**3), int(80+140*t), int(150+90*t), 255)
    else:
        ImageDraw.Draw(scr).rectangle([0,0,W,H], fill=(244,244,247,255))
    mask = Image.new('L',(W,H),0); ImageDraw.Draw(mask).rounded_rectangle([5*S,5*S,W-5*S,H-5*S], 13*S, fill=255)
    img.paste(scr,(0,0),mask)
    d.rounded_rectangle([31*S,4*S,79*S,13*S], 4*S, fill=(12,12,16,255))
    return img
G_ = A/'textures/gui'
png(G_/'phone.png', phone(True)); png(G_/'phone_app.png', phone(False))
def icon(bg):
    img = Image.new('RGBA',(96,96),(0,0,0,0)); d = ImageDraw.Draw(img); d.rounded_rectangle([0,0,95,95], 22, fill=bg); return img, d
i,d = icon((240,240,244,255)); d.rounded_rectangle([16,30,80,72], 8, fill=(70,74,82,255)); d.rectangle([34,22,62,32], fill=(70,74,82,255))
d.ellipse([33,36,63,66], fill=(200,205,212,255)); d.ellipse([40,43,56,59], fill=(40,44,52,255)); png(G_/'icon_camera.png', i)
i,d = icon((240,240,244,255)); d.arc([22,24,74,76], -55, 235, fill=(215,45,45,255), width=9); d.line([(48,14),(48,46)], fill=(215,45,45,255), width=9); png(G_/'icon_power.png', i)
i,d = icon((45,200,90,255)); d.ellipse([18,16,80,76], fill=(255,255,255,255)); d.polygon([(22,82),(28,60),(44,72)], fill=(255,255,255,255))
d.line([(36,34),(40,48),(52,60),(64,62)], fill=(45,200,90,255), width=10); png(G_/'icon_whatsapp.png', i)
i,d = icon((70,130,220,255)); d.ellipse([22,14,74,66], fill=(120,170,240,255)); d.rounded_rectangle([14,62,82,96], 20, fill=(120,170,240,255)); png(G_/'icon_chat.png', i)

# ---------- listas que lee el código ----------
def rel(p, base): return str(p.relative_to(base).with_suffix('')).replace('\\','/')
B = R/'bazar'
put(B/'functions.txt', '\n'.join(sorted(rel(p, D/'function') for p in (D/'function').rglob('*.mcfunction'))))
put(B/'advancements.txt', '\n'.join(sorted(rel(p, D/'advancement') for p in (D/'advancement').rglob('*.json'))))

def braces(text, start):
    depth = 0; quote = None; i = start
    while i < len(text):
        c = text[i]
        if quote:
            if c == '\\': i += 1
            elif c == quote: quote = None
        elif c in '"\'': quote = c
        elif c in '{[': depth += 1
        elif c in '}]':
            depth -= 1
            if depth == 0: return text[start:i+1]
        i += 1
    return None
items, trades = [], []
def add(line):
    if '$(' not in line and 'bz_ui' not in line and 'relleno' not in line and 'bz:"multa"' not in line and line not in items:
        items.append(line)
for p in sorted((D/'function').rglob('*.mcfunction')):
    for line in p.read_text(encoding='utf8').splitlines():
        for m in re.finditer(r'(?<!effect )(?<!recipe )(?<!loot )\bgive @\S+(\[[^\]]*\])? ', line):
            rest = line[m.end():]
            head = re.match(r'[a-z_:]+', rest)
            if head and not rest.startswith('$'):
                comps = braces(rest, head.end()) if rest[head.end():head.end()+1]=='[' else ''
                add('G'+head.group(0)+(comps or ''))
        for m in re.finditer(r'\{(?="?buy"?:)', line):
            offer = braces(line, m.start())
            if offer and '$(' not in offer:
                trades.append(offer)
                for s in re.finditer(r'"?(sell|buy|buyB)"?:(?=\{)', offer):
                    add('S'+braces(offer, s.end()))
for p in sorted((D/'recipe').glob('*.json')):
    res = json.loads(p.read_text(encoding='utf8')).get('result')
    if res and not res['id'].startswith('bazarchino:'):
        add('J'+json.dumps(res, ensure_ascii=False, separators=(',',':')))
def entries(node):
    if isinstance(node, dict):
        if node.get('type') == 'minecraft:item':
            comps = {}
            for f in node.get('functions', []):
                if f.get('function','').endswith('set_components'): comps.update(f['components'])
                if f.get('function','').endswith('set_custom_model_data'): comps['minecraft:custom_model_data'] = f['value']
            if comps: add('J'+json.dumps({"id":node['name'],"count":1,"components":comps}, ensure_ascii=False, separators=(',',':')))
        for v in node.values(): entries(v)
    elif isinstance(node, list):
        for v in node: entries(v)
for p in sorted((D/'loot_table').rglob('*.json')):
    if 'blocks' not in p.parts: entries(json.loads(p.read_text(encoding='utf8')))
put(B/'items.txt', '\n'.join(items))
put(B/'trades.txt', '\n'.join(dict.fromkeys(trades)))
print('objetos', len(items), 'tratos', len(dict.fromkeys(trades)))
