execute if entity @s[tag=clignombre.soie.toile] positioned ~ ~-.9 ~ as @a[distance=..1.9,gamemode=!spectator,gamemode=!creative] run function clignombre:monstres/soie/toile
execute if entity @s[tag=clignombre.soie.crachat] positioned ~ ~-.9 ~ as @a[distance=..1.7,gamemode=!spectator,gamemode=!creative] run function clignombre:monstres/soie/crachat
particle minecraft:block{block_state:"minecraft:cobweb"} ~ ~ ~ .5 .5 .5 0.1 40 normal @a[distance=..48]
playsound minecraft:block.cobweb.break hostile @a[distance=..32] ~ ~ ~ 1.5 0.6
kill @s
