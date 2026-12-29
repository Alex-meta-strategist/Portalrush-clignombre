# Arachnoire, animation « pattes », pose 12
scoreboard players set @s moteur.pose 212
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0281f,1.52254f,-2.4719f],left_rotation:[0.2258f,0f,0f,0.9742f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
