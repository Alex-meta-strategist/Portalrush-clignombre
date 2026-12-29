# Arachnoire, animation « monter », pose 10
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_15
