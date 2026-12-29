# Crachesoie, animation « idle », pose 11
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0f,-0.78125f,0.0312f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.5024f,-0.20515f,0.6336f],left_rotation:[-0.0057f,0.5239f,0.0092f,0.8517f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-0.8498f,-1.02035f,1.3556f],left_rotation:[-0.0116f,0.5238f,-0.0005f,0.8518f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.5175f,-0.20565f,0.6259f],left_rotation:[-0.0058f,-0.5061f,-0.0098f,0.8624f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.8935f,-1.02195f,1.3322f],left_rotation:[-0.0115f,-0.506f,0f,0.8624f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.012f,-0.84915f,0.6375f],left_rotation:[-0.002f,0.0299f,0.0001f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
