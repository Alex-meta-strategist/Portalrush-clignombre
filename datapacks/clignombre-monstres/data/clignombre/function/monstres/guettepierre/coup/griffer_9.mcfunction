# Guettepierre. Action « griffer », tick 9.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^1.6 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:7,magie:50,element:"",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 0.9 0.5
particle minecraft:block{block_state:"minecraft:deepslate"} ^ ^1.2 ^1.5 .4 .4 .4 0.1 14 normal @a[distance=..64]
