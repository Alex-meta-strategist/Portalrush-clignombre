# Filoche, animation « idle », pose 4
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.6874f,-0.65879f,-0.1658f],left_rotation:[-0.0019f,-0.1272f,-0.0153f,0.9918f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.6899f,-0.65869f,-0.1556f],left_rotation:[-0.0018f,0.1165f,0.0153f,0.9931f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.5335f,-0.69009f,-0.5265f],left_rotation:[0.0035f,-0.4124f,0.0077f,0.911f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.5168f,-0.68979f,-0.5406f],left_rotation:[0.0037f,0.4327f,-0.0077f,0.9015f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
