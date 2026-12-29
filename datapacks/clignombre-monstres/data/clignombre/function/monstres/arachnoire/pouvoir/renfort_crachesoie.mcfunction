execute unless block ~ ~ ~ #clignombre:transparent run return 0
function clignombre:monstres/invoquer/crachesoie
# un renfort du chef a moins de vie que les gardes de l'île
execute as @n[type=minecraft:item_display,tag=clignombre.monstres.racine.crachesoie,tag=!clignombre.monstres.renfort,distance=..6] run scoreboard players set @s moteur.vie 5000
execute as @n[type=minecraft:item_display,tag=clignombre.monstres.racine.crachesoie,tag=!clignombre.monstres.renfort,distance=..6] on vehicle run data modify entity @s Health set value 50f
effect give @n[type=minecraft:ravager,tag=clignombre.monstres.crachesoie,distance=..3] minecraft:slow_falling 5 0 true
tag @n[type=minecraft:item_display,tag=clignombre.monstres.racine.crachesoie,tag=!clignombre.monstres.renfort,distance=..4] add clignombre.monstres.renfort
particle minecraft:end_rod ~ ~1 ~ 0 1 0 0 12 normal @a[distance=..64]
