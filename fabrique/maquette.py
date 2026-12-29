"""La maquette du portail : le tunnel coupé dans sa longueur, vu de côté. À gauche l'entrée, à droite l'antre.

Chaque tranche suit le milieu du chemin : les virages sont dépliés, tout tient dans une seule coupe. La chambre d'Oriel n'y est pas : c'est un secret.
Écrit resourcepacks/clignombre-textures/assets/clignombre/maquette.json, que maquettes.py (serveur) prend à la place du terrain réduit.
"""
import json, sys
from pathlib import Path
import numpy as np
ICI = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ICI / "terrain"))
import fabriquer_ile as I
Z = np.load(ICI.parent / "terrain-clignombre.npz"); vide, haut, C = Z["vide"], Z["haut"], I.C
PZ, PY = 5.4, 2.7                     # blocs par petit cube, en long et en haut (étiré en hauteur, pour lire la descente)
Y0 = 28
PROF = 9                              # épaisseur : la coupe est devant (z grand)
# le chemin déplié : un point tous les PZ blocs, de la corniche au fond de l'antre
P = [(0, 147, I.HAUT)] + I.CHEMIN
cumul = np.concatenate([[0], np.cumsum([np.hypot(b[0] - a[0], b[1] - a[1]) for a, b in zip(P, P[1:])])])
n_l, n_h = int(cumul[-1] // PZ) + 3, 42
def point(s):
    return [np.interp(s, cumul, [p[k] for p in P]) for k in (0, 1, 2)]
def long(x, z):                       # la tranche la plus proche d'un point du monde
    return min(range(n_l), key=lambda a: np.hypot(point((a + .5) * PZ)[0] - x, point((a + .5) * PZ)[1] - z))
cubes = {}
def met(x, y, z, c): cubes[x, y, z] = c
creux, sols, reliefs = np.zeros((n_l, n_h), bool), {}, []
for a in range(n_l):
    x, z, s = point((a + .5) * PZ)
    if (a + .5) * PZ < cumul[-1]:
        xi, zi = round(x) + C, round(z) + C
        t = vide[:, zi - 2:zi + 3, xi - 2:xi + 3].mean((1, 2)) > .45
        ys = np.nonzero(t)[0]; ys = ys[(ys > s - 5) & (ys < s + 32)]
        if len(ys):
            b0 = round((s + 1 - Y0) / PY); b1 = max(b0 + 3, round((ys.max() + 1 - Y0) / PY))
            creux[a, b0:b1] = True; sols[a] = b0
    reliefs.append(float(haut[round(z) + C, round(x) + C]) or I.HAUT)
import scipy.ndimage as ni
reliefs = ni.gaussian_filter1d(np.array(reliefs), 3)
debut = min(sols)
for a in range(n_l):
    h = round((I.HAUT + 1 - Y0) / PY) if a < debut else min(n_h, round((min(reliefs[a], Y0 + 96) - Y0) / PY))
    if a >= debut and creux[max(0, a - 1):a + 2].any(): h = max(h, int(np.nonzero(creux[max(0, a - 1):a + 2].any(0))[0][-1]) + 5)
    pres = [sols[k] for k in sols if abs(k - a) <= 5]
    for b in range(max(0, min(pres or [sols[debut]]) - 4), h):
        for d in range(PROF):
            if creux[a, b] and d > 1: continue
            c = "sable" if creux[a, b] else ("herbe" if b >= h - 1 else "terre" if b >= h - 2 else "pierre" if (b + round(1.6 * np.sin(a / 9))) % 9 < 2 else "roche")
            met(a, b, d, c)
# un sol clair partout où l'on marche, des lampes au plafond
for a, b in sols.items():
    for d in range(PROF): met(a, b - 1, d, "taille")
    if a % 5 == 2: met(a, int(np.nonzero(creux[a])[0][-1]), 2, "lueur")
def objet(lieu, formes, d=5):
    a = long(*lieu); b = sols.get(a, sols[min(sols, key=lambda k: abs(k - a))])
    for x, y, p, c in formes: met(a + x, b + y, d + p, c)
statue = [(x, y, p, "sombre" if y == 0 else "roche") for x in (0, 1) for y in (0, 1, 2) for p in (0, 1)] + [(x, 3, p, "neige") for x in (0, 1) for p in (0, 1)] + [(-1, 2, 0, "roche"), (-1, 3, 0, "roche")]
for lieu in ((0, 82), (-36, 56), (-30, 30), (-30, 10), (22, -6), (-84, -46), (-98, -48), (-110, -76), (-104, -108)): objet(lieu, statue)
araignee = lambda c, o: [(0, 1, 0, c), (1, 1, 0, c), (-1, 1, 0, o), (-2, 0, 0, c), (2, 0, 0, c), (0, 0, 1, c), (0, 0, -1, c)]
for lieu in ((8, 2), (12, -42), (-24, -56), (-60, -57), (-68, -130), (-20, -116), (38, -84)): objet(lieu, araignee("violet", "rouge"))
# l'Arachnoire : grosse, au milieu de son antre, les huit pattes écartées
B = [(x, y, p, "noir") for x in range(-1, 4) for y in (3, 4, 5) for p in (-1, 0, 1)] + [(x, 6, 0, "violet") for x in (0, 1, 2)] + [(x, y, p, "violet") for x in (-3, -2) for y in (3, 4) for p in (-1, 0, 1)] + [(-4, 4, -1, "magenta"), (-4, 4, 1, "magenta"), (-4, 3, 0, "quartz")]
for x, s in ((-2, -1), (0, -1), (2, 1), (3, 1)):
    for p in (-2, 2): B += [(x + s, 5, p, "violet"), (x + 2 * s, 5, p, "violet"), (x + 3 * s, 4, p, "violet"), (x + 3 * s, 3, p, "violet"), (x + 4 * s, 2, p, "violet"), (x + 4 * s, 1, p, "violet"), (x + 4 * s, 0, p, "violet")]
A = I.ANTRE; objet((A[0] - 5, A[1]), B)
for lieu in ((-20, -54), (-30, -62), (32, -86), (42, -88), (84, -106), (118, -106)):     # cocons pendus
    a = long(*lieu); t = int(np.nonzero(creux[a])[0][-1])
    for k in range(3): met(a, t - k, 4, "neige")
for lieu, g in (((-40, -124), 4), ((-32, -121), 3), ((-10, -111), 4), ((78, -106), 2), ((122, -106), 2)):
    objet(lieu, [(x, y, 0, "cristal") for y in range(g) for x in ((0, 1) if y < g / 2 else (0,))], 3)
a0, a1 = long(-105, -102), long(-93, -118)                               # le gouffre : un fossé plein d'eau, sous le pont
for a in range(a0, a1 + 1):
    b = sols[a]
    if a not in (a0 + (a1 - a0) // 2, a0 + (a1 - a0) // 2 + 1):
        for d in range(2, PROF): cubes.pop((a, b - 2, d), None); met(a, b - 3, d, "eau")
        for d in range(2): met(a, b - 2, d, "sable")
objet((A[0] + 25, A[1]), [(0, 0, 0, "jaune")], 5)                       # le trésor
a = long(145, A[1]); [met(k, sols[k] + y, d, "lueur") for k in (a, a + 1) if k in sols for y in range(3) for d in range(2, PROF - 1)]   # le jour, au bout
a = min(sols); b = sols[a]                                              # la grande porte, à l'entrée
for y in range(0, 5): met(a, b + y, 2, "noir"); met(a, b + y, 8, "noir")
R = [[x, y, z, c] for (x, y, z), c in sorted(cubes.items())]
f = ICI / "resourcepacks/clignombre-textures/assets/clignombre/maquette.json"
f.write_text(json.dumps({"coupe": True, "cubes": R}, separators=(",", ":")), "utf8"); print("maquette :", n_l, "x", n_h, len(R), "cubes")
