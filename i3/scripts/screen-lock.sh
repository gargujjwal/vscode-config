#!/usr/bin/env bash

# Only exported variables can be used within the timer's command.
PRIMARY_DISPLAY="$(xrandr | awk '/ primary/{print $1}')"
export PRIMARY_DISPLAY

# Run xidlehook
xidlehook \
  `# Don't lock when there's a fullscreen application` \
  --not-when-fullscreen \
  `# Don't lock when there's audio playing` \
  --not-when-audio \
  `# lock 600 seconds (10 minutes)` \
  --timer 600 \
  "$HOME/.config/i3/scripts/i3lock-config.sh" \
  '' \
  `# Finally, suspend 50 minutes after it locks` \
  --timer 3000 \
  'systemctl suspend' \
  ''
