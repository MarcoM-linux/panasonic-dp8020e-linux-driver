#!/usr/bin/env bash
set -e

echo "=========================================================="
echo "  Installazione Driver Nativo Linux - Panasonic DP-8020E"
echo "=========================================================="
echo ""

echo "[1/3] Installazione dipendenze (jbigkit-bin, poppler-utils, python3-pil)..."
sudo apt update
sudo apt install -y jbigkit-bin poppler-utils python3-pil

echo ""
echo "[2/3] Copia del filtro CUPS e del file PPD..."
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sudo install -m 755 "$DIR/panasonic-dp8020" /usr/lib/cups/filter/panasonic-dp8020
sudo install -m 644 "$DIR/panasonic-dp8020.ppd" /usr/share/ppd/panasonic-dp8020.ppd

echo ""
echo "[3/3] Configurazione indirizzo stampante..."
read -rp "Inserisci l'indirizzo IP della Panasonic DP-8020E [Invio per 192.168.0.139]: " PRINTER_IP
PRINTER_IP=${PRINTER_IP:-192.168.0.139}

sudo lpadmin -p Panasonic-DP8020E -E -v "lpd://${PRINTER_IP}/lp" -P /usr/share/ppd/panasonic-dp8020.ppd
sudo lpoptions -d Panasonic-DP8020E

echo ""
echo "Installazione completata! La stampante 'Panasonic-DP8020E' (IP: ${PRINTER_IP}) e' pronta."
