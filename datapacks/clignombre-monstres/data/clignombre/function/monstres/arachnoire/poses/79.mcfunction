# Arachnoire, animation « monter », pose 2
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 2
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_2
