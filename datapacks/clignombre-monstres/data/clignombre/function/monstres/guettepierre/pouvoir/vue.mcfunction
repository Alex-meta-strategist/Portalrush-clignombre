# On la regarde : elle ne bouge plus, même au milieu d'un geste.
scoreboard players set @s gardes.absence 0
execute unless entity @s[tag=clignombre.fige] run function clignombre:monstres/guettepierre/pouvoir/figer
execute if score @s clignombre.monstres.elan > #t moteur.var run return 0
execute on vehicle run data modify entity @s Motion[0] set value 0d
execute on vehicle run data modify entity @s Motion[2] set value 0d
