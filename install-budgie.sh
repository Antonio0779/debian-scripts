#!/bin/bash

# Script di installazione Budgie Desktop per Debian 13 Stable

set -e  # Interrompe lo script in caso di errori

# Verifica privilegi di root
if [[ $EUID -ne 0 ]]; then
   echo "Errore: devi eseguire lo script con sudo o come root." 
   exit 1
fi

echo "--- Inizio installazione Budgie Desktop (Debian 13 Stable) ---"

# 1. Aggiornamento dei repository
echo "Aggiornamento indici pacchetti..."
sudo apt update

# 2. Installazione Ambiente Desktop Core
# Include automaticamente LightDM e il tema icone Papirus 
echo "Installazione ambiente desktop principale..."
sudo apt install -y budgie-desktop-environment 

# 3. Installazione Applet del Pannello 
echo "Installazione applet selezionate..."
sudo apt install -y \
    budgie-indicator-applet \
    budgie-app-launcher-applet \
    budgie-brightness-controller-applet \
    budgie-hotcorners-applet \
    budgie-network-manager-applet 

# 4. Installazione Window Shuffler e Utility GNOME 
echo "Installazione componenti di controllo e gestione finestre..."
sudo apt install -y \
    budgie-window-shuffler \
    gnome-menus \
    gnome-control-center

# 5. Pulizia e Finalizzazione
echo "Pulizia pacchetti non necessari..."
sudo apt autoremove -y

echo "--- Installazione Completata con successo! ---"
echo "Consiglio: Riavvia il sistema per caricare correttamente LightDM e le nuove applet."