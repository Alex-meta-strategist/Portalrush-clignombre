# Arachnoire. Cache sa barre de vie et renvoie ses renforts.
bossbar set clignombre:monstres/arachnoire players
execute as @e[type=minecraft:item_display,tag=clignombre.monstres.renfort] at @s run function moteur:monstre/effacer
