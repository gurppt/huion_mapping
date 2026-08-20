# Mapping stylet Huion multi-écran

Restreint le curseur du stylet d'une tablette-écran **Huion** à sa propre sortie vidéo
sur un bureau **X11** multi-écran. Le script cible uniquement le premier périphérique
Huion dont le nom contient `(0)`, exécute `xinput map-to-output`, puis quitte.

Il n'installe ni watcher résident, ni règle Xorg à matrice fixe. Une matrice Xorg devient
fausse dès que la disposition ou la résolution des écrans change.

## Réinstallation

Prérequis (Debian/Ubuntu) :

```bash
sudo apt install xinput x11-xserver-utils
```

Installation pour une tablette branchée sur `HDMI-0` :

```bash
git clone https://github.com/gurppt/huion_mapping.git ~/softs/huion_mapping
cd ~/softs/huion_mapping
./install.sh --output=HDMI-0 --start
```

- `--output=NAME` choisit la sortie cible ; voir `xrandr --listmonitors`.
- `--start` teste immédiatement, en plus d'activer le prochain login XFCE.
- Au login, le script attend au maximum 120 secondes, applique le mapping une fois,
  puis s'arrête. La durée se règle avec `MAPPING_TIMEOUT_SECONDS` dans `settings.env`.

Désinstallation :

```bash
./uninstall.sh
```

## Commande manuelle de secours

Pour la configuration historique Huion sur `HDMI-0` :

```bash
xinput map-to-output "$(xinput list --name-only | grep -i huion | grep -F '(0)' | head -1)" HDMI-0
```

## Fichiers installés

| Source | Destination / rôle |
|---|---|
| `huion-map.sh.in` | `~/.local/bin/huion-map.sh` — attente bornée et mapping unique |
| `huion-map.desktop.in` | `~/.config/autostart/huion-map.desktop` — lancement au login |
| `settings.env` | sortie cible et durée maximale d'attente |
| `docs/tablette-huion.md` | fonctionnement et dépannage |

La gestion de la **pression** et du mode propriétaire Huion est distincte ; elle se trouve
dans [`flashcs6linux_deploy`](https://github.com/gurppt/flashcs6linux_deploy).
