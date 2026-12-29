# Crachesoie, animation « idle », pose 18
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.1523f,-0.77378f,-0.3504f],left_rotation:[-0.001f,-0.1643f,-0.0061f,0.9864f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.1611f,-0.77358f,-0.3234f],left_rotation:[-0.0009f,0.1485f,0.0062f,0.9889f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
