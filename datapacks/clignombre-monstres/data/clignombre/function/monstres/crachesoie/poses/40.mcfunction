# Crachesoie, animation « idle », pose 7
scoreboard players set @s moteur.pose 41
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-1.1648f,-0.86259f,-0.3136f],left_rotation:[0.0028f,-0.1428f,0.0192f,0.9896f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[1.1497f,-0.86199f,-0.3601f],left_rotation:[0.0033f,0.17f,-0.0191f,0.9853f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
