# Arachnoire, animation « monter », pose 52
scoreboard players set @s moteur.pose 130
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1644f,0.11471f,0.3269f],left_rotation:[-0.0088f,0.2665f,0.0345f,0.9632f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.3475f,-0.29599f,-3.9835f],left_rotation:[-0.1409f,0.1607f,0.048f,0.9757f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
