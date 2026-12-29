# Arachnoire, animation « pattes », pose 7
scoreboard players set @s moteur.pose 207
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,1.17649f,-0.7218f],left_rotation:[-0.2441f,0f,0f,0.9698f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.4367f,1.87649f,-2.2063f],left_rotation:[-0.2417f,-0.135f,0.034f,0.9603f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[2.4367f,1.87649f,-2.2063f],left_rotation:[-0.2417f,0.135f,-0.034f,0.9603f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,2.22059f,1.4111f],left_rotation:[-0.1049f,0f,0f,0.9945f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
