# Filoche. Commence l'action « pounce ».
scoreboard players set @s moteur.action 1
scoreboard players set @s moteur.recharge2 90
scoreboard players operation @s moteur.recharge2 += #t moteur.var
scoreboard players set @s moteur.recharge 45
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
execute on vehicle at @s run playsound minecraft:entity.spider.ambient hostile @a[distance=..48] ~ ~ ~ 0.8 2.0
function clignombre:monstres/filoche/anim/pounce_prepare
