# Filoche. Morsure en vol.
tag @s add moteur.frappeur
execute positioned ^ ^.5 ^.8 as @e[type=#moteur:cibles,distance=..1.5] run function moteur:frapper {degats:1.7,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.fox.bite hostile @a[distance=..48] ~ ~ ~ 0.9 1.3
