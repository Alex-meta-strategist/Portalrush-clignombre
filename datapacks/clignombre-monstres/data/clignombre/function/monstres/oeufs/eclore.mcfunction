execute if entity @s[tag=clignombre.monstres.oeuf.guettepierre] run function clignombre:monstres/invoquer/guettepierre
execute if entity @s[tag=clignombre.monstres.oeuf.filoche] run function clignombre:monstres/invoquer/filoche
execute if entity @s[tag=clignombre.monstres.oeuf.crachesoie] run function clignombre:monstres/invoquer/crachesoie
execute if entity @s[tag=clignombre.monstres.oeuf.arachnoire] run function clignombre:monstres/invoquer/arachnoire
tag @s remove clignombre.monstres.oeuf
tp @s ~ -400 ~
kill @s
