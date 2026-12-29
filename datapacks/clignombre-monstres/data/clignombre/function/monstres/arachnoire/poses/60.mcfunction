# Arachnoire, animation « idle », pose 23
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-4.8943f,-1.43419f,-1.2097f],left_rotation:[0.0004f,-0.1268f,0.0194f,0.9917f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.8405f,-1.43289f,-1.3973f],left_rotation:[0.0005f,0.1515f,-0.0193f,0.9883f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-1.9097f,1.40211f,-1.9259f],left_rotation:[-0.0059f,-0.442f,-0.0119f,0.8969f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.5787f,-1.61669f,3.7298f],left_rotation:[-0.012f,0.0339f,0.0004f,0.9994f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
