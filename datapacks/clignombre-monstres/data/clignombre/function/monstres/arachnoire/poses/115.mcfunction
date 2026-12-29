# Arachnoire, animation « monter », pose 38
scoreboard players set @s moteur.pose 116
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-2.3805f,0.16607f,1.3565f],left_rotation:[0.1278f,-0.5035f,0.0501f,0.853f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-3.2089f,-1.84083f,0.9139f],left_rotation:[0.1278f,-0.5035f,0.0501f,0.853f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-2.5224f,-1.90173f,2.1405f],left_rotation:[0.1278f,-0.5035f,0.0501f,0.853f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
