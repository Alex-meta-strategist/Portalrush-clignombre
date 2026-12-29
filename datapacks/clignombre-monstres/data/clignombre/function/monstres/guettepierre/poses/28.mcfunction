# Guettepierre, animation « griffer », pose 10
scoreboard players set @s moteur.pose 29
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.4286f,-0.66241f,0.9384f],left_rotation:[0.9984f,0.0358f,0.0441f,-0.0024f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.5553f,-1.03961f,0.695f],left_rotation:[0.9714f,-0.0087f,-0.1112f,-0.2096f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
