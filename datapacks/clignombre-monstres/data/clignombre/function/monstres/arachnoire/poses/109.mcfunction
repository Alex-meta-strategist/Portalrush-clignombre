# Arachnoire, animation « monter », pose 32
scoreboard players set @s moteur.pose 110
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.9197f,0.07581f,2.0007f],left_rotation:[0.1492f,-0.3753f,0.0359f,0.9141f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.8037f,-1.94379f,1.7593f],left_rotation:[0.1492f,-0.3753f,0.0359f,0.9141f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.7893f,-2.00999f,2.7455f],left_rotation:[0.1492f,-0.3753f,0.0359f,0.9141f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
