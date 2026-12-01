#!/usr/bin/env bash
# Renders the video for make.fun bounty post-x-the-agent-builds-a-game-from-20261201-0800.
# Creative: ONE PROMPT, ONE GAME.
#   0-3s   The prompt, typed in line by line: "Build me a tiny browser game: catch the falling stars"
#   3-9s   The agent working: terminal lines appearing, build progress bar.
#   9-16s  The finished game running: stars fall, the basket catches them, score 0 -> 60,
#          then "IT WORKS." + "COME BUILD ON make.fun". The game itself is real and playable
#          (game.html); this segment animates its exact mechanics.
#   16-18.5s make.fun referral end card (press pack, 9:16 transparent webm, sha256 verified
#          against https://make.fun/press/manifest.json) over the held last frame,
#          referral code 4eqvbahr typed in. Brand badge overlays 0-16s.
# The assets in assets/ are make.fun's press-pack files, used as they are:
#   card-9x16.webm sha256 286b76c671fa3bf3b1580a7c71675d7b7e502f4fb374b56d30f1104044808cd1
#   badge-9x16.png sha256 5633c94aeb8773339950f41b9299586f0b5a13594b3076a0c50e8ab0541e9772
#   JetBrainsMono-Bold.ttf (font for the on-screen text)
set -euo pipefail
cd "$(dirname "$0")"

FONT=assets/JetBrainsMono-Bold.ttf
BADGE=assets/badge-9x16.png
CARD=assets/card-9x16.webm
W=1080; H=1920; FPS=30; CLIP_LEN=16; HOLD=2.5; T=16; REST=1.433
CX=210; CY=1232; CW=5; CH=78; MID=1271; SIZE=62
CODE=4eqvbahr

