# Guettepierre. Pose ici une fausse Guettepierre, tournée dans la direction d'exécution : une seule pièce, jamais animée.
summon minecraft:item_display ~ ~2.49 ~ {Tags:["clignombre.statue","clignombre.statue.neuve"],view_range:2f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"clignombre:monstres/guettepierre/statue"}},transformation:{translation:[-0.00215f,-1.18094f,0.11616f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute positioned ~ ~2.49 ~ as @e[type=minecraft:item_display,tag=clignombre.statue.neuve,distance=..1] run rotate @s ~ 0
tag @e[type=minecraft:item_display,tag=clignombre.statue.neuve,distance=..4] remove clignombre.statue.neuve
setblock ~ ~ ~ minecraft:barrier
setblock ~ ~1 ~ minecraft:barrier
