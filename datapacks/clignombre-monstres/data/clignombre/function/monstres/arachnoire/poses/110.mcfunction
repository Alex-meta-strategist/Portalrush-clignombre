# Arachnoire, animation « monter », pose 33
scoreboard players set @s moteur.pose 111
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[3.1238f,-0.45108f,-2.7807f],left_rotation:[-0.1409f,-0.3979f,-0.0881f,0.9023f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
