# Filoche. Action « bite », tick 8.
tag @s add moteur.frappeur
execute positioned ^ ^.5 ^1.2 as @e[type=#moteur:cibles,distance=..1.5] run function moteur:frapper {degats:1.7,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.fox.bite hostile @a[distance=..48] ~ ~ ~ 0.8 1.4
