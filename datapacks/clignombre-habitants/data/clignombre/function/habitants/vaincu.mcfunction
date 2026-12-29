# Un habitant meurt : son poste reste vide. En mode paisible, il reviendra (appelé par #gardes:vaincu).
execute unless entity @s[tag=clignombre.habitant] run return 0
execute store result storage clignombre:tmp n int 1 run scoreboard players get @s gardes.poste
execute store result score #difficulte clignombre.var run difficulty
data modify storage clignombre:tmp etat set value 2
execute if score #difficulte clignombre.var matches 0 run data modify storage clignombre:tmp etat set value 0
function clignombre:habitants/noter with storage clignombre:tmp
execute if entity @s[tag=gardes.chef] unless score #difficulte clignombre.var matches 0 run function clignombre:habitants/chef/victoire
