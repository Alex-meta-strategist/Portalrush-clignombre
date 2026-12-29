# À chaque tick : œufs qui viennent d'être posés, puis les pouvoirs en cours.
execute as @e[type=minecraft:wolf,tag=clignombre.monstres.oeuf] at @s run function clignombre:monstres/oeufs/eclore
# les statues : de la pierre, et figées dès qu'on les regarde
execute as @e[type=minecraft:husk,tag=clignombre.monstres.guettepierre,tag=!clignombre.pierre] run function clignombre:monstres/guettepierre/pouvoir/durcir
execute as @e[type=minecraft:item_display,tag=clignombre.monstres.racine.guettepierre,tag=!moteur.sommeil,scores={moteur.mort=0}] at @s run function clignombre:monstres/guettepierre/pouvoir/veiller
# la soie en vol, puis ceux qu'elle aveugle
execute as @e[type=minecraft:block_display,tag=clignombre.soie] at @s run function clignombre:monstres/soie/voler
execute as @a[scores={clignombre.monstres.aveugle=1..}] run function clignombre:monstres/soie/aveugle
# l'énigme de la porte gravée
execute if score #q20 moteur.var matches 7 run function clignombre:monstres/enigme/surveiller
execute if score #q20 moteur.var matches 17 run function clignombre:monstres/enigme/surveiller
execute as @e[type=minecraft:interaction,tag=clignombre.cadran] if data entity @s interaction at @s run function clignombre:monstres/enigme/clic
execute as @e[type=minecraft:interaction,tag=clignombre.cadran] if data entity @s attack at @s run function clignombre:monstres/enigme/clic
execute as @e[type=minecraft:marker,tag=clignombre.battant] at @s run function clignombre:monstres/enigme/battant
