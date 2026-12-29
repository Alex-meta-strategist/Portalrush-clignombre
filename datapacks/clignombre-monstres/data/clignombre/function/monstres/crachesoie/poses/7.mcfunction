# Crachesoie, animation « cracher », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.7303f,-1.05622f,-1.1636f],left_rotation:[-0.1239f,-0.4982f,0.1341f,0.8476f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.7303f,-1.05622f,-1.1636f],left_rotation:[-0.1239f,0.4982f,-0.1341f,0.8476f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
