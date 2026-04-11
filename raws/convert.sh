#!/bin/bash
shopt -s nullglob

rm -rf ./output
mkdir output
mkdir output/icons
mkdir output/items
mkdir output/recipes
mkdir output/technology

for file in icons/*.png; do
  magick -background none ${file} \( +clone -resize 64x64 \) \( +clone -resize 32x32 \) \( +clone -resize 16x16 \) \( +clone -resize 8x8 \) -delete 0 +append ./output/${file%%.*}.png
done

for file in items/*.png; do
  magick -background none ${file} \( +clone -resize 64x64 \) \( +clone -resize 32x32 \) \( +clone -resize 16x16 \) \( +clone -resize 8x8 \) -delete 0 +append ./output/${file%%.*}.png
done

for file in recipes/*.png; do
  magick -background none ${file} \( +clone -resize 64x64 \) \( +clone -resize 32x32 \) \( +clone -resize 16x16 \) \( +clone -resize 8x8 \) -delete 0 +append ./output/${file%%.*}.png
done

for file in technology/*.png; do
  magick -background none ${file} \( +clone -resize 256x256 \) \( +clone -resize 128x128 \) \( +clone -resize 64x64 \) \( +clone -resize 32x32 \) -delete 0 +append ./output/${file%%.*}.png
done
