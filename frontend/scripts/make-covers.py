# يولّد صور الأغلفة في frontend/public/covers:  python3 frontend/scripts/make-covers.py frontend/public/covers
import os, sys
OUT = sys.argv[1]
os.makedirs(OUT, exist_ok=True)
NAVY, SKY, GOLD, WHITE = '#0b2b63', '#3bb0ea', '#f0b93b', '#ffffff'
INK = '#0b2b63'

BGS = {
 'navy':  ('#0b2b63', '#1f6fc0', 'rgba(255,255,255,.08)'),
 'sky':   ('#2a9ee0', '#7fd0f6', 'rgba(255,255,255,.18)'),
 'gold':  ('#f6c95a', '#fde7a8', 'rgba(255,255,255,.35)'),
 'mint':  ('#5cc8b4', '#b9ecdf', 'rgba(255,255,255,.3)'),
 'ice':   ('#cfe6fb', '#eef7ff', 'rgba(59,176,234,.16)'),
 'deep':  ('#14306b', '#3b5fb0', 'rgba(255,255,255,.08)'),
 'peach': ('#f7a76c', '#fcd9b8', 'rgba(255,255,255,.3)'),
 'lilac': ('#8d8ff0', '#cfd0fb', 'rgba(255,255,255,.25)'),
}

def bg(name, seed):
    a, b, deco = BGS[name]
    import random
    r = random.Random(seed)
    dots = ''.join(f'<circle cx="{r.randint(20,780)}" cy="{r.randint(20,380)}" r="{r.choice([3,4,5])}" fill="{deco}"/>' for _ in range(14))
    return f'''<defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="{a}"/><stop offset="1" stop-color="{b}"/></linearGradient></defs>
<rect width="800" height="400" fill="url(#g)"/>
<circle cx="{r.choice([90,120,680,710])}" cy="{r.choice([-20,420])}" r="190" fill="{deco}"/>
<circle cx="{r.choice([640,700,100,150])}" cy="{r.choice([60,340])}" r="110" fill="{deco}"/>
<path d="M0 {r.randint(300,340)} Q 200 {r.randint(260,300)} 400 {r.randint(310,340)} T 800 {r.randint(290,320)} V400 H0Z" fill="{deco}"/>
{dots}'''

def sparkle(x, y, s=1, c=GOLD):
    return f'<path transform="translate({x} {y}) scale({s})" d="M0-14 C2-4 4-2 14 0 C4 2 2 4 0 14 C-2 4-4 2-14 0 C-4-2-2-4 0-14Z" fill="{c}"/>'

M = {}
M['cap'] = lambda: f'''
<ellipse cx="400" cy="318" rx="150" ry="16" fill="rgba(0,0,0,.12)"/>
<rect x="290" y="250" width="220" height="56" rx="12" fill="{WHITE}" transform="rotate(-6 400 278)"/>
<rect x="306" y="262" width="190" height="10" rx="5" fill="#e3eefb" transform="rotate(-6 400 278)"/>
<circle cx="470" cy="292" r="16" fill="{GOLD}" transform="rotate(-6 400 278)"/>
<path d="M330 170 v60 c0 22 140 22 140 0 v-60z" fill="{INK}"/>
<path d="M400 100 L560 160 L400 220 L240 160Z" fill="{INK}"/><path d="M400 112 L530 160 L400 208 L270 160Z" fill="#1d4d97"/>
<path d="M400 160 L520 190 V250" stroke="{GOLD}" stroke-width="6" fill="none" stroke-linecap="round"/>
<path d="M508 250 h24 l-4 34 h-16z" fill="{GOLD}"/>
<circle cx="400" cy="160" r="9" fill="{GOLD}"/>
{sparkle(220,110,1.2,WHITE)}{sparkle(590,240,.9)}{sparkle(600,100,.7,WHITE)}'''

