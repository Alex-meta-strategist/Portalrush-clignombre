# Filoche. Quitte le sol.
scoreboard players set @s moteur.saut 0
tag @s remove clignombre.monstres.touche
execute on vehicle at @s run function moteur:deplacement/bondir
function clignombre:monstres/filoche/anim/pounce_air
