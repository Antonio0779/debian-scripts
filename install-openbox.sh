#!/bin/bash

# Script di installazione Openbox Desktop per Debian 13 Stable

set -e  # Interrompe lo script in caso di errori

# Verifica privilegi di root (tramite sudo)
if [[ $EUID -ne 0 ]] || [[ -z "$SUDO_USER" ]]; then
   echo "Errore: devi eseguire lo script con 'sudo ./nome-script.sh' dal tuo utente normale." 
   exit 1
fi

USER_HOME="/home/$SUDO_USER"

echo "=== 1. Aggiornamento e installazione pacchetti base ==="
apt update
apt install -y xorg openbox obconf tint2 pcmanfm gvfs-backends \
    xarchiver unzip p7zip-full ristretto atril mousepad jgmenu \
    lxappearance lightdm slick-greeter lightdm-settings \
    network-manager-gnome volumeicon-alsa pipewire-audio \
    xfce4-terminal firefox-esr firefox-esr-l10n-it papirus-icon-theme xdg-user-dirs

echo "=== 2. Creazione cartelle utente per $SUDO_USER ==="
sudo -u "$SUDO_USER" xdg-user-dirs-update
sudo -u "$SUDO_USER" mkdir -p "$USER_HOME/.config/openbox"
sudo -u "$SUDO_USER" mkdir -p "$USER_HOME/.config/tint2"
sudo -u "$SUDO_USER" mkdir -p "$USER_HOME/.config/jgmenu"

echo "=== 3. Configurazione Openbox e Autostart ==="
sudo -u "$SUDO_USER" cp /etc/xdg/openbox/* "$USER_HOME/.config/openbox/"

sudo -u "$SUDO_USER" tee "$USER_HOME/.config/openbox/autostart" > /dev/null << 'EOF'
# Gestione scrivania e icone (stile Finder/Explorer)
pcmanfm --desktop &

# Barra delle applicazioni
tint2 &

# Icone di sistema nella tray (Wi-Fi e Volume)
nm-applet &
volumeicon &
EOF

chmod +x "$USER_HOME/.config/openbox/autostart"

echo "=== 4. Configurazione di jgmenu (Menu Start) ==="
sudo -u "$SUDO_USER" jgmenu init --apply-theme=archlabs_1803

echo "=== 5. Configurazione Tint2 con Pulsante Start ==="
sudo -u "$SUDO_USER" tee "$USER_HOME/.config/tint2/tint2rc" > /dev/null << 'EOF'
#-------------------------------------
# Panel
panel_items = PTSC
panel_size = 100% 36
panel_margin = 0 0
panel_padding = 4 2 4
panel_background_id = 1
wm_menu = 1
panel_dock = 0
panel_position = bottom center horizontal
panel_layer = top
panel_monitor = all
autohide = 0

#-------------------------------------
# Background 1
rounded = 0
border_width = 0
background_color = #1e1e2e 95
border_color = #000000 0

# Background 2
rounded = 4
border_width = 0
background_color = #313244 100
border_color = #000000 0

#-------------------------------------
# Button 1 (Pulsante Menu Start)
button = new
button_icon = /usr/share/icons/Papirus/32x32/places/start-here.svg
button_text = Menu
button_tooltip = Avvia applicazioni
button_font = Sans Bold 10
button_font_color = #cdd6f4 100
button_padding = 6 4
button_background_id = 2
button_lclick_command = jgmenu_run
button_rclick_command = tint2conf

#-------------------------------------
# Taskbar / Finestre aperte
taskbar_mode = single_desktop
taskbar_padding = 4 2 4
taskbar_background_id = 0
taskbar_active_background_id = 2
task_icon = 1
task_text = 1
task_maximum_size = 180 32
task_padding = 6 4 6
task_font = Sans 9
task_font_color = #bac2de 100
task_active_font_color = #ffffff 100

#-------------------------------------
# System Tray
systray_padding = 4 2 4
systray_background_id = 0
systray_icon_size = 20

#-------------------------------------
# Clock
time1_format = %H:%M
time2_format = %d/%m/%Y
time1_font = Sans Bold 10
time2_font = Sans 8
clock_font_color = #cdd6f4 100
clock_padding = 8 2
clock_background_id = 0
EOF

echo "=== Installazione completata! Riavvia con: sudo reboot ==="
