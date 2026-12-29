# Arachnoire, animation « idle », pose 18
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-4.7106f,-1.41924f,1.8892f],left_rotation:[0.0028f,0.1964f,0.0117f,0.9805f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[4.6362f,-1.41944f,2.0564f],left_rotation:[0.0031f,-0.2194f,-0.0117f,0.9756f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
