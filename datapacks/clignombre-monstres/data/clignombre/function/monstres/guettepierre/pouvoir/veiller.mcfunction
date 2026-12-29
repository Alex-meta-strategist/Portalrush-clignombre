# À chaque tick, exécutée par la racine d'une statue éveillée.
execute on vehicle at @s run function clignombre:monstres/guettepierre/pouvoir/regard/chercher
execute if score #vu clignombre.monstres.var matches 1 run return run function clignombre:monstres/guettepierre/pouvoir/vue
execute if entity @s[tag=clignombre.fige] run function clignombre:monstres/guettepierre/pouvoir/liberer
execute if score #q20 moteur.var matches 4 on vehicle if predicate moteur:bouge at @s run playsound minecraft:block.grindstone.use hostile @a[distance=..24] ~ ~ ~ 0.5 0.5
