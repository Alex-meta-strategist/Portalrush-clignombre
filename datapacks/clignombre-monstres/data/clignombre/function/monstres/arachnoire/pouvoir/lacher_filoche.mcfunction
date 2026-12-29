# Deux Filoches descendent du plafond. Jamais plus de huit renforts à la fois.
execute store result score #r moteur.var if entity @e[type=minecraft:item_display,tag=clignombre.monstres.renfort,scores={moteur.mort=0},distance=..80]
execute if score #r moteur.var matches 8.. run return 0
execute positioned ~1.5 ~-1.2 ~1.5 run function clignombre:monstres/arachnoire/pouvoir/renfort_filoche
execute positioned ~-1.5 ~-1.2 ~-1.5 run function clignombre:monstres/arachnoire/pouvoir/renfort_filoche
playsound minecraft:entity.spider.ambient hostile @a[distance=..48] ~ ~ ~ 1.6 1.4
