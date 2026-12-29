# Guettepierre. Endormi : il se fige comme une statue et cache son symbole.
scoreboard players set @s moteur.anim -2
scoreboard players operation @s moteur.suite = #t moteur.var
scoreboard players add @s moteur.suite 100000
execute on passengers if entity @s[tag=affinites.symbole] run data merge entity @s {view_range:0f}
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.96813f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.04375f,-1.38796f,-0.07069f],left_rotation:[0.0523f,0f,0f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-0.39687f,0.20811f],left_rotation:[0.1736f,0f,0f,0.9848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3804f,-0.90493f,0.20716f],left_rotation:[-0.4472f,0.2135f,-0.0192f,0.8684f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.276f,-0.89867f,0.47132f],left_rotation:[-0.9634f,0.1431f,0.1596f,0.1608f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.14324f,-0.47722f,0.52279f],left_rotation:[0.9767f,-0.1132f,-0.182f,0.0089f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.39281f,-0.91939f,0.19679f],left_rotation:[-0.3924f,-0.2145f,0.0483f,0.8932f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.30009f,-0.94622f,0.45925f],left_rotation:[-0.9532f,-0.1651f,-0.1451f,0.2074f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.14259f,-0.54001f,0.54912f],left_rotation:[-0.9748f,-0.1374f,-0.1716f,0.0387f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
