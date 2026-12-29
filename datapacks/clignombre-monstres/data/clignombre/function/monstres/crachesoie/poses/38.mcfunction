# Crachesoie, animation « idle », pose 5
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-1.1262f,-0.75761f,0.4633f],left_rotation:[0.0027f,0.2035f,-0.0129f,0.979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[1.1198f,-0.75771f,0.4779f],left_rotation:[0.0028f,-0.2123f,0.0129f,0.9771f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
