# Arachnoire, animation « toile », pose 4
scoreboard players set @s moteur.pose 222
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.9504f,-2.20816f,3.7481f],left_rotation:[0.1184f,0.476f,0.1649f,0.8557f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.9504f,-2.20816f,3.7481f],left_rotation:[0.1184f,-0.476f,-0.1649f,0.8557f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-3.392f,0.86594f,-4.1165f],left_rotation:[0.212f,-0.4438f,-0.0058f,0.8707f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[3.392f,0.86594f,-4.1165f],left_rotation:[0.212f,0.4438f,0.0058f,0.8707f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