M['globe'] = lambda: f'''
<ellipse cx="400" cy="335" rx="120" ry="14" fill="rgba(0,0,0,.12)"/>
<circle cx="400" cy="200" r="120" fill="{SKY}"/>
<path d="M330 120 c30 10 40 40 20 60 s-40 10-50 40 c-6 20 20 40 10 60 c-30-20-50-60-46-100 c4-30 30-56 66-60z" fill="#7bd6a0"/>
<path d="M430 96 c30 6 70 30 82 70 c-20 0-30 20-50 16 s-20-30-44-26 c-20 4-30-20-16-36 c8-10 18-18 28-24z" fill="#7bd6a0"/>
<path d="M440 230 c30-10 60 0 66 20 c-10 30-40 56-70 64 c-10-20 10-40 4-84z" fill="#7bd6a0"/>
<circle cx="400" cy="200" r="120" fill="none" stroke="{WHITE}" stroke-width="6"/>
<path d="M200 260 C 260 40, 560 40, 610 150" stroke="{WHITE}" stroke-width="4" stroke-dasharray="4 14" stroke-linecap="round" fill="none"/>
<g transform="translate(612 152) rotate(40)"><path d="M-30 0 L20 -6 Q34 0 20 6Z" fill="{WHITE}"/><path d="M0 -4 L-12 -30 L-2 -30 L14 -4Z M0 4 L-12 30 L-2 30 L14 4Z M-24 -2 L-32 -14 L-26 -14 L-16 -2Z M-24 2 L-32 14 L-26 14 L-16 2Z" fill="{GOLD}"/></g>
<circle cx="200" cy="260" r="10" fill="{GOLD}"/><circle cx="200" cy="260" r="4" fill="{WHITE}"/>
{sparkle(620,290,.9,WHITE)}{sparkle(190,120,.8)}'''

M['books'] = lambda: f'''
<ellipse cx="400" cy="330" rx="170" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="250" y="282" width="300" height="40" rx="8" fill="{INK}"/><rect x="262" y="292" width="276" height="8" rx="4" fill="#ffffff55"/>
<rect x="270" y="242" width="260" height="40" rx="8" fill="{GOLD}"/><rect x="282" y="252" width="236" height="8" rx="4" fill="#ffffff66"/>
<rect x="240" y="202" width="280" height="40" rx="8" fill="{SKY}" transform="rotate(-3 380 222)"/><rect x="252" y="212" width="256" height="8" rx="4" fill="#ffffff66" transform="rotate(-3 380 222)"/>
<path d="M300 196 C 340 170, 380 176, 400 190 C 420 176, 460 170, 500 196 V110 C460 86 420 92 400 106 C380 92 340 86 300 110Z" fill="{WHITE}"/>
<path d="M400 106 V190" stroke="#cfe0f5" stroke-width="4"/>
<path d="M322 126 h56 M322 144 h56 M322 162 h40 M422 126 h56 M422 144 h56 M422 162 h46" stroke="#cfe0f5" stroke-width="6" stroke-linecap="round"/>
<rect x="580" y="170" width="16" height="150" rx="8" fill="{INK}"/><path d="M560 130 h56 l14 46 h-84z" fill="{GOLD}"/><path d="M548 176 h80 l40 100 h-160z" fill="#fff3c4" opacity=".45"/>
{sparkle(220,130,1,WHITE)}{sparkle(250,90,.6)}'''

M['campus'] = lambda: f'''
<ellipse cx="400" cy="330" rx="210" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M210 160 L400 80 L590 160Z" fill="{INK}"/><path d="M250 152 L400 92 L550 152Z" fill="#1d4d97"/>
<circle cx="400" cy="132" r="18" fill="{GOLD}"/>
<rect x="220" y="160" width="360" height="22" rx="4" fill="{WHITE}"/>
{''.join(f'<rect x="{x}" y="186" width="26" height="118" rx="4" fill="{WHITE}"/><rect x="{x+4}" y="190" width="6" height="110" rx="3" fill="#e3eefb"/>' for x in (240,300,360,414,474,534))}
<rect x="370" y="236" width="60" height="68" rx="30" fill="{INK}" opacity=".0"/>
<rect x="200" y="304" width="400" height="20" rx="4" fill="{WHITE}"/>
<rect x="400" y="40" width="4" height="40" fill="{WHITE}"/><path d="M404 40 h36 l-8 10 8 10 h-36z" fill="{GOLD}"/>
<circle cx="150" cy="290" r="38" fill="#5fcf8f"/><rect x="146" y="300" width="8" height="30" fill="#2c7a52"/>
<circle cx="660" cy="284" r="44" fill="#5fcf8f"/><rect x="656" y="296" width="8" height="34" fill="#2c7a52"/>
{sparkle(640,110,.9,WHITE)}{sparkle(170,120,.7)}'''

