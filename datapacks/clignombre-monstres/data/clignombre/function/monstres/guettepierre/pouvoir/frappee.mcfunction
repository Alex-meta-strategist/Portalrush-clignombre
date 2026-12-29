# Un joueur a touché quelque chose (progrès clignombre:statue_frappee) : est-ce une statue, et avec quoi ?
advancement revoke @s only clignombre:statue_frappee
execute at @s unless entity @e[type=minecraft:husk,tag=clignombre.monstres.guettepierre,distance=..8,nbt={HurtTime:10s}] run return 0
scoreboard players set #outil clignombre.monstres.var 0
execute if items entity @s weapon.mainhand #minecraft:swords run scoreboard players set #outil clignombre.monstres.var 1
execute if items entity @s weapon.mainhand #minecraft:pickaxes run scoreboard players set #outil clignombre.monstres.var 2
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:burin"}] run scoreboard players set #outil clignombre.monstres.var 3
tag @s add clignombre.frappeur
execute at @s as @e[type=minecraft:husk,tag=clignombre.monstres.guettepierre,distance=..8,nbt={HurtTime:10s}] at @s run function clignombre:monstres/guettepierre/pouvoir/touchee
tag @s remove clignombre.frappeur
