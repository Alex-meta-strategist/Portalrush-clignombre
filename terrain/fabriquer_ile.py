"""Fabrique le terrain de Clignombre : une montagne noire, et dedans un long tunnel qui descend chez l'araignée.

    python fabriquer_ile.py [--graine 7] [--sans-monde]

Écrit ../monde (jamais par-dessus un monde existant) et terrain-clignombre.npz à côté du dépôt.
Repère : x vers l'est, z vers le sud. On arrive au sud, sur une corniche ; l'antre est au nord, tout en bas.
"""
import argparse
import json

import numpy as np
from scipy import ndimage as ni

from chantier import C, ICI, N, NY, Chantier, bruit, le_long, pas

DEPART = (0, 134)
HAUT = 110                                                    # niveau de la corniche (dernier bloc plein)
# les salles : x, z, sol, rayon, hauteur
VESTIBULE = (0, 88, 110, 12, 13)
PILIERS = (-30, 20, 98, 21, 17)
CARREFOUR = (24, -10, 91, 11, 12)
SECRETE = (55, -10, 90, 9, 9)
COCONS = (-24, -58, 76, 16, 16)
GARDIENS = (-92, -44, 72, 19, 17)
GOUFFRE = (-104, -114, 62, 21, 20)
CRISTAUX = (-28, -120, 56, 19, 18)
RESERVE = (38, -84, 50, 15, 14)
ANTRE = (100, -106, 44, 27, 30)
SALLES = dict(vestibule=VESTIBULE, piliers=PILIERS, carrefour=CARREFOUR, cocons=COCONS, gardiens=GARDIENS, gouffre=GOUFFRE, cristaux=CRISTAUX, reserve=RESERVE, antre=ANTRE)
PROFONDEURS = (.03, .32, .55, .66, .45, .6, .78, .88, 1.)
# les galeries : (x, z, sol), demi-largeur, hauteur, début et fin de la « profondeur » (0 en haut, 1 chez l'araignée)
GALERIES = {
    "entree": ([(0, 119, 110), (0, 98, 110)], 5.0, 12, 0, .02),
    "premiere": ([(0, 78, 110), (-10, 68, 108), (-30, 62, 104), (-40, 50, 100), (-36, 38, 98)], 4.6, 9, .05, .25),
    "deuxieme": ([(-12, 12, 98), (0, 6, 96), (12, 0, 92), (18, -4, 91)], 4.4, 9, .4, .5),
    "toiles": ([(24, -20, 91), (22, -34, 87), (8, -44, 82), (-4, -50, 78), (-12, -54, 76)], 4.8, 10, .56, .64),
    "froide": ([(-36, -61, 76), (-58, -58, 74), (-76, -48, 72)], 4.6, 10, .62, .5),
    "gravee": ([(-103, -58, 72), (-112, -74, 68), (-107, -96, 62)], 4.6, 10, .5, .58),
    "humide": ([(-86, -122, 62), (-66, -131, 60), (-44, -125, 56)], 4.8, 10, .6, .72),
    "violette": ([(-13, -112, 56), (6, -100, 53), (26, -90, 50)], 4.6, 10, .76, .86),
    "sortie": ([(122, -106, 44), (147, -106, 44)], 5.2, 11, .97, .99),
    "derniere": ([(50, -89, 50), (62, -101, 47), (76, -106, 44)], 4.6, 11, .88, .96),
}
# le tunnel d'un bout à l'autre : sert à la montagne et à la maquette
CHEMIN = ([(0, 119, 110)] + GALERIES["entree"][0][1:] + [VESTIBULE[:3]] + GALERIES["premiere"][0] + [PILIERS[:3]] + GALERIES["deuxieme"][0] + [CARREFOUR[:3]] + GALERIES["toiles"][0] + [COCONS[:3]]
          + GALERIES["froide"][0] + [GARDIENS[:3]] + GALERIES["gravee"][0] + [GOUFFRE[:3]] + GALERIES["humide"][0] + [CRISTAUX[:3]] + GALERIES["violette"][0] + [RESERVE[:3]] + GALERIES["derniere"][0]
          + [ANTRE[:3], (147, ANTRE[1], ANTRE[2])])
VOILE = 129                                                   # x du voile de soie qui ferme la sortie tant que l'Arachnoire vit (la barrière est juste derrière)
PORTE = (36, -10)                                             # la porte gravée, sur la paroi est du carrefour
DEHORS = ["stone", "andesite", "tuff", "stone", "cobbled_deepslate", "deepslate"]
ROCHE = [["moss_block", "tuff", "tuff", "andesite", "tuff", "deepslate"],                                    # en haut, la mousse de la Vallée
         ["moss_block", "tuff", "deepslate", "tuff", "deepslate", "smooth_basalt"],
         ["amethyst_block", "deepslate", "deepslate", "smooth_basalt", "smooth_basalt", "blackstone"],
         ["amethyst_block", "smooth_basalt", "smooth_basalt", "blackstone", "smooth_basalt", "blackstone"]]    # chez elle, le violet de l'End
SOLS = [["gravel", "tuff", "polished_tuff", "tuff_bricks", "tuff", "andesite"], ["tuff", "gravel", "tuff_bricks", "cobbled_deepslate", "polished_tuff", "tuff"],
        ["cobbled_deepslate", "tuff", "gravel", "deepslate", "smooth_basalt", "cobbled_deepslate"], ["smooth_basalt", "cobbled_deepslate", "blackstone", "deepslate", "smooth_basalt", "blackstone"]]
TAILLE = ["tuff_bricks", "polished_tuff", "tuff_bricks", "tuff_bricks", "chiseled_tuff_bricks"]              # ce que les Graveurs ont bâti
SOMBRE = ["polished_blackstone_bricks", "deepslate_tiles", "polished_blackstone_bricks", "cracked_polished_blackstone_bricks"]
SIGNE, TOILE, CIRE = "pearlescent_froglight[axis=y]", "cobweb", "white_wool"
OEUF = "ochre_froglight[axis=y]"
LAMPE = "soul_lantern[hanging=true,waterlogged=false]"
CHAINE = "iron_chain[axis=y,waterlogged=false]"
MURET = "tuff_brick_wall[east=none,north=none,south=none,up=true,waterlogged=false,west=none]"
FEUX = ("soul_campfire[facing=north,lit=true,signal_fire=false,waterlogged=false]",)
SIGNES = {"G": "#.#.#/#.#.#/#.#.#/#.#.#/#.#.#/#####/..#..", "O": "#...#/.#.#./..#../...../..#../.#.#./#...#", "L": "#...#/#...#/##.##/.###./##.##/#...#/#...#",
          "E": "..#../.#.#./#...#/...../#...#/.#.#./..#..", "M": "#####/#..../#.###/#.#.#/#.###/#..../#####", "R": "..#../.#.#./#...#/#.#.#/#...#/#...#/#...#",
          "N": "#####/...../#####/..#../..#../..#../..#..", "C": "#.#.#/..#../..#../..#../..#../..#../#.#.#", "I": "#####/.#.#./.#.#./.#.#./.#.#./.#.#./##.##"}


