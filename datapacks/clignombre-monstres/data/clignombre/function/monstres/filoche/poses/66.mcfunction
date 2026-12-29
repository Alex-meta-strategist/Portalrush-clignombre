# Filoche, animation « walk », pose 5
scoreboard players set @s moteur.pose 67
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.6061f,-0.63343f,0.5017f],left_rotation:[0.0095f,0.332f,-0.0202f,0.943f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2361f,-0.69313f,0.705f],left_rotation:[-0.029f,-0.6858f,-0.0478f,0.7256f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5386f,-0.67563f,0.4627f],left_rotation:[-0.0031f,0.424f,-0.0102f,0.9056f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6949f,-0.76923f,0.0431f],left_rotation:[-0.015f,-0.0857f,-0.0669f,0.994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6259f,-0.71023f,-0.4174f],left_rotation:[-0.0087f,-0.2791f,0.0191f,0.96f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
