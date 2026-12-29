# Poing de Guettepierre : au troisième coup, tout ce qui entoure la cible s'envole.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s clignombre.armes.coups 1
execute if score @s clignombre.armes.coups matches ..2 run return 0
scoreboard players set @s clignombre.armes.coups 0
tag @s add clignombre.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add clignombre.armes.source
execute at @n[tag=clignombre.armes.source,distance=..8] as @e[type=#clignombre:armes/ennemis,tag=!clignombre.armes.source,distance=..4] run damage @s 5 minecraft:player_attack by @p[tag=clignombre.armes.porteur]
execute at @n[tag=clignombre.armes.source,distance=..8] run effect give @e[type=#clignombre:armes/ennemis,tag=!clignombre.monstres.arachnoire,distance=..4] minecraft:levitation 1 6 true
execute at @n[tag=clignombre.armes.source,distance=..8] run particle minecraft:block{block_state:"minecraft:deepslate_tiles"} ~ ~.2 ~ 1.8 .1 1.8 0.2 70 normal @a[distance=..64]
execute at @n[tag=clignombre.armes.source,distance=..8] run playsound minecraft:block.anvil.land player @a[distance=..48] ~ ~ ~ 0.8 0.5
tag @e[tag=clignombre.armes.source,distance=..12] remove clignombre.armes.source
tag @s remove clignombre.armes.porteur
