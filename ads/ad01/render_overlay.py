import os,sys
from playwright.sync_api import sync_playwright
html,outdir,secs,fps=sys.argv[1],sys.argv[2],float(sys.argv[3]),30
os.makedirs(outdir,exist_ok=True)
with sync_playwright() as p:
    b=p.chromium.launch();pg=b.new_page(viewport={"width":1080,"height":1920})
    pg.goto("file://"+os.path.abspath(html));pg.wait_for_timeout(800)
    pg.evaluate("document.getAnimations().forEach(a=>a.pause())")
    for i in range(int(fps*secs)):
        pg.evaluate(f"document.getAnimations().forEach(a=>a.currentTime={i*1000/fps})")
        pg.screenshot(path=f"{outdir}/o{i:04d}.png",omit_background=True)
    b.close()
