# Arachnoire, animation « monter », pose 82
scoreboard players set @s moteur.pose 160
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0045f,0.10301f,0.376f],left_rotation:[0.0002f,0.0069f,0.0009f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.805f,1.79751f,0.9628f],left_rotation:[0.0753f,0.1992f,-0.3661f,0.9059f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8739f,1.84371f,-0.5906f],left_rotation:[-0.0544f,-0.1226f,-0.3698f,0.9194f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_122
