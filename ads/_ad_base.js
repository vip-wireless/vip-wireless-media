const E=(cls,html,anim,style='')=>`<div class="a ${cls}" style="animation:${anim};${style}">${html}</div>`;
const LOGO='<img src="../../_kit/brand/logo_pill.jpg">';
function confetti(t0,cx,cy,n=46){let h='';const cols=['#d71928','#f5c542','#ffffff','#2ecc71','#3aa0ff','#ff7ab6'];
 for(let i=0;i<n;i++){const ang=(i/n)*Math.PI*2+(i%3)*0.3,dist=380+(i*53)%420;const dx=Math.cos(ang)*dist,dy=Math.sin(ang)*dist+300;
 h+=`<div class="conf" style="left:${cx}px;top:${cy}px;background:${cols[i%6]};opacity:0;--dx:${dx}px;--dy:${dy}px;--r:${(i*97)%720-360}deg;animation:burst ${1.3+(i%5)*0.15}s cubic-bezier(.15,.6,.4,1) ${t0}s both"></div>`;}
 return h;}
function endcard(L5,N1,N2,N3,cta){let h='';
 h+=E('endbg','',`show .15s ${L5}s both`);
 h+=E('endl',LOGO,`in .4s ${L5}s both`);
 h+=E('c',`<div style="font-size:70px;font-weight:900;letter-spacing:-.02em">${cta}</div>`,`up .3s ${N1-0.25}s both`,'top:690px');
 h+=`<div style="position:absolute;left:0;right:0;top:830px;display:flex;justify-content:center;align-items:baseline;font-size:136px;font-weight:900;letter-spacing:-.04em;line-height:1;text-shadow:0 6px 24px rgba(0,0,0,.6)">`
 +`<span class="a" style="position:relative;animation:in .3s ${N1}s both">380</span>`
 +`<span class="a" style="position:relative;animation:in .3s ${N2}s both">-271</span>`
 +`<span class="a red" style="position:relative;animation:in .3s ${N3}s both, pulse .5s ${N3+0.5}s ease-in-out infinite alternate">-8085</span></div>`;
 h+=E('c',`<div style="font-size:44px;line-height:1.5;color:#ddd;font-weight:500">or walk in · 4257 E Main St, Whitehall<br>VIP Wireless · Columbus</div>`,`up .3s ${N3+0.4}s both`,'top:1080px');
 return h;}
window.__tick=window.__tick||(()=>{});
