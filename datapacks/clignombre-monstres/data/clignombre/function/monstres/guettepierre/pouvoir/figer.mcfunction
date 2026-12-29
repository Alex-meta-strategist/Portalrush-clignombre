tag @s add clignombre.fige
scoreboard players set @s moteur.action 1
scoreboard players operation @s moteur.suite = #t moteur.var
scoreboard players add @s moteur.suite 100000
execute on vehicle run function moteur:deplacement/figer
execute on vehicle at @s run playsound minecraft:block.deepslate.place hostile @a[distance=..24] ~ ~ ~ 0.8 0.5
