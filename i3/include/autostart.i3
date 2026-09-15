# Start XDG autostart .desktop files using dex. See also
# https://wiki.archlinux.org/index.php/XDG_Autostart
exec --no-startup-id dex-autostart --autostart --environment i3

# geolocation daemon
exec --no-startup-id /usr/libexec/geoclue-2.0/demos/agent

# start nightlight program
exec --no-startup-id gammastep -c ~/.config/gammastep/config.ini

# The combination of xss-lock, nm-applet and pactl is a popular choice, so
# they are included here as an example. Modify as you see fit.
# xss-lock grabs a logind suspend inhibit lock and will use i3lock to lock the
# screen before suspend. Use loginctl lock-session to lock your screen.
# exec --no-startup-id xss-lock --transfer-sleep-lock -- i3lock --nofork
# Disable X11 screen blanking & DPMS (so only xidlehook controls screen behavior)
exec --no-startup-id xset s off -dpms s noblank
exec --no-startup-id ~/.config/i3/scripts/screen-lock.sh
exec --no-startup-id xss-lock --transfer-sleep-lock -- "$HOME/.config/i3/scripts/screen-lock.sh"

# NetworkManager is the most popular way to manage wireless networks on Linux,
# and nm-applet is a desktop environment-independent system tray GUI for it.
exec --no-startup-id nm-applet

# picom
exec --no-startup-id picom --config ~/.config/picom/picom.conf

# autotiling
exec --no-startup-id python3 ~/.config/i3/plugins/autotiling/autotiling/autotiling.py

# gvfs for media
exec --no-startup-id /usr/libexec/gvfsd
exec --no-startup-id /usr/libexec/gvfsd-fuse /run/user/1000/gvfs -f

# User Applications
exec --no-startup-id bash -c 'sleep 5 && mailspring --password-store="gnome-libsecret"'

# notification daemon
exec --no-startup-id dunst

# Start polybar
exec_always --no-startup-id $HOME/.config/polybar/launch.sh

# Autostart a portal for location/permission requests
exec --no-startup-id /usr/libexec/xdg-desktop-portal-gtk

# switch all gtk applications to dark mode
exec --no-startup-id gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark'
exec --no-startup-id gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
