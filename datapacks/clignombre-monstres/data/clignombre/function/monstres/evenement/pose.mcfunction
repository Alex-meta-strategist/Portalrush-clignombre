# Le moteur demande « pose » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=clignombre.monstres.racine.guettepierre] if score @s moteur.dort matches 1 run return run function clignombre:monstres/guettepierre/figer
execute if entity @s[tag=clignombre.monstres.racine.guettepierre] run return run function clignombre:monstres/guettepierre/jouer_pose with storage moteur:tmp
execute if entity @s[tag=clignombre.monstres.racine.filoche] run return run function clignombre:monstres/filoche/jouer_pose with storage moteur:tmp
execute if entity @s[tag=clignombre.monstres.racine.crachesoie] run return run function clignombre:monstres/crachesoie/jouer_pose with storage moteur:tmp
execute if entity @s[tag=clignombre.monstres.racine.arachnoire] run return run function clignombre:monstres/arachnoire/jouer_pose with storage moteur:tmp
