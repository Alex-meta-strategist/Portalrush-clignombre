# Arachnoire, animation « monter », pose 25
scoreboard players set @s moteur.pose 103
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6637f,-0.24336f,-4.1148f],left_rotation:[-0.1391f,-0.0748f,-0.017f,0.9873f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_30
