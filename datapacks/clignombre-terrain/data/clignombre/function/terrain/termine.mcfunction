# Ce tronçon doit rester chargé : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
execute unless score #installe clignombre.var matches 1 run execute as @a run function clignombre:depart
scoreboard players set #installe clignombre.var 1
scoreboard players set #montage clignombre.var 0
tellraw @a {text:"Clignombre est prête.",color:"green"}
