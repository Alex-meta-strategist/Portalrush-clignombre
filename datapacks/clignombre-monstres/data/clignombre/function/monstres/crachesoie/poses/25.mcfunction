# Crachesoie, animation « death », pose 12
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2774f,-1.45254f,0.1618f],left_rotation:[0.3081f,0.1264f,0.4353f,0.8365f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.11 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
