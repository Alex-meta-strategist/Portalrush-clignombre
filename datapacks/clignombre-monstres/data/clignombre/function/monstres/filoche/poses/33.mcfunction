# Filoche, animation « idle », pose 7
scoreboard players set @s moteur.pose 34
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6852f,-0.68556f,-0.1687f],left_rotation:[-0.0006f,-0.1302f,-0.0048f,0.9915f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6892f,-0.68546f,-0.1527f],left_rotation:[-0.0005f,0.1135f,0.0048f,0.9935f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
