#!/bin/bash
# usage: _assemble.sh <dir> <base_video_timed.mp4> <overlay.html> <vo.wav> <music> <T> <L5> <out.mp4> "<sfx list: name@t:vol ...>"
set -e
D=$1; BASE=$2; OV=$3; VO=$4; MU=$5; T=$6; L5=$7; OUT=$8; SFX=$9
S=/tmp/claude-0/-home-claude-vip-wireless-media/733e3793-4c32-5ea6-b515-30974b9e2bc0/scratchpad/asm_$(basename $D); mkdir -p $S
[ -n "$REUSE" ] && [ -d $S/ov ] || { rm -rf $S/ov; python3 _render_overlay.py $OV x $S/ov $T; }
PAD=$(python3 -c "print($T-$L5+0.3)")
ffmpeg -loglevel error -y -i $BASE -framerate 30 -i $S/ov/o%04d.png -filter_complex "[0:v]fps=30,tpad=stop_mode=clone:stop_duration=$PAD,trim=0:$T,setpts=PTS-STARTPTS[b];[b][1:v]overlay=0:0:eof_action=repeat,format=yuv420p[v]" -map "[v]" -t $T -an -c:v libx264 -crf 15 -preset veryfast $S/video.mp4
X=_sfx
ins="-i $VO -i $MU"; fl="[0:a]aformat=sample_rates=48000:channel_layouts=stereo,adelay=60|60,volume=1.5,asplit=2[vo][sc];[1:a]aformat=sample_rates=48000:channel_layouts=stereo,atrim=0:$T,afade=t=out:st=$(python3 -c "print($T-0.35)"):d=0.35,volume=0.42[m];[m][sc]sidechaincompress=threshold=0.03:ratio=6:attack=20:release=250[md];"
mix="[vo][md]"; i=2; n=2
for e in $SFX; do nm=${e%@*}; rest=${e#*@}; t=${rest%:*}; v=${rest#*:}; ms=$(python3 -c "print(int(max(0,$t)*1000))")
 ins="$ins -i $X/$nm.wav"; fl="$fl[$i:a]aformat=sample_rates=48000:channel_layouts=stereo,volume=$v,adelay=$ms|$ms[s$i];"; mix="$mix[s$i]"; i=$((i+1)); n=$((n+1)); done
ffmpeg -loglevel error -y $ins -filter_complex "$fl${mix}amix=inputs=$n:duration=first:normalize=0,apad,atrim=0:$T,loudnorm=I=-14:TP=-1.5:LRA=7[a]" -map "[a]" -ar 48000 -c:a aac -b:a 192k $S/audio.m4a
ffmpeg -loglevel error -y -i $S/video.mp4 -i $S/audio.m4a -map 0:v -map 1:a -c copy -shortest -movflags +faststart $OUT
echo built $OUT $(ffprobe -v error -show_entries format=duration -of csv=p=0 $OUT)
