# Arachnoire, animation « fauche », pose 6
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.728f,1.10087f,-0.318f],left_rotation:[0.0026f,-0.0431f,0.0608f,0.9972f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.3929f,1.60567f,1.9788f],left_rotation:[0.0271f,-0.445f,0.0545f,0.8935f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.0396f,1.18487f,-1.7061f],left_rotation:[0.0232f,-0.3816f,0.0563f,0.9223f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[2.1944f,1.70357f,0.6538f],left_rotation:[0.0068f,-0.1126f,0.0605f,0.9918f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.9964f,1.31237f,-2.6313f],left_rotation:[0.0395f,-0.6479f,0.0463f,0.7593f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[2.4182f,1.73067f,-0.7281f],left_rotation:[-0.0122f,0.1994f,0.0596f,0.978f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
