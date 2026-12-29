# Arachnoire, animation « idle », pose 33
scoreboard players set @s moteur.pose 71
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-2.3186f,1.28711f,0.9596f],left_rotation:[0.0029f,0.2122f,-0.0134f,0.9771f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
