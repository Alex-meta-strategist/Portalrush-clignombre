# Guettepierre, animation « death », pose 6
scoreboard players set @s moteur.pose 7
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0766f,-1.38993f,0.0025f],left_rotation:[0.2475f,0.0158f,0.0928f,0.9643f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0813f,-1.84383f,0.8251f],left_rotation:[0.6354f,-0.1856f,-0.5506f,0.5086f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6755f,-1.65813f,-0.0664f],left_rotation:[0.536f,0.0507f,-0.2285f,0.8111f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8348f,-2.01803f,-0.2559f],left_rotation:[-0.1428f,0.1903f,-0.1363f,0.9617f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8197f,-2.38993f,0.1122f],left_rotation:[-0.5358f,0.2301f,-0.0431f,0.8112f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3095f,-0.98943f,0.3527f],left_rotation:[0.0577f,0.0181f,0.1114f,0.9919f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3446f,-1.14673f,0.8857f],left_rotation:[-0.9439f,-0.103f,0.0461f,0.3104f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
