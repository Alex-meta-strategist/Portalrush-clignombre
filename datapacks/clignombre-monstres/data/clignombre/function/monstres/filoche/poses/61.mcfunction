# Filoche, animation « run », pose 5
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0932f,-0.71668f,0.7517f],left_rotation:[-0.0435f,0.7817f,0.0748f,0.6176f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5109f,-0.69588f,0.4901f],left_rotation:[-0.0014f,-0.4639f,-0.045f,0.8847f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6965f,-0.76258f,0.061f],left_rotation:[0.0009f,0.0996f,0.0924f,0.9907f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2783f,-0.66308f,-0.6534f],left_rotation:[-0.0194f,-0.6662f,-0.0249f,0.7451f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5998f,-0.67348f,-0.4591f],left_rotation:[0.0095f,0.3176f,-0.028f,0.9478f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0028f,-0.50568f,-0.5221f],left_rotation:[-0.021f,-0.0079f,0.0253f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
