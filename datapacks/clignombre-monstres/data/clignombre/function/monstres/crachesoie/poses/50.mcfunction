# Crachesoie, animation « idle », pose 17
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.8253f,-0.79329f,-0.9598f],left_rotation:[0.0048f,-0.4599f,0.0092f,0.8879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7936f,-0.79279f,-0.9812f],left_rotation:[0.0049f,0.4789f,-0.0091f,0.8778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
