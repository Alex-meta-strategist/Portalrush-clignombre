# ORIEL. La porte reconnaît son nom.
kill @e[type=minecraft:interaction,tag=clignombre.cadran,distance=..8]
summon minecraft:marker 36 92 -10 {Tags:["clignombre.battant"]}
scoreboard players set @e[type=minecraft:marker,tag=clignombre.battant,distance=..12] clignombre.monstres.vol 0
title @a[distance=..40] times 10 60 20
title @a[distance=..40] subtitle {text:"La porte se souvient d'elle",color:"gray",italic:true}
title @a[distance=..40] title {text:"Oriel",color:"light_purple"}
playsound minecraft:block.amethyst_block.resonate block @a[distance=..40] ~ ~ ~ 2 0.6
playsound minecraft:block.bell.resonate block @a[distance=..40] ~ ~ ~ 1.4 0.7
particle minecraft:end_rod 35.5 94.5 -9.5 .2 1.4 1.6 0.03 60 normal @a[distance=..48]
