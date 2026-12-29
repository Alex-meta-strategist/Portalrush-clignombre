"""Guettepierre : une sentinelle des Graveurs. Au repos elle se cache les yeux ; dès qu'on ne la voit plus, elle a changé de pose."""
import numpy as np
from scipy.optimize import minimize

from commun import SORTIE, dessin, elan, habitant

M = habitant("guettepierre", 31)
M.bipede(hanches=14, epaules=27, ecart_epaules=6.5, ecart_jambes=2.5, coude=20, main=13, tete=28, taille=15, flexion=0)
M.jambes = []                                                                   # la robe ne bouge pas : pas de jambes à plier
# la robe : un bloc à peine dégrossi, avec les plis taillés
M.cube("body", "socle", (-7, 0, -6), (14, 2, 12), "pierre_sombre", dessus=("mousse_v", 1))
M.cube("body", "robe_bas", (-6, 2, -5), (12, 6, 10), "pierre", dessous=("mousse_v", 2), motifs=dessin([".s..s..s..s", ".s..s..s..s", "s..s..s..s.", "s..s..s..s.", "s..s..s..s."], {"s": ("pierre_sombre", 1)}, ["north", "south"], v=1))
M.cube("body", "robe", (-5, 8, -4), (10, 8, 8), "pierre", gonfle=.2, motifs=dessin([".s..s..s.", ".s..s..s.", ".s..s..s.", "s..s..s..", "s..s..s.."], {"s": ("pierre_sombre", 1)}, ["north", "south"], v=2))
M.cube("body", "ceinture", (-5, 14, -4), (10, 2, 8), "pierre_sombre", gonfle=.7)
M.cube("torso", "buste", (-5, 16, -3), (10, 12, 7), "pierre", gonfle=.3, motifs=dessin(["..ssssss..", "..s....s..", "..s.vv.s..", "...svvs...", "....ss...."], {"s": ("pierre_sombre", 0), "v": ("violet", 1)}, v=4))
M.cube("torso", "col", (-6, 26, -4), (12, 3, 9), "pierre_sombre", dessus=("mousse_v", 1))
# la cape, brisée d'un côté
M.cube("torso", "cape", (-6, 6, 4.55), (12, 22, 2), "pierre", franges=0, dessous=("mousse_v", 4), motifs=dessin(["s...s....s.."] * 14, {"s": ("pierre_sombre", 1)}, ["south"], v=4))
M.cube("torso", "eclat", (3.4, 24, 3.8), (4, 5, 3), "pierre_sombre", tourne=(12, 20, 18))
# la tête : un capuchon, et dessous un visage sans yeux... ou presque
M.cube("head", "visage", (-4, 28, -4), (8, 9, 7), "pierre", motifs=dessin(["........", "........", ".kk..kk.", ".kkkkkk.", ".kvkkvk.", ".kk..kk.", "...ss...", ".kkkkkk.", ".kpkkpk."], {"k": ("creux", 0), "v": ("violet", 3), "s": ("pierre_sombre", 0), "p": ("pierre", 4)}))
M.cube("head", "capuche", (-5, 35, -5), (10, 4, 10), "pierre", dessus=("mousse_v", 1), gonfle=.1)
M.cube("head", "capuche_dos", (-5, 27, 2), (10, 9, 3), "pierre", gonfle=.2)
M.paire("head", "capuche_cote", (3.6, 27, -5), (2, 9, 8), "pierre", gonfle=.05)
M.cube("head", "pointe", (-2, 38, -1), (4, 3, 5), "pierre_sombre", tourne=(-14, 0, 0))
M.membre("arm", 4, 4, "pierre", haut=1, gonfle=.35)
M.paire("arm", "manche", (4, 24, -3), (5, 5, 6), "pierre_sombre", gonfle=.1)
M.membre("forearm", 4, 4, "pierre", haut=1, bas=0)
M.membre("main", 4, 3, "pierre", haut=0, longueur=3, gonfle=.15)
for d in (-1.4, .1, 1.6):
    M.paire("main", f"griffe{d}", (6 + d - .5, 6.4, -1.2), (1, 5, 1), "pierre_sombre", tourne=(-12, 0, 0))