M['passport'] = lambda: f'''
<ellipse cx="400" cy="332" rx="170" ry="14" fill="rgba(0,0,0,.12)"/>
<g transform="rotate(8 470 210)"><rect x="390" y="110" width="250" height="120" rx="14" fill="{WHITE}"/><rect x="390" y="110" width="250" height="34" rx="14" fill="{SKY}"/><rect x="390" y="130" width="250" height="14" fill="{SKY}"/>
<path d="M560 110 v120" stroke="#cfe0f5" stroke-width="3" stroke-dasharray="6 6"/>
<rect x="408" y="160" width="70" height="10" rx="5" fill="#cfe0f5"/><rect x="408" y="182" width="110" height="10" rx="5" fill="#cfe0f5"/><rect x="408" y="204" width="50" height="10" rx="5" fill="{GOLD}"/>
<g transform="translate(600 175) rotate(-45)"><path d="M-20 0 L14 -4 Q24 0 14 4Z" fill="{INK}"/><path d="M0 -3 L-8 -20 L-1 -20 L10 -3Z M0 3 L-8 20 L-1 20 L10 3Z" fill="{INK}"/></g></g>
<g transform="rotate(-8 320 220)"><rect x="240" y="110" width="170" height="220" rx="16" fill="{INK}"/><rect x="252" y="122" width="146" height="196" rx="10" fill="none" stroke="{GOLD}" stroke-width="3" opacity=".7"/>
<circle cx="325" cy="200" r="44" fill="none" stroke="{GOLD}" stroke-width="5"/><ellipse cx="325" cy="200" rx="18" ry="44" fill="none" stroke="{GOLD}" stroke-width="4"/><path d="M281 200 h88" stroke="{GOLD}" stroke-width="4"/>
<rect x="285" y="268" width="80" height="10" rx="5" fill="{GOLD}"/></g>
{sparkle(200,110,1,WHITE)}{sparkle(650,300,.8,WHITE)}'''

M['laptop'] = lambda: f'''
<ellipse cx="400" cy="334" rx="200" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="260" y="100" width="280" height="190" rx="14" fill="{INK}"/><rect x="274" y="114" width="252" height="160" rx="6" fill="#10285a"/>
<path d="M300 150 l-16 16 16 16" stroke="{SKY}" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
<path d="M500 150 l16 16 -16 16" stroke="{SKY}" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
<rect x="320" y="140" width="90" height="10" rx="5" fill="{GOLD}"/><rect x="320" y="162" width="140" height="10" rx="5" fill="#5fcf8f"/><rect x="340" y="184" width="100" height="10" rx="5" fill="{SKY}"/><rect x="320" y="206" width="60" height="10" rx="5" fill="#ffffff88"/><rect x="390" y="206" width="70" height="10" rx="5" fill="{GOLD}"/>
<rect x="320" y="236" width="160" height="22" rx="11" fill="{SKY}"/>
<path d="M220 290 h360 l-24 30 h-312z" fill="{WHITE}"/><rect x="370" y="294" width="60" height="8" rx="4" fill="#cfe0f5"/>
<rect x="580" y="150" width="70" height="56" rx="14" fill="{WHITE}"/><path d="M596 206 l-6 18 22-18" fill="{WHITE}"/><circle cx="600" cy="178" r="6" fill="{SKY}"/><circle cx="615" cy="178" r="6" fill="{GOLD}"/><circle cx="630" cy="178" r="6" fill="{INK}"/>
{sparkle(200,140,1,WHITE)}{sparkle(220,250,.6)}'''

M['trophy'] = lambda: f'''
<ellipse cx="400" cy="334" rx="130" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M330 100 h140 v50 c0 50-30 84-70 84 s-70-34-70-84z" fill="{GOLD}"/>
<path d="M330 120 c-50 0-50 70 10 76 M470 120 c50 0 50 70-10 76" stroke="{GOLD}" stroke-width="12" fill="none"/>
<path d="M352 110 v44 c0 30 14 50 30 60" stroke="#fff3c4" stroke-width="10" fill="none" stroke-linecap="round" opacity=".7"/>
<rect x="386" y="232" width="28" height="40" fill="#d9a12a"/>
<rect x="340" y="270" width="120" height="50" rx="8" fill="{INK}"/><rect x="368" y="286" width="64" height="16" rx="4" fill="{GOLD}"/>
<path d="M400 128 l8 17 18 2-13 12 4 18-17-9-17 9 4-18-13-12 18-2z" fill="{WHITE}"/>
{sparkle(250,120,1.3,WHITE)}{sparkle(560,110,1)}{sparkle(570,260,.8,WHITE)}{sparkle(230,270,.7)}
<path d="M200 70 l10 20 M600 60 l-12 22 M180 200 l22 4 M620 200 l-22 4" stroke="{WHITE}" stroke-width="6" stroke-linecap="round" opacity=".7"/>'''

