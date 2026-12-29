# Crachesoie, animation « idle », pose 13
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[-1.155f,-0.69733f,-0.3397f],left_rotation:[-0.0028f,-0.158f,-0.0179f,0.9873f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[1.1568f,-0.69733f,-0.3342f],left_rotation:[-0.0028f,0.1548f,0.0179f,0.9878f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.813f,-0.70883f,-0.9674f],left_rotation:[-0.0069f,-0.4665f,-0.0131f,0.8844f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
