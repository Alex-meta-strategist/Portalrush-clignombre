# Arachnoire, animation « toile », pose 8
scoreboard players set @s moteur.pose 226
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0281f,0.90548f,-3.893f],left_rotation:[-0.1608f,0f,0f,0.987f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
