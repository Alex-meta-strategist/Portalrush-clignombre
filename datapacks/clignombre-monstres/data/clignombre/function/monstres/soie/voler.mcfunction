scoreboard players add @s clignombre.monstres.vol 1
execute if score @s clignombre.monstres.vol matches 45.. run return run kill @s
execute unless block ~ ~ ~ #clignombre:transparent run return run function clignombre:monstres/soie/eclater
execute positioned ~ ~-.9 ~ if entity @a[distance=..1.35,gamemode=!spectator] run return run function clignombre:monstres/soie/eclater
tp @s ^ ^ ^.85
execute if score #q moteur.var matches 0..1 run particle minecraft:block{block_state:"minecraft:white_wool"} ~ ~ ~ .1 .1 .1 0 2 normal @a[distance=..48]
