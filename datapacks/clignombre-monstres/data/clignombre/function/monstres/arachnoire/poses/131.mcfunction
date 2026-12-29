# Arachnoire, animation « monter », pose 54
scoreboard players set @s moteur.pose 132
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.2246f,1.75503f,0.0032f],left_rotation:[-0.1674f,0.1482f,-0.3015f,0.9269f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.6829f,1.39243f,-1.2804f],left_rotation:[-0.2524f,-0.1454f,-0.235f,0.9273f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.828f,1.46073f,-1.8842f],left_rotation:[-0.0796f,0.6366f,0.397f,0.6564f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.112f,-0.38017f,-3.6211f],left_rotation:[-0.1431f,0.2569f,0.0707f,0.9532f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_90
