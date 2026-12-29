# Arachnoire, animation « morsure », pose 12
scoreboard players set @s moteur.pose 198
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.131f,-1.0538f,4.3984f],left_rotation:[-0.0008f,0.4972f,-0.0007f,0.8676f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.131f,-1.0538f,4.3984f],left_rotation:[-0.0008f,-0.4972f,0.0007f,0.8676f],scale:[1.5172f,1.5172f,1.5172f],right_rotation:[0f,0f,0f,1f]}}
