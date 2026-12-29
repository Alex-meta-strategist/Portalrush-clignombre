# Arachnoire, animation « idle », pose 13
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0f,-0.17549f,0.375f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-2.3343f,1.21171f,0.9309f],left_rotation:[0.0026f,0.2009f,-0.0126f,0.9795f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[2.3184f,1.21141f,0.9665f],left_rotation:[0.0027f,-0.2149f,0.0126f,0.9766f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-5.0048f,-1.01659f,-1.306f],left_rotation:[-0.0006f,-0.136f,-0.0204f,0.9905f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.9908f,-1.01689f,-1.3551f],left_rotation:[-0.0007f,0.1423f,0.0203f,0.9896f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
