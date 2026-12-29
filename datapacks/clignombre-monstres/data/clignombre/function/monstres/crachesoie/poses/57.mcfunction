# Crachesoie, animation « planter », pose 5
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1342f,-0.16252f,0.4819f],left_rotation:[0.2443f,0.5527f,-0.4202f,0.6769f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6299f,-0.48532f,1.0664f],left_rotation:[0.3226f,0.5114f,-0.3171f,0.7307f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1342f,-0.16252f,0.4819f],left_rotation:[0.2443f,-0.5527f,0.4202f,0.6769f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6299f,-0.48532f,1.0664f],left_rotation:[0.3226f,-0.5114f,0.3171f,0.7307f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
