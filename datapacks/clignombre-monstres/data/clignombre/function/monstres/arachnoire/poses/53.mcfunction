# Arachnoire, animation « idle », pose 16
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-3.0163f,-1.38006f,4.4145f],left_rotation:[0.0133f,0.5087f,0f,0.8608f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[3.1552f,-1.37676f,4.3344f],left_rotation:[0.0129f,-0.4909f,0f,0.8711f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.6126f,-1.90056f,3.701f],left_rotation:[-0.0046f,0.0251f,0.0001f,0.9997f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
