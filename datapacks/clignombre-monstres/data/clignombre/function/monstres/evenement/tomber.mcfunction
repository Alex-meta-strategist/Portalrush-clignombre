# Un habitant de Clignombre tombe (appelée par #moteur:mort). Arachnoire emmène ses acolytes, et ceux qu'elle aveuglait revoient.
execute unless entity @s[tag=clignombre.monstres.racine.arachnoire] run return 0
execute on vehicle run data modify entity @s NoGravity set value 0b
execute as @e[type=minecraft:item_display,tag=clignombre.monstres.renfort,scores={moteur.mort=0},distance=..80] on vehicle run kill @s
kill @e[type=minecraft:block_display,tag=clignombre.soie]
effect clear @a[distance=..80] minecraft:blindness
