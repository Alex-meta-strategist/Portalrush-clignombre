# Monte les bâtiments. À relancer pour réparer l'île : /function clignombre:terrain/installer
# Pendant le montage, aucun habitant n'apparaît.
scoreboard players set #montage clignombre.var 1
setworldspawn 0 111 134 180 0
tellraw @a {text:"Clignombre : préparation...",color:"gold"}
function clignombre:terrain/termine
