# Arachnoire. Action « pattes », tick 18.
tag @s add moteur.frappeur
execute positioned ^1.2 ^1 ^4.6 as @e[type=#moteur:cibles,distance=..2.0] run function moteur:frapper {degats:4.8,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
execute positioned ^-1.2 ^1 ^4.6 as @e[type=#moteur:cibles,distance=..2.0] run function moteur:frapper {degats:4.8,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 1.5 0.5
particle minecraft:block{block_state:"minecraft:deepslate_tiles"} ^ ^.1 ^4.8 1.6 .1 .8 0.2 60 normal @a[distance=..64]
