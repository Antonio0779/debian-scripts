#!/bin/bash

# Script di installazione Trinity Desktop per Debian 13 Stable

set -e  # Interrompe lo script in caso di errori

# Verifica privilegi di root
if [[ $EUID -ne 0 ]]; then
   echo "Errore: devi eseguire lo script con sudo o come root." 
   exit 1
fi

echo "--- Installazione Trinity Desktop (TDE) su Debian 13 (Trixie) ---"

# 1. Download e installazione del pacchetto keyring (formato .deb)
wget http://mirror.ppa.trinitydesktop.org/trinity/deb/trinity-keyring.deb
dpkg -i trinity-keyring.deb
rm trinity-keyring.deb

# 2. Configurazione dei repository ufficiali
cat <<EOF > /etc/apt/sources.list.d/trinity.list
deb http://mirror.ppa.trinitydesktop.org/trinity/deb/trinity-r14.1.x trixie main deps
deb-src http://mirror.ppa.trinitydesktop.org/trinity/deb/trinity-r14.1.x trixie main deps
EOF

# 3. Aggiornamento degli indici ed esecuzione installazione
apt update
apt install -y tdebase-trinity tde-i18n-it-trinity

echo "--------------------------------------------------------"
echo "Installazione completata."
echo "Trinity e la lingua italiana sono stati installati."
echo "--------------------------------------------------------"