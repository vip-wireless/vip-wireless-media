import os,sys
from playwright.sync_api import sync_playwright
html,bg,out=sys.argv[1],sys.argv[2],sys.argv[3]; ts=[float(x) for x in sys.argv[4:]]
from PIL import Image
with sync_playwright() as p:
    b=p.chromium.launch();pg=b.new_page(viewport={"width":1080,"height":1920})
    pg.goto("file://"+os.path.abspath(html)+"#x");pg.wait_for_timeout(800)
    pg.evaluate("document.getAnimations().forEach(a=>a.pause())")
    ims=[]
    for t in ts:
        pg.evaluate(f"document.getAnimations().forEach(a=>a.currentTime={t*1000});window.__tick()")
        pg.screenshot(path="/tmp/claude-0/-home-claude-vip-wireless-media/733e3793-4c32-5ea6-b515-30974b9e2bc0/scratchpad/_s.png",omit_background=True)
        o=Image.open("/tmp/claude-0/-home-claude-vip-wireless-media/733e3793-4c32-5ea6-b515-30974b9e2bc0/scratchpad/_s.png").convert("RGBA")
        base=Image.open(bg).convert("RGBA").resize((1080,1920)); base.alpha_composite(o); ims.append(base.convert("RGB").resize((270,480)))
    b.close()
c=Image.new("RGB",(270*len(ims),480));[c.paste(im,(i*270,0)) for i,im in enumerate(ims)];c.save(out)
