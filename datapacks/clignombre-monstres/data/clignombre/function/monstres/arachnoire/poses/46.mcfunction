# Arachnoire, animation « idle », pose 9
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-4.798f,-1.05023f,2.0716f],left_rotation:[-0.0033f,0.2124f,-0.0101f,0.9771f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[4.8284f,-1.05033f,2.0034f],left_rotation:[-0.0032f,-0.2034f,0.0101f,0.979f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
