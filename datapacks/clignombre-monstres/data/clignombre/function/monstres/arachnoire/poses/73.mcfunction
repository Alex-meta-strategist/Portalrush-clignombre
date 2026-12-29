# Arachnoire, animation « idle », pose 36
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-2.4054f,1.26704f,-0.6213f],left_rotation:[-0.0011f,-0.1468f,-0.0072f,0.9891f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[2.417f,1.26714f,-0.5808f],left_rotation:[-0.0009f,0.1315f,0.0072f,0.9913f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-3.6118f,-1.29366f,-3.9089f],left_rotation:[0.0034f,-0.4288f,0.0093f,0.9033f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[3.4802f,-1.29156f,-4.0118f],left_rotation:[0.0036f,0.4478f,-0.0092f,0.8941f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.6965f,-1.81896f,3.6143f],left_rotation:[0.0173f,-0.0019f,0f,0.9998f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
