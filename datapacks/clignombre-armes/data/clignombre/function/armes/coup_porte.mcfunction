# Un joueur a frappé : si l'arme a un pouvoir, il se déclenche (au plus une fois toutes les 9 ticks).
advancement revoke @s only clignombre:armes/coup_porte
execute if score @s clignombre.armes.pouvoir > #t clignombre.armes.var run return 0
scoreboard players operation @s clignombre.armes.pouvoir = #t clignombre.armes.var
scoreboard players add @s clignombre.armes.pouvoir 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:crochet"}] run return run function clignombre:armes/pouvoir/crochet
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:masse"}] run return run function clignombre:armes/pouvoir/masse
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:dard"}] run return run function clignombre:armes/pouvoir/dard
