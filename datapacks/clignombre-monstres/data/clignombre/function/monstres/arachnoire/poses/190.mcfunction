# Arachnoire, animation « morsure », pose 5
scoreboard players set @s moteur.pose 191
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.59687f,-0.9762f],left_rotation:[0.0518f,0f,0f,0.9987f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.7945f,0.96403f,-3.2347f],left_rotation:[0.0447f,-0.504f,-0.0261f,0.8622f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.7945f,0.96403f,-3.2347f],left_rotation:[0.0447f,0.504f,0.0261f,0.8622f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0281f,1.05753f,-5.1036f],left_rotation:[0.1731f,0f,0f,0.9849f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.127f,-1.75917f,2.529f],left_rotation:[-0.1172f,-0.0361f,-0.292f,0.9485f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.127f,-1.75917f,2.529f],left_rotation:[-0.1172f,0.0361f,0.292f,0.9485f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
