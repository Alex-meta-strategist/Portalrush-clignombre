# Arachnoire, animation « monter », pose 35
scoreboard players set @s moteur.pose 113
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.3191f,0.14954f,1.4838f],left_rotation:[0.1321f,-0.4816f,0.0475f,0.8651f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.1633f,-1.85876f,1.0735f],left_rotation:[0.1321f,-0.4816f,0.0475f,0.8651f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.4121f,-1.92276f,2.2676f],left_rotation:[0.1321f,-0.4816f,0.0475f,0.8651f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
