# Attend que chaque coffre soit chargé, puis le remplace par un coffre neuf.
execute unless loaded 8 111 92 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -47 99 14 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -24 99 40 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded 18 93 -19 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -39 77 -64 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -13 77 -57 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -105 73 -34 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -120 63 -124 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded -24 57 -139 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded 40 51 -97 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded 62 91 -9 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded 61 91 -4 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded 120 45 -118 run return run schedule function clignombre:butin/remplir 20t replace
execute unless loaded 120 45 -94 run return run schedule function clignombre:butin/remplir 20t replace
data merge block 8 111 92 {Items:[]}
setblock 8 111 92 minecraft:air
setblock 8 111 92 minecraft:chest[facing=west]{LootTable:"clignombre:coffres/vestibule"}
data merge block -47 99 14 {Items:[]}
setblock -47 99 14 minecraft:air
setblock -47 99 14 minecraft:chest[facing=east]{LootTable:"clignombre:coffres/piliers"}
data merge block -24 99 40 {Items:[]}
setblock -24 99 40 minecraft:air
setblock -24 99 40 minecraft:chest[facing=north]{LootTable:"clignombre:coffres/indices"}
data merge block 18 93 -19 {Items:[]}
setblock 18 93 -19 minecraft:air
setblock 18 93 -19 minecraft:chest[facing=east]{LootTable:"clignombre:coffres/carrefour"}
data merge block -39 77 -64 {Items:[]}
setblock -39 77 -64 minecraft:air
setblock -39 77 -64 minecraft:chest[facing=south]{LootTable:"clignombre:coffres/cocons"}
data merge block -13 77 -57 {Items:[]}
setblock -13 77 -57 minecraft:air
setblock -13 77 -57 minecraft:chest[facing=north]{LootTable:"clignombre:coffres/cocons"}
data merge block -105 73 -34 {Items:[]}
setblock -105 73 -34 minecraft:air
setblock -105 73 -34 minecraft:chest[facing=east]{LootTable:"clignombre:coffres/piliers"}
data merge block -120 63 -124 {Items:[]}
setblock -120 63 -124 minecraft:air
setblock -120 63 -124 minecraft:chest[facing=east]{LootTable:"clignombre:coffres/carrefour"}
data merge block -24 57 -139 {Items:[]}
setblock -24 57 -139 minecraft:air
setblock -24 57 -139 minecraft:chest[facing=south]{LootTable:"clignombre:coffres/cocons"}
data merge block 40 51 -97 {Items:[]}
setblock 40 51 -97 minecraft:air
setblock 40 51 -97 minecraft:chest[facing=east]{LootTable:"clignombre:coffres/cocons"}
data merge block 62 91 -9 {Items:[]}
setblock 62 91 -9 minecraft:air
setblock 62 91 -9 minecraft:chest[facing=north]{LootTable:"clignombre:coffres/oriel"}
data merge block 61 91 -4 {Items:[]}
setblock 61 91 -4 minecraft:air
setblock 61 91 -4 minecraft:chest[facing=north]{LootTable:"clignombre:coffres/oriel"}
data merge block 120 45 -118 {Items:[]}
setblock 120 45 -118 minecraft:air
setblock 120 45 -118 minecraft:chest[facing=north]{LootTable:"clignombre:coffres/arachnoire"}
data merge block 120 45 -94 {Items:[]}
setblock 120 45 -94 minecraft:air
setblock 120 45 -94 minecraft:chest[facing=south]{LootTable:"clignombre:coffres/arachnoire"}
forceload remove 8 92
forceload remove -47 14
forceload remove -24 40
forceload remove 18 -19
forceload remove -39 -64
forceload remove -13 -57
forceload remove -105 -34
forceload remove -120 -124
forceload remove -24 -139
forceload remove 40 -97
forceload remove 62 -9
forceload remove 61 -4
forceload remove 120 -118
forceload remove 120 -94
# Ces deux tronçons doivent rester chargés : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
tellraw @a {text:"Les coffres sont de nouveau pleins.",color:"green"}
