# Arachnoire, animation « monter », pose 39
scoreboard players set @s moteur.pose 117
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[3.6296f,-0.55552f,-2.0267f],left_rotation:[-0.142f,-0.493f,-0.1076f,0.8516f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
