# Arachnoire. Commence l'action « monter ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 190..206
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 900
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function clignombre:monstres/arachnoire/anim/monter
