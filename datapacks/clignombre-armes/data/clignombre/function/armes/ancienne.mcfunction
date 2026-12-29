# Une arme ramassée avant l'arrivée des affinités : elle reçoit ses points, et sa chance de bonus (appelé par #affinites:ancienne_arme).
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:crochet"}] run return run function affinites:bonus/ancienne {arme:"clignombre:armes/crochet",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:patte_crachesoie"}] run return run function affinites:bonus/ancienne {arme:"clignombre:armes/patte_crachesoie",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:masse"}] run return run function affinites:bonus/ancienne {arme:"clignombre:armes/masse",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:burin"}] run return run function affinites:bonus/ancienne {arme:"clignombre:armes/burin",niveau:1}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"clignombre:dard"}] run return run function affinites:bonus/ancienne {arme:"clignombre:armes/dard",niveau:1}
