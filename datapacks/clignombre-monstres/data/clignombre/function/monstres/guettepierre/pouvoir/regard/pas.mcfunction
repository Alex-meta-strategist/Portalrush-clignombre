execute unless block ~ ~ ~ #clignombre:transparent run return fail
execute if entity @s[distance=..2] run return run scoreboard players set #vu clignombre.monstres.var 1
execute if entity @s[distance=..52] facing entity @s eyes positioned ^ ^ ^.7 run function clignombre:monstres/guettepierre/pouvoir/regard/pas
