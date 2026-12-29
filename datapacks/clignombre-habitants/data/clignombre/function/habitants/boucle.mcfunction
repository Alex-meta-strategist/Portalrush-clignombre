# Deux fois par seconde. Trois apparitions au plus par passage, pour ne jamais ralentir le jeu.
schedule function clignombre:habitants/boucle 10t replace
execute if score #montage clignombre.var matches 1 run return 0
scoreboard players add #tour clignombre.var 1
execute if score #tour clignombre.var matches 10.. run scoreboard players set #tour clignombre.var 0
scoreboard players set #budget clignombre.var 3
execute store result score #difficulte clignombre.var run difficulty
execute unless score #difficulte clignombre.var matches 0 run function clignombre:habitants/apparitions
execute if score #tour clignombre.var matches 0 run function clignombre:habitants/absents/compter
execute if score #tour clignombre.var matches 1 run function clignombre:habitants/absents/constater
function clignombre:habitants/chef/surveiller
