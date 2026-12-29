# Crachesoie, animation « cracher », pose 3
scoreboard players set @s moteur.pose 4
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/crachesoie/coup/cracher_3
