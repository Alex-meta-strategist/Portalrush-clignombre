# Crachesoie, animation « idle », pose 8
scoreboard players set @s moteur.pose 42
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.791f,-0.84018f,-0.9828f],left_rotation:[0.0054f,-0.4804f,0.0099f,0.877f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.8292f,-0.85098f,-0.9571f],left_rotation:[0.0073f,0.4576f,-0.0141f,0.889f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
