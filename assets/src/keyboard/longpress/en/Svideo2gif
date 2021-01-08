# #!/bin/bash
# FILENAME=$(basename -- "$1")
# FILENAME="${FILENAME%.*}"
# 
# GIF_PATH="$FILENAME.gif"
# ffmpeg -y -i $1 -vf fps=15,scale=-1:-1:flags=lanczos,palettegen /tmp/palette.png
# ffmpeg -y  -i $1 -i /tmp/palette.png -filter_complex "fps=15,scale=-1:-1:flags=lanczos[x];[x][1:v]paletteuse" $GIF_PATH
# # -r  50 elso -i utan
# echo ""
# echo 'Written: file://'$(realpath "$GIF_PATH")

#!/bin/bash
FILENAME=$(basename -- "$1")
FILENAME="${FILENAME%.*}"

GIF_PATH="$FILENAME.gif"
CROP='crop=897:496:140:1514'
SS='-ss 16 -t 6'
ffmpeg -y $SS -i $1  -vf $CROP,fps=15,scale=-1:-1:flags=lanczos,palettegen /tmp/palette.png
ffmpeg -y  $SS -i $1 -i /tmp/palette.png -filter_complex "$CROP,fps=15,scale=-1:-1:flags=lanczos[x];[x][1:v]paletteuse" $GIF_PATH
# -r  50 elso -i utan
echo ""
echo 'Written: file://'$(realpath "$GIF_PATH")
