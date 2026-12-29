# L'épée ne lui fait rien, mais la fait reculer de quelques blocs, même figée.
execute on passengers if entity @s[tag=moteur.racine] run function clignombre:monstres/guettepierre/pouvoir/elan
execute rotated as @p[tag=clignombre.frappeur] rotated ~ 0 positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^.3 ^.85 {Tags:["clignombre.vecteur"]}
data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=clignombre.vecteur,limit=1] Pos
kill @e[type=minecraft:marker,tag=clignombre.vecteur]
playsound minecraft:item.shield.block player @a[distance=..24] ~ ~ ~ 0.9 0.6
playsound minecraft:block.grindstone.use player @a[distance=..24] ~ ~ ~ 0.6 0.6
particle minecraft:block{block_state:"minecraft:deepslate"} ~ ~.1 ~ .4 .1 .4 0.1 14 normal @a[distance=..48]