# ============================================================ la montagne
def montagne(ch, g):
    c = np.arange(N) - C
    Z, X = np.meshgrid(c, c, indexing="ij")
    axe, _, _ = le_long(X, Z, [(0, 146, 0), (0, 96, 0), (-20, 58, 0), (-22, 24, 0), (14, -8, 0), (4, -34, 0), (-12, -60, 0)])
    axe2, H2, _ = le_long(X, Z, [COCONS[:3], GARDIENS[:3], GOUFFRE[:3], CRISTAUX[:3], RESERVE[:3], ANTRE[:3], (128, -106, 44)])
    large = 55 - 33 * pas((Z - 96) / 46) + 7 * bruit((N, N), 60, g + 1, 2) + 3 * bruit((N, N), 20, g + 2, 2)
    d = np.maximum(large - axe, 46 + np.clip(large - 55, -4, 8) - axe2)
    m = (ni.gaussian_filter((d > 0).astype(float), 2) > .5)
    l, _ = ni.label(m)
    m = l == l[C, C]
    m[:4] = m[-4:] = m[:, :4] = m[:, -4:] = False
    d = ni.distance_transform_edt(m)
    crete = 1 - np.abs(bruit((N, N), 42, g + 3, 3))
    fin = bruit((N, N), 13, g + 4, 2)
    s = pas((112 - Z) / 26)                                                     # le relief commence derrière la corniche
    h = HAUT + s * (12 + 40 * (1 - np.exp(-d / 20)) + 15 * crete + 3.5 * fin) - (1 - s) * (.8 * np.clip(6 - d, 0, 6) + .9 * fin * pas((np.abs(X) - 9) / 6))
    h = h + 26 * np.exp(-((np.hypot(X + 4, Z - 58) / 24) ** 2)) * s + 16 * np.exp(-((np.hypot(X - 100, Z + 106) / 30) ** 2))
    front = (np.abs(X) < 30) & (Z > 100) & (Z < 119)                            # la falaise de l'entrée, presque droite
    h = np.where(front, np.maximum(h, HAUT + (119 - Z) * 2.4 + 9 + 4 * fin - .5 * np.abs(X)), h)
    h = np.where((Z >= 119) & (np.abs(X) < 14), np.clip(h, HAUT, HAUT), h)
    haut = np.where(m, np.clip(np.round(h), 60, NY - 40), 0).astype(int)
    fond = np.interp(Z, [-150, -110, -58, -10, 20, 88, 146], [54, 44, 52, 66, 70, 82, 98])
    w = pas((70 - axe2) / 30)
    fond = np.minimum(fond, fond * (1 - w) + (H2 - 14) * w)
    bas = fond - 14 * (1 - np.exp(-d / 14)) * (1 + .3 * bruit((N, N), 30, g + 7, 2)) - 12 * np.clip(crete, 0, 1) * np.clip(d / 26, 0, 1) + 16 * np.exp(-d / 5)
    bas = np.clip(np.round(ni.gaussian_filter(bas, 1)), 6, None).astype(int)
    bas = np.minimum(bas, haut - 5)
    Y = np.arange(NY)[:, None, None]
    plein = (Y <= haut) & (Y >= bas) & m
    y, z, x = np.nonzero(plein)
    ch.V[plein] = ch.melange(y, z - C, x - C, DEHORS, 7, .35)
    pente = ni.maximum_filter(haut, 3) - ni.minimum_filter(haut, 3)
    herbe = m & (pente <= 3)
    q = bruit((N, N), 15, g + 9, 2) + ch.r.normal(0, .25, (N, N))
    dessus = np.select([q < -.9, q < -.2, q < .8], [ch.b("coarse_dirt"), ch.b("pale_moss_block"), ch.b("grass_block[snowy=false]")], ch.b("gravel"))
    zi, xi = np.nonzero(herbe)
    ch.V[haut[zi, xi], zi, xi] = dessus[zi, xi]
    for k in (1, 2):
        ch.V[haut[zi, xi] - k, zi, xi] = ch.b("dirt")
    return m, haut, d, herbe


# ============================================================ le creux
def creuser(ch, g):
    """Renvoie le vide (booléen), et pour chaque case du vide sa profondeur dans l'histoire (0 à 1) et son sol."""
    vide, prof, sol = np.zeros(ch.V.shape, bool), np.zeros(ch.V.shape, np.float32), np.zeros((N, N), int)
    B = bruit((NY, N, N), 11, g + 20, 2).astype(np.float32) * .16

    def ajoute(S, dedans, p, H):
        nouveau = dedans & ~vide[S]
        vide[S] |= dedans
        prof[S][nouveau] = np.broadcast_to(p, dedans.shape)[nouveau]
        k = dedans.any(0)
        sol[S[1], S[2]][k] = np.broadcast_to(H, k.shape)[k]
    for nom, (P, demi, h, p0, p1) in GALERIES.items():
        X0, X1, Z0, Z1 = min(p[0] for p in P) - 9, max(p[0] for p in P) + 9, min(p[1] for p in P) - 3, max(p[1] for p in P) + 3
        Y0, Y1 = min(p[2] for p in P) - 2, max(p[2] for p in P) + h + 3
        S, y, z, x = ch.zone(X0, X1, Y0, Y1, Z0, Z1)
        D, H, L = le_long(x[0], z[0], P)
        H = np.round(H)
        lisse = nom == "entree"
        q = np.hypot(D[None] / demi, np.clip((y - H - 1 - h * .45) / (h * .55), 0, None)) + (0 if lisse else B[S])
        dedans = (q < 1) & (y > H)
        ajoute(S, dedans, p0 + (p1 - p0) * L / L.max(), H)
    for (nom, (a, b, s, r, h)), p in zip(SALLES.items(), PROFONDEURS):
        S, y, z, x = ch.zone(a - r - 6, a + r + 6, s, s + h + 6, b - r - 6, b + r + 6)
        d = np.hypot(x - a, z - b)
        q = np.sqrt((d / r) ** 2 + np.clip((y - s - 1 - h * .3) / (h * .7), 0, None) ** 2) + B[S] * (.6 if r > 14 else .8)
        ajoute(S, (q < 1) & (y > s), p, s)
    a, b, s, r, h = GOUFFRE                                                     # un fossé rond, deux ponts, et une rampe pour remonter si l'on tombe
    S, y, z, x = ch.zone(a - 14, a + 14, s - 7, s, b - 14, b + 14)
    d, pont = np.hypot(x - a, z - b), sur_un_pont(x, z)
    ajoute(S, (d > 5.4) & (d < 13.6) & (y > fond_du_fosse(x, z)) & (~pont | (y < s - 1)), .6, s - 7)
    return vide, prof, sol


PONTS = ((GALERIES["gravee"][0][-1]), (GALERIES["humide"][0][0]))


def sur_un_pont(x, z):
    a, b = GOUFFRE[:2]
    m = np.zeros(np.shape(x), bool)
    for u, w, _ in PONTS:
        n = np.hypot(u - a, w - b)
        m |= (np.abs((x - a) * (w - b) - (z - b) * (u - a)) / n < 2.3) & ((x - a) * (u - a) + (z - b) * (w - b) > 0)
    return m


def fond_du_fosse(x, z):
    """Le fond est sept blocs plus bas ; à l'ouest, il remonte en marches le long du bord."""
    a, b, s = GOUFFRE[:3]
    t, d = np.degrees(np.arctan2(z - b, x - a)) % 360, np.hypot(x - a, z - b)
    rampe = (d > 9.6) & (t > 120) & (t < 250)
    return s - 7 + np.where(rampe, np.clip(np.ceil((t - 130) / 13), 0, 7), 0)


