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

# ---------- رسومات الوظائف (2026-12-26) ----------
M['code'] = lambda: f'''
<ellipse cx="400" cy="334" rx="200" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="230" y="96" width="300" height="210" rx="16" fill="{INK}"/><rect x="230" y="96" width="300" height="36" rx="16" fill="#1d4d97"/><rect x="230" y="118" width="300" height="14" fill="#1d4d97"/>
<circle cx="254" cy="114" r="6" fill="#f2678a"/><circle cx="274" cy="114" r="6" fill="{GOLD}"/><circle cx="294" cy="114" r="6" fill="#5fcf8f"/>
<path d="M300 186 l-28 26 28 26" stroke="{SKY}" stroke-width="10" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
<path d="M460 186 l28 26 -28 26" stroke="{SKY}" stroke-width="10" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
<path d="M398 172 l-30 82" stroke="{GOLD}" stroke-width="10" stroke-linecap="round"/>
<rect x="262" y="270" width="70" height="10" rx="5" fill="#ffffff55"/><rect x="342" y="270" width="110" height="10" rx="5" fill="#5fcf8f"/>
<g transform="translate(570 230)"><circle r="44" fill="{WHITE}"/><path d="M0-44 v-12 M0 44 v12 M-44 0 h-12 M44 0 h12 M31-31 l9-9 M-31 31 l-9 9 M31 31 l9 9 M-31-31 l-9-9" stroke="{WHITE}" stroke-width="14" stroke-linecap="round"/><circle r="18" fill="{SKY}"/></g>
{sparkle(200,110,1,WHITE)}{sparkle(600,110,.8)}'''

M['cloud'] = lambda: f'''
<g transform="translate(400 214) scale(.84) translate(-400 -190)">
<ellipse cx="400" cy="336" rx="190" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M300 170 c-40 0-66-28-66-60 c0-34 30-62 66-58 c10-36 46-60 86-56 c38 4 62 30 70 58 c40-6 74 22 74 58 s-28 58-64 58z" fill="{WHITE}"/>
<path d="M300 92 c6-20 26-34 48-34" stroke="#cfe0f5" stroke-width="9" fill="none" stroke-linecap="round"/>
<path d="M330 170 v34 M400 170 v34 M470 170 v34" stroke="{WHITE}" stroke-width="6" stroke-dasharray="6 6"/>
{''.join(f'<rect x="300" y="{y}" width="200" height="34" rx="8" fill="{INK}"/><circle cx="322" cy="{y+17}" r="6" fill="#5fcf8f"/><circle cx="342" cy="{y+17}" r="6" fill="{GOLD}"/><rect x="420" y="{y+12}" width="60" height="10" rx="5" fill="#ffffff44"/>' for y in (206,246,286))}
<g transform="translate(580 120)"><rect x="-34" y="-34" width="68" height="68" rx="16" fill="{GOLD}"/><path d="M-14 0 h28 M0-14 v28" stroke="{INK}" stroke-width="8" stroke-linecap="round"/></g>
{sparkle(200,240,1,WHITE)}{sparkle(610,260,.8,WHITE)}</g>'''

M['shield'] = lambda: f'''
<ellipse cx="400" cy="336" rx="150" ry="14" fill="rgba(0,0,0,.12)"/>
<circle cx="400" cy="200" r="130" fill="none" stroke="{WHITE}" stroke-width="3" stroke-dasharray="3 12" opacity=".8"/>
<path d="M400 76 L510 116 V190 C510 260 460 300 400 322 C340 300 290 260 290 190 V116Z" fill="{INK}"/>
<path d="M400 96 L490 128 V190 C490 248 450 282 400 300Z" fill="#1d4d97"/>
<rect x="356" y="184" width="88" height="70" rx="12" fill="{GOLD}"/>
<path d="M372 184 v-18 c0-18 12-30 28-30 s28 12 28 30 v18" stroke="{GOLD}" stroke-width="12" fill="none"/>
<circle cx="400" cy="212" r="10" fill="{INK}"/><rect x="395" y="216" width="10" height="22" rx="4" fill="{INK}"/>
<g transform="translate(560 120)"><circle r="30" fill="#5fcf8f"/><path d="M-13 1 l9 9 17-19" stroke="{WHITE}" stroke-width="8" fill="none" stroke-linecap="round" stroke-linejoin="round"/></g>
<path d="M200 150 h40 M210 190 h60 M200 230 h30 M560 230 h40 M540 270 h60" stroke="{WHITE}" stroke-width="7" stroke-linecap="round" opacity=".7"/>
{sparkle(230,100,.9,WHITE)}'''

