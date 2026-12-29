# Arachnoire. Commence l'action « fauche ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 48..60
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function clignombre:monstres/arachnoire/anim/fauche
