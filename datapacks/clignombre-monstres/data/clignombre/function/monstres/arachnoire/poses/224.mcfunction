# Arachnoire, animation « toile », pose 7
scoreboard players set @s moteur.pose 225
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,0.31337f,2.4285f],left_rotation:[-0.0107f,0f,0f,0.9999f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7031f,-1.49233f,3.5032f],left_rotation:[-0.0107f,0f,0f,0.9999f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.7031f,-1.49233f,3.5032f],left_rotation:[-0.0107f,0f,0f,0.9999f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
