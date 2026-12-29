# Crachesoie. Commence l'action « planter ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 38..50
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function clignombre:monstres/crachesoie/anim/planter
