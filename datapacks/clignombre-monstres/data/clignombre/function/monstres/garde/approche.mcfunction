# Un garde demande si une proie est assez proche pour le réveiller ou le retenir. Une ligne par monstre.
execute if entity @s[tag=clignombre.monstres.racine.guettepierre] if entity @a[tag=moteur.proie,distance=..16] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=clignombre.monstres.racine.filoche] if entity @a[tag=moteur.proie,distance=..14] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=clignombre.monstres.racine.crachesoie] if entity @a[tag=moteur.proie,distance=..19] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=clignombre.monstres.racine.arachnoire] if entity @a[tag=moteur.proie,distance=..25] run scoreboard players set #proche moteur.var 1