M['headset'] = lambda: f'''
<ellipse cx="400" cy="336" rx="170" ry="14" fill="rgba(0,0,0,.12)"/>
<circle cx="360" cy="200" r="96" fill="{WHITE}"/>
<circle cx="360" cy="180" r="34" fill="{INK}"/><path d="M296 276 c4-46 30-66 64-66 s60 20 64 66z" fill="{INK}"/>
<path d="M276 196 c0-60 38-100 84-100 s84 40 84 100" stroke="{SKY}" stroke-width="14" fill="none" stroke-linecap="round"/>
<rect x="258" y="182" width="32" height="56" rx="14" fill="{SKY}"/><rect x="430" y="182" width="32" height="56" rx="14" fill="{SKY}"/>
<path d="M446 238 c0 30-30 44-64 44" stroke="{SKY}" stroke-width="8" fill="none" stroke-linecap="round"/><circle cx="376" cy="282" r="10" fill="{GOLD}"/>
<g transform="translate(490 70)"><rect width="140" height="76" rx="22" fill="{GOLD}"/><path d="M30 76 l-6 24 30-24" fill="{GOLD}"/><circle cx="42" cy="38" r="8" fill="{INK}"/><circle cx="70" cy="38" r="8" fill="{INK}"/><circle cx="98" cy="38" r="8" fill="{INK}"/></g>
<g transform="translate(520 200)"><rect width="110" height="60" rx="20" fill="{WHITE}"/><path d="M80 60 l8 20-30-20" fill="{WHITE}"/><path d="M38 30 l12 12 22-24" stroke="#5fcf8f" stroke-width="8" fill="none" stroke-linecap="round" stroke-linejoin="round"/></g>
{sparkle(210,110,1,WHITE)}'''

M['translate'] = lambda: f'''
<ellipse cx="400" cy="336" rx="190" ry="14" fill="rgba(0,0,0,.12)"/>
<g transform="translate(220 90)"><rect width="200" height="140" rx="28" fill="{INK}"/><path d="M50 140 l-10 34 44-34" fill="{INK}"/>
<text x="100" y="98" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-weight="700" font-size="76" fill="{WHITE}">Aa</text></g>
<g transform="translate(380 160)"><rect width="200" height="140" rx="28" fill="{WHITE}"/><path d="M150 140 l10 34 -44-34" fill="{WHITE}"/>
<text x="100" y="104" text-anchor="middle" font-family="Tahoma, Arial, sans-serif" font-weight="700" font-size="96" fill="{SKY}">ع</text></g>
<path d="M440 110 c40 0 70 16 80 44 M520 154 l4-22 M520 154 l-22-4" stroke="{GOLD}" stroke-width="7" fill="none" stroke-linecap="round"/>
<path d="M360 300 c-40 0-70-12-84-38 M276 262 l-2 22 M276 262 l22 2" stroke="{GOLD}" stroke-width="7" fill="none" stroke-linecap="round"/>
{sparkle(620,100,1,WHITE)}{sparkle(190,280,.8,WHITE)}'''

M['chart'] = lambda: f'''
<ellipse cx="400" cy="336" rx="210" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="220" y="90" width="360" height="230" rx="18" fill="{WHITE}"/>
<rect x="260" y="250" width="40" height="46" rx="6" fill="#cfe0f5"/><rect x="320" y="216" width="40" height="80" rx="6" fill="{SKY}"/><rect x="380" y="186" width="40" height="110" rx="6" fill="{SKY}"/><rect x="440" y="150" width="40" height="146" rx="6" fill="{INK}"/><rect x="500" y="120" width="40" height="176" rx="6" fill="{GOLD}"/>
<path d="M270 220 L340 180 L400 160 L460 120 L530 100" stroke="#5fcf8f" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/><circle cx="530" cy="100" r="10" fill="#5fcf8f"/>
<g transform="translate(200 120)"><circle r="40" fill="{GOLD}"/><text y="16" text-anchor="middle" font-family="Arial, sans-serif" font-weight="700" font-size="46" fill="{INK}">%</text></g>
<g transform="translate(610 270)"><circle r="34" fill="{INK}"/><path d="M-12 8 l12-16 12 16" stroke="{GOLD}" stroke-width="8" fill="none" stroke-linecap="round" stroke-linejoin="round"/></g>
{sparkle(620,110,.9,WHITE)}'''

