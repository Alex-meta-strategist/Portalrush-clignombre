"""Pose les monstres et les coffres de Clignombre, là où l'on peut vraiment aller à pied, et remplit ile.json.

    python placer.py        (après fabriquer_ile.py, avant generer_ile.py)
"""
import json
from collections import deque
from pathlib import Path

import numpy as np

from fabriquer_ile import ANTRE, C, CARREFOUR, COCONS, CRISTAUX, DEPART, GARDIENS, GOUFFRE, HAUT, PILIERS, RESERVE, PORTE, SECRETE, VESTIBULE

ICI = Path(__file__).resolve().parent.parent
MOUS = ("air", "light", "short_grass", "pale_moss_carpet", "hanging_roots", "cobweb")
SENS = (("east", 1, 0), ("west", -1, 0), ("south", 0, 1), ("north", 0, -1))


def marcher(S, depart):
    N = S.shape[1]
    vu, q = {depart}, deque([depart])
    while q:
        x, z, y = q.popleft()
        for _, a, b in SENS:
            u, w = x + a, z + b
            if not (0 <= u < N and 0 <= w < N):
                continue
            for v in (y + 1, y, y - 1, y - 2, y - 3):
                if v > y and S[y + 2, z, x]:
                    continue
                if S[v - 1, w, u] and not S[v:max(v, y) + 2, w, u].any():
                    if (u, w, v) not in vu:
                        vu.add((u, w, v))
                        q.append((u, w, v))
                    break
    return vu


