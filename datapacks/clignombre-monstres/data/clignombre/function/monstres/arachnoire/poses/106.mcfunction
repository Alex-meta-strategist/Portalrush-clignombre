# Arachnoire, animation « monter », pose 29
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.2266f,-0.26372f,-3.9893f],left_rotation:[-0.1393f,-0.142f,-0.0321f,0.9795f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.1862f,-0.00372f,2.5123f],left_rotation:[0.1655f,-0.2205f,0.0205f,0.961f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.0515f,-2.04532f,2.5242f],left_rotation:[0.1655f,-0.2205f,0.0205f,0.961f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7759f,-2.09312f,3.1324f],left_rotation:[0.1655f,-0.2205f,0.0205f,0.961f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_34
