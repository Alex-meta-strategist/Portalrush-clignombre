# Arachnoire, animation « idle », pose 21
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-3.4267f,-1.45821f,-3.9637f],left_rotation:[-0.002f,-0.4495f,0.0188f,0.8931f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[3.5789f,-1.46081f,-3.8447f],left_rotation:[-0.0019f,0.4272f,-0.019f,0.904f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
