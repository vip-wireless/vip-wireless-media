import subprocess,sys,re
def segs(f,thr=-38,d=0.1):
    out=subprocess.run(['ffmpeg','-hide_banner','-i',f,'-af',f'silencedetect=n={thr}dB:d={d}','-f','null','-'],capture_output=True,text=True).stderr
    st=[float(x) for x in re.findall(r'silence_start: ([0-9.]+)',out)]; en=[float(x) for x in re.findall(r'silence_end: ([0-9.]+)',out)]
    dur=float(subprocess.run(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',f],capture_output=True,text=True).stdout)
    s=[];cur=0.0
    for a,b in zip(st,en):
        if a-cur>0.05: s.append((cur,a))
        cur=b
    if dur-cur>0.05: s.append((cur,dur))
    return s,dur
src,ref,out=sys.argv[1:4]
fs,_=segs(src); ms,mdur=segs(ref)
assert len(fs)==len(ms),(len(fs),len(ms))
parts=[];mix=''
for i,((a,b),(c,d)) in enumerate(zip(fs,ms)):
    r=(b-a)/(d-c); r=max(0.5,min(2.0,r))
    print(f'seg{i}: female {b-a:.2f}s -> male {d-c:.2f}s tempo {r:.3f}')
    parts.append(f'[0:a]atrim={a}:{b},asetpts=PTS-STARTPTS,atempo={r:.4f},adelay={int(c*1000)}|{int(c*1000)}[p{i}]')
    mix+=f'[p{i}]'
fl=';'.join(parts)+f';{mix}amix=inputs={len(fs)}:normalize=0,apad,atrim=0:{mdur}[a]'
subprocess.run(['ffmpeg','-loglevel','error','-y','-i',src,'-filter_complex',fl,'-map','[a]','-ar','48000','-ac','2',out],check=True)
