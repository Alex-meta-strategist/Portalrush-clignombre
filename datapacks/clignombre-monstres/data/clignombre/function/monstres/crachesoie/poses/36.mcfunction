# Crachesoie, animation « idle », pose 3
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-1.1568f,-0.69853f,-0.334f],left_rotation:[-0.0028f,-0.1547f,-0.0179f,0.9878f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[1.1549f,-0.69853f,-0.3399f],left_rotation:[-0.0028f,0.1581f,0.0179f,0.9873f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