def habiller(ch, vide, prof, sol):
    """Repeint la roche autour du vide : pâle et taillée en haut, noire en bas."""
    zone = [slice(max(0, a.min() - 4), a.max() + 5) for a in np.nonzero(vide)]
    S = tuple(zone)
    v = vide[S]
    dist, idx = ni.distance_transform_edt(~v, return_indices=True)
    p = prof[S][tuple(idx)]
    y, z, x = np.meshgrid(*[np.arange(s.start, s.stop) for s in S], indexing="ij")
    peau = (dist > 0) & (dist < 3.6) & (ch.V[S] > 0)
    etage = np.clip((p * 4 + ch.r.normal(0, .22, p.shape)).astype(int), 0, 3)
    sous = np.zeros_like(v)
    sous[:-1] = v[1:] & ~v[:-1]                                                 # le sol, juste sous le vide
    for k in range(4):
        for masque, blocs in ((peau & ~sous, ROCHE[k]), (sous & (ch.V[S] > 0), SOLS[k])):
            i = masque & (etage == k)
            ch.V[S][i] = ch.melange(y[i], z[i], x[i], blocs, 6, .16)
    ch.V[vide] = 0


def nervures(ch, vide):
    """Des arches de pierre taillée tous les douze pas, comme des côtes. Une lampe pend à une sur deux."""
    lampes = []
    for nom, (P, demi, h, p0, p1) in GALERIES.items():
        n = 0
        if nom == "sortie": continue
        for (a, b, s), (c, e, t) in zip(P[:-1], P[1:]):
            L = np.hypot(c - a, e - b)
            ux, uz = (c - a) / L, (e - b) / L
            for k in np.arange(4, L - 2, 9.):
                x0, z0, y0 = a + ux * k, b + uz * k, round(s + (t - s) * k / L)
                n += 1
                S, y, z, x = ch.zone(x0 - 9, x0 + 9, y0 - 1, y0 + h + 4, z0 - 9, z0 + 9)
                av, cote = (x - x0) * ux + (z - z0) * uz, np.abs(-(x - x0) * uz + (z - z0) * ux)
                q = np.hypot(cote / demi, np.clip((y - y0 - 1 - h * .45) / (h * .55), 0, None))
                brise = p1 > .5 and n % 3 == 0                                  # en bas, des arches sont tombées
                arc = (np.abs(av) < .72) & (q > .84) & (q < 1.32) & (y > y0 - 1) & ~(brise & (y > y0 + 3))
                ch.met(S, arc, TAILLE if p1 < .6 else SOMBRE, y, z, x)
                if n % 2 and not brise:
                    X, Z_ = round(x0), round(z0)
                    Y = y0 + 3
                    while Y < y0 + h + 6 and ch.lit(X, Y, Z_) == "air":
                        Y += 1
                    if Y - y0 > 5:
                        ch.un(X, Y - 1, Z_, CHAINE); ch.un(X, Y - 2, Z_, LAMPE)
                        lampes.append((X, Y - 2, Z_))
    return lampes


# ============================================================ ce que les Graveurs ont laissé
def ecrire_mot(ch, mot, x, y, z, axe, sens=1, fond=None, vertical=False):
    """Grave un mot. (x, y, z) : coin bas gauche de la première lettre, vu de face. axe : direction de lecture."""
    for i, l in enumerate(mot):
        for r, ligne in enumerate(SIGNES[l].split("/")):
            for k, c in enumerate(ligne):
                u = k + (0 if vertical else 6 * i)
                v = 6 - r - (8 * i if vertical else 0)
                p = (x + sens * u, y + v, z) if axe == "x" else (x, y + v, z + sens * u)
                if c == "#" or fond:
                    ch.un(*p, SIGNE if c == "#" else fond)


def bouche(ch):
    """L'entrée : une grande arche noire taillée dans la falaise, entre deux statues géantes qui se cachent les yeux."""
    S, y, z, x = ch.zone(-13, 13, HAUT + 1, HAUT + 24, 112, 122)
    u, v = np.abs(x), y - HAUT - 1
    arc = lambda demi, h: u <= demi * np.sqrt(np.clip(1 - np.clip((v - h * .5) / (h * .5), 0, 1) ** 2, 0, 1)) + .2
    ch.met(S, arc(9, 18) & (v <= 18) & (z >= 114) & (z <= 120), SOMBRE, y, z, x)
    ch.met(S, arc(9, 18) & ~arc(7.6, 16.4) & (v <= 18) & (z == 121), "polished_blackstone", y, z, x)
    for k in range(3):                                                          # trois ressauts vers l'intérieur
        ch.met(S, arc(7.4 - k, 16 - 1.6 * k) & (v <= 16) & (z >= 119 - k * 2) & (z <= 121 - k * 2 + (k == 0)), "air", y, z, x)
    ch.met(S, arc(5.2, 12) & (v < 12), "air", y, z, x)
    for s in (-1, 1):
        geant(ch, 12 * s, HAUT + 1, 122, s)
    for k in range(-1, 2):                                                      # l'œil fermé, au-dessus de l'arche
        ch.un(k * 2, HAUT + 18, 121, "crying_obsidian")


def geant(ch, x, y, z, s):
    """Une statue de six blocs, assise contre la falaise, les deux mains sur le visage."""
    B = lambda x0, x1, y0, y1, z0, z1, b="polished_tuff": ch.boite(x + x0, x + x1, y + y0, y + y1, z + z0, z + z1, b)
    B(-2, 2, 0, 0, -2, 2, "polished_blackstone_bricks")
    B(-2, 2, 1, 2, -1, 2, TAILLE); B(-2, -1, 1, 1, 2, 3); B(1, 2, 1, 1, 2, 3)
    B(-1, 1, 3, 5, -1, 0, TAILLE); B(-2, 2, 5, 6, -1, 0)
    B(-1, 1, 7, 9, -1, 1); B(-1, 1, 9, 9, -1, 0, "chiseled_tuff")
    B(-2, -2, 5, 7, 1, 1); B(2, 2, 5, 7, 1, 1); B(-1, 1, 7, 8, 2, 2, "tuff_bricks")


def vestibule(ch):
    a, b, s, r, h = VESTIBULE
    S, y, z, x = ch.zone(a - 6, a + 6, s, s, b - 6, b + 6)
    d = np.hypot(x - a, z - b)
    ch.met(S, d < 6.4, ["polished_tuff", "tuff_bricks", "polished_tuff"], y, z, x)
    ch.met(S, np.abs(d - 5) < .55, "polished_blackstone", y, z, x)
    ch.met(S, d < 1.6, "chiseled_tuff", y, z, x)
    for s_ in (-1, 1):                                                          # deux niches éclairées, avec un lutrin entre
        ch.un(a + 7 * s_, s + 1, b + 5, "soul_lantern[hanging=false,waterlogged=false]")
    lustre(ch, a, s + 8, b)


def lustre(ch, x, y, z):
    t = y + 1
    while t < NY - 1 and ch.lit(x, t, z) == "air":
        ch.un(x, t, z, CHAINE); t += 1
    for dx, dz in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1), (2, 0), (-2, 0), (0, 2), (0, -2)):
        ch.un(x + dx, y, z + dz, "polished_blackstone")
        if abs(dx) + abs(dz) == 2:
            ch.un(x + dx, y - 1, z + dz, LAMPE)


