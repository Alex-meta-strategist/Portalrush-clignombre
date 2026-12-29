# Arachnoire, animation « idle », pose 39
scoreboard players set @s moteur.pose 77
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0338f,1.29107f,-3.8297f],left_rotation:[0.1484f,-0.001f,0.0001f,0.9889f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
