# Crachesoie. Action « planter », tick 12.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^2.2 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:2.1,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.evoker_fangs.attack hostile @a[distance=..48] ~ ~ ~ 0.8 1.2
particle minecraft:block{block_state:"minecraft:deepslate"} ^ ^.1 ^2.3 .5 .1 .5 0.1 16 normal @a[distance=..64]
