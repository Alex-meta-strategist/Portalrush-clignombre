# Arachnoire, animation « monter », pose 78
scoreboard players set @s moteur.pose 156
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8913f,-0.08913f,1.2282f],left_rotation:[0.4368f,0.2977f,0.2092f,0.8227f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.0939f,-0.06613f,1.0468f],left_rotation:[0.4194f,-0.2168f,-0.2386f,0.8486f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7162f,1.51107f,-1.8714f],left_rotation:[-0.177f,-0.3691f,-0.3241f,0.8528f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3237f,1.52307f,-1.9665f],left_rotation:[-0.1511f,0.4429f,0.3485f,0.8121f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.9142f,-0.05443f,-1.0493f],left_rotation:[-0.3872f,0.2628f,-0.2104f,0.8583f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_118
