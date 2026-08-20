# Tablette Huion — mapping du stylet multi-écran

## But

Sur un bureau X11 multi-écran, le stylet peut piloter toute la surface du bureau au lieu
de la dalle Huion. La commande suivante restreint son curseur à `HDMI-0` :

```bash
xinput map-to-output "$(xinput list --name-only | grep -i huion | grep -F '(0)' | head -1)" HDMI-0
```

Le filtre `(0)` accepte les deux noms observés, notamment `... Pen (0)` et
`... Pen Pen (0)`. `xinput` est utilisé parce que cette installation n'expose pas
nécessairement la tablette à `xsetwacom`.

## Automatisation retenue

L'autostart XFCE lance `~/.local/bin/huion-map.sh`. Toutes les deux secondes, pendant au
plus 120 secondes, le script vérifie que :

1. le premier périphérique Huion contenant `(0)` existe ;
2. la sortie configurée est connectée ;
3. `xinput map-to-output` réussit.

Dès que le mapping est exécuté, le script quitte. Il n'y a donc aucun polling permanent.
La sortie et la durée sont configurables dans `settings.env`.

## Pourquoi il n'y a pas de règle Xorg statique

Une ancienne version utilisait `TransformationMatrix` dans
`/etc/X11/xorg.conf.d/`. Les coefficients dépendaient directement de la résolution et de
la position de chaque écran. Après un changement de disposition, cette matrice restait
non-identité mais devenait fausse. L'ancien watcher la considérait alors à tort comme déjà
correcte et tournait continuellement sans réparer le mapping.

`xinput map-to-output` calcule la matrice depuis la disposition `xrandr` courante. Le dépôt
n'installe donc plus de configuration dans `/etc`.

## Limites

- Cette solution concerne X11 (`xinput`), pas une session Wayland.
- Le script quitte après le délai configuré. Pour un branchement effectué beaucoup plus
  tard, relancer le script ou utiliser la commande de secours.
- Le mapping concerne uniquement le curseur du périphérique Huion `(0)`, pas la pression,
  les boutons, l'orientation ou la disposition des écrans.

## Dépannage

```bash
xinput list --name-only | grep -i huion
xrandr --listmonitors
~/.local/bin/huion-map.sh
xinput list-props "$(xinput list --name-only | grep -i huion | grep -F '(0)' | head -1)" \
  | grep 'Coordinate Transformation Matrix'
```

Si l'écran cible n'est plus `HDMI-0`, réinstaller avec son nom actuel :

```bash
./install.sh --output=DP-2 --start
```
