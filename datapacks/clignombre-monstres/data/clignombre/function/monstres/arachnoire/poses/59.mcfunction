# Arachnoire, animation « idle », pose 22
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[1.9629f,1.2425f,-1.9041f],left_rotation:[-0.0026f,0.4305f,0.0054f,0.9026f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[0.8296f,-1.6439f,3.6402f],left_rotation:[-0.0153f,0.0353f,0.0005f,0.9993f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
