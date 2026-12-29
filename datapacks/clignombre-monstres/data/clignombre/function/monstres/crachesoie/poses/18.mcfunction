# Crachesoie, animation « death », pose 5
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.21f,0.15119f,0.5122f],left_rotation:[0.0445f,0.5186f,-0.2422f,0.8188f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8635f,-0.18741f,1.4514f],left_rotation:[0.0076f,0.5204f,-0.3f,0.7994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8059f,-0.28281f,1.5012f],left_rotation:[-0.0313f,-0.5443f,0.2538f,0.799f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.979f,-0.02791f,0.4456f],left_rotation:[-0.0295f,0.2192f,-0.2675f,0.9378f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.9979f,-0.21251f,-0.5281f],left_rotation:[-0.1493f,-0.2378f,-0.2241f,0.9332f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0178f,-0.51131f,0.6446f],left_rotation:[-0.1039f,-0.0121f,-0.0299f,0.9941f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.11 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
