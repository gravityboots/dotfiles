import re,sys,colorsys
BG='#1a1b26'; FG='#c0caf5'
def L(h):
    r,g,b=[int(h[i:i+2],16)/255 for i in (1,3,5)]
    return colorsys.rgb_to_hls(r,g,b)[1]*100
def tok(name,flt=''):
    return '{{ colors.%s.default.hex%s }}'%(name,(' | '+flt) if flt else '')
FIXED={
 '#c0caf5':tok('on_surface'), '#1a1b26':tok('surface'), '#7aa2f7':tok('primary'),
 '#3176bf':tok('primary','darken 18'), '#b74aff':tok('tertiary'), '#f04a50':tok('error'),
 '#d8e4fd':tok('secondary','lighten 12'), '#a8c2fa':tok('secondary'),
 '#000000':'#000000', '#ffffff':'#ffffff', '#15161e':tok('surface','darken 1.5'), '#16161e':tok('surface','darken 1.5'),
}
def expr(h):
    h=h.lower()
    if h in FIXED: return FIXED[h]
    l=L(h)
    if l>=55:   # light neutrals -> relative to foreground
        d=round(l-L(FG),1); base='on_surface'
    else:       # dark neutrals -> relative to background
        d=round(l-L(BG),1); base='surface'
    if abs(d)<0.3: return tok(base)
    return tok(base,('lighten %g'%d) if d>0 else ('darken %g'%-d))
def conv(text):
    seen={}
    def rep(m):
        h=m.group(0); e=expr(h); seen[h.lower()]=e; return e
    out=re.sub(r'#[0-9a-fA-F]{6}(?![0-9a-fA-F])',rep,text)
    return out,seen
src,dst=sys.argv[1],sys.argv[2]
out,seen=conv(open(src).read())
open(dst,'w').write(out)
for k,v in sorted(seen.items()): print(k,'->',v)
