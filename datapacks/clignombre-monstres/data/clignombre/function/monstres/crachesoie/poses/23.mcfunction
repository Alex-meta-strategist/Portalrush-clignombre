# Crachesoie, animation « death », pose 10
scoreboard players set @s moteur.pose 24
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4773f,-1.57016f,0.2197f],left_rotation:[0.3141f,0.1952f,0.353f,0.8594f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.11 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
