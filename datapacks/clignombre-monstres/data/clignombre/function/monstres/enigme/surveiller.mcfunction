# Deux fois par seconde. Ce qui est posé pendant la préparation de l'île se perd : on le pose donc à l'approche d'un joueur.
execute positioned 33 94 -10 if entity @a[distance=..34] unless entity @e[type=minecraft:item_display,tag=clignombre.signe,distance=..16] run function clignombre:monstres/enigme/poser
