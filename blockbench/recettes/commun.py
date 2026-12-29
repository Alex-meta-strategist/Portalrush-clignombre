"""Ce que les habitants de Clignombre ont en commun : la pierre des Graveurs, la soie, la chitine violette, et une ossature d'araignée."""
import math
import os
import sys
from pathlib import Path

ICI = Path(__file__).resolve().parent
sys.path.insert(0, os.environ.get("PORTALRUSH_OUTILS", str(ICI.parents[2] / "outils_ile")))
from dessiner_monstres import Monstre, arret, dessin, doux, elan, sin                                 # noqa: F401

SORTIE = ICI.parent / "monstres"


def habitant(nom, graine):
    SORTIE.mkdir(parents=True, exist_ok=True)
    M = Monstre(nom, graine)
    M.matiere("pierre", [(74, 82, 78), (92, 101, 96), (112, 121, 115), (134, 143, 135), (156, 163, 154)], "roche")
    M.matiere("pierre_sombre", [(44, 50, 50), (56, 63, 62), (70, 77, 75), (86, 93, 90)], "roche")
    M.matiere("mousse_v", [(52, 62, 42), (66, 78, 52), (84, 97, 64), (104, 116, 80)], "mousse")
    M.matiere("creux", [(6, 5, 10), (11, 9, 17), (18, 14, 26)], "uni")
    M.matiere("chitine", [(40, 30, 58), (56, 42, 82), (76, 58, 108), (100, 78, 138)], "cuir")
    M.matiere("chitine_claire", [(88, 66, 124), (116, 90, 158), (146, 118, 190), (178, 150, 216)], "cuir")
    M.matiere("poils", [(46, 38, 60), (66, 56, 84), (90, 78, 110), (118, 104, 140)], "poil")
    M.matiere("soie", [(168, 170, 178), (192, 194, 200), (214, 216, 220), (236, 238, 240)], "tissu")
    M.matiere("os_pale", [(150, 140, 128), (182, 172, 156), (210, 202, 186), (232, 226, 212)], "os")
    M.matiere("violet", [(110, 30, 190), (158, 62, 236), (198, 116, 255), (232, 186, 255)], "lueur")
    M.matiere("venin", [(96, 150, 30), (140, 200, 48), (190, 236, 84), (232, 255, 160)], "lueur")
    M.matiere("amethyste", [(92, 58, 160), (126, 84, 198), (162, 120, 226), (206, 172, 248)], "lueur")
    return M


def araignee(M, h, hanche, femur, tibia, epais, fans=(58, 22, -14, -50), monte=34, articulees=(0, 1, 2, 3), matiere="chitine", bout="chitine_claire", rayon=None):
    """root > body (thorax) > neck > head ; body > abdomen ; huit pattes.  h : hauteur du corps. hanche : écart. fans : ouverture de chaque patte.

    Une patte articulée a deux morceaux (femur_i, tibia_i) ; les autres sont d'un seul tenant, pour alléger le jeu.
    """
    M.genre, M.baisse, M.taille, M.garde = "quadrupede", 0, h / 16, {}
    M.os("root", (0, 0, 0))
    M.os("body", (0, h, 0), "root")
    a, L1 = math.radians(monte), femur
    haut_genou = h + L1 * math.sin(a)
    b = math.asin(min(.98, haut_genou / tibia))                                 # le tibia touche le sol
    M.pattes = []
    for i, fan in enumerate(fans):
        z = -hanche * .9 + i * hanche * .55
        for c, suf in ((1, "_right"), (-1, "_left")):
            n, t = f"femur_{i}{suf}", f"tibia_{i}{suf}"
            x = hanche * c
            M.os(n, (x, h, z), "body", rot=(0, fan * c, 0))
            M.cube(n, n, (x if c > 0 else x - L1, h - epais / 2, z - epais / 2), (L1, epais, epais), matiere, tourne=(0, 0, monte * c), pivot=(x, h, z), dessous=(bout, 1))
            gx, gy = x + c * L1 * math.cos(a), haut_genou
            hote = n
            if i in articulees:
                M.os(t, (gx, gy, z), n)
                hote = t
            fin, k = max(1, epais - 1), 1 if epais > 2 else 0
            T1 = round(tibia * .62)
            M.cube(hote, t, (gx if c > 0 else gx - T1, gy - epais / 2, z - epais / 2), (T1, epais, epais), matiere, tourne=(0, 0, -math.degrees(b) * c), pivot=(gx, gy, z), gonfle=.05)
            T2 = tibia - T1
            u = c * T1
            M.cube(hote, t + "_bout", (gx + u if c > 0 else gx + u - T2, gy - fin / 2, z - fin / 2), (T2, fin, fin), bout, tourne=(0, 0, -math.degrees(b) * c), pivot=(gx, gy, z), gonfle=-.05 if k else 0)
            M.cube(n, t + "_genou", (gx - epais / 2 - .5, gy - epais / 2 - .5, z - epais / 2 - .5), (epais + 1, epais + 1, epais + 1), bout, tourne=(0, 0, 20 * c)) if epais > 2 else None
            M.pattes.append((i, suf, c, n, t if i in articulees else None))


