# debian-scripts
# Debian 13 Desktop Installers (Full Auto)

Script di installazione automatica per gli ambienti desktop Budgie e Trinity su **Debian 13 (Trixie)**.

## Cosa fanno questi script?
* Verificano i privilegi di amministratore.
* Controllano la presenza di aggiornamenti nei repository.
* Installano automaticamente tutti i pacchetti necessari e le dipendenze.

## Script inclusi
* `install-budgie.sh` – Automazione completa per Budgie.
* `install-trinity.sh` – Automazione completa per Trinity (TDE).

## Utilizzo rapido
1. `chmod +x *.sh` (Rende i file eseguibili)
2. `./install-budgie.sh` (Avvia l'installazione automatica)

---
*Nota: Gli script gestiscono l'intero processo di installazione dei pacchetti tramite APT.*

## Sicurezza e Repository
* **Trinity Script:** Lo script configura automaticamente il repository ufficiale TDE e importa la chiave GPG necessaria per verificare l'autenticità dei pacchetti.
* **Solo APT:** Non vengono scaricati pacchetti binari esterni; tutto viene gestito tramite i gestori ufficiali per garantire la massima stabilità su Debian 13.
