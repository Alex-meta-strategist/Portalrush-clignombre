"""Filoche : une petite araignée, toute en pattes, qui court par bandes."""
from commun import SORTIE, animer_araignee, araignee, arret, bouge, dessin, elan, habitant, toutes

M = habitant("filoche", 12)
araignee(M, 8, 3.4, 9, 15, 2, articulees=())
M.cube("body", "thorax", (-3, 6, -4), (6, 4, 8), "poils")
M.os("abdomen", (0, 9, 3), "body", rot=(10, 0, 0))
M.cube("abdomen", "abdomen", (-4, 6, 3), (8, 7, 9), "poils", motifs=dessin(["..s..s..", ".s.ss.s.", "s.s..s.s", ".s.ss.s.", "..s..s.."], {"s": ("violet", 1)}, "up", v=2))
M.cube("abdomen", "filiere", (-1, 8, 11.6), (2, 2, 2), "soie")
M.os("neck", (0, 8, -4), "body")
M.cube("neck", "tete", (-3, 6, -8), (6, 5, 5), "chitine", motifs=dessin(["v.vv.v", ".v..v.", "......", ".k..k."], {"v": ("violet", 3), "k": ("creux", 0)}))
M.paire("neck", "croc", (.4, 4, -8.6), (2, 3, 1), "os_pale", tourne=(-12, 0, 0))
animer_araignee(M, 8, 1.25, 20)
M._attaque("bite", .7, [(0, {}), (.35, toutes(M, lambda i, c: (-6, 0, 0), {"body@": (0, -1.5, 3), "body": (-14, 0, 0), "neck": (-16, 0, 0)}), arret), (.55, toutes(M, lambda i, c: (10, 0, 0), {"body@": (0, 0, -5), "body": (10, 0, 0), "neck": (18, 0, 0)}), elan), (1, {})], .55)
cabre = bouge(M, 0, "_left", 10, 40, 0, bouge(M, 0, "_right", 10, 40, 0))
M.par_cles("pounce_prepare", .4, [(0, {}), (.4, toutes(M, lambda i, c: (0, 10, 0), {"body@": (0, -3, 2), "body": (-8, 0, 0)}), arret)])
M.par_cles("pounce_air", .45, [(0, toutes(M, lambda i, c: (0, -14, 0), {"body": (-12, 0, 0)})), (.45, {**toutes(M, lambda i, c: (0, 20, 0)), **cabre, "body": (-20, 0, 0), "neck": (-10, 0, 0)})], tenir=True)
M.par_cles("pounce_land", .6, [(0, toutes(M, lambda i, c: (0, 14, 0), {"body@": (0, -3, 0), "body": (8, 0, 0)})), (.2, toutes(M, lambda i, c: (0, 12, 0), {"body@": (0, -3.4, 0), "neck": (14, 0, 0)}), arret), (.6, {})])
M.enregistrer(SORTIE / "filoche.bbmodel", ecraser=True)
