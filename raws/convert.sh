#!/bin/bash
for file in *.png; do
  magick -background none ${file} \( +clone -resize 64x64 \) \( +clone -resize 32x32 \) \( +clone -resize 16x16 \) \( +clone -resize 8x8 \) -delete 0 +append ../graphics/items/${file%%.*}.png
done