# Filoche, animation « death », pose 7
scoreboard players set @s moteur.pose 14
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5684f,-0.96536f,0.5303f],left_rotation:[0.0993f,0.4268f,-0.0375f,0.8981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7091f,-0.89046f,0.1639f],left_rotation:[0.0829f,0.1279f,-0.0661f,0.9861f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.6103f,-0.67036f,-0.3912f],left_rotation:[-0.0189f,0.287f,0.2729f,0.918f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0926f,-0.85926f,-0.4933f],left_rotation:[-0.0988f,-0.1146f,0.0997f,0.9834f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-1.386 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
