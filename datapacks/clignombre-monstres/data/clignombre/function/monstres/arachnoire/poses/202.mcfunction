# Arachnoire, animation « pattes », pose 3
scoreboard players set @s moteur.pose 203
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/pattes_3
