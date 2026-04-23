#!/bin/bash
# download_images.sh — Download all shukubo images to ~/Desktop/shukubo-stay/images/
#
# Usage:
#   cd ~/Desktop/shukubo-stay
#   bash download_images.sh
#
# Reads: skill-package/shukubo-stay-page-source/data/images.json
# Saves: images/{slug}/hero.jpg, gallery1.jpg, gallery2.jpg

set -e

cd "$(dirname "$0")"

IMAGES_JSON="skill-package/shukubo-stay-page-source/data/images.json"
IMG_ROOT="images"

if [ ! -f "$IMAGES_JSON" ]; then
  echo "ERROR: $IMAGES_JSON not found"
  exit 1
fi

mkdir -p "$IMG_ROOT"

UA="SpiritualAway-ShukuboDownloader/1.0 (https://spiritualaway.jp/shukubo-stay/; contact: admin@spiritualaway.jp)"

# Python one-liner to parse JSON and emit: slug|kind|url lines
python3 -c "
import json
with open('$IMAGES_JSON') as f:
    data = json.load(f)
for slug, imgs in data.items():
    hero = imgs.get('hero_image')
    if hero and hero.get('src'):
        print(f\"{slug}|hero|{hero['src']}\")
    for i, g in enumerate((imgs.get('gallery') or []), start=1):
        if g and g.get('src'):
            print(f\"{slug}|gallery{i}|{g['src']}\")
" | while IFS='|' read -r slug kind url; do
  # Extract extension from URL (default jpg)
  ext=$(echo "$url" | sed -E 's/.*\.([A-Za-z]+).*/\1/' | tr '[:upper:]' '[:lower:]')
  case "$ext" in
    jpg|jpeg) ext="jpg" ;;
    png|gif|webp) ;;
    *) ext="jpg" ;;
  esac

  dest_dir="$IMG_ROOT/$slug"
  mkdir -p "$dest_dir"
  dest="$dest_dir/$kind.$ext"

  if [ -f "$dest" ]; then
    echo "  [skip] $dest (already exists)"
    continue
  fi

  echo "  [DL]   $dest"
  # Follow redirects (-L), silent with progress for error (-sS), set UA
  if curl -sSL -A "$UA" --max-time 60 -o "$dest" "$url"; then
    # Verify non-empty
    if [ ! -s "$dest" ]; then
      rm -f "$dest"
      echo "    X empty response; deleted"
    fi
  else
    echo "    X failed to download $url"
    rm -f "$dest"
  fi

  # Be polite to Wikimedia CDN
  sleep 0.3
done

echo ""
echo "=== Download complete ==="
echo "Images saved under: $(pwd)/$IMG_ROOT/"
echo ""
echo "Next step: rebuild HTML with local paths:"
echo "  cd skill-package/shukubo-stay-page-source"
echo "  python3 scripts/regenerate_local.py --out ~/Desktop/shukubo-stay"
