# Arachnoire, animation « monter », pose 66
scoreboard players set @s moteur.pose 144
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1442f,0.11205f,0.3357f],left_rotation:[-0.0066f,0.2311f,0.0285f,0.9725f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4224f,1.77765f,1.2157f],left_rotation:[-0.0204f,0.3969f,-0.3498f,0.8484f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.1648f,1.78025f,-0.1505f],left_rotation:[-0.1388f,0.0828f,-0.3217f,0.9329f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.2532f,-0.39795f,-3.5042f],left_rotation:[-0.1435f,0.2773f,0.0739f,0.9471f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_106
