# Crachesoie, animation « planter », pose 10
scoreboard players set @s moteur.pose 63
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.4978f,-0.19807f,0.6298f],left_rotation:[0f,0.515f,0f,0.8572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.8672f,-1.01477f,1.3245f],left_rotation:[0f,0.515f,0f,0.8572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.4978f,-0.19807f,0.6298f],left_rotation:[0f,-0.515f,0f,0.8572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.8672f,-1.01477f,1.3245f],left_rotation:[0f,-0.515f,0f,0.8572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
