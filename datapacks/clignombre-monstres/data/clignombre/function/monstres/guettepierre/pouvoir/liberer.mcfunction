# Plus personne ne la regarde : elle repart, et ne frappe qu'après un court instant.
tag @s remove clignombre.fige
execute store result score @s moteur.recharge run random value 12..20
scoreboard players operation @s moteur.recharge += #t moteur.var
function clignombre:monstres/guettepierre/fin_action
