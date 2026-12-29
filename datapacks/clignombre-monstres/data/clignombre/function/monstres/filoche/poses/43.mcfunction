# Filoche, animation « pounce_air », pose 9
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.4004f,-0.30816f,0.5846f],left_rotation:[0.0531f,0.4682f,-0.3705f,0.8004f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.4004f,-0.30816f,0.5846f],left_rotation:[0.0531f,-0.4682f,0.3705f,0.8004f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.6635f,-0.41756f,0.2127f],left_rotation:[-0.1352f,0.1555f,-0.2005f,0.9578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.6635f,-0.41756f,0.2127f],left_rotation:[-0.1352f,-0.1555f,0.2005f,0.9578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
function clignombre:monstres/filoche/saut/air
