# Arachnoire, animation « idle », pose 35
scoreboard players set @s moteur.pose 73
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0f,-0.06917f,0.375f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-4.7448f,-1.14717f,2.0347f],left_rotation:[0.0031f,0.2122f,-0.0124f,0.9772f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[4.773f,-1.14657f,1.9714f],left_rotation:[0.003f,-0.2036f,0.0124f,0.979f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
