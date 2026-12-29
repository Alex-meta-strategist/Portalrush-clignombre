# Crachesoie, animation « idle », pose 9
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-1.1335f,-0.80547f,0.4491f],left_rotation:[-0.0026f,0.195f,0.0129f,0.9807f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[1.1144f,-0.80497f,0.4919f],left_rotation:[-0.0029f,-0.2208f,-0.0128f,0.9752f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
