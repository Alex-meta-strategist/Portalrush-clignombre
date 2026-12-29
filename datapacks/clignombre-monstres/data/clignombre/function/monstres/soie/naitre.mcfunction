# Une boule de soie part d'ici, dans la direction d'exécution.   Argument : sorte (toile ou crachat)
$summon minecraft:block_display ~ ~ ~ {Tags:["clignombre.soie","clignombre.soie.$(sorte)","clignombre.neuve"],teleport_duration:1,view_range:2f,brightness:{sky:15,block:12},block_state:{Name:"minecraft:cobweb"},transformation:{translation:[-0.45f,-0.45f,-0.45f],left_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:block_display,tag=clignombre.neuve,distance=..1] run rotate @s ~ ~
scoreboard players set @e[type=minecraft:block_display,tag=clignombre.neuve,distance=..1] clignombre.monstres.vol 0
tag @e[type=minecraft:block_display,tag=clignombre.neuve,distance=..1] remove clignombre.neuve
