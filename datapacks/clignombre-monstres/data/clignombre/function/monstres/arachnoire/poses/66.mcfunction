# Arachnoire, animation « idle », pose 29
scoreboard players set @s moteur.pose 67
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-2.3896f,1.45097f,-0.6014f],left_rotation:[-0.0019f,-0.1393f,-0.0132f,0.9902f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[2.3898f,1.45097f,-0.6008f],left_rotation:[-0.0019f,0.139f,0.0132f,0.9902f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.7655f,-1.63043f,3.6008f],left_rotation:[0.0114f,0.018f,-0.0002f,0.9998f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
