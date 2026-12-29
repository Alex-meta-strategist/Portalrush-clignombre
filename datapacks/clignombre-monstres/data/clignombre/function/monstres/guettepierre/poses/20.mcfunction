# Guettepierre, animation « griffer », pose 2
scoreboard players set @s moteur.pose 21
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/guettepierre/coup/griffer_2
