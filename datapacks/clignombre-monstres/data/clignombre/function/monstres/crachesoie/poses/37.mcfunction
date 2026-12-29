# Crachesoie, animation « idle », pose 4
scoreboard players set @s moteur.pose 38
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.7987f,-0.74132f,-0.9775f],left_rotation:[-0.0013f,-0.4756f,-0.0024f,0.8796f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.8192f,-0.74112f,-0.9637f],left_rotation:[-0.0013f,0.4633f,0.0024f,0.8862f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.0042f,-0.27952f,-0.8413f],left_rotation:[0.2359f,0.0038f,-0.0009f,0.9718f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