M['megaphone'] = lambda: f'''
<ellipse cx="400" cy="336" rx="180" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M270 170 L470 90 V310 L270 230Z" fill="{WHITE}"/><path d="M470 90 V310" stroke="#cfe0f5" stroke-width="6"/>
<rect x="220" y="164" width="62" height="72" rx="14" fill="{INK}"/>
<path d="M260 236 l20 70 h34 l-14-62" fill="{INK}"/>
<rect x="462" y="82" width="26" height="236" rx="13" fill="{GOLD}"/>
<path d="M530 150 l40-24 M540 200 h50 M530 250 l40 24" stroke="{WHITE}" stroke-width="10" stroke-linecap="round"/>
<g transform="translate(600 80)"><circle r="26" fill="#f2678a"/><path d="M0 10 c-14-10-20-16-20-24 a10 10 0 0 1 20-4 a10 10 0 0 1 20 4 c0 8-6 14-20 24z" fill="{WHITE}" transform="scale(.8) translate(0 4)"/></g>
<g transform="translate(610 320)"><circle r="22" fill="{SKY}"/><path d="M-8 0 l6 6 10-12" stroke="{WHITE}" stroke-width="6" fill="none" stroke-linecap="round"/></g>
{sparkle(200,100,1,WHITE)}{sparkle(230,300,.7)}'''

M['design'] = lambda: f'''
<ellipse cx="400" cy="336" rx="190" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M330 90 c-90 0-130 70-120 130 c10 56 70 96 130 90 c30-3 30-30 18-44 c-12-14-4-34 18-34 h40 c40 0 64-30 54-70 c-14-50-70-72-140-72z" fill="{WHITE}"/>
<circle cx="270" cy="190" r="18" fill="#f2678a"/><circle cx="300" cy="140" r="18" fill="{GOLD}"/><circle cx="360" cy="124" r="18" fill="{SKY}"/><circle cx="420" cy="150" r="18" fill="#5fcf8f"/><circle cx="276" cy="250" r="18" fill="{INK}"/>
<g transform="translate(540 210) rotate(35)"><rect x="-14" y="-120" width="28" height="170" rx="6" fill="{INK}"/><rect x="-14" y="-120" width="28" height="30" rx="6" fill="{GOLD}"/><path d="M-14 50 L0 86 L14 50z" fill="#f5d9a8"/><path d="M-5 74 L0 86 L5 74z" fill="{INK}"/></g>
<path d="M470 300 C 520 260, 590 330, 640 280" stroke="{WHITE}" stroke-width="5" fill="none"/>
<rect x="462" y="292" width="16" height="16" rx="3" fill="{WHITE}"/><rect x="632" y="272" width="16" height="16" rx="3" fill="{WHITE}"/>
{sparkle(620,110,1,WHITE)}'''

M['finance'] = lambda: f'''
<ellipse cx="400" cy="336" rx="190" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="250" y="80" width="170" height="240" rx="20" fill="{INK}"/><rect x="270" y="100" width="130" height="54" rx="8" fill="#5fcf8f"/>
<rect x="320" y="122" width="66" height="14" rx="5" fill="{INK}" opacity=".55"/>
{''.join(f'<rect x="{x}" y="{y}" width="32" height="30" rx="7" fill="{c}"/>' for y in (170,212,254) for x,c in ((270,WHITE),(319,WHITE),(368,GOLD)))}
{''.join(f'<ellipse cx="530" cy="{y}" rx="62" ry="18" fill="#d9a12a"/><ellipse cx="530" cy="{y-8}" rx="62" ry="18" fill="{GOLD}"/>' for y in (318,296,274,252))}
<ellipse cx="530" cy="244" rx="40" ry="10" fill="none" stroke="#fff3c4" stroke-width="4"/>
<g transform="translate(600 140)"><circle r="40" fill="{WHITE}"/><text y="18" text-anchor="middle" font-family="Arial, sans-serif" font-weight="700" font-size="52" fill="{SKY}">$</text></g>
{sparkle(200,120,1,WHITE)}{sparkle(470,150,.7)}'''

