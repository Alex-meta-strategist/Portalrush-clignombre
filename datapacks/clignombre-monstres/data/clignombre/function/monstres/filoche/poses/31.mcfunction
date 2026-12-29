# Filoche, animation « idle », pose 5
scoreboard players set @s moteur.pose 32
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[-0.6656f,-0.67348f,0.2619f],left_rotation:[0.0028f,0.1957f,-0.0142f,0.9806f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:11,transformation:{translation:[0.6693f,-0.67338f,0.2528f],left_rotation:[0.0027f,-0.1859f,0.0142f,0.9825f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
