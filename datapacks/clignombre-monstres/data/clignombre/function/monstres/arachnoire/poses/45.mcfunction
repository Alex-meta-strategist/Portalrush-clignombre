# Arachnoire, animation « idle », pose 8
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1183f,1.15916f,-3.9535f],left_rotation:[0.0993f,-0.0159f,0.0016f,0.9949f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
