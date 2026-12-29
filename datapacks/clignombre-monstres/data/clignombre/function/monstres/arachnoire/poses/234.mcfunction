# Arachnoire, animation « toile », pose 17
scoreboard players set @s moteur.pose 235
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.10897f,0.3663f],left_rotation:[-0.0042f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0281f,0.91367f,-4.0637f],left_rotation:[0.0336f,0f,0f,0.9994f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
