# Guettepierre, animation « death », pose 4
scoreboard players set @s moteur.pose 5
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1614f,-0.45295f,0.0385f],left_rotation:[0.0368f,-0.0098f,-0.1937f,0.9803f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4072f,-0.91995f,0.1221f],left_rotation:[-0.4787f,-0.0974f,-0.0348f,0.8719f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4777f,-0.92135f,0.4645f],left_rotation:[-0.9385f,-0.0492f,-0.0909f,0.3293f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5068f,-0.52675f,0.5794f],left_rotation:[-0.9898f,-0.0062f,-0.1032f,-0.0982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
