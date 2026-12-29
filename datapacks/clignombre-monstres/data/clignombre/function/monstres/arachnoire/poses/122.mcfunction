# Arachnoire, animation « monter », pose 45
scoreboard players set @s moteur.pose 123
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.0597f,1.81504f,0.6435f],left_rotation:[0.1377f,0.0413f,-0.3559f,0.9234f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.5353f,0.01564f,2.3172f],left_rotation:[0.1606f,-0.2889f,0.0307f,0.9433f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.4037f,-2.02216f,2.2155f],left_rotation:[0.1606f,-0.2889f,0.0307f,0.9433f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.2274f,-2.07216f,3.0019f],left_rotation:[0.1606f,-0.2889f,0.0307f,0.9433f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
