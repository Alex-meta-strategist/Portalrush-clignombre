# Arachnoire, animation « idle », pose 34
scoreboard players set @s moteur.pose 72
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[2.3283f,1.28532f,0.9378f],left_rotation:[0.0028f,-0.2036f,0.0134f,0.979f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-5.0072f,-0.98568f,-1.3476f],left_rotation:[-0.0002f,-0.1408f,-0.022f,0.9898f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[5.0146f,-0.98548f,-1.3217f],left_rotation:[-0.0002f,0.1375f,0.022f,0.9903f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[1.9733f,1.23672f,-1.9365f],left_rotation:[0.004f,0.4478f,-0.008f,0.8941f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
