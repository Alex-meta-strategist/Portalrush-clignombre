# Au chargement : prépare les compteurs et lance la boucle.
scoreboard objectives add clignombre.var dummy
scoreboard objectives add clignombre.etat dummy
scoreboard objectives add clignombre.absent dummy
execute unless score #peuplee clignombre.var matches 1 run function clignombre:habitants/tous_presents
schedule function clignombre:habitants/boucle 2s replace
