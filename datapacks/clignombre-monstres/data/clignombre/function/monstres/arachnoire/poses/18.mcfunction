# Arachnoire, animation « death », pose 18
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.5986f,-0.86851f,1.8246f],left_rotation:[0.1665f,0.2601f,-0.1887f,0.9322f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.2547f,-0.53341f,2.1699f],left_rotation:[0.1721f,-0.4313f,0.4368f,0.7704f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4433f,0.03619f,-0.1141f],left_rotation:[-0.0449f,-0.0345f,0.4673f,0.8823f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.5687f,-0.00961f,-1.2666f],left_rotation:[-0.1411f,0.1497f,0.4477f,0.8702f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7439f,-1.13381f,-3.9676f],left_rotation:[0.0149f,-0.121f,0.121f,0.9851f],scale:[2.0084f,2.0084f,2.0084f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.807 ~ #clignombre:transparent run tp @s ~ ~-0.5 ~
