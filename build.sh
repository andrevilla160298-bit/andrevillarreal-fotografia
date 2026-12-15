#!/bin/sh
# Arma la carpeta publica (dist) y une las partes de los videos HD
set -e
rm -rf dist
mkdir -p dist/vid
cp index.html favicon.svg apple-touch-icon.png robots.txt sitemap.xml dist/
cp -r img dist/img
cp vid/*.jpg dist/vid/
for f in maria-50 marie-1 arlet-1 baby-shower; do
  cat vidparts/$f.mp4.part* > dist/vid/$f.mp4
done
