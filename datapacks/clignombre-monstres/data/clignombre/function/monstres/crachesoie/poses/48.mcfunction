# Crachesoie, animation « idle », pose 15
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.0011f,-0.26331f,-0.8423f],left_rotation:[0.2348f,-0.0009f,0.0002f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
