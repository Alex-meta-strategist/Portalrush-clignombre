# Clignombre, où il ne faut pas cligner des yeux

![Clignombre, où il ne faut pas cligner des yeux](images/statues-entree.png)

Une île de [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Un long tunnel qui descend vers une araignée géante. Ses statues ne bougent que lorsqu'on ne les regarde pas. La porte noire ne s'ouvre qu'avec la clé que laisse Videfer, le chef de [Malenuit](https://github.com/Alex-meta-strategist/Portalrush-malenuit).

## Installer

Sur le serveur Portalrush, l'île se rejoint par son portail. Pour l'essayer seule :

1. Copie le contenu de `monde/` dans un nouveau dossier de `saves/`.
2. Dans son dossier `datapacks/`, copie les sept datapacks de `datapacks/`, puis les quatre du socle ([Portalrush](https://github.com/Alex-meta-strategist/Portalrush)).
3. Copie `resourcepacks/clignombre-textures` et le pack `portalrush-affinites-textures` du socle dans ton dossier `resourcepacks`, puis active-les dans Options > Packs de ressources.
4. Ouvre le monde.

Fait pour Minecraft Horizon, version 26.4.1.

## Les monstres

| Monstre | Points de vie | Rôle |
|---|---|---|
| Guettepierre | 200 | Statue, immobile quand on la regarde. L'épée la repousse, seule une pioche l'abîme |
| Filoche | 65 | Araignée |
| Crachesoie | 90 | Araignée qui crache de la soie |
| Arachnoire | 1000 | Le chef |

## Les armes

| Arme | Dégâts |
|---|---|
| Crochet de Filoche | 4 |
| Patte de Crachesoie | 6,5 |
| Poing de Guettepierre | 9 |
| Burin d'Oriel | 5 |
| Dard d'Arachnoire | 5,5 |

L'armure de l'île est l'**Armure de Soie noire**, d'affinité End.

Une énigme ouvre une salle secrète. La sortie est au bout du tunnel, derrière un voile de soie.

## En images

![Les monstres](images/monstres.png)

![Les armes](images/armes.png)

![L'antre et les araignées](images/antre-et-araignees.png)

![Les salles](images/nouvelles-salles.png)

## Changer quelque chose

| Pour changer | Va dans |
|---|---|
| La place d'un monstre ou d'un coffre, le départ, le chef | `ile.json` |
| La vie, les dégâts, les attaques d'un monstre | `monstres.json` |
| Les chiffres d'une arme, d'une armure | `armes.json`, `armures.json` |
| Un modèle | `blockbench/` (les recettes qui les dessinent sont dans `blockbench/recettes/`) |
| Le contenu d'un coffre | `datapacks/clignombre-butin/data/clignombre/loot_table/coffres/` |
| Un livre | `datapacks/clignombre-histoire/data/clignombre/loot_table/livres/` |
| Le relief | `terrain/` |

`fabrique/tout.sh` refait l'île avec le socle et les outils d'`outils/atelier` du dépôt [Portalrush](https://github.com/Alex-meta-strategist/Portalrush). Le butin est ensuite épuré par `serveur/equilibre/equilibre.py` : à relancer après une nouvelle fabrication.

Essayée avec des joueurs-robots. Pas encore essayée à trois joueurs.