M['people'] = lambda: f'''
<ellipse cx="400" cy="336" rx="210" ry="14" fill="rgba(0,0,0,.12)"/>
<g transform="translate(280 190)"><circle cy="-30" r="34" fill="{SKY}"/><path d="M-60 120 c0-60 26-96 60-96 s60 36 60 96z" fill="{SKY}"/></g>
<g transform="translate(520 190)"><circle cy="-30" r="34" fill="{GOLD}"/><path d="M-60 120 c0-60 26-96 60-96 s60 36 60 96z" fill="{GOLD}"/></g>
<g transform="translate(400 170)"><circle cy="-30" r="42" fill="{INK}"/><path d="M-74 150 c0-76 32-120 74-120 s74 44 74 120z" fill="{INK}"/><rect x="-26" y="66" width="52" height="34" rx="6" fill="{WHITE}"/><rect x="-16" y="76" width="32" height="6" rx="3" fill="{SKY}"/></g>
<g transform="translate(610 100)"><circle r="30" fill="#5fcf8f"/><path d="M-13 1 l9 9 17-19" stroke="{WHITE}" stroke-width="8" fill="none" stroke-linecap="round" stroke-linejoin="round"/></g>
<g transform="translate(190 100)"><circle r="26" fill="{WHITE}"/><path d="M-10 0 h20 M0-10 v20" stroke="{SKY}" stroke-width="6" stroke-linecap="round"/></g>
{sparkle(640,250,.8,WHITE)}{sparkle(170,260,.7,WHITE)}'''

M['board'] = lambda: f'''
<ellipse cx="400" cy="336" rx="220" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="190" y="80" width="420" height="240" rx="18" fill="{WHITE}"/>
<path d="M330 100 v200 M470 100 v200" stroke="#e3eefb" stroke-width="4"/>
<rect x="210" y="100" width="100" height="14" rx="7" fill="#cfe0f5"/><rect x="350" y="100" width="100" height="14" rx="7" fill="#cfe0f5"/><rect x="490" y="100" width="100" height="14" rx="7" fill="#cfe0f5"/>
<rect x="210" y="130" width="100" height="56" rx="10" fill="{SKY}"/><rect x="210" y="198" width="100" height="56" rx="10" fill="#f2678a"/>
<rect x="350" y="130" width="100" height="56" rx="10" fill="{GOLD}"/><rect x="350" y="198" width="100" height="56" rx="10" fill="{SKY}"/><rect x="350" y="266" width="100" height="40" rx="10" fill="#cfe0f5"/>
<rect x="490" y="130" width="100" height="56" rx="10" fill="#5fcf8f"/>
<path d="M526 158 l10 10 20-22" stroke="{WHITE}" stroke-width="7" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
{''.join(f'<rect x="{x+12}" y="{y+14}" width="60" height="8" rx="4" fill="#ffffffaa"/><rect x="{x+12}" y="{y+30}" width="40" height="8" rx="4" fill="#ffffff77"/>' for x,y in ((210,130),(210,198),(350,130),(350,198)))}
<g transform="translate(560 270)"><circle r="34" fill="{INK}"/><circle r="22" fill="none" stroke="{WHITE}" stroke-width="5"/><path d="M0-12 v12 l9 7" stroke="{GOLD}" stroke-width="5" fill="none" stroke-linecap="round"/></g>
{sparkle(170,110,1,WHITE)}{sparkle(640,90,.7)}'''

M['writing'] = lambda: f'''
<ellipse cx="400" cy="336" rx="170" ry="14" fill="rgba(0,0,0,.12)"/>
<g transform="rotate(-6 380 200)"><rect x="270" y="70" width="210" height="260" rx="14" fill="{WHITE}"/>
<rect x="296" y="100" width="120" height="16" rx="8" fill="{INK}"/>
{''.join(f'<rect x="296" y="{y}" width="{w}" height="9" rx="4.5" fill="#cfe0f5"/>' for y,w in ((140,158),(162,140),(184,158),(206,110),(238,158),(260,130),(282,90)))}
</g>
<g transform="translate(520 230) rotate(40)"><rect x="-16" y="-140" width="32" height="170" rx="8" fill="{GOLD}"/><rect x="-16" y="-140" width="32" height="26" rx="8" fill="#f2678a"/><rect x="-16" y="-118" width="32" height="8" fill="#c0c8d8"/><path d="M-16 30 L0 66 L16 30z" fill="#f5d9a8"/><path d="M-6 54 L0 66 L6 54z" fill="{INK}"/></g>
<path d="M200 300 c30-20 50 10 80-8" stroke="{WHITE}" stroke-width="5" fill="none" stroke-linecap="round"/>
{sparkle(600,110,1,WHITE)}{sparkle(220,120,.8)}'''

