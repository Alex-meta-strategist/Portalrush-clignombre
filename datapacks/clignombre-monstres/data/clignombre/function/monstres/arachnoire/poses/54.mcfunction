# Arachnoire, animation « idle », pose 17
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-1.7371f,1.11265f,2.208f],left_rotation:[0.0066f,0.5089f,-0.0112f,0.8607f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[1.7857f,1.11385f,2.1799f],left_rotation:[0.0064f,-0.491f,0.0114f,0.8711f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.04f,-0.07135f,2.6109f],left_rotation:[-0.0074f,0.0271f,0.0002f,0.9996f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
