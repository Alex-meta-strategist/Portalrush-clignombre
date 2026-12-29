# Arachnoire, animation « idle », pose 7
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-5.0236f,-0.95975f,-1.3537f],left_rotation:[0.0008f,-0.1408f,-0.0219f,0.9898f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[5.031f,-0.95955f,-1.3277f],left_rotation:[0.0008f,0.1375f,0.0219f,0.9903f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
