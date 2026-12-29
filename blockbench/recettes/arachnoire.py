"""Arachnoire : la dame du fond. Une araignée de dix pas d'envergure ; sur son dos, un œil qui ne se ferme jamais, et les statues qu'elle a emportées."""
from commun import SORTIE, animer_araignee, araignee, arret, bouge, dessin, elan, habitant, toutes

M = habitant("arachnoire", 77)
araignee(M, 34, 12, 38, 66, 7, fans=(60, 24, -16, -52), monte=40)
M.cube("body", "thorax", (-13, 27, -20), (26, 16, 32), "chitine", dessus=("poils", 3))
M.cube("body", "carapace", (-10, 42, -16), (20, 4, 24), "chitine_claire")
M.cube("body", "plastron", (-9, 24, -15), (18, 4, 22), "poils")
for i, z in enumerate((-13, -5, 3)):
    M.paire("body", f"epine_{i}", (7, 44, z), (3, 9 - i, 3), "chitine_claire", tourne=(18, 0, -24))
# l'abdomen : l'œil
M.os("abdomen", (0, 38, 12), "body", rot=(-14, 0, 0))
M.cube("abdomen", "ventre", (-19, 24, 12), (38, 32, 42), "chitine", dessous=("chitine_claire", 3))
M.cube("abdomen", "ventre_haut", (-15, 55, 17), (30, 4, 33), "chitine")
M.cube("abdomen", "ventre_bas", (-15, 21, 17), (30, 4, 32), "poils")
M.cube("abdomen", "ventre_dos", (-14, 28, 53), (28, 24, 5), "chitine")
M.paire("abdomen", "flanc", (18, 28, 18), (4, 23, 30), "chitine")
M.cube("abdomen", "filiere", (-5, 28.3, 56), (10, 9, 9), "chitine_claire")
M.cube("abdomen", "fil", (-1.5, 31, 64), (3, 3, 12), "soie", tourne=(-20, 0, 0))
M.os("fx_oeil", (0, 60, 34), "abdomen")
M.cube("fx_oeil", "iris", (-9, 58.4, 23), (18, 2, 20), "violet", motifs=dessin(["........kk........"] * 2 + [".......kkkk......."] * 14 + ["........kk........"] * 2, {"k": ("creux", 0)}, "up", v=1))
for i, (x, z, a) in enumerate(((-13, 22, 0), (-13, 42, 0))):                    # les paupières, en chitine
    M.cube("abdomen", f"paupiere_{i}", (-13, 58, 18 + 25 * i), (26, 3, 5), "chitine_claire", tourne=(10 - 20 * i, 0, 0))
M.paire("abdomen", "coin", (8.6, 58, 23), (5, 3, 20), "chitine_claire", gonfle=-.1)
# des améthystes ont poussé dessus
for i, (x, y, z, h, rx, rz) in enumerate(((13, 54, 20, 12, 10, -34), (15, 52, 34, 16, -6, -46), (11, 55, 46, 10, -24, -28), (-14, 54, 24, 14, 12, 40), (-13, 54, 44, 11, -20, 34))):
    M.cube("abdomen", f"cristal_{i}", (x - 2, y, z - 2), (4, h, 4), "amethyste", tourne=(rx, 14 * i, rz), pivot=(x, y, z))
# les statues emportées, prises dans la soie
M.cube("abdomen", "paquet", (17, 37, 26), (9, 14, 10), "soie", tourne=(0, 0, 12))
M.cube("abdomen", "visage", (22.4, 44, 27), (6, 8, 7), "pierre", tourne=(0, -14, 16), motifs=dessin([".......", "kk...kk", "kk...kk", ".......", "..kkk.."], {"k": ("creux", 1)}, ["east"], v=1))
M.cube("abdomen", "bras_pierre", (20, 28, 30), (4, 12, 4), "pierre", tourne=(20, 0, 24))
M.cube("abdomen", "paquet_1", (-26, 32, 38), (9, 12, 9), "soie", tourne=(0, 0, -14))
M.cube("abdomen", "main_pierre", (-29, 42, 40), (4, 8, 4), "pierre", tourne=(0, 0, 34))
# la tête : huit yeux, des mandibules comme des faux
M.os("neck", (0, 34, -20), "body")
M.cube("neck", "tete", (-11, 27, -36), (22, 16, 17), "chitine", dessus=("poils", 2))
M.cube("neck", "front", (-8, 42, -34), (16, 4, 12), "chitine_claire")
M.paire("neck", "corne", (6, 44, -33), (3, 12, 3), "chitine_claire", tourne=(-16, 0, -22))
M.os("fx_yeux", (0, 36, -36), "neck")
for i, (x, y, t) in enumerate(((1.4, 36, 4), (6.2, 37.4, 3), (4.4, 32.6, 2), (8.6, 34, 2))):
    M.paire("fx_yeux", f"oeil_{i}", (x, y, -36.8), (t, t, 1), "violet", gonfle=.1)
M.cube("neck", "gueule", (-6, 24, -35), (12, 4, 12), "creux")
for s, suf in ((1, "_right"), (-1, "_left")):
    M.os("croc" + suf, (6 * s, 29, -34), "neck")
