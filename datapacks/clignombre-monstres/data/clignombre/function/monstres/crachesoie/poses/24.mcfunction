# Crachesoie, animation « death », pose 11
scoreboard players set @s moteur.pose 25
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.172f,-1.34005f,0.2651f],left_rotation:[0.4255f,-0.2437f,-0.1478f,0.8589f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.11 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
