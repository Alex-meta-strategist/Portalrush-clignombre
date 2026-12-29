# Arachnoire, animation « morsure », pose 6
scoreboard players set @s moteur.pose 192
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.182f,-1.63176f,2.4469f],left_rotation:[-0.1306f,-0.047f,-0.3374f,0.9311f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.182f,-1.63176f,2.4469f],left_rotation:[-0.1306f,0.047f,0.3374f,0.9311f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
