# Guettepierre, animation « death », pose 11
scoreboard players set @s moteur.pose 12
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0416f,-2.18598f,-0.0295f],left_rotation:[0.0417f,-0.0025f,-0.0591f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
