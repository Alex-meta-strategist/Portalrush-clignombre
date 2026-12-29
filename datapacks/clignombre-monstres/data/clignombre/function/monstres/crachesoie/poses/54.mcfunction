# Crachesoie, animation « planter », pose 2
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/crachesoie/coup/planter_2