def tendre(pose, droite, gauche):
    """Plie les bras pour amener chaque paume au point voulu (repère du modèle), la pose du corps étant donnée."""
    q = dict(pose)
    for suf, but, s in (("_right", droite, 1), ("_left", gauche, -1)):
        def ecart(v):
            W = M._monde(M._valeurs({**pose, "arm" + suf: (v[0], v[1], v[2]), "forearm" + suf: (v[3], 0, 0)}))
            m = (W["main" + suf] @ np.array([6.5 * s, 10, 0, 1]))[:3]
            return np.sum((m - but) ** 2) + .0004 * (v[1] ** 2 + v[2] ** 2) + (max(0, v[3]) + max(0, -135 - v[3])) ** 2
        r = min((minimize(ecart, (x, 0, 0, f), method="Nelder-Mead", options=dict(maxiter=900)) for x in (-40, -90, -140) for f in (-30, -90)), key=lambda r: r.fun)
        q["arm" + suf], q["forearm" + suf] = tuple(float(k) for k in r.x[:3]), (float(r.x[3]), 0, 0)
    return q


P = lambda *v: np.array(v, float)
cache = tendre({"torso": (6, 0, 0), "head": (14, 0, 0), "main_right": (-20, 0, 0), "main_left": (-20, 0, 0)}, P(2.4, 32, -8.4), P(-2.4, 31, -8.8))
tend = tendre({"body": (2, 0, 0), "torso": (15, -10, 0), "head": (-16, 12, -9), "main_right": (-50, 0, 0), "main_left": (-60, 0, 0)}, P(7, 29, -15), P(-9, 23, -11))
bondit = tendre({"body": (4, 0, 0), "torso": (25, 0, 0), "head": (-28, 0, 5), "main_right": (-50, 0, 0), "main_left": (-50, 0, 0)}, P(11, 38, -13), P(-11, 38, -13))
abat = tendre({"body": (4, 0, 0), "torso": (40, 0, 0), "head": (-40, 0, 0), "main_right": (-20, 0, 0), "main_left": (-20, 0, 0)}, P(3, 20, -19), P(-3, 20, -19))
arme = tendre({"body": (2, 0, 0), "torso": (6, 0, 0), "head": (-18, 0, 5), "main_right": (-40, 0, 0), "main_left": (-40, 0, 0)}, P(10, 41, -4), P(-10, 41, -4))
M.garde = {}
M.animation("idle", 2.0, lambda t: dict(cache), boucle=True)
M.animation("walk", 2.0, lambda t: dict(tend), boucle=True)
M.animation("run", 2.0, lambda t: dict(bondit), boucle=True)
M._attaque("griffer", .9, [(0, bondit), (.3, arme), (.5, abat, elan), (.65, abat), (1, tend)], .5)
M.par_cles("death", 1.6, [(0, dict(tend)), (.3, {**tend, "torso": (-6, 0, 4), "head": (0, 0, 14)}), (.55, {**tend, "head@": (3, -9, -5), "head": (60, 0, 70), "torso": (20, 0, -8), "arm_right": (20, 0, 30), "arm_right@": (2, -8, 0)}, elan),
                          (.9, {**tend, "head@": (6, -26, -9), "head": (90, 0, 120), "torso@": (0, -9, -4), "torso": (62, 0, -14), "arm_right@": (5, -11, -3), "arm_right": (80, 0, 40), "arm_left@": (-4, -3, 0), "arm_left": (60, 0, -40), "body": (4, 0, 6)}, elan),
                          (1.6, {**tend, "head@": (6, -27, -9), "head": (90, 0, 126), "torso@": (0, -11, -5), "torso": (78, 0, -16), "arm_right@": (5, -11, -3), "arm_right": (84, 0, 40), "arm_left@": (-4, -4, 0), "arm_left": (66, 0, -40), "body": (5, 0, 7), "body@": (0, -4, 0)})], tenir=True)
M.enregistrer(SORTIE / "guettepierre.bbmodel", ecraser=True)
