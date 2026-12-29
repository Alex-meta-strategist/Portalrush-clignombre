# Guettepierre, animation « griffer », pose 8
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.96763f,-0.0123f],left_rotation:[0.0175f,0f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.3936f,-1.02283f,0.7463f],left_rotation:[-0.9038f,-0.051f,-0.0248f,0.4241f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4059f,-0.65753f,1.0042f],left_rotation:[0.9987f,0.0255f,0.0317f,-0.0295f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.442f,-0.99573f,0.1625f],left_rotation:[-0.0468f,0.1097f,0.0201f,0.9927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.4962f,-1.24863f,0.3688f],left_rotation:[-0.7365f,0.0631f,0.092f,0.6672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5686f,-1.03633f,0.7621f],left_rotation:[0.9684f,-0.0044f,-0.095f,-0.2307f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