M['bulb'] = lambda: f'''
<ellipse cx="400" cy="334" rx="120" ry="14" fill="rgba(0,0,0,.12)"/>
<g transform="translate(530 140)"><circle r="40" fill="none" stroke="{WHITE}" stroke-width="18" stroke-dasharray="14 10"/><circle r="22" fill="{WHITE}"/><circle r="9" fill="{SKY}"/></g>
<g transform="translate(270 240)"><circle r="30" fill="none" stroke="{INK}" stroke-width="14" stroke-dasharray="11 8"/><circle r="16" fill="{INK}"/><circle r="6" fill="{GOLD}"/></g>
<circle cx="400" cy="170" r="110" fill="{GOLD}" opacity=".25"/>
<path d="M400 80 c-50 0-84 38-84 82 c0 34 22 54 34 70 c8 12 10 24 10 34 h80 c0-10 2-22 10-34 c12-16 34-36 34-70 c0-44-34-82-84-82z" fill="{GOLD}"/>
<path d="M364 140 c0-20 16-34 36-36" stroke="#fff3c4" stroke-width="10" fill="none" stroke-linecap="round"/>
<path d="M380 266 v-50 l20 16 20-16 v50" stroke="#c98a1a" stroke-width="6" fill="none" stroke-linejoin="round"/>
<rect x="358" y="266" width="84" height="18" rx="6" fill="{INK}"/><rect x="364" y="288" width="72" height="16" rx="6" fill="{INK}"/><rect x="380" y="306" width="40" height="12" rx="6" fill="{INK}"/>
<path d="M400 40 v20 M300 80 l14 14 M500 80 l-14 14 M270 170 h20 M510 170 h20" stroke="{WHITE}" stroke-width="7" stroke-linecap="round"/>'''

M['lab'] = lambda: f'''
<ellipse cx="400" cy="334" rx="190" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="300" y="300" width="160" height="22" rx="8" fill="{INK}"/>
<path d="M330 300 c0-40 30-60 70-60" stroke="{INK}" stroke-width="18" fill="none" stroke-linecap="round"/>
<rect x="378" y="110" width="40" height="120" rx="10" fill="{INK}" transform="rotate(25 398 170)"/>
<rect x="404" y="80" width="30" height="40" rx="8" fill="{SKY}" transform="rotate(25 398 170)"/>
<rect x="356" y="220" width="70" height="18" rx="6" fill="{WHITE}"/>
<circle cx="440" cy="250" r="16" fill="{WHITE}"/><rect x="420" y="236" width="10" height="36" fill="{INK}"/>
<path d="M520 160 h40 M528 160 v50 l-30 70 c-4 12 4 20 16 20 h52 c12 0 20-8 16-20 l-30-70 v-50" stroke="{WHITE}" stroke-width="8" fill="{WHITE}" fill-opacity=".25" stroke-linejoin="round"/>
<path d="M512 250 h68 l20 44 c2 6-2 8-8 8 h-92 c-6 0-10-2-8-8z" fill="#5fcf8f"/>
<circle cx="540" cy="272" r="7" fill="{WHITE}"/><circle cx="562" cy="284" r="5" fill="{WHITE}"/><circle cx="552" cy="230" r="6" fill="{WHITE}" opacity=".8"/><circle cx="560" cy="200" r="4" fill="{WHITE}" opacity=".7"/>
<g transform="translate(230 160)" stroke="{GOLD}" stroke-width="5" fill="none"><ellipse rx="54" ry="20"/><ellipse rx="54" ry="20" transform="rotate(60)"/><ellipse rx="54" ry="20" transform="rotate(-60)"/></g><circle cx="230" cy="160" r="10" fill="{GOLD}"/>
{sparkle(640,110,.9,WHITE)}'''

M['heart'] = lambda: f'''
<ellipse cx="400" cy="334" rx="170" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M400 290 C 330 240, 260 200, 260 140 c0-34 26-60 60-60 c34 0 60 30 80 50 c20-20 46-50 80-50 c34 0 60 26 60 60 c0 60-70 100-140 150z" fill="{WHITE}"/>
<path d="M400 266 C 344 226, 288 196, 288 146 c0-22 16-40 38-40 c26 0 50 26 74 50 c24-24 48-50 74-50 c22 0 38 18 38 40 c0 50-56 80-112 120z" fill="#f2678a"/>
<path d="M316 140 c0-12 8-20 20-20" stroke="#ffffffaa" stroke-width="9" fill="none" stroke-linecap="round"/>
<path d="M200 300 c40-30 90-40 150-20 l50 16 M600 300 c-40-30-90-40-150-20 l-50 16" stroke="{INK}" stroke-width="26" fill="none" stroke-linecap="round"/>
<path d="M190 300 h40 M570 300 h40" stroke="{GOLD}" stroke-width="26" stroke-linecap="round"/>
{sparkle(220,110,1,WHITE)}{sparkle(590,120,1)}{sparkle(610,220,.6,WHITE)}'''

