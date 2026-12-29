# Arachnoire, animation « morsure », pose 11
scoreboard players set @s moteur.pose 197
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-4.7629f,-1.05181f,1.9288f],left_rotation:[-0.0009f,0.2048f,-0.0005f,0.9788f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.7629f,-1.05181f,1.9288f],left_rotation:[-0.0009f,-0.2048f,0.0005f,0.9788f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-4.9351f,-1.05821f,-1.4015f],left_rotation:[-0.0011f,-0.1424f,-0.0002f,0.9898f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.9351f,-1.05821f,-1.4015f],left_rotation:[-0.0011f,0.1424f,0.0002f,0.9898f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
