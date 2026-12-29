# Filoche, animation « walk », pose 4
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.498f,-0.59364f,0.6058f],left_rotation:[0.0536f,-0.4816f,0.1267f,0.8655f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6277f,-0.54694f,0.3865f],left_rotation:[0.0161f,0.3104f,-0.1405f,0.94f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7272f,-0.59704f,-0.0349f],left_rotation:[-0.0071f,-0.021f,0.0921f,0.9955f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6994f,-0.62804f,-0.3497f],left_rotation:[-0.0278f,-0.1956f,-0.0622f,0.9783f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3506f,-0.73814f,-0.6362f],left_rotation:[-0.0046f,0.5965f,-0.0274f,0.8021f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0029f,-0.58384f,-0.5221f],left_rotation:[-0.0698f,-0.0048f,-0.0212f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
