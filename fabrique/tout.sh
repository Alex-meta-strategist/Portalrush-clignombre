#!/bin/sh
# Refait toute l'île. OUTILS : scripts du skill ; SOCLE : dépôt Portalrush. « tout.sh sans-monde » garde le terrain tel quel.
set -e
cd "$(dirname "$0")/.."; OUTILS=${OUTILS:-../outils_ile}; SOCLE=${SOCLE:-../Portalrush}
[ "$1" = sans-monde ] || python3 terrain/fabriquer_ile.py
python3 terrain/placer.py; python3 $OUTILS/nouvelle_ile.py . --depart >/dev/null; python3 blockbench/recettes/armes.py; python3 fabrique/butin.py; python3 fabrique/monstres.py; python3 fabrique/enigme.py
python3 $OUTILS/fabriquer_monstres.py . | tail -1; python3 $OUTILS/fabriquer_armes.py . | tail -1; python3 fabrique/butin.py
python3 fabrique/maquette.py; python3 $SOCLE/outils/generer_ile.py . | tail -1; python3 $SOCLE/outils/verifier.py $SOCLE . | tail -20
