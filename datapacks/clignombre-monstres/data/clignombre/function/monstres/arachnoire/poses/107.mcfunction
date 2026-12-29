# Arachnoire, animation « monter », pose 30
scoreboard players set @s moteur.pose 108
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[2.4209f,-0.35451f,-3.4213f],left_rotation:[-0.1399f,-0.2936f,-0.0658f,0.9433f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
