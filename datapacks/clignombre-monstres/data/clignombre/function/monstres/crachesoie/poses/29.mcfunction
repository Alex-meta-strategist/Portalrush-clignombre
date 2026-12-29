# Crachesoie, animation « death », pose 16
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.0429f,-1.2781f,0.1552f],left_rotation:[0.3167f,0.0698f,0.5382f,0.778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.1034f,-1.2932f,0.1396f],left_rotation:[0.4447f,-0.1796f,-0.2474f,0.8419f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.11 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