def salle_des_piliers(ch):
    """Neuf gros piliers : on perd toujours une statue de vue."""
    a, b, s, r, h = PILIERS
    piliers = []
    for i in range(-1, 2):
        for j in range(-1, 2):
            x, z = a + 10 * i + (2 if j % 2 else 0), b + 10 * j
            if i == j == 0:
                continue
            piliers.append((x, z))
            S, y, zz, xx = ch.zone(x - 3, x + 3, s + 1, s + h + 5, z - 3, z + 3)
            o = np.maximum(np.maximum(np.abs(xx - x), np.abs(zz - z)), (np.abs(xx - x) + np.abs(zz - z)) * .75)
            v = y - s
            ch.met(S, o <= 1.55 + (v <= 1) * .8 + (v >= h - 4) * .6 * (v - h + 5).clip(0, 4), TAILLE, y, zz, xx)
            ch.met(S, (o <= 2.2) & (v == 6), "polished_blackstone", y, zz, xx)
    S, y, z, x = ch.zone(a - 4, a + 4, s - 1, s + 1, b - 4, b + 4)               # au milieu, un bassin noir : il reflète
    d = np.hypot(x - a, z - b)
    ch.met(S, (d < 4.4) & (y == s - 1), "polished_blackstone", y, z, x)
    ch.met(S, (d < 3.4) & (y == s), "water[level=0]", y, z, x)
    ch.met(S, (d >= 3.4) & (d < 4.4) & (y == s), "polished_blackstone", y, z, x)
    for x, z in ((a - 10, b), (a + 10, b)):
        for dx in (-3, 3):
            ch.un(x + dx, s + 1, z, "soul_lantern[hanging=false,waterlogged=false]", True)
    lustre(ch, a, s + 10, b)
    return piliers


def carrefour(ch):
    """La paroi est est dressée et polie : la porte gravée, et trois mots de la Vallée autour."""
    a, b, s, r, h = CARREFOUR
    px, pz = PORTE
    ch.boite(px, px + 4, s - 1, s + h, pz - 13, pz + 13, TAILLE)
    S, y, z, x = ch.zone(a - 2, px - 1, s + 1, s + h - 1, pz - 11, pz + 11)      # une salle franche devant le mur
    ch.met(S, (np.abs(z - pz) <= 11 - .5 * np.clip(y - s - 7, 0, None)) & (x >= 28), "air", y, z, x)
    ch.met(ch.zone(28, px - 1, s, s, pz - 11, pz + 11)[0], np.ones((1, 23, px - 28), bool), ["polished_tuff", "tuff_bricks", "polished_tuff"], *ch.zone(28, px - 1, s, s, pz - 11, pz + 11)[1:])
    ch.boite(px, px, s + 1, s + 7, pz - 3, pz + 3, "polished_blackstone")        # l'encadrement
    ch.boite(px, px + 1, s + 1, s + 5, pz - 2, pz + 2, "chiseled_deepslate")     # le battant, que l'énigme enlève
    ch.boite(px, px, s + 6, s + 6, pz - 2, pz + 2, "polished_blackstone")
    for c in (-1, 1):                                                           # deux stèles : les mots connus de la Vallée y sont gravés (les signes sont posés par l'énigme)
        ch.boite(px, px, s + 1, s + 6, pz + 4 * c + (c > 0) * 0, pz + 10 * c, "polished_blackstone")
        ch.boite(px - 1, px - 1, s + 1, s + 1, pz + 4 * c, pz + 10 * c, "polished_tuff")
        ch.boite(px - 1, px - 1, s + 7, s + 7, pz + 4 * c, pz + 10 * c, "chiseled_tuff_bricks")
        for z in (pz + 4 * c, pz + 10 * c):
            ch.un(px - 1, s + 2, z, "soul_lantern[hanging=false,waterlogged=false]")


def salle_secrete(ch):
    """La dernière chambre d'Oriel : la seule pièce chaude de l'île."""
    a, b, s, r, h = SECRETE
    ch.boite(a - r - 3, a + r + 3, s - 2, s + h + 3, b - r - 3, b + r + 3, ["deepslate", "tuff", "cobbled_deepslate"])
    S, y, z, x = ch.zone(a - r - 1, a + r + 1, s, s + h + 1, b - r - 1, b + r + 1)
    d, v = np.maximum(np.abs(x - a), np.abs(z - b)), y - s
    oct_ = np.maximum(d, (np.abs(x - a) + np.abs(z - b)) * .72)
    voute = np.sqrt((oct_ / (r + .2)) ** 2 + (np.clip(v - 5, 0, None) / 5) ** 2)
    ch.met(S, oct_ <= r + 1, ["tuff_bricks", "polished_tuff", "tuff_bricks"], y, z, x)
    ch.met(S, (voute < 1) & (v > 0), "air", y, z, x)
    ch.met(S, (v == 0) & (oct_ <= r), ["polished_tuff", "smooth_quartz", "polished_tuff", "calcite"], y, z, x)
    ch.met(S, (v == 0) & (oct_ <= 4.3), "cyan_wool", y, z, x)
    ch.met(S, (v == 0) & (oct_ <= 3.3), "light_gray_wool", y, z, x)
    ch.boite(PORTE[0] + 2, a - r + 1, s + 1, s + 1, b - 2, b + 2, "air")
    for k, x in enumerate(range(PORTE[0] + 2, a - r + 1)):                      # le couloir derrière la porte
        ch.boite(x, x, s - 1, s + 7, b - 3, b + 3, ["tuff_bricks", "polished_tuff"])
        ch.boite(x, x, s + 1 + (x < PORTE[0] + 3), s + 5, b - 2, b + 2, "air")
        ch.boite(x, x, s + (x < PORTE[0] + 3), s + (x < PORTE[0] + 3), b - 2, b + 2, "polished_tuff")
    for z in (b - 7, b + 7):                                                    # bibliothèques
        for x in range(a - 3, a + 4):
            for v in range(1, 5):
                ch.un(x, s + v, z + (1 if z > b else -1), "bookshelf" if (x + v) % 5 else "chiseled_bookshelf[facing=north,slot_0_occupied=true,slot_1_occupied=false,slot_2_occupied=true,slot_3_occupied=true,slot_4_occupied=false,slot_5_occupied=true]".replace("north", "south" if z < b else "north"))
    for v, l in enumerate(SIGNES["O"].split("/")):                              # son signe, enfin retrouvé, au fond
        for k, c in enumerate(l):
            ch.un(a + r, s + 8 - v, b - 2 + k, SIGNE if c == "#" else "polished_blackstone")
    for dx, dz in ((-4, -5), (-4, 5), (5, -5), (5, 5)):
        ch.un(a + dx, s + 1, b + dz, "polished_tuff_wall[east=none,north=none,south=none,up=true,waterlogged=false,west=none]")
        ch.un(a + dx, s + 2, b + dz, "lantern[hanging=false,waterlogged=false]")
    ch.un(a, s + 9, b, CHAINE); ch.un(a, s + 8, b, "lantern[hanging=true,waterlogged=false]")
    ch.un(a + 6, s + 1, b - 3, "white_bed[facing=east,occupied=false,part=foot]"); ch.un(a + 7, s + 1, b - 3, "white_bed[facing=east,occupied=false,part=head]")
    ch.un(a + 7, s + 1, b + 3, "spruce_planks"); ch.un(a + 7, s + 2, b + 3, "candle[candles=3,lit=true,waterlogged=false]"); ch.un(a + 7, s + 1, b + 2, "spruce_planks")
    ch.un(a + 6, s + 1, b + 3, "spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]")


