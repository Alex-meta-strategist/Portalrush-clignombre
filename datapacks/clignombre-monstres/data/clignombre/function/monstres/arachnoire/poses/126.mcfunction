# Arachnoire, animation « monter », pose 49
scoreboard players set @s moteur.pose 127
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.6928f,1.77118f,1.1164f],left_rotation:[0.0344f,0.2879f,-0.3554f,0.8886f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