M['mic'] = lambda: f'''
<ellipse cx="400" cy="334" rx="170" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M310 220 h180 l-20 100 h-140z" fill="{INK}"/><rect x="296" y="206" width="208" height="22" rx="8" fill="{WHITE}"/>
<circle cx="400" cy="270" r="20" fill="{GOLD}"/>
<path d="M400 206 v-40" stroke="{WHITE}" stroke-width="6"/>
<rect x="382" y="100" width="36" height="70" rx="18" fill="{WHITE}"/><path d="M388 120 h24 M388 134 h24 M388 148 h24" stroke="#cfe0f5" stroke-width="4"/>
<g transform="translate(200 110)"><rect width="130" height="70" rx="20" fill="{WHITE}"/><path d="M30 70 l-8 22 30-22" fill="{WHITE}"/><rect x="20" y="20" width="80" height="10" rx="5" fill="{SKY}"/><rect x="20" y="40" width="50" height="10" rx="5" fill="#cfe0f5"/></g>
<g transform="translate(480 70)"><rect width="120" height="64" rx="20" fill="{GOLD}"/><path d="M90 64 l8 22-30-22" fill="{GOLD}"/><rect x="20" y="18" width="70" height="10" rx="5" fill="#fff3c4"/><rect x="20" y="36" width="44" height="10" rx="5" fill="#fff3c4"/></g>
<circle cx="560" cy="250" r="22" fill="{WHITE}"/><path d="M528 310 c0-24 14-40 32-40 s32 16 32 40z" fill="{WHITE}"/>
<circle cx="230" cy="250" r="22" fill="{SKY}"/><path d="M198 310 c0-24 14-40 32-40 s32 16 32 40z" fill="{SKY}"/>'''

M['briefcase'] = lambda: f'''
<ellipse cx="400" cy="334" rx="190" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="470" y="200" width="30" height="110" rx="6" fill="{WHITE}" opacity=".6"/><rect x="510" y="160" width="30" height="150" rx="6" fill="{WHITE}" opacity=".75"/><rect x="550" y="120" width="30" height="190" rx="6" fill="{WHITE}"/>
<path d="M470 180 L520 140 L550 150 L600 90" stroke="{GOLD}" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/><path d="M584 86 h20 v20" stroke="{GOLD}" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
<path d="M310 160 v-24 c0-10 8-18 18-18 h64 c10 0 18 8 18 18 v24" stroke="{INK}" stroke-width="14" fill="none"/>
<rect x="230" y="160" width="260" height="160" rx="18" fill="{INK}"/><rect x="230" y="160" width="260" height="70" rx="18" fill="#1d4d97"/>
<rect x="340" y="214" width="40" height="34" rx="8" fill="{GOLD}"/>
{sparkle(200,120,1,WHITE)}{sparkle(640,280,.8)}'''

# theme -> list of (motif, bg)
COVERS = [
 ('cap','navy'),('cap','gold'),('globe','sky'),('globe','deep'),('books','ice'),('books','mint'),
 ('campus','sky'),('campus','lilac'),('passport','peach'),('passport','ice'),('laptop','mint'),('laptop','sky'),
 ('trophy','navy'),('trophy','lilac'),('bulb','deep'),('bulb','sky'),('lab','navy'),('lab','mint'),
 ('heart','gold'),('heart','ice'),('mic','peach'),('mic','deep'),('briefcase','ice'),('briefcase','gold'),
]
for i,(m,b) in enumerate(COVERS):
    halo = '<circle cx="400" cy="200" r="165" fill="rgba(255,255,255,.13)"/><circle cx="400" cy="200" r="120" fill="rgba(255,255,255,.08)"/>' if b in ('navy','deep') else ''
    svg = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" preserveAspectRatio="xMidYMid slice">{bg(b,i)}{halo}{M[m]()}</svg>'
    open(f'{OUT}/{m}-{b}.svg','w').write(svg)
print(len(COVERS))