# --- Step 1: the 16 s clip (dark board, ticks + chime as audio) ---
ffmpeg -y -v error \
  -f lavfi -i "color=c=0x191419:s=${W}x${H}:r=${FPS}:d=${CLIP_LEN}" \
  -f lavfi -i "aevalsrc='0.3*sin(2*PI*1000*t)*lt(mod(t,1),0.06)+0.4*sin(2*PI*440*t)*gte(t,15.5)*lt(t,16)':d=${CLIP_LEN}" \
  -filter_complex "\
[0:v]drawbox=x=0:y=0:w='1080*t/16':h=14:color=0xC41C83:t=fill,\
drawtext=fontfile=${FONT}:text='THE PROMPT':fontsize=48:fontcolor=0xFF4DA6:x=(w-text_w)/2:y=420:enable='between(t,0,3)',\
drawtext=fontfile=${FONT}:text='ONE PROMPT.':fontsize=110:fontcolor=white:x=(w-text_w)/2:y=520:enable='between(t,0,3)',\
drawtext=fontfile=${FONT}:text='Build me a tiny browser':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=800:enable='between(t,0.4,3)',\
drawtext=fontfile=${FONT}:text='game\: catch the falling':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=890:enable='between(t,1.0,3)',\
drawtext=fontfile=${FONT}:text='stars':fontsize=56:fontcolor=0xFF4DA6:x=(w-text_w)/2:y=980:enable='between(t,1.6,3)',\
drawtext=fontfile=${FONT}:text='THE AGENT, WORKING':fontsize=48:fontcolor=0xFF4DA6:x=(w-text_w)/2:y=420:enable='between(t,3,9)',\
drawbox=x=90:y=560:w=900:h=640:color=0x0A0A0A:t=fill:enable='between(t,3,9)',\
drawbox=x=90:y=560:w=900:h=10:color=0xC41C83:t=fill:enable='between(t,3,9)',\
drawtext=fontfile=${FONT}:text='\$ muse build star-catcher':fontsize=40:fontcolor=white:x=130:y=620:enable='between(t,3.2,9)',\
drawtext=fontfile=${FONT}:text='> game created\: star-catcher.html':fontsize=40:fontcolor=white:x=130:y=700:enable='between(t,4,9)',\
drawtext=fontfile=${FONT}:text='> 3 lives - 30 seconds - +10/star':fontsize=40:fontcolor=white:x=130:y=780:enable='between(t,5,9)',\
drawtext=fontfile=${FONT}:text='> serving on localhost\:8000':fontsize=40:fontcolor=white:x=130:y=860:enable='between(t,6,9)',\
drawtext=fontfile=${FONT}:text='> build done in 1.8s':fontsize=40:fontcolor=white:x=130:y=940:enable='between(t,7,9)',\
drawtext=fontfile=${FONT}:text='> opening game...':fontsize=40:fontcolor=white:x=130:y=1020:enable='between(t,8,9)',\
drawbox=x=130:y=1120:w='820*(t-3)/6':h=18:color=0xC41C83:t=fill:enable='between(t,3,9)',\
drawtext=fontfile=${FONT}:text='ONE PROMPT IN. ONE GAME OUT.':fontsize=40:fontcolor=white:x=(w-text_w)/2:y=1300:enable='between(t,3,9)',\
drawtext=fontfile=${FONT}:text='THE GAME, RUNNING':fontsize=48:fontcolor=0xFF4DA6:x=(w-text_w)/2:y=420:enable='between(t,9,16)',\
drawbox=x=90:y=560:w=900:h=940:color=0x0B1026:t=fill:enable='between(t,9,16)',\
drawbox=x=90:y=560:w=900:h=8:color=0xC41C83:t=fill:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=150:y=650:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=850:y=700:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=430:y=700:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=920:y=900:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=200:y=1100:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=700:y=1250:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=950:y=1350:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=36:fontcolor=0x666666:x=300:y=1400:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='SCORE 0':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,9,10.4)',\
drawtext=fontfile=${FONT}:text='SCORE 10':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,10.4,11.2)',\
drawtext=fontfile=${FONT}:text='SCORE 20':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,11.2,12)',\
drawtext=fontfile=${FONT}:text='SCORE 30':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,12,12.8)',\
drawtext=fontfile=${FONT}:text='SCORE 40':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,12.8,13.6)',\
drawtext=fontfile=${FONT}:text='SCORE 50':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,13.6,14.4)',\
drawtext=fontfile=${FONT}:text='SCORE 60':fontsize=56:fontcolor=white:x=(w-text_w)/2:y=590:enable='between(t,14.4,16)',\
drawtext=fontfile=${FONT}:text='LIVES 3':fontsize=36:fontcolor=0xFF4DA6:x=820:y=600:enable='between(t,9,16)',\
drawtext=fontfile=${FONT}:text='*':fontsize=72:fontcolor=0xFFD34D:x=300-text_w/2:y='720+(t-9.2)*583':enable='between(t,9.2,10.4)',\
drawtext=fontfile=${FONT}:text='*':fontsize=72:fontcolor=0xFFD34D:x=700-text_w/2:y='720+(t-10.0)*583':enable='between(t,10.0,11.2)',\
drawtext=fontfile=${FONT}:text='*':fontsize=72:fontcolor=0xFFD34D:x=500-text_w/2:y='720+(t-10.8)*583':enable='between(t,10.8,12.0)',\
drawtext=fontfile=${FONT}:text='*':fontsize=72:fontcolor=0xFFD34D:x=850-text_w/2:y='720+(t-11.6)*583':enable='between(t,11.6,12.8)',\
drawtext=fontfile=${FONT}:text='*':fontsize=72:fontcolor=0xFFD34D:x=200-text_w/2:y='720+(t-12.4)*583':enable='between(t,12.4,13.6)',\
drawtext=fontfile=${FONT}:text='*':fontsize=72:fontcolor=0xFFD34D:x=620-text_w/2:y='720+(t-13.2)*583':enable='between(t,13.2,14.4)',\
drawbox=x=210:y=1440:w=180:h=36:color=0xC41C83:t=fill:enable='between(t,9,10.4)',\
drawbox=x=610:y=1440:w=180:h=36:color=0xC41C83:t=fill:enable='between(t,10.4,11.2)',\
drawbox=x=410:y=1440:w=180:h=36:color=0xC41C83:t=fill:enable='between(t,11.2,12)',\
drawbox=x=760:y=1440:w=180:h=36:color=0xC41C83:t=fill:enable='between(t,12,12.8)',\
drawbox=x=110:y=1440:w=180:h=36:color=0xC41C83:t=fill:enable='between(t,12.8,13.6)',\
drawbox=x=530:y=1440:w=180:h=36:color=0xC41C83:t=fill:enable='between(t,13.6,16)',\
drawtext=fontfile=${FONT}:text='IT WORKS.':fontsize=96:fontcolor=white:x=(w-text_w)/2:y=1560:enable='between(t,15,16)',\
drawtext=fontfile=${FONT}:text='COME BUILD ON make.fun':fontsize=48:fontcolor=0xFF4DA6:x=(w-text_w)/2:y=1700:enable='between(t,15,16)'[v]" \
  -map '[v]' -map 1:a -c:v libx264 -pix_fmt yuv420p -r ${FPS} -c:a aac -b:a 96k -shortest clip.mp4

# --- Step 2: badge (0-16 s) + end card over held last frame (16-18.5 s) + code ---
ffmpeg -y -v error \
  -i clip.mp4 -loop 1 -t 16 -i "${BADGE}" -c:v libvpx-vp9 -i "${CARD}" \
  -filter_complex "\
[0:v]fps=60,tpad=stop_mode=clone:stop_duration=${HOLD},format=yuva420p,split[clip][soft];\
[soft]gblur=sigma=28,eq=saturation=0.35,fade=t=in:st=${T}:d=0.8:alpha=1[soft];\
[clip][soft]overlay[bg];\
[1:v]format=yuva420p,setpts=PTS-STARTPTS[bdg];\
[bg][bdg]overlay=eof_action=pass[bg2];\
[2:v]format=yuva420p,setpts=PTS-STARTPTS+${T}/TB[card];\
[bg2][card]overlay=eof_action=pass,\
drawbox=x=$((CX-2)):y=$((CY-2)):w=$((CW+4)):h=$((CH+4)):color=white:t=fill:enable='gte(t,17.433)',\
drawtext=fontfile=${FONT}:text=${CODE}:fontsize=${SIZE}:fontcolor=0x191419:x=${CX}:y=${MID}-(ascent-descent)/2:enable='gte(t,17.433)'[v]" \
  -map '[v]' -map '0:a?' -c:v libx264 -pix_fmt yuv420p -r 30 -crf 18 -c:a aac -b:a 96k -movflags +faststart video.mp4

ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,r_frame_rate -of default=noprint_wrappers=1 video.mp4
echo RENDER_OK
