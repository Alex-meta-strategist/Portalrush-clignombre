# Exécutée par le corps de la statue.
scoreboard players set #moi clignombre.monstres.var 0
execute on attacker if entity @s[tag=clignombre.frappeur] run scoreboard players set #moi clignombre.monstres.var 1
execute if score #moi clignombre.monstres.var matches 0 run return 0
execute if score #outil clignombre.monstres.var matches 1 run return run function clignombre:monstres/guettepierre/pouvoir/repousser
execute if score #outil clignombre.monstres.var matches 2.. run return run function clignombre:monstres/guettepierre/pouvoir/entamer
playsound minecraft:block.anvil.land player @a[distance=..24] ~ ~ ~ 0.25 2
particle minecraft:crit ~ ~1.3 ~ .3 .4 .3 0.1 6 normal @a[distance=..48]
