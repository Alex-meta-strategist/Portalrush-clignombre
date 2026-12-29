# Arachnoire, animation « idle », pose 28
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-4.8293f,-1.03994f,2.0061f],left_rotation:[-0.003f,0.2037f,-0.0113f,0.979f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[4.8012f,-1.03994f,2.0693f],left_rotation:[-0.0031f,-0.2121f,0.0113f,0.9772f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[1.9256f,1.45106f,-1.9202f],left_rotation:[-0.0048f,0.439f,0.0098f,0.8984f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.0573f,1.19806f,-3.9488f],left_rotation:[0.1022f,0.015f,-0.0015f,0.9947f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
