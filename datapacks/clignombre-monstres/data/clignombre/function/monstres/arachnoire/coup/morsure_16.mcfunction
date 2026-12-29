# Arachnoire. Action « morsure », tick 16.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^4 as @e[type=#moteur:cibles,distance=..2.0] run function moteur:frapper {degats:5.6,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.fox.bite hostile @a[distance=..48] ~ ~ ~ 1.6 0.4
