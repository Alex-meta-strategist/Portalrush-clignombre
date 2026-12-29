# Arachnoire, animation « idle », pose 26
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-2.4039f,1.40644f,0.9305f],left_rotation:[-0.0014f,0.2008f,0.0069f,0.9796f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[2.3805f,1.42244f,0.9633f],left_rotation:[-0.001f,-0.2136f,-0.0044f,0.9769f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
