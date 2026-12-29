# Arachnoire, animation « monter », pose 74
scoreboard players set @s moteur.pose 152
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.067f,0.10463f,0.3685f],left_rotation:[-0.0011f,0.1038f,0.013f,0.9945f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.656f,1.78203f,1.1011f],left_rotation:[0.0359f,0.2865f,-0.3609f,0.8868f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.0252f,1.81923f,-0.4121f],left_rotation:[-0.0897f,-0.0341f,-0.3515f,0.9313f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_114
