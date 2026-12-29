# Exécutée par le cadran touché.
scoreboard players set #sens clignombre.monstres.var 1
execute if data entity @s attack run scoreboard players set #sens clignombre.monstres.var -1
data remove entity @s interaction
data remove entity @s attack
scoreboard players operation @s clignombre.monstres.lettre += #sens clignombre.monstres.var
execute if score @s clignombre.monstres.lettre matches 9.. run scoreboard players set @s clignombre.monstres.lettre 0
execute if score @s clignombre.monstres.lettre matches ..-1 run scoreboard players set @s clignombre.monstres.lettre 8
execute if score @s clignombre.monstres.lettre matches 0 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/g"
execute if score @s clignombre.monstres.lettre matches 1 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/o"
execute if score @s clignombre.monstres.lettre matches 2 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/l"
execute if score @s clignombre.monstres.lettre matches 3 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/e"
execute if score @s clignombre.monstres.lettre matches 4 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/m"
execute if score @s clignombre.monstres.lettre matches 5 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/r"
execute if score @s clignombre.monstres.lettre matches 6 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/n"
execute if score @s clignombre.monstres.lettre matches 7 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/c"
execute if score @s clignombre.monstres.lettre matches 8 positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components."minecraft:item_model" set value "clignombre:enigme/i"
playsound minecraft:block.grindstone.use block @a[distance=..20] ~ ~ ~ 0.5 1.4
playsound minecraft:block.amethyst_block.chime block @a[distance=..20] ~ ~ ~ 1 0.8
execute if entity @e[type=minecraft:interaction,tag=clignombre.cadran.0,distance=..8,scores={clignombre.monstres.lettre=1}] if entity @e[type=minecraft:interaction,tag=clignombre.cadran.1,distance=..8,scores={clignombre.monstres.lettre=5}] if entity @e[type=minecraft:interaction,tag=clignombre.cadran.2,distance=..8,scores={clignombre.monstres.lettre=8}] if entity @e[type=minecraft:interaction,tag=clignombre.cadran.3,distance=..8,scores={clignombre.monstres.lettre=3}] if entity @e[type=minecraft:interaction,tag=clignombre.cadran.4,distance=..8,scores={clignombre.monstres.lettre=2}] run function clignombre:monstres/enigme/ouvrir
