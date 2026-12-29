# Arachnoire, animation « toile », pose 18
scoreboard players set @s moteur.pose 236
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.1092f,-1.05492f,4.4571f],left_rotation:[-0.0003f,0.4999f,-0.0023f,0.8661f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.1092f,-1.05492f,4.4571f],left_rotation:[-0.0003f,-0.4999f,0.0023f,0.8661f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.5675f,-1.07512f,-3.9817f],left_rotation:[-0.002f,-0.4385f,-0.0011f,0.8987f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.5675f,-1.07512f,-3.9817f],left_rotation:[-0.002f,0.4385f,0.0011f,0.8987f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0281f,1.37948f,-3.9404f],left_rotation:[0.1293f,0f,0f,0.9916f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
