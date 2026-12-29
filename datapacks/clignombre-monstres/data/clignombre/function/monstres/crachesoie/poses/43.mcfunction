# Crachesoie, animation « idle », pose 10
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.0203f,-0.31216f,-0.8834f],left_rotation:[0.1818f,0.0175f,-0.0033f,0.9832f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
