# Filoche, animation « walk », pose 8
scoreboard players set @s moteur.pose 63
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4409f,-0.6239f,0.6457f],left_rotation:[0.0448f,0.54f,-0.1145f,0.8326f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5961f,-0.5823f,0.4292f],left_rotation:[0.0106f,-0.3606f,0.1217f,0.9247f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7253f,-0.6592f,0.0117f],left_rotation:[-0.0136f,0.0643f,-0.0518f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3964f,-0.7457f,-0.62f],left_rotation:[-0.0158f,-0.5525f,0.024f,0.8331f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7002f,-0.6844f,-0.3276f],left_rotation:[-0.0248f,0.177f,0.0236f,0.9836f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
