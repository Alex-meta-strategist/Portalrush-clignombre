# Dard d'Arachnoire : le filet, toutes les 6 secondes au plus.
execute if score @s clignombre.armes.filet > #t clignombre.armes.var run return 0
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players operation @s clignombre.armes.filet = #t clignombre.armes.var
scoreboard players add @s clignombre.armes.filet 120
tag @s add clignombre.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add clignombre.armes.source
execute at @n[tag=clignombre.armes.source,distance=..8] as @e[type=#clignombre:armes/ennemis,tag=!clignombre.armes.source,distance=..5] run damage @s 5 minecraft:player_attack by @p[tag=clignombre.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=clignombre.armes.source,distance=..8] run damage @s 10 minecraft:mob_attack by @p[tag=clignombre.armes.porteur]
execute at @n[tag=clignombre.armes.source,distance=..8] run effect give @e[type=#clignombre:armes/ennemis,tag=!clignombre.monstres.arachnoire,distance=..5] minecraft:slowness 3 6 true
execute at @n[tag=clignombre.armes.source,distance=..8] run particle minecraft:block{block_state:"minecraft:cobweb"} ~ ~.6 ~ 2 .6 2 0.1 120 normal @a[distance=..64]
execute at @n[tag=clignombre.armes.source,distance=..8] run playsound minecraft:entity.spider.death player @a[distance=..48] ~ ~ ~ 1 1.4
tag @e[tag=clignombre.armes.source,distance=..12] remove clignombre.armes.source
tag @s remove clignombre.armes.porteur
