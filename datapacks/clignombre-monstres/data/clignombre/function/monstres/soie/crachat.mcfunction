# La soie d'un Crachesoie colle aux jambes.
function moteur:frapper {degats:4,magie:100,element:"end",par:""}
effect give @s minecraft:slowness 3 3 true
execute at @s run particle minecraft:block{block_state:"minecraft:cobweb"} ~ ~.3 ~ .3 .2 .3 0 20 normal @a[distance=..48]
