# Arachnoire, animation « monter », pose 70
scoreboard players set @s moteur.pose 148
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5743f,-0.10301f,1.4063f],left_rotation:[0.4518f,0.403f,0.166f,0.7784f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.3057f,-0.02321f,0.75f],left_rotation:[0.3877f,-0.1061f,-0.2743f,0.8736f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.2034f,1.46969f,-1.6469f],left_rotation:[-0.2123f,-0.2661f,-0.2859f,0.8957f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2185f,1.51149f,-1.9907f],left_rotation:[-0.1169f,0.5374f,0.3753f,0.7461f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.6244f,-0.03841f,-1.2396f],left_rotation:[-0.4167f,0.3589f,-0.1494f,0.8217f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.5968f,-0.31291f,-3.8574f],left_rotation:[-0.1411f,0.1926f,0.0518f,0.9697f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_110
