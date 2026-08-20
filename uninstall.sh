#!/usr/bin/env bash
# Retire le mapping stylet Huion et son autostart.
set -euo pipefail
# Arrête aussi une éventuelle ancienne version résidente.
echo "Arrêt d'une éventuelle ancienne version et suppression des fichiers…"
pkill -f "[h]uion-map.sh" 2>/dev/null || true
rm -fv "$HOME/.local/bin/huion-map.sh" \
       "$HOME/.config/autostart/huion-map.desktop"
echo "Terminé."
