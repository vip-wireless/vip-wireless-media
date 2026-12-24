#!/bin/bash
# usage: build.sh <voice> l1b l2 l3 l3b l4 l5 n1 n2 n3 T
set -e
g=$1; L1B=$2; L2=$3; L3=$4; L3B=$5; L4=$6; L5=$7; N1=$8; N2=$9; N3=${10}; T=${11}
S=/tmp/claude-0/-home-claude-vip-wireless-media/733e3793-4c32-5ea6-b515-30974b9e2bc0/scratchpad/ad02_$g
mkdir -p $S; rm -rf $S/ov
F=$(python3 -c "print($L5/9.315)")
C1=$(python3 -c "print(2.8333*$F)"); C2=$(python3 -c "print(6.0833*$F)")
python3 render_overlay.py overlay.html "l1b=$L1B&l2=$L2&l3=$L3&l3b=$L3B&l4=$L4&l5=$L5&n1=$N1&n2=$N2&n3=$N3&T=$T" $S/ov $T
PAD=$(python3 -c "print($T-$L5+0.2)")
ffmpeg -loglevel error -y -i ../raw/vip_ad_screen_repair_v3.mp4 -framerate 30 -i $S/ov/o%04d.png -filter_complex "\
[0:v]setpts=PTS*$F,fps=30,tpad=stop_mode=clone:stop_duration=$PAD,scale=w='trunc(1080*(1+0.07*t/$L5)/2)*2':h=-2:eval=frame,crop=1080:1920,\
drawbox=x=0:y=0:w=iw:h=ih:color=white@0.55:t=fill:enable='between(t,$C1,$C1+0.07)+between(t,$C2,$C2+0.07)',\
trim=0:$T,setpts=PTS-STARTPTS[b];[b][1:v]overlay=0:0:eof_action=repeat,format=yuv420p[v]" -t $T \
-map "[v]" -an -c:v libx264 -crf 15 -preset veryfast $S/video.mp4
X=../../_kit/sfx
d(){ python3 -c "print(int(max(0,$1)*1000))"; }
ffmpeg -loglevel error -y -i vo_${g}_tight.wav -i music19.mp3 -i $X/crack.wav -i $X/whoosh.wav -i $X/whoosh.wav -i $X/whoosh.wav -i $X/ding.wav -i $X/whoosh.wav -i $X/ding.wav -filter_complex "\
[0:a]aformat=sample_rates=48000:channel_layouts=stereo,adelay=60|60,volume=1.5,asplit=2[vo][sc];\
[1:a]aformat=sample_rates=48000:channel_layouts=stereo,atrim=0:$T,afade=t=out:st=$(python3 -c "print($T-0.35)"):d=0.35,volume=0.55[m];\
[m][sc]sidechaincompress=threshold=0.03:ratio=6:attack=20:release=250[md];\
[2:a]volume=0.5,adelay=0|0[s1];[3:a]volume=0.45,adelay=$(d $L2-0.12)|$(d $L2-0.12)[s2];[4:a]volume=0.35,adelay=$(d $C2-0.1)|$(d $C2-0.1)[s3];\
[5:a]volume=0.4,adelay=$(d $L3-0.1)|$(d $L3-0.1)[s4];[6:a]volume=0.5,adelay=$(d $L4+0.75)|$(d $L4+0.75)[s5];[7:a]volume=0.45,adelay=$(d $L5-0.12)|$(d $L5-0.12)[s6];[8:a]volume=0.35,adelay=$(d $N3)|$(d $N3)[s7];\
[vo][md][s1][s2][s3][s4][s5][s6][s7]amix=inputs=9:duration=first:normalize=0,apad,atrim=0:$T,loudnorm=I=-14:TP=-1.5:LRA=7[a]" -map "[a]" -ar 48000 -c:a aac -b:a 192k $S/audio.m4a
ffmpeg -loglevel error -y -i $S/video.mp4 -i $S/audio.m4a -map 0:v -map 1:a -c:v copy -c:a copy -shortest -movflags +faststart vip_ad02_vip_wireless_15min_$g.mp4
echo built $g $(ffprobe -v error -show_entries format=duration -of csv=p=0 vip_ad02_vip_wireless_15min_$g.mp4)
