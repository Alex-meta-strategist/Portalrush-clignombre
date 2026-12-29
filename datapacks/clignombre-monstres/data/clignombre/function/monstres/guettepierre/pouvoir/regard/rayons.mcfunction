# Quatre lignes de vue, de la tête, des genoux et des deux épaules jusqu'aux yeux du joueur.
execute positioned ~ ~1.9 ~ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
execute if score #vu clignombre.monstres.var matches 0 positioned ~ ~.6 ~ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
execute if score #vu clignombre.monstres.var matches 0 facing entity @s eyes positioned ^.5 ^1.3 ^ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
execute if score #vu clignombre.monstres.var matches 0 facing entity @s eyes positioned ^-.5 ^1.3 ^ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
