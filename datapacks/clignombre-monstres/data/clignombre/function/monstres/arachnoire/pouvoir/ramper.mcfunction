# Au plafond, elle se place au-dessus de sa proie.
execute facing entity @p[tag=moteur.proie,distance=..60] feet rotated ~ 0 positioned ^ ^ ^.55 if block ~ ~1 ~ #clignombre:transparent if block ~ ~3 ~ #clignombre:transparent run function clignombre:monstres/arachnoire/pouvoir/ramper_pas
execute if score #q20 moteur.var matches 0 run playsound minecraft:entity.spider.step hostile @a[distance=..48] ~ ~ ~ 2 0.4
