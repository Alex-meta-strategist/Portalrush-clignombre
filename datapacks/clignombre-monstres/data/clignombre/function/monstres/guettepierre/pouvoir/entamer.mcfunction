# Un coup de pioche : une fissure de plus. Au douzième, elle s'écroule. Le burin d'Oriel compte triple.
scoreboard players add @s clignombre.monstres.pioche 1
execute if score #outil clignombre.monstres.var matches 3 run scoreboard players add @s clignombre.monstres.pioche 2
playsound minecraft:block.deepslate.break player @a[distance=..24] ~ ~ ~ 1.2 0.7
particle minecraft:block{block_state:"minecraft:cracked_deepslate_bricks"} ~ ~1.3 ~ .35 .6 .35 0.1 30 normal @a[distance=..48]
execute on passengers if entity @s[tag=moteur.racine] run function moteur:monstre/rougir
execute if score @s clignombre.monstres.pioche matches 6 run playsound minecraft:block.deepslate_bricks.break player @a[distance=..24] ~ ~ ~ 1.6 0.4
execute if score @s clignombre.monstres.pioche matches 12.. run damage @s 10000 minecraft:generic_kill
