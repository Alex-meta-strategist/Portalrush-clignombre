# Arachnoire, animation « monter », pose 23
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4098f,-0.04108f,2.7405f],left_rotation:[0.1728f,-0.0747f,0.0068f,0.9821f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.1838f,-2.10378f,2.9803f],left_rotation:[0.1728f,-0.0747f,0.0068f,0.9821f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.2085f,-2.12128f,3.1903f],left_rotation:[0.1728f,-0.0747f,0.0068f,0.9821f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function clignombre:monstres/arachnoire/coup/monter_28
