# Arachnoire, animation « idle », pose 3
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-3.6383f,-1.02709f,-3.9826f],left_rotation:[-0.0024f,-0.4346f,-0.0187f,0.9004f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[3.5857f,-1.02869f,-4.0237f],left_rotation:[-0.0024f,0.4421f,0.0187f,0.8968f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
