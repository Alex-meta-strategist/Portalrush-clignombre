# Arachnoire, animation « monter », pose 48
scoreboard players set @s moteur.pose 126
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0184f,0.10217f,0.3811f],left_rotation:[0.0005f,0.0397f,0.0126f,0.9991f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.8111f,-0.22823f,-4.129f],left_rotation:[-0.1381f,-0.0919f,-0.0136f,0.9861f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
