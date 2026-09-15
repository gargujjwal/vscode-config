#!/bin/bash

# OneDark i3lock-color script with blur effect and caching

# OneDark color palette (darker variant)
BG_COLOR="1e2127ff"        # Dark background
RING_COLOR="61afefff"      # Blue ring
KEY_HL_COLOR="98c379ff"    # Green key highlight
BS_HL_COLOR="e06c75ff"     # Red backspace highlight
SEPARATOR_COLOR="5c6370ff" # Gray separator
INSIDE_COLOR="282c34ff"    # Inside color (darker)
LINE_COLOR="5c6370ff"      # Line color
TIME_COLOR="61afefff"      # Blue time
DATE_COLOR="abb2bfff"      # Light gray date
LAYOUT_COLOR="e5c07bff"    # Yellow layout text
VERIF_COLOR="56b6c2ff"     # Cyan verification
WRONG_COLOR="e06c75ff"     # Red wrong password

# Image paths
IMAGE_PATH="$HOME/Pictures/In-Use/lockscreen.png"
CACHE_DIR="$HOME/.cache/i3lock"
CACHED_IMAGE="$CACHE_DIR/lockscreen_processed.png"

# Get screen resolution
SCREEN_RESOLUTION=$(xrandr | grep '\*' | head -n1 | awk '{print $1}')
echo "Screen resolution: $SCREEN_RESOLUTION"

# Create cache directory if it doesn't exist
mkdir -p "$CACHE_DIR"

# Check if the original image exists
if [ ! -f "$IMAGE_PATH" ]; then
  echo "Error: Lockscreen image not found at $IMAGE_PATH"
  exit 1
fi

# Check if we need to regenerate the cached image
# Regenerate if: cache doesn't exist, original is newer, or screen resolution changed
REGENERATE_CACHE=false

if [ ! -f "$CACHED_IMAGE" ]; then
  echo "Cache doesn't exist, generating..."
  REGENERATE_CACHE=true
elif [ "$IMAGE_PATH" -nt "$CACHED_IMAGE" ]; then
  echo "Original image is newer, regenerating cache..."
  REGENERATE_CACHE=true
else
  # Check if resolution has changed (store resolution in cache info file)
  CACHE_INFO="$CACHE_DIR/cache_info.txt"
  if [ ! -f "$CACHE_INFO" ] || [ "$(cat "$CACHE_INFO" 2>/dev/null)" != "$SCREEN_RESOLUTION" ]; then
    echo "Screen resolution changed, regenerating cache..."
    REGENERATE_CACHE=true
  fi
fi

# Generate cached image if needed
if [ "$REGENERATE_CACHE" = true ]; then
  echo "Processing image (this may take a moment)..."

  # Resize image to fit screen perfectly, blur it, and add dark overlay for text visibility
  magick "$IMAGE_PATH" \
    -resize "${SCREEN_RESOLUTION}^" \
    -gravity center \
    -extent "$SCREEN_RESOLUTION" \
    -blur 0x8 \
    -fill "rgba(0,0,0,0.4)" \
    -draw "rectangle 0,0 1920,1080" \
    "$CACHED_IMAGE"

  # Store resolution info for future checks
  echo "$SCREEN_RESOLUTION" >"$CACHE_DIR/cache_info.txt"
  echo "Cache updated!"
else
  echo "Using cached image..."
fi

# Run i3lock-color with OneDark theme
i3lock \
  --nofork \
  --image="$CACHED_IMAGE" \
  --color="$BG_COLOR" \
  --inside-color="$INSIDE_COLOR" \
  --ring-color="$RING_COLOR" \
  --line-color="$LINE_COLOR" \
  --keyhl-color="$KEY_HL_COLOR" \
  --separator-color="$SEPARATOR_COLOR" \
  --insidever-color="$INSIDE_COLOR" \
  --ringver-color="$VERIF_COLOR" \
  --insidewrong-color="$INSIDE_COLOR" \
  --ringwrong-color="$WRONG_COLOR" \
  --time-color="$TIME_COLOR" \
  --date-color="$DATE_COLOR" \
  --layout-color="$LAYOUT_COLOR" \
  --verif-color="$VERIF_COLOR" \
  --wrong-color="$WRONG_COLOR" \
  --bshl-color="$BS_HL_COLOR" \
  --time-str="%H:%M" \
  --date-str="%A, %B %d" \
  --time-font="JetBrains Mono" \
  --date-font="JetBrains Mono" \
  --layout-font="JetBrains Mono" \
  --verif-font="JetBrains Mono" \
  --wrong-font="JetBrains Mono" \
  --time-size=108 \
  --date-size=42 \
  --layout-size=27 \
  --verif-size=23 \
  --wrong-size=23 \
  --radius=125 \
  --ring-width=7.5 \
  --line-uses-inside \
  --verif-text="Verifying..." \
  --wrong-text="Wrong Password!" \
  --noinput-text="No Input" \
  --lock-text="Locking..." \
  --lockfailed-text="Lock Failed" \
  --indicator \
  --clock \
  --time-pos="960:180" \
  --date-pos="960:250" \
  --pass-media-keys \
  --pass-screen-keys \
  --pass-volume-keys
