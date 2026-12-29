# Filoche, animation « idle », pose 6
scoreboard players set @s moteur.pose 33
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-0.61347f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4726f,-0.68737f,0.6049f],left_rotation:[0.0004f,0.4837f,-0.0007f,0.8752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4705f,-0.68737f,0.6062f],left_rotation:[0.0004f,-0.4859f,0.0007f,0.874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0012f,-0.55787f,-0.5203f],left_rotation:[-0.0573f,-0.0018f,-0.0002f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0008f,-0.64897f,0.3613f],left_rotation:[0.0188f,-0.0035f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
