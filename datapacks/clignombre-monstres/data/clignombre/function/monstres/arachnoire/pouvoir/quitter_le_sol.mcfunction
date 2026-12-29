# Elle remonte sur son fil.
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
playsound minecraft:entity.breeze.jump hostile @a[distance=..48] ~ ~ ~ 2 0.5
particle minecraft:cloud ~ ~.3 ~ 2 .2 2 0.05 40 normal @a[distance=..64]