def socle_statue(ch, x, y, z, haut):
    """Une petite statue de décor, aussi pâle que les vraies : on les confond."""
    ch.boite(x - 1, x + 1, y, y, z - 1, z + 1, "polished_blackstone_bricks")
    ch.un(x, y + 1, z, "polished_diorite"); ch.un(x, y + 2, z, "polished_andesite")
    if haut: ch.un(x, y + 3, z, "chiseled_stone_bricks")


def salle_des_gardiens(ch):
    """Une grande allée entre deux géants et huit socles : lesquelles sont vraies ?"""
    a, b, s, r, h = GARDIENS
    S, y, z, x = ch.zone(a - 14, a + 14, s, s, b - 14, b + 14)
    d = np.hypot(x - a, z - b)
    ch.met(S, d < 13.5, ["polished_andesite", "stone_bricks", "smooth_stone"], y, z, x)
    ch.met(S, (np.abs(d - 12.8) < .6) | (np.abs(d - 4) < .5), "polished_blackstone", y, z, x)
    for k in (-1, 1): geant(ch, a + 8 * k, s + 1, b - 5, k)
    for k in range(8):
        u = (k + .5) * np.pi / 4
        x, z = round(a + 13.5 * np.cos(u)), round(b + 13.5 * np.sin(u))
        if min(np.hypot(x + 76, z + 48), np.hypot(x + 103, z + 58)) > 6: socle_statue(ch, x, s + 1, z, k % 3)
    lustre(ch, a, s + 9, b + 3)


def salle_du_gouffre(ch):
    a, b, s, r, h = GOUFFRE
    S, y, z, x = ch.zone(a - 14, a + 14, s - 7, s, b - 14, b + 14)
    d, pont, f = np.hypot(x - a, z - b), sur_un_pont(x, z), fond_du_fosse(x, z)
    fosse = (d > 5.4) & (d < 13.6)
    ch.met(S, fosse & (y > f) & (y <= s - 5) & ~(pont & (y > s - 2)), "water[level=0]", y, z, x)
    ch.met(S, (fosse & pont | (d <= 5.4)) & (y == s), ["stone_bricks", "polished_andesite", "stone_bricks"], y, z, x)
    ch.met(S, (np.abs(d - 5) < .5) & (y == s) & ~pont, "polished_blackstone", y, z, x)
    ch.met(S, (np.abs(d - 14) < .5) & (y == s) & ~pont, "polished_blackstone", y, z, x)
    S, y, z, x = ch.zone(a - 2, a + 2, s + 1, s + 9, b - 2, b + 2)                 # au milieu, une colonne brisée où brille une flamme
    ch.met(S, np.hypot(x - a, z - b) < 1.7, TAILLE, y, z, x)
    ch.un(a, s + 10, b, FEUX[0])


def salle_des_cristaux(ch):
    """Des aiguilles d'améthyste, du sol et du plafond, avec une lueur dedans."""
    a, b, s, r, h = CRISTAUX
    n = np.random.default_rng(5)
    for k in range(11):
        u = k * 2 * np.pi / 11 + .2
        R = 13.5 if k % 2 else 9
        x0, z0 = a + R * np.cos(u), b + R * np.sin(u)
        if min(np.hypot(x0 + 44, z0 + 125), np.hypot(x0 + 13, z0 + 112)) < 7 or abs((z0 - b) - (x0 - a) * .42) < 3: continue
        L, gros = n.uniform(6, 11), n.uniform(1.4, 2.2)
        for sens, y0 in ((1, s), (-1, s + h - 2)):
            if sens < 0 and k % 3: continue
            for t in np.arange(0, L, .5):
                q = gros * (1 - t / L) + .3
                X, Y, W = x0 + .28 * t * np.cos(u + 2), y0 + sens * t, z0 + .28 * t * np.sin(u + 2)
                S, y, z, x = ch.zone(X - 3, X + 3, Y, Y, W - 3, W + 3)
                ch.met(S, np.hypot(x - X, z - W) < q, "amethyst_block", y, z, x)
            ch.un(round(x0 + .5), y0 + sens * 2, round(z0), SIGNE)


def salle_de_la_reserve(ch):
    """Le garde-manger : ses proies pendues, juste avant l'antre."""
    a, b, s, r, h = RESERVE
    for dx, dz, y, R, H in ((-7, -6, 4, 1, 5), (2, -9, 5, 2, 6), (-4, 8, 5, 1, 4), (6, 7, 6, 1, 5), (0, 0, 7, 1, 4), (9, 1, 5, 1, 4)):
        cocon(ch, a + dx, s + y, b + dz, R, H, oeuf=R == 2)
    for dx, dz, n in ((-9, -8, 8), (8, 9, 9), (-6, 11, 6)): oeufs(ch, a + dx, s + 1, b + dz, n)


