# Arachnoire, animation « idle », pose 25
scoreboard players set @s moteur.pose 63
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0726f,1.00163f,-3.9591f],left_rotation:[0.0977f,0.0177f,-0.0017f,0.9951f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
