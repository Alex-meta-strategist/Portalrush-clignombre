# Le voile se déchire : on voit le bout du tunnel.
fill 129 45 -116 130 60 -96 minecraft:air replace minecraft:cobweb
fill 129 45 -116 130 60 -96 minecraft:air replace minecraft:white_wool
fill 129 45 -116 130 60 -96 minecraft:air replace minecraft:bone_block
fill 129 45 -116 130 60 -96 minecraft:air replace minecraft:barrier
particle minecraft:block{block_state:"minecraft:white_wool"} 129 50 -105.5 .4 3 3 0.1 200 force @a[distance=..96]
particle minecraft:end_rod 135 49 -105.5 5 2 2 0.03 120 force @a[distance=..96]
playsound minecraft:block.wool.break block @a[distance=..96] 129 49 -106 3 0.5
playsound minecraft:block.beacon.activate block @a[distance=..96] 129 49 -106 3 1.3
