"""Crachesoie : ventre énorme et pâle, plein de soie. Elle reste loin et crache des toiles."""
from commun import SORTIE, animer_araignee, araignee, arret, bouge, dessin, elan, habitant, toutes

M = habitant("crachesoie", 23)
araignee(M, 17, 5, 17, 32, 3, fans=(62, 24, -18, -56), monte=42, articulees=(0,), bout="soie")
M.cube("body", "thorax", (-5, 13, -7), (10, 7, 13), "chitine", dessus=("soie", 1))
M.os("abdomen", (0, 19, 5), "body", rot=(-24, 0, 0))
M.cube("abdomen", "ventre", (-9, 13, 4), (18, 16, 20), "soie", motifs=[dessin(["......v...v......", ".....v.v.v.v.....", "....v...v...v....", ".....v.v.v.v.....", "......v...v......"], {"v": ("chitine_claire", 1)}, "up", v=6), dessin([".v..............v.", "..v............v..", "...v..........v...", "..v............v..", ".v..............v."], {"v": ("chitine_claire", 1)}, ["south"], v=4)])
M.cube("abdomen", "ventre_haut", (-7, 28, 7), (14, 3, 14), "soie")
M.cube("abdomen", "ventre_bas", (-7, 11, 7), (14, 3, 14), "chitine_claire")
M.cube("abdomen", "filiere", (-3, 14, 23), (6, 6, 4), "chitine", gonfle=.1)
M.os("fx_poche", (0, 20, 22), "abdomen")
M.paire("fx_poche", "poche", (8.4, 18, 10), (1, 5, 7), "venin")
M.os("neck", (0, 17, -7), "body")
M.cube("neck", "tete", (-5, 13, -14), (10, 8, 8), "chitine", motifs=dessin(["..........", ".vv....vv.", ".vv.vv.vv.", "....vv....", "..........", "...kkkk...", "...kkkk..."], {"v": ("venin", 3), "k": ("creux", 0)}))
M.paire("neck", "croc", (1, 9, -14.6), (2, 5, 2), "os_pale", tourne=(-14, 0, 6))
M.cube("neck", "soies", (-4, 20.6, -12), (8, 1, 6), "poils", gonfle=.2)
animer_araignee(M, 17, .85, 14)
M._attaque("cracher", 1.5, [(0, {}), (.4, toutes(M, lambda i, c: (-6, -6, 0), {"body@": (0, 1, 3), "body": (-18, 0, 0), "abdomen": (34, 0, 0), "neck": (-22, 0, 0)}), arret), (.52, toutes(M, lambda i, c: (-6, -6, 0), {"body@": (0, 1, 3.4), "body": (-20, 0, 0), "abdomen": (40, 0, 0), "neck": (-26, 0, 0)})),
                            (.6, toutes(M, lambda i, c: (6, 4, 0), {"body@": (0, -2, -4), "body": (12, 0, 0), "abdomen": (-14, 0, 0), "neck": (16, 0, 0)}), elan), (1, {})], .6)
M._attaque("planter", 1.1, [(0, {}), (.4, bouge(M, 0, "_left", 24, 62, 20, bouge(M, 0, "_right", 24, 62, 20, {"body@": (0, 2, 2), "body": (-16, 0, 0)})), arret),
                            (.55, bouge(M, 0, "_left", 26, -8, -26, bouge(M, 0, "_right", 26, -8, -26, {"body@": (0, -2, -5), "body": (10, 0, 0)})), elan), (1, {})], .55)
M.enregistrer(SORTIE / "crachesoie.bbmodel", ecraser=True)
