# Arachnoire, animation « idle », pose 11
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-1.9498f,1.36489f,-1.9293f],left_rotation:[-0.0003f,-0.4439f,-0.0005f,0.8961f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[1.9764f,1.36499f,-1.9086f],left_rotation:[-0.0002f,0.4328f,0.0005f,0.9015f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.7262f,-1.73691f,3.6004f],left_rotation:[0.0179f,-0.0067f,0.0002f,0.9998f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
