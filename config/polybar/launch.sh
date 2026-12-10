killall -q polybar

# Tunggu sampai proses benar-benar mati
while pgrep -u $UID -x polybar >/dev/null; do sleep 1; done

# Jalankan bar bernama 'termux'
polybar -c ~/.config/polybar/config.ini termux &
polybar -c ~/.config/polybar/config.ini termux-center &
polybar -c ~/.config/polybar/config.ini termux-right &