# ============================================================ l'araignée
def cocon(ch, x, y, z, r, h, corde=True, oeuf=False):
    S, yy, zz, xx = ch.zone(x - r - 1, x + r + 1, y, y + h, z - r - 1, z + r + 1)
    q = np.hypot(np.hypot(xx - x, zz - z) / (r + .3), (yy - y - h / 2) / (h / 2 + .4))
    ch.met(S, q <= 1, [CIRE, CIRE, CIRE, "bone_block[axis=y]", CIRE], yy, zz, xx, True)
    if oeuf:
        ch.met(S, q <= .55, OEUF, yy, zz, xx)
        ch.un(x + r, y + h // 2, z, OEUF); ch.un(x - r, y + h // 2, z, OEUF)
    t = y + h + 1
    while corde and t < NY - 1 and ch.lit(x, t, z) in ("air", "cobweb"):
        ch.un(x, t, z, CIRE if t < y + h + 3 else "bone_block[axis=y]" if (t - y) % 4 == 0 else TOILE); t += 1


def oeufs(ch, x, y, z, n, r=2.2):
    """Une grappe d'œufs au sol : ils éclairent."""
    for _ in range(n):
        t, d = ch.r.uniform(0, 6.28), ch.r.uniform(0, r)
        u, w = round(x + d * np.cos(t)), round(z + d * np.sin(t))
        for v in range(1 + (d < r * .5)):
            ch.un(u, y + v, w, OEUF if ch.r.random() < .6 else CIRE, True)
    ch.un(x, y + 2, z, TOILE, True)


def toiles(ch, vide, prof):
    """De plus en plus de toiles en descendant : dans les coins du plafond, puis en grands fils d'un mur à l'autre."""
    v = vide & (ch.V == 0)
    voisins = sum(np.roll(~vide & (ch.V > 0), d, a).astype(np.int8) for a in range(3) for d in (1, -1))
    sol = np.zeros_like(v)
    for k in range(1, 4):                                                       # jamais à hauteur de joueur au milieu du passage
        sol |= np.roll(ch.V > 0, k, 0)
    p = np.clip((prof - .28) * 1.1, 0, .6)
    q = ni.gaussian_filter(ch.r.standard_normal(ch.V.shape).astype(np.float32), 2)
    q /= q.std()
    v &= prof != np.float32(.97)
    coins = v & (voisins >= 2) & ~sol & (q > 1.6 - 2.6 * p) & (prof > .3)
    ch.V[coins] = ch.b(TOILE)
    alea = np.random.default_rng(31)                                            # par paquets : de la laine épaisse, et des os pris dedans
    e = ni.gaussian_filter(alea.standard_normal(ch.V.shape).astype(np.float32), 1.1); e /= e.std()
    ch.V[coins & (e > .75)] = ch.b(CIRE)
    ch.V[coins & (e < -1.25)] = ch.b("bone_block[axis=y]")
    ys, zs, xs = np.nonzero(v & (voisins >= 1) & ~sol & (prof > .5) & ~((prof == np.float32(.55))))
    for _ in range(170):
        i = ch.r.integers(len(ys))
        a = np.array([xs[i] - C, ys[i], zs[i] - C], float)
        for _ in range(6):
            t, e = ch.r.uniform(0, 6.28), ch.r.uniform(-.35, .5)
            u, n = np.array([np.cos(t), e, np.sin(t)]), 1
            while n < 40:
                c = np.round(a + u * n).astype(int)
                if not vide[c[1], c[2] + C, c[0] + C]:
                    break
                n += 1
            if 7 <= n < 40:
                bas = min(ch_sol(ch, *np.round(a + u * k).astype(int)) for k in range(1, n))
                if bas >= 4:
                    grand_fil(ch, a, a + u * (n - 1), alea)
                    break


def grand_fil(ch, a, b, r):
    """Un fil tendu d'un mur à l'autre : attaches en os, nœuds de laine, toile entre les deux."""
    n = int(np.abs(b - a).max()) + 1
    axe = "xyz"[int(np.abs(b - a).argmax())]
    os_ = r.random() < .3                                                       # un fil sur trois est un long os, d'un bout à l'autre
    for k, t in enumerate(np.linspace(0, 1, n)):
        m = min(k, n - 1 - k)
        bloc = f"bone_block[axis={axe}]" if m < 2 or os_ and m < 5 else CIRE if m == 2 or k % 5 == 0 else TOILE
        ch.un(*np.round(a + t * (b - a)).astype(int), bloc, True)


def sortie(ch, vide):
    """Le bout du tunnel : la pierre blanchit pas à pas, et tout au fond un grand jour blanc. Un voile de soie le cache à moitié tant qu'elle vit."""
    P, demi, h = GALERIES["sortie"][0], GALERIES["sortie"][1], GALERIES["sortie"][2]
    b, s = P[0][1], P[0][2]
    S, y, z, x = ch.zone(VOILE + 1, 150, s - 1, s + h + 5, b - 10, b + 10)
    r = np.random.default_rng(8)
    peau = ni.binary_dilation(vide, iterations=2)[S] & ~vide[S] & (ch.V[S] > 0)
    t = np.clip((x - VOILE - 2) / 13 + r.normal(0, .1, x.shape), 0, .999)
    for k, bloc in enumerate(("stone", "andesite", "polished_diorite", "calcite", "smooth_quartz")):
        ch.V[S][peau & ((t * 5).astype(int) == k)] = ch.b(bloc)
    dedans = vide[S]
    ch.V[S][dedans & (x >= 146)] = ch.b("sea_lantern")                          # le jour
    ch.V[S][dedans & (x == 145)] = ch.b("white_stained_glass")
    ch.V[S][(x >= 146) & (x <= 148) & ~dedans & (np.hypot((z - b) / (demi + 2), np.clip(y - s - 5, 0, None) / (h - 2)) < 1) & (y > s)] = ch.b("sea_lantern")
    S, y, z, x = ch.zone(VOILE, VOILE + 1, s + 1, s + h + 5, b - 10, b + 10)
    d = np.hypot(z - b, (y - s - 5) * 1.1)
    e = r.random(x.shape)
    fil = (np.abs(np.sin(4 * np.arctan2(y - s - 5, z - b))) * d < .7) | (np.abs(d % 3 - 1.5) < .42)
    v = vide[S]
    ch.V[S][v] = 0
    ch.V[S][v & (x == VOILE)] = ch.b(TOILE)
    ch.V[S][v & (x == VOILE) & fil & (e < .7)] = ch.b(CIRE)
    ch.V[S][v & (x == VOILE) & fil & (e < .22)] = ch.b("bone_block[axis=y]")
    ch.V[S][v & (x == VOILE) & (d > 2) & (d < 4) & ~fil] = 0                      # des trous : on devine la lumière derrière
    ch.V[S][v & (x == VOILE + 1)] = ch.b("barrier")


def cristaux(ch, vide, prof):
    """La couleur : lianes et lichen en haut, améthystes sur les veines violettes en bas, et des vasques de feu bleu dans les salles."""
    amet = ch.V == ch.b("amethyst_block")
    v = vide & (ch.V == 0)
    for face, d, a in (("up", 1, 0), ("down", -1, 0), ("south", 1, 1), ("north", -1, 1), ("east", 1, 2), ("west", -1, 2)):
        ici = np.roll(amet, d, a) & v & (ch.V == 0) & (ch.r.random(ch.V.shape) < .16)
        ch.V[ici] = ch.b(f"amethyst_cluster[facing={face},waterlogged=false]")
    mousse = np.roll(ch.V == ch.b("moss_block"), -1, 0) & v & (ch.V == 0) & (ch.r.random(ch.V.shape) < .2)
    ch.V[mousse] = ch.b("hanging_roots[waterlogged=false]")
    for a, b, s, r, dec in ((*VESTIBULE[:4], .4), (*PILIERS[:4], .5), (*COCONS[:4], .9), (*GARDIENS[:4], .3), (*GOUFFRE[:4], .4), (*RESERVE[:4], 1.2)):
        for k in range(4):
            u = dec + k * np.pi / 2
            x, z = round(a + (r - 2.5) * np.cos(u)), round(b + (r - 2.5) * np.sin(u))
            if ch.V[s + 1:s + 5, z + C, x + C].any():
                continue
            ch.boite(x, x, s + 1, s + 1, z, z, "polished_blackstone"); ch.un(x, s + 2, z, MURET.replace("tuff_brick", "polished_blackstone")); ch.un(x, s + 3, z, FEUX[0])


def ch_sol(ch, x, y, z):
    """hauteur libre sous une case"""
    n = 0
    while n < 12 and ch.V[y - n - 1, z + C, x + C] == 0:
        n += 1
    return n


def salle_des_cocons(ch):
    a, b, s, r, h = COCONS
    for dx, dz, y, R, H in ((-9, 6, 5, 1, 5), (7, 8, 6, 1, 4), (-6, -9, 6, 2, 6), (9, -5, 5, 1, 5), (0, 1, 8, 2, 5), (-12, -2, 4, 1, 4), (3, -11, 5, 1, 5)):
        cocon(ch, a + dx, s + y, b + dz, R, H, oeuf=R == 2)
    for dx, dz, n in ((-12, 7, 10), (11, 4, 9), (-3, 13, 7)):
        oeufs(ch, a + dx, s + 1, b + dz, n)


def antre(ch):
    """Un puits rond, une toile immense au plafond, des œufs qui luisent contre les murs."""
    a, b, s, r, h = ANTRE
    S, y, z, x = ch.zone(a - r, a + r, s + h - 9, s + h - 3, b - r, b + r)
    d, t = np.hypot(x - a, z - b), np.arctan2(z - b, x - a)
    plan = s + h - 9 + np.round(5 * np.clip(1 - d / r, 0, 1) ** .8)                          # un dôme de fils
    rayon = np.abs(np.sin(6 * t)) * d < .85
    cercle = np.abs((d + 1.4 * np.abs(np.sin(6 * t))) % 5 - 2.5) < .52
    ch.met(S, (y == plan) & (rayon | cercle), TOILE, y, z, x, True)
    ch.met(S, (y == plan) & rayon & (d > r * .62), "bone_block[axis=y]", y, z, x)   # de grands rayons en os, des nœuds de laine
    ch.met(S, (y == plan) & rayon & cercle, CIRE, y, z, x)
    ch.met(S, (y == plan) & (d < 2.6), CIRE, y, z, x)
    for i in range(8):                                                          # huit piliers de basalte contre la paroi
        u = (i + .5) * np.pi / 4
        px, pz = a + (r - 4) * np.cos(u), b + (r - 4) * np.sin(u)
        S, y, z, x = ch.zone(px - 3, px + 3, s + 1, s + 20, pz - 3, pz + 3)
        ch.met(S, np.hypot(x - px, z - pz) < 2.4 - .07 * (y - s) + .4 * np.sin(y * 1.7 + i), ["smooth_basalt", "blackstone", "smooth_basalt"], y, z, x)
        ch.un(round(px), s + 19, round(pz), "crying_obsidian")
    for i in range(9):
        u = i * 2 * np.pi / 9 + .25
        if np.cos(u) < -.8:                                                     # l'entrée, à l'ouest
            continue
        oeufs(ch, round(a + (r - 3.5) * np.cos(u)), s + 1, round(b + (r - 3.5) * np.sin(u)), 12, 2.6)
    for i, (dx, dz, y, R, H) in enumerate(((-15, -8, 11, 2, 6), (14, -11, 13, 2, 7), (17, 6, 12, 1, 5), (-17, 7, 13, 1, 5), (3, -19, 12, 2, 6), (-6, 14, 15, 1, 5))):
        cocon(ch, a + dx, s + y, b + dz, R, H, oeuf=R == 2)
    S, y, z, x = ch.zone(a - 13, a + 13, s, s, b - 13, b + 13)                    # au sol, un cercle griffé
    d, t = np.hypot(x - a, z - b), np.arctan2(z - b, x - a)
    ch.met(S, (np.abs(d - 11) < .6) | (d < 11) & (np.abs(np.sin(4 * t)) * d < .5) & (d > 3), "crying_obsidian", y, z, x)


# ============================================================ dehors
def arbre_mort(ch, x, y, z, h, r):
    bois, px, pz = "pale_oak_wood[axis=y]", x, z
    for k in range(h):
        if k > 2 and r.random() < .28:
            px, pz = px + int(r.integers(-1, 2)), pz + int(r.integers(-1, 2))
        ch.un(px, y + k, pz, bois)
        ch.un(px, y + max(0, k - 1), pz, bois)
    for _ in range(int(r.integers(3, 6))):
        t, l, k = r.uniform(0, 6.28), r.uniform(3, h * .55), h - 1 - r.integers(0, h // 2)
        for e in np.arange(0, l, .5):
            ch.un(round(px + e * np.cos(t)), round(y + k + e * .55), round(pz + e * np.sin(t)), bois, True)
        if r.random() < .5:
            ch.un(round(px + l * np.cos(t)), round(y + k + l * .55) - 1, round(pz + l * np.sin(t)), TOILE, True)


def corniche(ch, haut, herbe):
    x0, z0 = DEPART
    S, y, z, x = ch.zone(-6, 6, HAUT, HAUT, 120, z0 + 5)
    d = np.hypot(x - x0, z - z0)
    ch.met(S, (np.abs(x) <= 2 + (z < 124) * 3) & (z < z0) & (ch.r.random(x.shape) < .85), ["polished_tuff", "gravel", "tuff_bricks", "tuff"], y, z, x)
    ch.met(S, d < 4.4, ["polished_tuff", "tuff_bricks", "polished_tuff"], y, z, x)
    ch.met(S, np.abs(d - 3.4) < .5, "polished_blackstone", y, z, x)
    for s in (-1, 1):
        for z in (126, 132):
            ch.un(5 * s, HAUT + 1, z, "polished_blackstone"); ch.un(5 * s, HAUT + 2, z, MURET); ch.un(5 * s, HAUT + 3, z, "soul_lantern[hanging=false,waterlogged=false]")
    r, n = np.random.default_rng(12), 0
    zi, xi = np.nonzero(herbe)
    poses = []
    for k in r.permutation(len(zi)):
        z, x = zi[k] - C, xi[k] - C
        if np.abs(x) < 24 and z > 100 and (np.abs(x) < 9 or z < 128) or n > 130 or any((x - a) ** 2 + (z - b) ** 2 < 45 for a, b in poses):
            continue
        poses.append((x, z)); n += 1
        arbre_mort(ch, x, int(haut[z + C, x + C]) + 1, z, int(r.integers(6, 14)), r)
    for k in range(len(zi)):
        y, z, x = haut[zi[k], xi[k]] + 1, zi[k], xi[k]
        p = r.random()
        if ch.V[y, z, x] == 0 and ch.V[y - 1, z, x] and p < .2:
            s = ch.noms[ch.V[y - 1, z, x]].split("[")[0]
            if s in ("grass_block", "pale_moss_block"):
                ch.V[y, z, x] = ch.b("short_grass" if s == "grass_block" else "pale_moss_carpet[bottom=true,east=none,north=none,south=none,west=none]")


# ============================================================ la lumière
LUEURS = {"lantern": 15, "soul_lantern": 10, "pearlescent_froglight": 15, "ochre_froglight": 15, "crying_obsidian": 10, "candle": 9, "sea_lantern": 15, "soul_campfire": 10, "amethyst_cluster": 5}
AJOURES = ("air", "light", "lantern", "candle", "carpet", "glass", "bars", "chain", "wall", "stairs", "slab", "fence", "cobweb", "bush", "grass", "bed", "barrier", "water", "campfire", "cluster", "roots")


def clarte(ch, S):
    base = [n.split("[")[0] for n in ch.noms]
    passe = np.array([any(k in b for k in AJOURES) and b not in ("grass_block", "bedrock") for b in base])[ch.V[S]]
    L = np.array([int(n.split("level=")[1].split(",")[0].rstrip("]")) if b == "light" else LUEURS.get(b, 0) for n, b in zip(ch.noms, base)], np.int8)[ch.V[S]]
    for _ in range(14):
        voisin = np.zeros_like(L)
        for axe in range(3):
            a, b = [slice(None)] * 3, [slice(None)] * 3
            a[axe], b[axe] = slice(1, None), slice(None, -1)
            a, b = tuple(a), tuple(b)
            np.maximum(voisin[a], L[b], out=voisin[a]); np.maximum(voisin[b], L[a], out=voisin[b])
        voisin -= 1
        voisin[~passe] = 0
        np.maximum(L, voisin, out=L)
    return L, passe


def eclaircir(ch, vide):
    """De la lumière invisible : 12 au moins au milieu du passage. Les coins et le pied des murs restent dans l'ombre (demande du créateur), jamais noirs."""
    ouvert = ni.uniform_filter(vide.astype(np.float32), 7)
    zone = [slice(max(0, a.min() - 3), a.max() + 4) for a in np.nonzero(vide)]
    S = tuple(zone)
    V, lum = ch.V[S], ch.b("light[level=14,waterlogged=false]")
    for tour in range(14):
        libre = np.isin(V, [0, lum])
        debout = libre & vide[S]
        debout[1:] &= ~libre[:-1]
        L, _ = clarte(ch, S)
        large = ouvert[S] > .58
        sombre = debout & (L < np.where(large, 12, 6)) | libre & vide[S] & (L < np.where(large, 8, 3))
        if sombre.sum() < 60:
            break
        y, z, x = np.nonzero(sombre)
        manque = ni.uniform_filter(sombre.astype(np.float32), 9)[y, z, x] + ch.r.random(len(y)) * .001
        pris = np.zeros(V.shape, bool)
        for k in np.argsort(-manque):
            a, b, c = y[k], z[k], x[k]
            if not pris[a, b, c] and (large[a, b, c] or tour > 3):
                h = a if not debout[a, b, c] else a + 2 if libre[a + 1, b, c] and libre[a + 2, b, c] else a + 1
                if libre[h, b, c]:
                    V[h, b, c] = lum
                pris[max(0, a - 3):a + 4, max(0, b - 3):b + 4, max(0, c - 3):c + 4] = True
    print("lumières :", int((V == lum).sum()), "; clarté là où l'on marche : la plus basse", int(np.percentile(L[debout], 2)), "; milieu", round(float(L[debout & large].mean()), 1), "; coins", round(float(L[debout & ~large].mean()), 1), np.percentile(L[debout & ~large], (5, 25, 50, 75)))


def fabriquer(g):
    ch = Chantier(g + 100)
    m, haut, d, herbe = montagne(ch, g + 5)
    corniche(ch, haut, herbe)
    vide, prof, sol = creuser(ch, g)
    dessus = np.arange(NY)[:, None, None] > haut                                # le creux ne perce jamais la montagne, sauf à l'entrée
    trop = vide & (np.arange(NY)[:, None, None] > haut - 4) & (np.arange(N)[None, :, None] - C < 112)
    print("creux trop près du jour :", int(trop.sum()))
    habiller(ch, vide, prof, sol)
    bouche(ch)
    nervures(ch, vide)
    vestibule(ch)
    salle_des_piliers(ch)
    carrefour(ch)
    salle_secrete(ch)
    salle_des_cocons(ch)
    salle_des_gardiens(ch)
    salle_du_gouffre(ch)
    salle_des_cristaux(ch)
    salle_de_la_reserve(ch)
    antre(ch)
    toiles(ch, vide, prof)
    sortie(ch, vide)
    cristaux(ch, vide, prof)
    creux = vide.copy()
    a, b, s, r, h = SECRETE
    creux[s + 1:s + h, b - r + C:b + r + C, 38 + C:a + r + C] = True
    creux[CARREFOUR[2] + 1:CARREFOUR[2] + 10, PORTE[1] - 11 + C:PORTE[1] + 12 + C, 26 + C:36 + C] = True
    pierres_claires(ch, creux)
    ombres(ch, creux)
    eclaircir(ch, creux & (ch.V == 0) | creux)
    return ch, haut, vide


def pierres_claires(ch, creux):
    """Partout où l'on marche, des pierres claires : l'ambiance vient des formes, on doit tout voir (demande du créateur, son shader ignore la lumière ambiante)."""
    peau = ndi_dilate(creux)
    mur = np.zeros(ch.V.shape, bool); mur[89:102, C - 23:C + 3, C + 34:C + 39] = True      # le mur de l'énigme reste sombre : les signes s'y lisent
    peau &= ~mur
    base = np.array([n.split("[")[0] for n in ch.noms])
    hasard = ch.r.random(ch.V.shape, dtype=np.float32)
    avant = ch.V.copy()
    for vieux, neufs in (("cobbled_deepslate", ("andesite", "stone")), ("blackstone", ("stone", "andesite")), ("deepslate", ("stone", "andesite")), ("smooth_basalt", ("andesite", "stone")), ("tuff", ("andesite", "stone")),
                         ("deepslate_tiles", ("stone_bricks",)), ("cracked_deepslate_tiles", ("cracked_stone_bricks",)), ("polished_blackstone_bricks", ("stone_bricks",)), ("cracked_polished_blackstone_bricks", ("cracked_stone_bricks",)),
                         ("deepslate_bricks", ("stone_bricks",)), ("polished_deepslate", ("polished_andesite",)), ("polished_tuff", ("polished_andesite", "smooth_stone")), ("tuff_bricks", ("stone_bricks",)), ("chiseled_tuff_bricks", ("chiseled_stone_bricks",))):
        ids = np.nonzero(base == vieux)[0]
        if not len(ids): continue
        m = np.isin(avant, ids) & peau
        for k, n in enumerate(neufs): ch.V[m & (hasard >= k / len(neufs) * .96) & (hasard < (k + 1) / len(neufs) * .96)] = ch.b(n)


def ombres(ch, creux):
    """Le pied des murs, les angles et les creux de la voûte virent au gris sombre : l'ombre est dans la pierre, elle tient avec tous les shaders."""
    peau = ndi_dilate(creux) & ~creux
    f = ni.uniform_filter(creux.astype(np.float32), 7) + ch.r.normal(0, .025, creux.shape)
    base = np.array([n.split("[")[0] for n in ch.noms])
    pierre = np.isin(ch.V, np.nonzero(np.isin(base, ("stone", "andesite", "stone_bricks", "polished_andesite", "smooth_stone", "cracked_stone_bricks", "gravel")))[0]) & peau
    pierre[:, :, C + 130:] = False                                              # la sortie reste blanche
    h = ch.r.random(creux.shape)
    ch.V[pierre & (f < .33) & (h < .75)] = ch.b("tuff")
    ch.V[pierre & (f < .27) & (h < .85)] = ch.b("cobbled_deepslate")
    ch.V[pierre & (f < .21) & (h < .9)] = ch.b("deepslate")


def ndi_dilate(m):
    import scipy.ndimage as ni
    return ni.binary_dilation(m, iterations=2)


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--graine", type=int, default=7)
    p.add_argument("--sans-monde", action="store_true")
    a = p.parse_args()
    ch, haut, vide = fabriquer(a.graine)
    V, noms = ch.V, ch.noms
    np.savez_compressed(ICI.parent / "terrain-clignombre.npz", volume=V, noms=np.array(noms), vide=vide, haut=haut, coin=np.array([-C, 0, -C]))
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    fiche["depart"] = {"x": DEPART[0], "y": HAUT + 1, "z": DEPART[1], "yaw": 180}
    (ICI / "ile.json").write_text(json.dumps(fiche, ensure_ascii=False, indent=2) + "\n", "utf8")
    print("hauteur", int(np.nonzero((V > 0).any((1, 2)))[0].min()), int(np.nonzero((V > 0).any((1, 2)))[0].max()), ";", int((V > 0).sum()), "blocs")
    if not a.sans_monde:
        from monde import ecrire_monde
        ecrire_monde(V, noms, ICI.parent / "Portalrush-pierrame/monde", ICI / "monde", fiche["nom"], (DEPART[0], HAUT + 1, DEPART[1], 180), (-C, 0, -C), biome="clignombre:tunnel")


if __name__ == "__main__":
    main()
