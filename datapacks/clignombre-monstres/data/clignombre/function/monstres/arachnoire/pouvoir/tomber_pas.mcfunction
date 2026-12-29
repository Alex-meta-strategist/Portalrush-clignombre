# Quatre demi-blocs par tick, sans jamais traverser le sol.
execute unless block ~ ~-.5 ~ #clignombre:transparent run return run tp @s ~ ~ ~
scoreboard players add #pas clignombre.monstres.var 1
execute if score #pas clignombre.monstres.var matches 5.. run return run tp @s ~ ~ ~
execute positioned ~ ~-.5 ~ run function clignombre:monstres/arachnoire/pouvoir/tomber_pas
