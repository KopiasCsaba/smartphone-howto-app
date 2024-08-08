#!/bin/bash
set -x
cd $(dirname $0);
 
mkdir -p ../../../android/app/src/main/res/mipmap-anydpi-v26;
mkdir -p ../../../android/app/src/main/res/mipmap-xxxhdpi/
mkdir -p ../../../android/app/src/main/res/mipmap-xxhdpi/
mkdir -p ../../../android/app/src/main/res/mipmap-xhdpi/
mkdir -p ../../../android/app/src/main/res/mipmap-hdpi/
mkdir -p ../../../android/app/src/main/res/mipmap-mdpi/
mkdir -p ../../../android/app/src/main/res/mipmap-ldpi/

inkscape icon.svg --export-type png ../../../assets/app/ic_launcher.png --export-area-page --export-width=192 &




inkscape icon.svg --export-type png ./playstore/app_icon.png --export-area-page --export-width=800 &
convert ./playstore/app_icon.png  -gravity center -crop 512x512+0+0  +repage ./playstore/app_icon2.png

inkscape icon.svg --export-type png ./playstore/play_feature_graphic.png --export-id=play_feature_graphic --export-width=1024 &
inkscape icon.svg --export-type png ./playstore/screenshots/bg.png --export-id=screenshot_phone --export-width=1250 &

rm /playstore/screenshots/generated/*;
for i in {1..6}
do
   inkscape ./playstore/screenshots/screenshots.svg --export-type png ./playstore/screenshots/generated/$i.png --export-id=p$i --export-width=1250 &

done

wait;


 
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png --export-area-page --export-width=192 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png --export-area-page --export-width=144 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xhdpi/ic_launcher.png --export-area-page --export-width=96 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-hdpi/ic_launcher.png --export-area-page --export-width=72 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-mdpi/ic_launcher.png --export-area-page --export-width=48 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-ldpi/ic_launcher.png --export-area-page --export-width=36 &
wait;


inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxxhdpi/ic_launcher_foreground.png --export-id=fg --export-id-only --export-area-page --export-width=432 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxhdpi/ic_launcher_foreground.png --export-id=fg --export-id-only --export-area-page --export-width=324 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xhdpi/ic_launcher_foreground.png --export-id=fg --export-id-only --export-area-page --export-width=216 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-hdpi/ic_launcher_foreground.png --export-id=fg --export-id-only --export-area-page --export-width=162 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-mdpi/ic_launcher_foreground.png --export-id=fg --export-id-only --export-area-page --export-width=108 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-ldpi/ic_launcher_foreground.png --export-id=fg --export-id-only --export-area-page --export-width=81 &

wait;


inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxxhdpi/ic_launcher_background.png --export-id=bg --export-width=432 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxhdpi/ic_launcher_background.png --export-id=bg --export-width=324 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xhdpi/ic_launcher_background.png --export-id=bg --export-width=216 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-hdpi/ic_launcher_background.png --export-id=bg --export-width=162 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-mdpi/ic_launcher_background.png --export-id=bg --export-width=108 &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-ldpi/ic_launcher_background.png --export-id=bg --export-width=81 &

wait;

MLT=3
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxxhdpi/launch_image.png --export-id=launch --export-id-only --export-width=$(php -r "echo round(432*$MLT);") &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xxhdpi/launch_image.png --export-id=launch --export-id-only --export-width=$(php -r "echo round(324*$MLT);")  &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-xhdpi/launch_image.png --export-id=launch --export-id-only --export-width=$(php -r "echo round(216*$MLT);") &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-hdpi/launch_image.png --export-id=launch --export-id-only --export-width=$(php -r "echo round(162*$MLT);") &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-mdpi/launch_image.png --export-id=launch --export-id-only --export-width=$(php -r "echo round(108*$MLT);") &
inkscape icon.svg --export-type png ../../../android/app/src/main/res/mipmap-ldpi/launch_image.png --export-id=launch --export-id-only --export-width=$(php -r "echo round(81*$MLT);") &


wait;

# ../../../android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png PNG 144x144 144x144+0+0 8-bit sRGB 1031B 0.000u 0:00.000
# ../../../android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png PNG 192x192 192x192+0+0 8-bit sRGB 1443B 0.000u 0:00.000
# ../../../android/app/src/main/res/mipmap-xhdpi/ic_launcher.png PNG 96x96 96x96+0+0 8-bit sRGB 721B 0.000u 0:00.000
# ../../../android/app/src/main/res/mipmap-mdpi/ic_launcher.png PNG 48x48 48x48+0+0 8-bit sRGB 442B 0.000u 0:00.000
# ../../../android/app/src/main/res/mipmap-hdpi/ic_launcher.png PNG 72x72 72x72+0+0 8-bit sRGB 544B 0.000u 0:00.000
