# Arachnoire, animation « monter », pose 46
scoreboard players set @s moteur.pose 124
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.7367f,1.84915f,-0.7679f],left_rotation:[-0.016f,-0.2156f,-0.3752f,0.9014f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.8953f,-0.28425f,-3.7459f],left_rotation:[-0.1383f,-0.224f,-0.0456f,0.9636f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
