# Trois boules de soie en éventail : on passe entre elles.
playsound minecraft:entity.llama.spit hostile @a[distance=..48] ~ ~ ~ 2 0.4
execute positioned ^ ^3.6 ^2 facing entity @p[tag=moteur.proie] eyes rotated ~-14 ~ run function clignombre:monstres/soie/naitre {sorte:"toile"}
execute positioned ^ ^3.6 ^2 facing entity @p[tag=moteur.proie] eyes rotated ~ ~ run function clignombre:monstres/soie/naitre {sorte:"toile"}
execute positioned ^ ^3.6 ^2 facing entity @p[tag=moteur.proie] eyes rotated ~14 ~ run function clignombre:monstres/soie/naitre {sorte:"toile"}
