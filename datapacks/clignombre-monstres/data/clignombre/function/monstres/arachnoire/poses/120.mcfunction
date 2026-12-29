# Arachnoire, animation « monter », pose 43
scoreboard players set @s moteur.pose 121
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1436f,1.85652f,-1.022f],left_rotation:[0.0686f,-0.4423f,-0.3878f,0.8058f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.285f,-0.47388f,-2.5624f],left_rotation:[-0.1407f,-0.4268f,-0.093f,0.8885f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.9962f,0.08172f,1.9079f],left_rotation:[0.1471f,-0.3944f,0.0397f,0.9062f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.8655f,-1.93888f,1.6353f],left_rotation:[0.1471f,-0.3944f,0.0397f,0.9062f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.8981f,-2.00148f,2.6605f],left_rotation:[0.1471f,-0.3944f,0.0397f,0.9062f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
