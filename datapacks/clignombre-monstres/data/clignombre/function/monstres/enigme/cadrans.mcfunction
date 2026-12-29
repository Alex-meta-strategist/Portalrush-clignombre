# Les cinq cadrans de la porte : clic droit, signe suivant ; clic gauche, signe d'avant.
summon minecraft:item_display 35.94 94.5 -11.5 {Tags:["clignombre.signe","clignombre.cadran.signe","clignombre.cadran.0"],brightness:{sky:15,block:15},view_range:1f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"clignombre:enigme/g"}},item_display:"none",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0.70710677f,0f,0.70710677f],scale:[1.15f,1.15f,0.12f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction 35.94 93.75 -11.5 {Tags:["clignombre.cadran","clignombre.cadran.0","clignombre.neuf"],width:0.96f,height:1.5f,response:1b}
scoreboard players set @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] clignombre.monstres.lettre 0
tag @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] remove clignombre.neuf
summon minecraft:item_display 35.94 94.5 -10.5 {Tags:["clignombre.signe","clignombre.cadran.signe","clignombre.cadran.1"],brightness:{sky:15,block:15},view_range:1f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"clignombre:enigme/m"}},item_display:"none",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0.70710677f,0f,0.70710677f],scale:[1.15f,1.15f,0.12f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction 35.94 93.75 -10.5 {Tags:["clignombre.cadran","clignombre.cadran.1","clignombre.neuf"],width:0.96f,height:1.5f,response:1b}
scoreboard players set @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] clignombre.monstres.lettre 4
tag @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] remove clignombre.neuf
summon minecraft:item_display 35.94 94.5 -9.5 {Tags:["clignombre.signe","clignombre.cadran.signe","clignombre.cadran.2"],brightness:{sky:15,block:15},view_range:1f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"clignombre:enigme/c"}},item_display:"none",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0.70710677f,0f,0.70710677f],scale:[1.15f,1.15f,0.12f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction 35.94 93.75 -9.5 {Tags:["clignombre.cadran","clignombre.cadran.2","clignombre.neuf"],width:0.96f,height:1.5f,response:1b}
scoreboard players set @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] clignombre.monstres.lettre 7
tag @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] remove clignombre.neuf
summon minecraft:item_display 35.94 94.5 -8.5 {Tags:["clignombre.signe","clignombre.cadran.signe","clignombre.cadran.3"],brightness:{sky:15,block:15},view_range:1f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"clignombre:enigme/n"}},item_display:"none",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0.70710677f,0f,0.70710677f],scale:[1.15f,1.15f,0.12f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction 35.94 93.75 -8.5 {Tags:["clignombre.cadran","clignombre.cadran.3","clignombre.neuf"],width:0.96f,height:1.5f,response:1b}
scoreboard players set @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] clignombre.monstres.lettre 6
tag @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] remove clignombre.neuf
summon minecraft:item_display 35.94 94.5 -7.5 {Tags:["clignombre.signe","clignombre.cadran.signe","clignombre.cadran.4"],brightness:{sky:15,block:15},view_range:1f,item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"clignombre:enigme/o"}},item_display:"none",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0.70710677f,0f,0.70710677f],scale:[1.15f,1.15f,0.12f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction 35.94 93.75 -7.5 {Tags:["clignombre.cadran","clignombre.cadran.4","clignombre.neuf"],width:0.96f,height:1.5f,response:1b}
scoreboard players set @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] clignombre.monstres.lettre 1
tag @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] remove clignombre.neuf
summon minecraft:text_display 35.96 97.2 -9.5 {Tags:["clignombre.signe"],Rotation:[90f,0f],billboard:"fixed",background:0,line_width:400,brightness:{sky:12,block:12},text:{text:"J'ai tout écrit. Je ne sais plus qui je suis.",color:"#cbb2e6",italic:true},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0f,1f]}}
