# Arachnoire, animation « toile », pose 10
scoreboard players set @s moteur.pose 228
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0281f,0.8455f,-3.8672f],left_rotation:[-0.1747f,0f,0f,0.9846f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
