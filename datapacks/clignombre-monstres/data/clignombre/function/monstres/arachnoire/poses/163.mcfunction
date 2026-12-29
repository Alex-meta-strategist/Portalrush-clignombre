# Arachnoire, animation « monter », pose 86
scoreboard players set @s moteur.pose 164
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.9957f,-0.07605f,1.1366f],left_rotation:[0.4278f,0.2569f,0.2243f,0.8371f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.9917f,-0.07645f,1.1402f],left_rotation:[0.4282f,-0.2585f,-0.2237f,0.8365f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.5168f,1.51505f,-1.9247f],left_rotation:[-0.1645f,-0.4074f,-0.3367f,0.8328f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5243f,1.51485f,-1.9228f],left_rotation:[-0.165f,0.4059f,0.3362f,0.8336f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.0075f,-0.06735f,-0.9571f],left_rotation:[-0.3761f,0.2249f,-0.2332f,0.8681f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_126