M['home'] = lambda: f'''
<ellipse cx="400" cy="336" rx="220" ry="14" fill="rgba(0,0,0,.12)"/>
<path d="M210 170 L400 60 L590 170" stroke="{WHITE}" stroke-width="16" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
<rect x="240" y="160" width="320" height="10" rx="5" fill="{WHITE}" opacity="0"/>
<rect x="300" y="160" width="200" height="124" rx="12" fill="{INK}"/><rect x="312" y="172" width="176" height="96" rx="6" fill="{SKY}"/>
<circle cx="400" cy="206" r="16" fill="{WHITE}"/><path d="M372 260 c2-22 14-34 28-34 s26 12 28 34z" fill="{WHITE}"/>
<rect x="388" y="284" width="24" height="20" fill="{INK}"/><rect x="350" y="300" width="100" height="10" rx="5" fill="{INK}"/>
<rect x="220" y="310" width="360" height="14" rx="7" fill="{WHITE}"/>
<path d="M250 310 c-6-30 0-60 20-80 M262 310 c8-26 24-44 44-50 M250 310 c-20-20-30-44-26-70" stroke="#2c7a52" stroke-width="5" fill="none"/>
<ellipse cx="270" cy="230" rx="14" ry="24" fill="#5fcf8f" transform="rotate(30 270 230)"/><ellipse cx="306" cy="258" rx="12" ry="22" fill="#5fcf8f" transform="rotate(70 306 258)"/><ellipse cx="226" cy="240" rx="12" ry="22" fill="#5fcf8f" transform="rotate(-20 226 240)"/>
<rect x="236" y="290" width="40" height="22" rx="4" fill="{GOLD}"/>
<g transform="translate(530 270)"><rect x="-20" y="-20" width="40" height="40" rx="8" fill="{WHITE}"/><path d="M20-8 h8 a8 8 0 0 1 0 16 h-8" stroke="{WHITE}" stroke-width="6" fill="none"/><path d="M-8-34 c-6-8 6-12 0-20 M6-34 c-6-8 6-12 0-20" stroke="{WHITE}" stroke-width="4" fill="none" stroke-linecap="round" opacity=".7"/></g>
{sparkle(640,110,1)}{sparkle(170,110,.8,WHITE)}'''

M['video'] = lambda: f'''
<ellipse cx="400" cy="336" rx="210" ry="14" fill="rgba(0,0,0,.12)"/>
<rect x="210" y="80" width="380" height="230" rx="18" fill="{INK}"/>
{''.join(f'<rect x="{x}" y="{y}" width="168" height="94" rx="10" fill="{c}"/><circle cx="{x+84}" cy="{y+38}" r="17" fill="{WHITE}"/><path d="M{x+56} {y+94} c2-24 14-36 28-36 s26 12 28 36z" fill="{WHITE}"/>' for x,y,c in ((226,96,SKY),(406,96,'#5fcf8f'),(226,200,GOLD),(406,200,'#8d8ff0')))}
<g transform="translate(400 320)"><rect x="-80" y="-22" width="160" height="44" rx="22" fill="{WHITE}"/><circle cx="-44" r="13" fill="#f2678a"/><circle r="13" fill="{SKY}"/><circle cx="44" r="13" fill="{INK}"/></g>
{sparkle(180,110,1,WHITE)}{sparkle(630,280,.8)}'''

JOB_COVERS = [
 ('code','navy'),('code','sky'),('code','mint'),('cloud','sky'),('cloud','deep'),('shield','navy'),('shield','mint'),
 ('headset','peach'),('headset','sky'),('translate','gold'),('translate','deep'),('chart','ice'),('chart','lilac'),
 ('megaphone','peach'),('megaphone','lilac'),('design','lilac'),('design','mint'),('finance','ice'),('finance','deep'),
 ('people','ice'),('people','gold'),('board','sky'),('board','peach'),('writing','gold'),('writing','sky'),
 ('home','ice'),('home','mint'),('video','gold'),('video','lilac'),
]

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
for i,(m,b) in enumerate(JOB_COVERS):
    halo = '<circle cx="400" cy="200" r="165" fill="rgba(255,255,255,.13)"/><circle cx="400" cy="200" r="120" fill="rgba(255,255,255,.08)"/>' if b in ('navy','deep') else ''
    svg = f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" preserveAspectRatio="xMidYMid slice">{bg(b,100+i)}{halo}{M[m]()}</svg>'
    open(f'{OUT}/job-{m}-{b}.svg','w').write(svg)
print(len(COVERS), len(JOB_COVERS))
