# La toile d'Arachnoire, en plein visage : cinq secondes sans rien voir. Pendant ce temps, les statues avancent.
function moteur:frapper {degats:3,magie:100,element:"end",par:""}
effect give @s minecraft:blindness 5 0 true
effect give @s minecraft:slowness 3 1 true
scoreboard players set @s clignombre.monstres.aveugle 90
tag @s add clignombre.aveugle
title @s actionbar {text:"Tu ne vois plus rien. Les statues, si.",color:"gray",italic:true}
