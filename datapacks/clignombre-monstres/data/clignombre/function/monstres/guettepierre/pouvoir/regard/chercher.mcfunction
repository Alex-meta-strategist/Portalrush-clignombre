# Exécutée par la statue, à ses pieds. #vu vaut 1 si un joueur la voit.
scoreboard players set #vu clignombre.monstres.var 0
# d'abord ceux qui sont tournés vers elle (à 70 degrés près), puis on vérifie que rien ne la cache
execute as @a[distance=..48,gamemode=!spectator,tag=!clignombre.aveugle] positioned ~ ~1.2 ~ facing entity @s eyes positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..1.147] run tag @s add clignombre.tourne
execute as @a[distance=..48,tag=clignombre.tourne] if score #vu clignombre.monstres.var matches 0 run function clignombre:monstres/guettepierre/pouvoir/regard/rayons
tag @a[tag=clignombre.tourne] remove clignombre.tourne
