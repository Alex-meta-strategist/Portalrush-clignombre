# Elle s'écrase : tout ce qui est resté sous elle le paie.
data merge entity @s {NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=..4.9] run function moteur:frapper {degats:5.6,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
effect give @a[distance=..4.9,gamemode=!spectator] minecraft:slowness 2 1 true
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.5
playsound minecraft:entity.spider.death hostile @a[distance=..64] ~ ~ ~ 1.6 0.4
particle minecraft:block{block_state:"minecraft:deepslate_tiles"} ~ ~.2 ~ 2.6 .2 2.6 0.3 160 normal @a[distance=..64]
particle minecraft:explosion ~ ~.5 ~ 2 .2 2 0 8 normal @a[distance=..64]
