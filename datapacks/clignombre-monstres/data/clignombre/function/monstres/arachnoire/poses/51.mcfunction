# Arachnoire, animation « idle », pose 14
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-4.7725f,-1.18198f,1.9582f],left_rotation:[0.0032f,0.2022f,-0.0117f,0.9793f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[4.7348f,-1.18288f,2.0429f],left_rotation:[0.0034f,-0.2136f,0.0116f,0.9768f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-3.4303f,-1.45508f,-3.9829f],left_rotation:[0.0014f,-0.4499f,0.0194f,0.8929f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[3.5886f,-1.45878f,-3.8592f],left_rotation:[0.0014f,0.4268f,-0.0196f,0.9041f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
