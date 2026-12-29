# Arachnoire, animation « monter », pose 36
scoreboard players set @s moteur.pose 114
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[3.4301f,-0.50925f,-2.3706f],left_rotation:[-0.1415f,-0.452f,-0.0993f,0.8751f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_52
