# Guettepierre, animation « death », pose 15
scoreboard players set @s moteur.pose 16
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0429f,-2.21404f,-0.0308f],left_rotation:[0.0435f,-0.0027f,-0.061f,0.9972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
