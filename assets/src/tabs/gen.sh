mkdir output/ 2>/dev/null
inkscape original.jpg_en.svg --export-dpi=145 --export-area=13:270:1007:829 --export-png=output/cabinet_en.png
convert output/cabinet_en.png -quality 98 output/cabinet_en.jpg
