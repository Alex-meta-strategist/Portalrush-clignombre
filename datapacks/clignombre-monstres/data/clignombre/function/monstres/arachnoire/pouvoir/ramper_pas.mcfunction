# déjà au-dessus d'elle : on ne bouge plus
scoreboard players set #la clignombre.monstres.var 0
execute as @p[tag=moteur.proie,distance=..60] at @s run summon minecraft:marker ~ 0 ~ {Tags:["clignombre.dessous"]}
execute positioned ~ 0 ~ if entity @e[type=minecraft:marker,tag=clignombre.dessous,distance=..1.2] run scoreboard players set #la clignombre.monstres.var 1
kill @e[type=minecraft:marker,tag=clignombre.dessous]
execute if score #la clignombre.monstres.var matches 0 run tp @s ~ ~ ~
