# Arachnoire, animation « idle », pose 27
scoreboard players set @s moteur.pose 65
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0f,0.11335f,0.375f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-5.0335f,-0.95425f,-1.3209f],left_rotation:[0.0007f,-0.1367f,-0.0227f,0.9904f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[5.0223f,-0.95455f,-1.3602f],left_rotation:[0.0007f,0.1416f,0.0227f,0.9897f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
