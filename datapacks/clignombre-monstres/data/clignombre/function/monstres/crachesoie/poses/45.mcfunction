# Crachesoie, animation « idle », pose 12
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.8035f,-0.70924f,-0.9739f],left_rotation:[-0.007f,0.4723f,0.0131f,0.8813f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
