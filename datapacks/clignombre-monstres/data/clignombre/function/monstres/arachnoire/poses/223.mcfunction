# Arachnoire, animation « toile », pose 6
scoreboard players set @s moteur.pose 224
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-3.3838f,0.94806f,-4.1139f],left_rotation:[0.2205f,-0.4443f,-0.0065f,0.8683f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[3.3838f,0.94806f,-4.1139f],left_rotation:[0.2205f,0.4443f,0.0065f,0.8683f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
