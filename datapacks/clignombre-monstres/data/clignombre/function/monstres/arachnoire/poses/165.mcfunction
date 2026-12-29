# Arachnoire, animation « monter », pose 88
scoreboard players set @s moteur.pose 166
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0219f,-0.24153f,-4.1644f],left_rotation:[-0.1399f,0.0007f,0.0002f,0.9902f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_128
