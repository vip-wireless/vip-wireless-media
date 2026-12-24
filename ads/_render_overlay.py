import os,sys
from playwright.sync_api import sync_playwright
html,frag,outdir,secs,fps=sys.argv[1],sys.argv[2],sys.argv[3],float(sys.argv[4]),30
os.makedirs(outdir,exist_ok=True)
with sync_playwright() as p:
    b=p.chromium.launch();pg=b.new_page(viewport={"width":1080,"height":1920})
    pg.goto("file://"+os.path.abspath(html)+"#"+frag);pg.wait_for_timeout(800)
    pg.evaluate("document.getAnimations().forEach(a=>a.pause())")
    for i in range(int(fps*secs)):
        pg.evaluate(f"document.getAnimations().forEach(a=>a.currentTime={i*1000/fps});window.__tick()")
        pg.screenshot(path=f"{outdir}/o{i:04d}.png",omit_background=True)
    b.close()
from PIL import Image
import glob
for f in glob.glob(outdir+"/o*.png"):
    im=Image.open(f)
    if im.mode!="RGBA": im.convert("RGBA").save(f)
