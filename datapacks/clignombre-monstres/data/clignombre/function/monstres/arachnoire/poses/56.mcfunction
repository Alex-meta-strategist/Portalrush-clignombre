# Arachnoire, animation « idle », pose 19
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-2.4028f,1.11767f,0.9159f],left_rotation:[-0.001f,0.1951f,0.0048f,0.9808f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[2.3737f,1.11797f,0.9812f],left_rotation:[-0.0011f,-0.2207f,-0.0048f,0.9753f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.0482f,0.99397f,-3.9082f],left_rotation:[0.1192f,0.0136f,-0.0017f,0.9928f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
