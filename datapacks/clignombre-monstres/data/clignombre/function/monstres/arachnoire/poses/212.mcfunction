# Arachnoire, animation « pattes », pose 13
scoreboard players set @s moteur.pose 213
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.878f,-1.65555f,7.3459f],left_rotation:[-0.1174f,0.7159f,-0.1506f,0.6716f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.878f,-1.65555f,7.3459f],left_rotation:[-0.1174f,-0.7159f,0.1506f,0.6716f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.5281f,-1.65595f,4.4435f],left_rotation:[0.0533f,0.3766f,-0.1048f,0.9189f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.5281f,-1.65595f,4.4435f],left_rotation:[0.0533f,-0.3766f,0.1048f,0.9189f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0281f,1.47475f,-2.5562f],left_rotation:[0.2135f,0f,0f,0.9769f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
