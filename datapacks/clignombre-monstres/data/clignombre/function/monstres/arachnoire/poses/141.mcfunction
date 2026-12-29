# Arachnoire, animation « monter », pose 64
scoreboard players set @s moteur.pose 142
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.2222f,-0.09367f,1.497f],left_rotation:[0.4569f,0.5033f,0.1183f,0.7238f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.4341f,0.02713f,0.4061f],left_rotation:[0.3465f,0.0056f,-0.3055f,0.8869f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.6188f,1.40433f,-1.3195f],left_rotation:[-0.2481f,-0.1597f,-0.2421f,0.9243f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.7512f,1.46763f,-1.891f],left_rotation:[-0.0836f,0.6255f,0.3942f,0.6681f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.295f,-0.04377f,-1.3531f],left_rotation:[-0.4432f,0.4493f,-0.0873f,0.7708f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_104
