# Un Crachesoie descend du plafond. Jamais plus de huit renforts à la fois.
execute store result score #r moteur.var if entity @e[type=minecraft:item_display,tag=clignombre.monstres.renfort,scores={moteur.mort=0},distance=..80]
execute if score #r moteur.var matches 8.. run return 0
execute positioned ~0 ~-1.2 ~0 run function clignombre:monstres/arachnoire/pouvoir/renfort_crachesoie
playsound minecraft:entity.spider.ambient hostile @a[distance=..48] ~ ~ ~ 1.6 1.4
