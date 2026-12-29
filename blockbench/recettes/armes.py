"""Les cinq armes de Clignombre.   python armes.py   puis   fabriquer_armes.py"""
import os
import sys
from pathlib import Path

ICI = Path(__file__).resolve().parent
sys.path.insert(0, os.environ.get("PORTALRUSH_OUTILS", str(ICI.parents[2] / "outils_ile")))
import dessiner_armes as D                                                      # noqa: E402
from dessiner_armes import Arme, motif                                          # noqa: E402

ARMES = ICI.parent / "armes"
ARMES.mkdir(parents=True, exist_ok=True)
D.MATIERES.update({k: D.T(*v) for k, v in {
    "chitine": ((18, 15, 26), (30, 25, 42), (46, 38, 62), (66, 56, 86), (92, 80, 116)), "violet": ((88, 40, 150), (124, 66, 196), (166, 106, 232), (206, 160, 252), (238, 212, 255)),
    "soie": ((168, 164, 178), (196, 192, 204), (218, 215, 224), (236, 234, 240), (250, 249, 252)), "ardoise": ((44, 45, 54), (62, 63, 73), (82, 83, 93), (104, 106, 114), (128, 130, 138)),
    "vieux_bois": ((50, 36, 30), (68, 50, 40), (88, 66, 52), (110, 84, 66)), "acier": ((74, 78, 90), (104, 108, 122), (140, 145, 158), (180, 185, 196), (222, 226, 232))}.items()})
brille = dict(lumiere=15)

# ---- Crochet de Filoche : un croc emmanché, encore gluant
A = Arme("crochet", graine=3)
A.centre("pommeau", 8, -8, -5.8, 2.6, 2.6, "chitine")
A.centre("poignee", 8, -5.8, 3, 1.9, 1.9, "soie")
A.cube("garde", (4.6, 3, 6.2), (11.4, 4.8, 9.8), "chitine", sens="x")
p = A.segment("base", (8, 4.6), 0, 7, 2.8, 1.8, "chitine")
p = A.segment("milieu", p, 22.5, 7, 2.2, 1.5, "chitine")
p = A.segment("courbe", p, 45, 6, 1.6, 1.2, "chitine")
A.segment("pointe", p, 67.5, 4, .9, .9, "violet", **brille)
A.enregistrer(ARMES / "crochet.bbmodel", poignee=-1, echelle=.6, angle=-10)

# ---- Patte de Crachesoie : la bête en a sept autres
A = Arme("patte_crachesoie", graine=5)
A.centre("talon", 8, -15, -11, 2.6, 2.4, "chitine")
A.centre("hampe", 8, -11, 8, 2, 2, "chitine")
A.centre("prise", 8, -5, 3, 2.5, 2.5, "soie")
A.centre("genou", 8, 7.4, 11, 3.6, 3.4, "chitine", motif=[motif(["", ".4", ""], "violet")])
A.centre("tibia", 8, 11, 22, 1.9, 1.7, "chitine")
for i, y in enumerate((12.4, 15.2, 18)):
    A.segment(f"poil_{i}", (8, y), 45, 3.2, .7, .7, "chitine")
    A.segment(f"poil_b_{i}", (8, y + 1.2), -45, 3.2, .7, .7, "chitine")
A.centre("griffe", 8, 22, 28, 1.2, 1, "violet", **brille)
A.enregistrer(ARMES / "patte_crachesoie.bbmodel", poignee=0, echelle=.5, angle=-12)

# ---- Poing de Guettepierre : il ne se cache plus les yeux
A = Arme("masse", graine=7)
A.centre("manche", 8, -13, 13, 2.4, 2.4, "vieux_bois")
A.centre("prise", 8, -6, 2, 2.9, 2.9, "cuir")
A.centre("poignet", 8, 11, 14.6, 5, 5, "ardoise")
A.centre("paume", 8, 14.4, 21.6, 8.4, 7, "ardoise", motif=[motif(["", "", "..0", "...0.0", "....0"], "ardoise")])
for i, z in enumerate((5, 7, 9, 11)):
    A.cube(f"doigt_{i}", (1.8, 15 + .3 * (i % 2), z - .9), (4.4, 21, z + .9), "ardoise")
A.cube("pouce", (6, 13.6, 3.2), (9.4, 18.6, 5), "ardoise")
A.cube("fissure", (11.9, 15.4, 7.5), (12.4, 20.4, 8.5), "violet", **brille)
A.enregistrer(ARMES / "masse.bbmodel", poignee=0, echelle=.48, angle=-12)

# ---- Burin d'Oriel : une pioche d'atelier, usée du bon côté
A = Arme("burin", graine=9)
A.centre("bout", 8, -13, -11, 2.8, 2.8, "or")
A.centre("manche", 8, -11, 16, 2, 2, "vieux_bois")
A.centre("ruban", 8, -5, 1, 2.5, 2.5, "soie")
A.centre("tete", 8, 14.6, 18.6, 4.4, 3.6, "acier")
A.cube("rivet", (7, 15.6, 5.8), (9, 17.6, 10.2), "violet", tourne=("z", 45), **brille)
for s, n in ((-1, "a"), (1, "b")):
    p = A.segment(f"bras_{n}", (8 + 1.6 * s, 16.8), 90 * -s, 5.4, 2.6, 2.4, "acier")
    p = A.segment(f"courbe_{n}", (8 + 6.4 * s, 16.8), 112.5 * -s, 4.6, 2, 1.8, "acier")
A.enregistrer(ARMES / "burin.bbmodel", poignee=0, echelle=.52, angle=-12)

# ---- Dard d'Arachnoire
A = Arme("dard", graine=11)
A.centre("pommeau", 8, -12, -9, 3.6, 3.6, "violet", **brille)
A.centre("poignee", 8, -9, 2, 2.3, 2.3, "soie")
for s, n in ((-1, "a"), (1, "b")):
    for k, (a, y) in enumerate(((112.5, 3), (67.5, 4), (45, 5.4))):              # des pattes en guise de garde
        A.segment(f"patte_{n}{k}", (8 + 1.4 * s, y), a * -s, 5.4 - .6 * k, 1.1, 1.1, "chitine")
A.centre("corps", 8, 2, 7.4, 5, 4.4, "chitine")
A.cube("oeil_a", (5.9, 4, 5.4), (7.3, 5.4, 10.6), "violet", **brille)
A.cube("oeil_b", (8.7, 4, 5.4), (10.1, 5.4, 10.6), "violet", **brille)
A.centre("lame", 8, 7.4, 22, 3.4, 1.4, "chitine", motif=[motif([".1", ".2", ".1", ".3", ".2", ".1", ".2", ".3", ".1", ".2", ".1"], "violet")])
A.centre("lame_haut", 8, 22, 27, 2.2, 1.1, "chitine")
A.centre("pointe", 8, 27, 31, 1, .8, "violet", **brille)
A.enregistrer(ARMES / "dard.bbmodel", poignee=-1, echelle=.52, angle=-12)
