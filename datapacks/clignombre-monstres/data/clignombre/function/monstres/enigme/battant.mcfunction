# La porte rentre dans le sol, rangée par rangée. Exécutée par un repère posé derrière elle.
scoreboard players add @s clignombre.monstres.vol 1
execute if score @s clignombre.monstres.vol matches 30 run kill @e[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..12]
execute if score @s clignombre.monstres.vol matches 34 run fill 36 96 -12 37 96 -8 minecraft:air
execute if score @s clignombre.monstres.vol matches 34 run particle minecraft:block{block_state:"minecraft:chiseled_deepslate"} 36 96.5 -9.5 .2 .3 1.4 0.1 50 normal @a[distance=..48]
execute if score @s clignombre.monstres.vol matches 34 run playsound minecraft:block.deepslate.break block @a[distance=..40] 36 96 -10 1.6 0.5
execute if score @s clignombre.monstres.vol matches 43 run fill 36 95 -12 37 95 -8 minecraft:air
execute if score @s clignombre.monstres.vol matches 43 run particle minecraft:block{block_state:"minecraft:chiseled_deepslate"} 36 95.5 -9.5 .2 .3 1.4 0.1 50 normal @a[distance=..48]
execute if score @s clignombre.monstres.vol matches 43 run playsound minecraft:block.deepslate.break block @a[distance=..40] 36 95 -10 1.6 0.5
execute if score @s clignombre.monstres.vol matches 52 run fill 36 94 -12 37 94 -8 minecraft:air
execute if score @s clignombre.monstres.vol matches 52 run particle minecraft:block{block_state:"minecraft:chiseled_deepslate"} 36 94.5 -9.5 .2 .3 1.4 0.1 50 normal @a[distance=..48]
execute if score @s clignombre.monstres.vol matches 52 run playsound minecraft:block.deepslate.break block @a[distance=..40] 36 94 -10 1.6 0.5
execute if score @s clignombre.monstres.vol matches 61 run fill 36 93 -12 37 93 -8 minecraft:air
execute if score @s clignombre.monstres.vol matches 61 run particle minecraft:block{block_state:"minecraft:chiseled_deepslate"} 36 93.5 -9.5 .2 .3 1.4 0.1 50 normal @a[distance=..48]
execute if score @s clignombre.monstres.vol matches 61 run playsound minecraft:block.deepslate.break block @a[distance=..40] 36 93 -10 1.6 0.5
execute if score @s clignombre.monstres.vol matches 70 run fill 36 92 -12 37 92 -8 minecraft:air
execute if score @s clignombre.monstres.vol matches 70 run particle minecraft:block{block_state:"minecraft:chiseled_deepslate"} 36 92.5 -9.5 .2 .3 1.4 0.1 50 normal @a[distance=..48]
execute if score @s clignombre.monstres.vol matches 70 run playsound minecraft:block.deepslate.break block @a[distance=..40] 36 92 -10 1.6 0.5
execute if score @s clignombre.monstres.vol matches 79.. run kill @s