M.paire("croc", "croc", (3, 20, -39), (6, 10, 6), "chitine_claire")
M.paire("croc", "faux", (4, 11, -40.4), (3, 10, 3), "os_pale", tourne=(-10, 0, 10))
M.paire("croc", "palpe", (9, 25, -46), (3, 3, 14), "poils", tourne=(14, -10, 0))

M.garde["root*"] = 1.5                                                          # géante : le modèle est agrandi d'une moitié
animer_araignee(M, 34, .62, 13, course=False)
crocs = lambda a: {"croc_right": (0, 0, a), "croc_left": (0, 0, -a)}
lever = {**bouge(M, 0, "_left", 20, 74, 34), **bouge(M, 0, "_right", 20, 74, 34), **bouge(M, 1, "_left", 26, 44, 20), **bouge(M, 1, "_right", 26, 44, 20)}
bas = {**bouge(M, 0, "_left", 34, 4, -34), **bouge(M, 0, "_right", 34, 4, -34), **bouge(M, 1, "_left", 20, 4, -14), **bouge(M, 1, "_right", 20, 4, -14)}
M._attaque("pattes", 1.6, [(0, {}), (.36, {**lever, "body@": (0, 9, 8), "body": (-26, 0, 0), "abdomen": (18, 0, 0), "neck": (14, 0, 0), **crocs(16)}, arret), (.46, {**lever, "body@": (0, 10, 9), "body": (-28, 0, 0), "abdomen": (20, 0, 0), "neck": (16, 0, 0), **crocs(20)}),
                           (.56, {**bas, "body@": (0, -6, -12), "body": (12, 0, 0), "abdomen": (-10, 0, 0), "neck": (-8, 0, 0), **crocs(0)}, elan), (.72, {**bas, "body@": (0, -6, -11), "body": (11, 0, 0), "neck": (-6, 0, 0)}), (1, {})], .56)
M._attaque("fauche", 1.5, [(0, {}), (.38, {**bouge(M, 0, "_right", -44, 26, 10), **bouge(M, 0, "_left", 10, 0, 0), "body": (0, 26, -6), "neck": (0, -18, 0)}, arret), (.5, {**bouge(M, 0, "_right", -50, 30, 10), "body": (0, 29, -7), "neck": (0, -20, 0)}),
                           (.62, {**bouge(M, 0, "_right", 74, -6, -28), "body@": (0, -3, -6), "body": (0, -30, 4), "neck": (0, 22, 0)}, elan), (.76, {**bouge(M, 0, "_right", 80, -4, -20), "body@": (0, -3, -6), "body": (0, -34, 4), "neck": (0, 24, 0)}, arret), (1, {})], .56)
M._attaque("morsure", 1.3, [(0, {}), (.4, toutes(M, lambda i, c: (-8, 0, 0), {"body@": (0, -7, 14), "body": (6, 0, 0), "neck": (-20, 0, 0), **crocs(34)}), arret), (.5, toutes(M, lambda i, c: (-9, 0, 0), {"body@": (0, -7, 15), "body": (6, 0, 0), "neck": (-22, 0, 0), **crocs(40)})),
                            (.62, toutes(M, lambda i, c: (12, 0, 0), {"body@": (0, -4, -20), "body": (4, 0, 0), "neck": (14, 0, 0), **crocs(-14)}), elan), (1, {})], .62)
M._attaque("toile", 2.0, [(0, {}), (.34, toutes(M, lambda i, c: (0, -10, 0), {"body@": (0, 8, 0), "body": (22, 0, 0), "abdomen": (-46, 0, 0), "neck": (-22, 0, 0)}), arret), (.5, toutes(M, lambda i, c: (0, -11, 0), {"body@": (0, 9, 0), "body": (25, 0, 0), "abdomen": (-58, 0, 0), "neck": (-26, 0, 0)})),
                          (.58, toutes(M, lambda i, c: (0, 2, 0), {"body@": (0, 0, -4), "body": (26, 0, 0), "abdomen": (-84, 0, 0), "neck": (-26, 0, 0)}), elan), (.74, toutes(M, lambda i, c: (0, 2, 0), {"body@": (0, 0, -4), "body": (24, 0, 0), "abdomen": (-78, 0, 0), "neck": (-24, 0, 0)})), (1, {})], .58)
# remonter sur son fil, puis retomber : les pattes se rassemblent, puis s'ouvrent
boule = toutes(M, lambda i, c: (0, 44, 74), {"body": (0, 0, 0), "abdomen": (-30, 0, 0), "neck": (20, 0, 0)})
M._attaque("monter", 8.0, [(0, {}), (.06, toutes(M, lambda i, c: (0, 14, 0), {"body@": (0, -14, 0)}), arret), (.1, toutes(M, lambda i, c: (0, -24, -20), {"body@": (0, 10, 0)}), elan), (.16, boule), (.4, {**boule, "body": (0, 60, 5)}), (.64, {**boule, "body": (0, -40, -5)}), (.84, boule),
                           (.9, toutes(M, lambda i, c: (0, 34, -16), {"body": (-8, 0, 0)}), arret), (.915, toutes(M, lambda i, c: (0, 16, 6), {"body@": (0, -16, 0)}), elan), (.95, toutes(M, lambda i, c: (0, 14, 4), {"body@": (0, -14, 0)})), (1, {})], .91)
M.enregistrer(SORTIE / "arachnoire.bbmodel", ecraser=True)