def main():
    T = np.load(ICI.parent / "terrain-clignombre.npz")
    V, noms = T["volume"], [str(n) for n in T["noms"]]
    S = ~np.isin(V, [i for i, b in enumerate(noms) if b.split("[")[0] in MOUS])
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    d = (DEPART[0] + C, DEPART[1] + C, HAUT + 1)
    ferme = marcher(S, d)
    s = CARREFOUR[2]
    assert not any(38 <= x - C <= 64 and abs(z - C + 10) < 10 and y > 85 for x, z, y in ferme), "la salle secrète se rejoint sans l'énigme"
    S[s + 1:s + 6, PORTE[1] - 2 + C:PORTE[1] + 3 + C, PORTE[0] + C:PORTE[0] + 2 + C] = False
    vu = marcher(S, d)
    assert not any(x - C > 131 and y < 70 and z - C < -90 for x, z, y in vu), "la sortie s'atteint sans battre le chef"
    etages = {}
    for x, z, y in vu:
        etages.setdefault((x, z), []).append(y)
    pris, postes, coffres = [], [], []

    def niveau(u, w, y0, tolere):
        return next((y for y in etages.get((u, w), ()) if y0 is None or abs(y - y0) <= tolere), None)

    def poste(m, x, z, regarde, y0, r=1, haut=3, ecart=3.5, loin=8, tolere=2):
        for _, u, w in sorted((a * a + b * b, int(x + C) + a, int(z + C) + b) for a in range(-loin, loin + 1) for b in range(-loin, loin + 1)):
            y = niveau(u, w, y0, tolere)
            if y is None or any(np.hypot(u - a, w - b) < max(ecart, e) and abs(y - v) < 6 for a, b, v, e in pris):
                continue
            if S[y + 1:y + haut, w - r:w + r + 1, u - r:u + r + 1].any() or any(niveau(u + a, w + b, y, 1) is None for a in range(-r, r + 1) for b in range(-r, r + 1)):
                continue
            pris.append((u, w, y, ecart))
            yaw = (round(np.degrees(np.arctan2(-(regarde[0] - u + C), regarde[1] - w + C)) / 5) * 5 + 180) % 360 - 180
            postes.append({"monstre": m, "x": u - C + .5, "y": int(y), "z": w - C + .5, "yaw": int(yaw)})
            return
        raise SystemExit(f"Pas de place pour {m} près de {x}, {z}")

    def coffre(contenu, x, z, y0, loin=11, tolere=1):
        choix = []
        for a in range(-loin, loin + 1):
            for b in range(-loin, loin + 1):
                u, w = int(x + C) + a, int(z + C) + b
                y = niveau(u, w, y0, tolere)
                if y is None or V[y, w, u] and noms[V[y, w, u]].split("[")[0] != "light" or S[y + 1, w, u] or any(np.hypot(u - i, w - j) < 2 and abs(y - v) < 4 for i, j, v, e in pris):
                    continue
                for sens, dx, dz in SENS:
                    if S[y, w - dz, u - dx] and niveau(u + dx, w + dz, y, 0) and niveau(u + 2 * dx, w + 2 * dz, y, 1):
                        choix.append((a * a + b * b, u, y, w, sens))
        if not choix:
            raise SystemExit(f"Pas de mur pour un coffre près de {x}, {z}")
        _, u, y, w, sens = min(choix)
        pris.append((u, w, y, 0))
        coffres.append({"x": u - C, "y": int(y), "z": w - C, "sens": sens, "contenu": contenu})

    G, F, K = "guettepierre", "filoche", "crachesoie"
    # --- le chef, au milieu de son antre
    a, b, s, r, _ = ANTRE
    poste("arachnoire", a + 4, b, (a - r, b), s + 1, 3, 6, 9)
    for dx, dz in ((-8, 16), (-8, -16), (14, 15), (14, -15)):                    # quatre statues au bord : elles attendent qu'on soit aveuglé
        poste(G, a + dx, b + dz, (a, b), s + 1, ecart=5)
    # --- le vestibule : une seule statue, pour apprendre
    a, b, s, r, _ = VESTIBULE
    poste(G, a, b - 6, (a, b + r), s + 1)
    # --- la salle des piliers : on en perd toujours une de vue
    a, b, s, r, _ = PILIERS
    for dx, dz in ((-13, -5), (6, -13), (13, 6), (-5, 14), (-14, 9)):
        poste(G, a + dx, b + dz, (a, b), s + 1, ecart=5)
    # --- le carrefour : deux de chaque côté, et les premières araignées
    a, b, s, r, _ = CARREFOUR
    for dx, dz in ((-6, -7), (-6, 8)):
        poste(G, a + dx, b + dz, PORTE, s + 1, ecart=5)
    for dx, dz in ((0, -5), (2, 4), (-2, 0)):
        poste(F, a + dx, b + dz, (a, b + 20), s + 1, ecart=3)
    # --- la salle des cocons : le nid
    a, b, s, r, _ = COCONS
    for dx, dz in ((-10, 0), (8, -8)):
        poste(K, a + dx, b + dz, (a, b + r), s + 1, ecart=5)
    for dx, dz in ((-3, 5), (0, 7), (3, 4), (9, 2), (11, 6), (-7, -7), (-4, -10)):
        poste(F, a + dx, b + dz, (a, b + r), s + 1, ecart=2.6)
    for dx, dz in ((-11, 8), (4, -12)):
        poste(G, a + dx, b + dz, (a, b), s + 1, ecart=4)
    # --- les gardiens : cinq vraies statues parmi les socles
    a, b, s, r, _ = GARDIENS
    for dx, dz in ((-13, 3), (0, 14), (12, 8), (0, -9), (-4, 8)):
        poste(G, a + dx, b + dz, (a, b), s + 1, ecart=4)
    # --- le gouffre : une statue au bout de chaque pont, un tireur au bord
    a, b, s, r, _ = GOUFFRE
    poste(G, a + 17, b + 6, (a, b), s + 1, ecart=4); poste(G, a - 6, b - 17, (a, b), s + 1, ecart=4); poste(G, a - 16, b + 7, (a, b), s + 1, ecart=4)
    poste(K, a + 10, b - 14, (a, b + r), s + 1, ecart=4)
    # --- les cristaux
    a, b, s, r, _ = CRISTAUX
    poste(K, a + 6, b + 11, (a - r, b), s + 1, ecart=4)
    for dx, dz in ((-3, 3), (2, -3), (5, 4), (0, 8)):
        poste(F, a + dx, b + dz, (a - r, b), s + 1, ecart=2.6)
    for dx, dz in ((3, -14), (-6, 14)):
        poste(G, a + dx, b + dz, (a, b), s + 1, ecart=4)
    # --- la réserve : la dernière garde
    a, b, s, r, _ = RESERVE
    for dx, dz in ((3, -4), (5, 4)):
        poste(K, a + dx, b + dz, (a - r, b), s + 1, ecart=4)
    for dx, dz in ((-2, -3), (-1, 4), (8, 0)):
        poste(F, a + dx, b + dz, (a - r, b), s + 1, ecart=2.6)
    # --- les couloirs : une rencontre au milieu de chacun, au plus près du sol réel
    chemin = sorted((x, z, y) for x, z, y in vu)
    salles = [(q[0], q[1], q[3]) for q in (VESTIBULE, PILIERS, CARREFOUR, SECRETE, COCONS, GARDIENS, GOUFFRE, CRISTAUX, RESERVE, ANTRE)]
    prof = parcours(vu, d)
    libres = [c for c in chemin if c in prof and c[1] - C < 104 and c[2] < HAUT + 4 and all(np.hypot(c[0] - C - i, c[1] - C - j) > k + 5 for i, j, k in salles)]
    libres.sort(key=prof.get)
    groupes, avant = [], None
    for c in libres:                                                            # des morceaux de couloir séparés par les salles
        if avant is None or prof[c] - avant > 12:
            groupes.append([])
        groupes[-1].append(c); avant = prof[c]
    groupes = [g for g in groupes if prof[g[-1]] - prof[g[0]] > 14]
    print(len(groupes), "couloirs", [(prof[g[0]], prof[g[-1]]) for g in groupes])
    for k, g in enumerate(groupes):
        m = g[len(g) // 2]; f = g[len(g) // 4]
        poste((G, K, F, G, F, K, G, K)[k % 8], m[0] - C, m[1] - C, (f[0] - C, f[1] - C), m[2], 0, loin=6)
        if k:
            for e in (3, 5):
                q = g[len(g) * e // 8]
                poste(F, q[0] - C, q[1] - C, (f[0] - C, f[1] - C), q[2], 0, ecart=2.4, loin=6)

    # --- les coffres
    a, b, s, r, _ = VESTIBULE
    coffre("vestibule", a + 8, b + 3, s + 1)
    a, b, s, r, _ = PILIERS
    coffre("piliers", a - 16, b - 6, s + 1); coffre("indices", a + 6, b + 17, s + 1)     # le livre et les pioches : après les premières statues
    a, b, s, r, _ = CARREFOUR
    coffre("carrefour", a - 6, b - 10, s + 1)
    a, b, s, r, _ = COCONS
    coffre("cocons", a - 13, b - 6, s + 1); coffre("cocons", a + 13, b, s + 1)
    a, b, s, r, _ = GARDIENS
    coffre("piliers", a - 14, b + 10, s + 1)
    a, b, s, r, _ = GOUFFRE
    coffre("carrefour", a - 16, b - 10, s + 1)
    a, b, s, r, _ = CRISTAUX
    coffre("cocons", a + 2, b - 16, s + 1)
    a, b, s, r, _ = RESERVE
    coffre("cocons", a + 2, b - 13, s + 1)
    a, b, s, r, _ = SECRETE
    coffre("oriel", a + 7, b, s + 1); coffre("oriel", a + 6, b + 6, s + 1)
    a, b, s, r, _ = ANTRE
    coffre("arachnoire", a + 20, b - 13, s + 1, 11, 3); coffre("arachnoire", a + 20, b + 13, s + 1, 11, 3)

    fiche["chef"] = {"monstre": "arachnoire", "nom": "Arachnoire", "reveil": "Elle ne cligne d'aucun œil", "victoire": "Le noir a enfin fermé les yeux",
                     "zone": {"x": ANTRE[0] + .5, "y": ANTRE[2] + 1, "z": ANTRE[1] + .5, "rayon": ANTRE[3] - 2}}
    fiche["tentes"] = [{"nom": n, "x": q[0], "y": q[2] + 1, "z": q[1], "rayon": q[3]} for n, q in (("Le vestibule", VESTIBULE), ("La salle des piliers", PILIERS), ("Le carrefour", CARREFOUR), ("La chambre d'Oriel", SECRETE), ("Le nid", COCONS), ("La salle des gardiens", GARDIENS), ("Le gouffre", GOUFFRE), ("La grotte aux cristaux", CRISTAUX), ("Le garde-manger", RESERVE), ("L'antre", ANTRE))]
    fiche["postes"], fiche["coffres"] = postes, coffres
    t = json.dumps({k: v for k, v in fiche.items() if k not in ("tentes", "postes", "coffres")}, ensure_ascii=False, indent=2)[:-2]
    ligne = lambda k: f'  "{k}": [\n' + ",\n".join("    " + json.dumps(e, ensure_ascii=False) for e in fiche[k]) + "\n  ]"
    (ICI / "ile.json").write_text(t + ",\n" + ",\n".join(ligne(k) for k in ("tentes", "postes", "coffres")) + "\n}\n", "utf8")
    compte = {}
    for p in postes:
        compte[p["monstre"]] = compte.get(p["monstre"], 0) + 1
    print(compte, len(postes), "monstres,", len(coffres), "coffres")
    for n, q in (("vestibule", VESTIBULE), ("piliers", PILIERS), ("carrefour", CARREFOUR), ("secrète", SECRETE), ("cocons", COCONS), ("gardiens", GARDIENS), ("gouffre", GOUFFRE), ("cristaux", CRISTAUX), ("reserve", RESERVE), ("antre", ANTRE)):
        print(f"  {n} :", min((prof[(q[0] + C + a, q[1] + C + b, y)] for a in range(-6, 7) for b in range(-6, 7) for y in etages.get((q[0] + C + a, q[1] + C + b), ()) if abs(y - q[2] - 1) < 3), default="PAS ACCESSIBLE"), "pas depuis le départ")
    hors = [c for c in ferme if c[2] < 40 or (c[1] - C < 100 and c[2] > HAUT + 6)]
    print("cases atteintes hors du tunnel, sur la montagne :", len(hors))


def parcours(vu, d):
    prof, q = {d: 0}, deque([d])
    while q:
        x, z, y = c = q.popleft()
        for _, a, b in SENS:
            for v in (y + 1, y, y - 1, y - 2, y - 3):
                n = (x + a, z + b, v)
                if n in vu:
                    if n not in prof:
                        prof[n] = prof[c] + 1; q.append(n)
                    break
    return prof


if __name__ == "__main__":
    main()
