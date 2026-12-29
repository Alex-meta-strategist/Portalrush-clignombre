# Arachnoire, animation « monter », pose 75
scoreboard players set @s moteur.pose 153
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_115
