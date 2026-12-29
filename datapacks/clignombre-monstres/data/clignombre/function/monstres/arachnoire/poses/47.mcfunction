# Arachnoire, animation « idle », pose 10
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.61f,-0.99162f,-4.0396f],left_rotation:[0.0017f,-0.4405f,-0.0196f,0.8975f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[3.6402f,-0.99102f,-4.0159f],left_rotation:[0.0017f,0.4362f,0.0196f,0.8996f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.0558f,1.34978f,-3.8617f],left_rotation:[0.1369f,-0.005f,0.0007f,0.9906f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.6653f,-1.69962f,3.628f],left_rotation:[0.0168f,-0.0109f,0.0002f,0.9998f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
