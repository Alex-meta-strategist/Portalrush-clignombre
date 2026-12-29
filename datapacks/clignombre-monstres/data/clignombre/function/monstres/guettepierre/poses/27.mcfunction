# Guettepierre, animation « griffer », pose 9
scoreboard players set @s moteur.pose 28
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0507f,-1.37752f,-0.0276f],left_rotation:[0.1472f,0.0866f,-0.0099f,0.9853f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0019f,-0.40822f,0.2477f],left_rotation:[0.0211f,-0.0352f,0.0466f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3686f,-0.95162f,0.4068f],left_rotation:[-0.3895f,-0.0546f,0.0156f,0.9193f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