def bouge(M, i, suf, avance=0, leve=0, plie=0, q=None):
    """Une patte : avance (degrés vers l'avant), leve (vers le haut), plie (replie le tibia vers le corps)."""
    q = {} if q is None else q
    for j, s, c, f, t in M.pattes:
        if j == i and s == suf:
            q[f] = (0, -avance * c, leve * c)
            if t:
                q[t] = (0, 0, -plie * c)
            elif plie:
                q[f] = (0, -avance * c, (leve - plie * .4) * c)
    return q


def toutes(M, f, q=None):
    """f(i, c) -> (avance, leve, plie)"""
    q = {} if q is None else q
    for i, s, c, *_ in M.pattes:
        bouge(M, i, s, *f(i, c), q=q)
    return q


def animer_araignee(M, h, vif=1., pas=17, course=True):
    """idle, walk, run, death : deux groupes de quatre pattes qui alternent."""
    ph = lambda i, c: .5 * ((i + (c > 0)) % 2) + .045 * i
    d = round(3.2 / vif / .1) * .1
    M.animation("idle", d, lambda t: toutes(M, lambda i, c: (1.5 * sin(t / d + ph(i, c)), 1.5 * sin(2 * t / d + .2 * i), 1.5 * sin(2 * t / d)), {
        "body@": (0, -.05 * h * (1 + sin(2 * t / d)), 0), "abdomen": (3 * sin(2 * t / d + .2), 2 * sin(t / d), 0), "neck": (2 * sin(2 * t / d + .3), 4 * sin(t / d), 0)}), boucle=True)

    def allure(D, a, haut):
        def f(t):
            def patte(i, c):
                p = (t / D + ph(i, c)) % 1
                if p < .6:
                    return a * (1 - 2 * p / .6), 0, 0
                u = (p - .6) / .4
                return a * (2 * doux(u) - 1), haut * math.sin(math.pi * u), haut * .8 * math.sin(math.pi * u)
            return toutes(M, patte, {"body@": (0, .06 * h * sin(2 * t / D), 0), "body": (2 * sin(2 * t / D), 2.5 * sin(t / D), 2 * sin(t / D + .25)), "abdomen": (4 * sin(2 * t / D + .3), -4 * sin(t / D), 0), "neck": (2 * sin(2 * t / D + .4), 0, 0)})
        return f
    D = round(.8 / vif / .05) * .05
    M.animation("walk", D, allure(D, pas, 18), boucle=True)
    if course:
        D = round(.5 / vif / .05) * .05
        M.animation("run", D, allure(D, pas * 1.35, 24), boucle=True)
    # mort : elle se cabre, puis les pattes se referment
    M.par_cles("death", 1.8, [(0, {}), (.25, toutes(M, lambda i, c: (8 if i < 2 else -8, 22, -14), {"body@": (0, .35 * h, 0), "body": (-16, 0, 6), "abdomen": (14, 0, 0)}), arret),
                              (.75, toutes(M, lambda i, c: (0, 26, 20), {"body@": (0, -.55 * h, 0), "body": (8, 10, -10), "abdomen": (-10, 0, 0)}), elan),
                              (1.35, toutes(M, lambda i, c: (-fan_retour(i), 40, 78), {"body@": (0, -.62 * h, 0), "body": (4, 14, -14), "abdomen": (-16, 0, 0), "neck": (20, 0, 0)})),
                              (1.8, toutes(M, lambda i, c: (-fan_retour(i), 42, 92), {"body@": (0, -.64 * h, 0), "body": (4, 14, -14), "abdomen": (-18, 0, 0), "neck": (24, 0, 0)}), arret)], tenir=True)


fan_retour = lambda i: (18, 6, -4, -16)[i]
