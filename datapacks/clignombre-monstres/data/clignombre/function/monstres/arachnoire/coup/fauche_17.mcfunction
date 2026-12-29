# Arachnoire. Action « fauche », tick 17.
tag @s add moteur.frappeur
execute positioned ^3 ^1 ^3 as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:4,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
execute positioned ^ ^1 ^4.4 as @e[type=#moteur:cibles,distance=..2.5] run function moteur:frapper {degats:4,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
execute positioned ^-3 ^1 ^3 as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:4,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
particle minecraft:sweep_attack ^ ^1.2 ^4 2.2 .2 .8 0 8 normal @a[distance=..64]
