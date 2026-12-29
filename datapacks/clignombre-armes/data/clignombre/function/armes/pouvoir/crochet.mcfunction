# Crochet de Filoche : le troisième coup porté colle la cible au sol.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s clignombre.armes.accrocs 1
execute if score @s clignombre.armes.accrocs matches ..2 run return 0
scoreboard players set @s clignombre.armes.accrocs 0
effect give @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] minecraft:slowness 3 4 true
execute at @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run particle minecraft:block{block_state:"minecraft:cobweb"} ~ ~.4 ~ .4 .3 .4 0.05 30 normal @a[distance=..64]
playsound minecraft:block.cobweb.place player @a[distance=..48] ~ ~ ~ 1.4 0.7
