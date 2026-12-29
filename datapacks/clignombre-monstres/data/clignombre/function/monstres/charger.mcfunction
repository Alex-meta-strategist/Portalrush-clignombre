# Au chargement : les barres de vie des chefs, et les compteurs des pouvoirs.
scoreboard objectives add clignombre.monstres.var dummy
# instant de fin de l'élan d'une statue repoussée, et coups de pioche reçus
scoreboard objectives add clignombre.monstres.elan dummy
scoreboard objectives add clignombre.monstres.pioche dummy
# ticks d'aveuglement restants d'un joueur, et de vol d'une boule de soie
scoreboard objectives add clignombre.monstres.aveugle dummy
scoreboard objectives add clignombre.monstres.vol dummy
# l'énigme : la lettre montrée par chaque cadran
scoreboard objectives add clignombre.monstres.lettre dummy
bossbar add clignombre:monstres/arachnoire {text:"Arachnoire",color:"gold",bold:true}
bossbar set clignombre:monstres/arachnoire name ["",{text:"Arachnoire",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set clignombre:monstres/arachnoire color red
bossbar set clignombre:monstres/arachnoire style notched_10
bossbar set clignombre:monstres/arachnoire max 1000
bossbar set clignombre:monstres/arachnoire players
