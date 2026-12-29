# Arachnoire, animation « idle », pose 38
scoreboard players set @s moteur.pose 76
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.8044f,1.24746f,2.1932f],left_rotation:[0.0007f,0.4993f,-0.0012f,0.8664f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[1.8008f,1.24756f,2.1953f],left_rotation:[0.0007f,-0.5007f,0.0012f,0.8656f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[3.099f,-1.24574f,4.4404f],left_rotation:[0.0013f,-0.5007f,0f,0.8656f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
