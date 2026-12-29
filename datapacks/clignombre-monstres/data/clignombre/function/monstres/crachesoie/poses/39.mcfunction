# Crachesoie, animation « idle », pose 6
scoreboard players set @s moteur.pose 40
scoreboard players add @s moteur.suite 8
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0f,-0.8768f,0.0312f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.4808f,-0.2928f,0.6324f],left_rotation:[0.0057f,0.521f,-0.0094f,0.8535f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.8499f,-1.1089f,1.3155f],left_rotation:[0.0107f,0.5209f,-0.0013f,0.8535f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.4921f,-0.2932f,0.6273f],left_rotation:[0.0049f,-0.5092f,0.0082f,0.8606f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.8775f,-1.1101f,1.3004f],left_rotation:[0.0097f,-0.5091f,0f,0.8606f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.0073f,-0.9473f,0.6365f],left_rotation:[0.0043f,0.0184f,-0.0001f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
