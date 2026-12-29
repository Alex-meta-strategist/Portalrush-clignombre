# Arachnoire, animation « idle », pose 30
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.0224f,0.19738f,2.6366f],left_rotation:[0.015f,0.0146f,-0.0003f,0.9998f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.652f,-1.66112f,3.6376f],left_rotation:[0.015f,0.0146f,-0.0003f,0.9998f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
