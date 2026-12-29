# Crachesoie, animation « idle », pose 16
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0f,-0.8352f,0.0312f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.4975f,-0.2548f,0.6295f],left_rotation:[0.0004f,0.5143f,-0.0007f,0.8576f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.8687f,-1.0716f,1.3221f],left_rotation:[0.0009f,0.5143f,0f,0.8576f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.4963f,-0.2548f,0.6302f],left_rotation:[0.0004f,-0.5158f,0.0007f,0.8567f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[0.8651f,-1.0715f,1.324f],left_rotation:[0.0009f,-0.5158f,0f,0.8567f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:13,transformation:{translation:[-0.001f,-0.9111f,0.6338f],left_rotation:[0.0181f,-0.0024f,0f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
