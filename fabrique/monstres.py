"""Fiches et pouvoirs des monstres de Clignombre. Ensuite : fabriquer_monstres.py ../Portalrush-clignombre"""
from base import *
son=lambda *a:{"son":list(a)}
fr=lambda *a:{"frappe":list(a)}
pa=lambda *a:{"particules":list(a)}
pv=lambda n:{"pouvoir":n}
bloc=lambda b:f'block{{block_state:"minecraft:{b}"}}'
M={}
M["guettepierre"]={"nom":"Guettepierre","statue":True,"couleur":"gray","corps":"husk","echelle":1.2,"vie":200,"armure":0,"vitesse":0.29,"vue":40,"stabilite":1,"craint_pas_le_feu":True,"accelere":True,"garde":{"reveil":16,"pas":0.2},
 "distances":{"arret":1.7,"proche":2.4,"moyen":3.0,"loin":8},"sons":{"repos":["block.deepslate.step",0.3,0.5],"blesse":["block.deepslate.hit",1,0.6],"mort":["entity.iron_golem.death",1.2,0.5]},
 "attaques":{"griffer":{"vise":6,"coups":{"2":[son("block.grindstone.use",0.7,0.5)],"9":[fr("^ ^1 ^1.6",1.7,7),son("entity.player.attack.sweep",0.9,0.5),pa(bloc("deepslate"),"^ ^1.2 ^1.5",".4 .4 .4",0.1,14)]},"repos":[14,26]}},
 "choix":[{"quand":"proche","action":"griffer"}],
 "butin":[{"objet":"cobbled_deepslate","min":2,"max":6},{"objet":"amethyst_shard","min":1,"max":4},{"objet":"emerald","min":2,"max":5}]}
M["filoche"]={"nom":"Filoche","couleur":"light_purple","corps":"ravager","echelle":0.48,"vie":20,"armure":4,"affinites":{"end":10},"vitesse":0.36,"vue":36,"stabilite":0,"garde":{"reveil":14,"pas":0.24},
 "distances":{"arret":1.5,"proche":2.1,"moyen":3.4,"loin":9},"sons":{"repos":["entity.spider.ambient",0.6,1.6],"blesse":["entity.spider.hurt",0.8,1.6],"mort":["entity.spider.death",0.8,1.6]},
 "attaques":{"bite":{"vise":5,"coups":{"8":[fr("^ ^.5 ^1.2",1.5,4),son("entity.fox.bite",0.8,1.4)]},"repos":[12,24]}},
 "saut":{"cri":["entity.spider.ambient",0.8,2.0],"morsure":[fr("^ ^.5 ^.8",1.5,4),son("entity.fox.bite",0.9,1.3)],"choc":[son("entity.spider.step",1,0.8)]},
 "choix":[{"quand":"proche","action":"bite"},{"quand":"saut","chance":45,"action":"pounce"}],
 "butin":[{"objet":"string","min":1,"max":3},{"objet":"spider_eye","min":1,"max":1,"chance":0.25}]}
M["crachesoie"]={"nom":"Crachesoie","couleur":"light_purple","corps":"ravager","echelle":0.8,"vie":52,"armure":10,"affinites":{"end":15},"vitesse":0.27,"vue":38,"stabilite":0.4,"garde":{"reveil":19,"pas":0.18},
 "distances":{"arret":2.6,"proche":3.2,"moyen":4.6,"loin":18},"sons":{"repos":["entity.spider.ambient",0.9,0.8],"blesse":["entity.spider.hurt",1,0.8],"mort":["entity.spider.death",1.1,0.7]},
 "attaques":{
  "planter":{"vise":7,"coups":{"2":[son("entity.spider.ambient",0.9,0.6)],"12":[fr("^ ^.6 ^2.2",1.7,6),son("entity.evoker_fangs.attack",0.8,1.2),pa(bloc("deepslate"),"^ ^.1 ^2.3",".5 .1 .5",0.1,16)]},"repos":[16,28]},
  "cracher":{"vise":15,"coups":{"3":[son("entity.spider.ambient",1.1,0.5)],"18":[pv("cracher")]},"repos":[34,56]}},
 "choix":[{"quand":"proche","action":"planter"},{"quand":"loin","chance":55,"action":"cracher"}],
 "butin":[{"objet":"string","min":3,"max":7},{"objet":"spider_eye","min":1,"max":2,"chance":0.4},{"objet":"emerald","min":1,"max":3,"chance":0.5}]}
mo={"2":[son("entity.spider.ambient",2,0.4)],"12":[son("entity.ravager.step",1.6,0.5)],"13":[pv("quitter_le_sol")]}
for t in range(14,35): mo[str(t)]=[pv("grimper")]
for t in (40,52,64,76): mo[str(t)]=[pv("lacher_filoche")]
mo["90"]=[pv("lacher_crachesoie")]
for t in range(98,128): mo[str(t)]=[pv("ramper")]
mo["128"]=[pv("menacer"),son("entity.spider.death",2,0.4)]
mo["134"]=[pv("menacer")]
for t in range(136,146): mo[str(t)]=[pv("tomber")]
mo["146"]=[pv("ecraser")]
M["arachnoire"]={"nom":"Arachnoire","couleur":"dark_purple","corps":"ravager","echelle":1.55,"vie":1000,"armure":32,"affinites":{"end":44},"vitesse":0.24,"vue":60,"stabilite":1,"chef":True,"craint_pas_le_feu":True,"garde":{"reveil":25,"pas":0.16},
 "distances":{"arret":4.0,"proche":5.6,"moyen":8.0,"loin":28},"sons":{"repos":["entity.spider.ambient",2,0.4],"blesse":["entity.spider.hurt",1.2,0.5],"mort":["entity.spider.death",2,0.4]},
 "attaques":{
  "pattes":{"vise":12,"coups":{"3":[son("entity.spider.ambient",1.6,0.5)],"18":[fr("^1.2 ^1 ^4.6",2.0,12),fr("^-1.2 ^1 ^4.6",2.0,12),son("entity.evoker_fangs.attack",1.5,0.5),pa(bloc("deepslate_tiles"),"^ ^.1 ^4.8","1.6 .1 .8",0.2,60)]},"repos":[18,30]},
  "fauche":{"vise":11,"coups":{"4":[son("entity.ravager.ambient",1,0.5)],"16":[son("entity.player.attack.sweep",1.8,0.4)],"17":[fr("^3 ^1 ^3",2.4,10),fr("^ ^1 ^4.4",2.5,10),fr("^-3 ^1 ^3",2.4,10),pa("sweep_attack","^ ^1.2 ^4","2.2 .2 .8",0,8)]},"repos":[18,30]},
  "morsure":{"vise":10,"coups":{"4":[son("entity.spider.ambient",1.8,0.7)],"16":[fr("^ ^1 ^4",2.0,14),son("entity.fox.bite",1.6,0.4)]},"repos":[20,34]},
  "toile":{"vise":18,"coups":{"4":[son("entity.spider.ambient",2,0.3)],"23":[pv("lancer")]},"repos":[26,42]},
  "monter":{"vise":0,"coups":mo,"repos":[30,46],"pause_pouvoir":900}},
 "choix":[{"quand":"pouvoir","vie_max":500,"action":"monter"},{"quand":"proche","chance":34,"action":"morsure"},{"quand":"proche","chance":67,"action":"fauche"},{"quand":"proche","action":"pattes"},{"quand":"moyen","chance":55,"action":"pattes"},{"quand":"moyen","chance":90,"action":"toile"},{"quand":"loin","chance":45,"action":"toile"}],
 "butin":[{"objet":"diamond","min":7,"max":13},{"objet":"string","min":10,"max":24},{"objet":"netherite_scrap","min":3,"max":5},{"objet":"golden_apple","min":3,"max":6},{"objet":"emerald","min":8,"max":20}]}
A="clignombre.monstres."; V="clignombre.monstres.var"
J("monstres.json",{"monstres":M,
 "charger":[f"scoreboard objectives add {V} dummy","# instant de fin de l'élan d'une statue repoussée, et coups de pioche reçus",f"scoreboard objectives add {A}elan dummy",f"scoreboard objectives add {A}pioche dummy","# ticks d'aveuglement restants d'un joueur, et de vol d'une boule de soie",f"scoreboard objectives add {A}aveugle dummy",f"scoreboard objectives add {A}vol dummy"],
 "tick":["# les statues : de la pierre, et figées dès qu'on les regarde",
  f"execute as @e[type=minecraft:husk,tag={A}guettepierre,tag=!clignombre.pierre] run function clignombre:monstres/guettepierre/pouvoir/durcir",
  f"execute as @e[type=minecraft:item_display,tag={A}racine.guettepierre,tag=!moteur.sommeil,scores={{moteur.mort=0}}] at @s run function clignombre:monstres/guettepierre/pouvoir/veiller",
  "# la soie en vol, puis ceux qu'elle aveugle",
  f"execute as @e[type=minecraft:block_display,tag=clignombre.soie] at @s run function clignombre:monstres/soie/voler",
  f"execute as @a[scores={{{A}aveugle=1..}}] run function clignombre:monstres/soie/aveugle"]})
P="datapacks/clignombre-monstres/data/clignombre/function/monstres/"
J("datapacks/clignombre-monstres/data/clignombre/tags/block/transparent.json",{"values":TRANSPARENT})
# ---- le regard
W(P+"guettepierre/pouvoir/regard/chercher.mcfunction","""
# Exécutée par la statue, à ses pieds. #vu vaut 1 si un joueur la voit.
scoreboard players set #vu clignombre.monstres.var 0
# d'abord ceux qui sont tournés vers elle (à 70 degrés près), puis on vérifie que rien ne la cache
execute as @a[distance=..48,gamemode=!spectator,tag=!clignombre.aveugle] positioned ~ ~1.2 ~ facing entity @s eyes positioned as @s positioned ^ ^ ^-1 rotated as @s positioned ^ ^ ^-1 if entity @s[distance=..1.147] run tag @s add clignombre.tourne
execute as @a[distance=..48,tag=clignombre.tourne] if score #vu clignombre.monstres.var matches 0 run function clignombre:monstres/guettepierre/pouvoir/regard/rayons
tag @a[tag=clignombre.tourne] remove clignombre.tourne
""")
W(P+"guettepierre/pouvoir/regard/rayons.mcfunction","""
# Quatre lignes de vue, de la tête, des genoux et des deux épaules jusqu'aux yeux du joueur.
execute positioned ~ ~1.9 ~ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
execute if score #vu clignombre.monstres.var matches 0 positioned ~ ~.6 ~ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
execute if score #vu clignombre.monstres.var matches 0 facing entity @s eyes positioned ^.5 ^1.3 ^ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
execute if score #vu clignombre.monstres.var matches 0 facing entity @s eyes positioned ^-.5 ^1.3 ^ facing entity @s eyes run function clignombre:monstres/guettepierre/pouvoir/regard/pas
""")
W(P+"guettepierre/pouvoir/regard/pas.mcfunction","""
execute unless block ~ ~ ~ #clignombre:transparent run return fail
execute if entity @s[distance=..2] run return run scoreboard players set #vu clignombre.monstres.var 1
execute if entity @s[distance=..52] facing entity @s eyes positioned ^ ^ ^.7 run function clignombre:monstres/guettepierre/pouvoir/regard/pas
""")
G=P+"guettepierre/pouvoir/"; g="clignombre:monstres/guettepierre/pouvoir/"
W(G+"durcir.mcfunction","# De la pierre : aucun coup ne l'entame.\ntag @s add clignombre.pierre\neffect give @s minecraft:resistance infinite 4 true")
W(G+"veiller.mcfunction",f"""
# À chaque tick, exécutée par la racine d'une statue éveillée.
execute on vehicle at @s run function clignombre:monstres/guettepierre/pouvoir/regard/chercher
execute if score #vu {V} matches 1 run return run function {g}vue
execute if entity @s[tag=clignombre.fige] run function {g}liberer
execute if score #q20 moteur.var matches 4 on vehicle if predicate moteur:bouge at @s run playsound minecraft:block.grindstone.use hostile @a[distance=..24] ~ ~ ~ 0.5 0.5
""")
W(G+"vue.mcfunction",f"""
# On la regarde : elle ne bouge plus, même au milieu d'un geste.
scoreboard players set @s gardes.absence 0
execute unless entity @s[tag=clignombre.fige] run function {g}figer
execute if score @s {A}elan > #t moteur.var run return 0
execute on vehicle run data modify entity @s Motion[0] set value 0d
execute on vehicle run data modify entity @s Motion[2] set value 0d
""")
W(G+"figer.mcfunction",f"""
tag @s add clignombre.fige
scoreboard players set @s moteur.action 1
scoreboard players operation @s moteur.suite = #t moteur.var
scoreboard players add @s moteur.suite 100000
execute on vehicle run function moteur:deplacement/figer
execute on vehicle at @s run playsound minecraft:block.deepslate.place hostile @a[distance=..24] ~ ~ ~ 0.8 0.5
""")
W(G+"liberer.mcfunction",f"""
# Plus personne ne la regarde : elle repart, et ne frappe qu'après un court instant.
tag @s remove clignombre.fige
execute store result score @s moteur.recharge run random value 12..20
scoreboard players operation @s moteur.recharge += #t moteur.var
function clignombre:monstres/guettepierre/fin_action
""")
# ---- la frapper : l'épée repousse, la pioche entame
J("datapacks/clignombre-monstres/data/clignombre/advancement/statue_frappee.json",{"criteria":{"coup":{"trigger":"minecraft:player_hurt_entity"}},"rewards":{"function":g+"frappee"}})
W(G+"frappee.mcfunction",f"""
# Un joueur a touché quelque chose (progrès clignombre:statue_frappee) : est-ce une statue, et avec quoi ?
advancement revoke @s only clignombre:statue_frappee
execute at @s unless entity @e[type=minecraft:husk,tag={A}guettepierre,distance=..8,nbt={{HurtTime:10s}}] run return 0
scoreboard players set #outil {V} 0
execute if items entity @s weapon.mainhand #minecraft:swords run scoreboard players set #outil {V} 1
execute if items entity @s weapon.mainhand #minecraft:pickaxes run scoreboard players set #outil {V} 2
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{{arme:"clignombre:burin"}}] run scoreboard players set #outil {V} 3
tag @s add clignombre.frappeur
execute at @s as @e[type=minecraft:husk,tag={A}guettepierre,distance=..8,nbt={{HurtTime:10s}}] at @s run function {g}touchee
tag @s remove clignombre.frappeur
""")
W(G+"touchee.mcfunction",f"""
# Exécutée par le corps de la statue.
scoreboard players set #moi {V} 0
execute on attacker if entity @s[tag=clignombre.frappeur] run scoreboard players set #moi {V} 1
execute if score #moi {V} matches 0 run return 0
execute if score #outil {V} matches 1 run return run function {g}repousser
execute if score #outil {V} matches 2.. run return run function {g}entamer
playsound minecraft:block.anvil.land player @a[distance=..24] ~ ~ ~ 0.25 2
particle minecraft:crit ~ ~1.3 ~ .3 .4 .3 0.1 6 normal @a[distance=..48]
""")
W(G+"repousser.mcfunction",f"""
# L'épée ne lui fait rien, mais la fait reculer de quelques blocs, même figée.
execute on passengers if entity @s[tag=moteur.racine] run function {g}elan
execute rotated as @p[tag=clignombre.frappeur] rotated ~ 0 positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^.3 ^.85 {{Tags:["clignombre.vecteur"]}}
data modify entity @s Motion set from entity @e[type=minecraft:marker,tag=clignombre.vecteur,limit=1] Pos
kill @e[type=minecraft:marker,tag=clignombre.vecteur]
playsound minecraft:item.shield.block player @a[distance=..24] ~ ~ ~ 0.9 0.6
playsound minecraft:block.grindstone.use player @a[distance=..24] ~ ~ ~ 0.6 0.6
particle minecraft:block{{block_state:"minecraft:deepslate"}} ~ ~.1 ~ .4 .1 .4 0.1 14 normal @a[distance=..48]
""")
W(G+"elan.mcfunction",f"scoreboard players operation @s {A}elan = #t moteur.var\nscoreboard players add @s {A}elan 14")
W(G+"entamer.mcfunction",f"""
# Un coup de pioche : une fissure de plus. Au douzième, elle s'écroule. Le burin d'Oriel compte triple.
scoreboard players add @s {A}pioche 1
execute if score #outil {V} matches 3 run scoreboard players add @s {A}pioche 2
playsound minecraft:block.deepslate.break player @a[distance=..24] ~ ~ ~ 1.2 0.7
particle minecraft:block{{block_state:"minecraft:cracked_deepslate_bricks"}} ~ ~1.3 ~ .35 .6 .35 0.1 30 normal @a[distance=..48]
execute on passengers if entity @s[tag=moteur.racine] run function moteur:monstre/rougir
execute if score @s {A}pioche matches 6 run playsound minecraft:block.deepslate_bricks.break player @a[distance=..24] ~ ~ ~ 1.6 0.4
execute if score @s {A}pioche matches 12.. run damage @s 10000 minecraft:generic_kill
""")
# ---- la soie : une boule qui vole droit
S=P+"soie/"; s="clignombre:monstres/soie/"
W(S+"naitre.mcfunction","""
# Une boule de soie part d'ici, dans la direction d'exécution.   Argument : sorte (toile ou crachat)
$summon minecraft:block_display ~ ~ ~ {Tags:["clignombre.soie","clignombre.soie.$(sorte)","clignombre.neuve"],teleport_duration:1,view_range:2f,brightness:{sky:15,block:12},block_state:{Name:"minecraft:cobweb"},transformation:{translation:[-0.45f,-0.45f,-0.45f],left_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=minecraft:block_display,tag=clignombre.neuve,distance=..1] run rotate @s ~ ~
scoreboard players set @e[type=minecraft:block_display,tag=clignombre.neuve,distance=..1] clignombre.monstres.vol 0
tag @e[type=minecraft:block_display,tag=clignombre.neuve,distance=..1] remove clignombre.neuve
""")
W(S+"voler.mcfunction",f"""
scoreboard players add @s {A}vol 1
execute if score @s {A}vol matches 45.. run return run kill @s
execute unless block ~ ~ ~ #clignombre:transparent run return run function {s}eclater
execute positioned ~ ~-.9 ~ if entity @a[distance=..1.35,gamemode=!spectator] run return run function {s}eclater
tp @s ^ ^ ^.85
execute if score #q moteur.var matches 0..1 run particle minecraft:block{{block_state:"minecraft:white_wool"}} ~ ~ ~ .1 .1 .1 0 2 normal @a[distance=..48]
""")
W(S+"eclater.mcfunction",f"""
execute if entity @s[tag=clignombre.soie.toile] positioned ~ ~-.9 ~ as @a[distance=..1.9,gamemode=!spectator,gamemode=!creative] run function {s}toile
execute if entity @s[tag=clignombre.soie.crachat] positioned ~ ~-.9 ~ as @a[distance=..1.7,gamemode=!spectator,gamemode=!creative] run function {s}crachat
particle minecraft:block{{block_state:"minecraft:cobweb"}} ~ ~ ~ .5 .5 .5 0.1 40 normal @a[distance=..48]
playsound minecraft:block.cobweb.break hostile @a[distance=..32] ~ ~ ~ 1.5 0.6
kill @s
""")
W(S+"toile.mcfunction",f"""
# La toile d'Arachnoire, en plein visage : cinq secondes sans rien voir. Pendant ce temps, les statues avancent.
function moteur:frapper {{degats:3,magie:100,element:"end",par:""}}
effect give @s minecraft:blindness 5 0 true
effect give @s minecraft:slowness 3 1 true
scoreboard players set @s {A}aveugle 90
tag @s add clignombre.aveugle
title @s actionbar {{text:"Tu ne vois plus rien. Les statues, si.",color:"gray",italic:true}}
""")
W(S+"crachat.mcfunction","""
# La soie d'un Crachesoie colle aux jambes.
function moteur:frapper {degats:4,magie:100,element:"end",par:""}
effect give @s minecraft:slowness 3 3 true
execute at @s run particle minecraft:block{block_state:"minecraft:cobweb"} ~ ~.3 ~ .3 .2 .3 0 20 normal @a[distance=..48]
""")
W(S+"aveugle.mcfunction",f"scoreboard players remove @s {A}aveugle 1\nexecute if score @s {A}aveugle matches ..0 run tag @s remove clignombre.aveugle")
W(P+"crachesoie/pouvoir/cracher.mcfunction",f"""
playsound minecraft:entity.llama.spit hostile @a[distance=..32] ~ ~ ~ 1.4 0.6
execute positioned ^ ^1.1 ^1.4 facing entity @p[tag=moteur.proie] eyes run function {s}naitre {{sorte:"crachat"}}
""")
Q=P+"arachnoire/pouvoir/"; q="clignombre:monstres/arachnoire/pouvoir/"
W(Q+"lancer.mcfunction","\n".join(["# Trois boules de soie en éventail : on passe entre elles.","playsound minecraft:entity.llama.spit hostile @a[distance=..48] ~ ~ ~ 2 0.4"]+[f'execute positioned ^ ^3.6 ^2 facing entity @p[tag=moteur.proie] eyes rotated ~{a or ""} ~ run function {s}naitre {{sorte:"toile"}}' for a in (-14,0,14)]))
W(Q+"quitter_le_sol.mcfunction","""
# Elle remonte sur son fil.
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
playsound minecraft:entity.breeze.jump hostile @a[distance=..48] ~ ~ ~ 2 0.5
particle minecraft:cloud ~ ~.3 ~ 2 .2 2 0.05 40 normal @a[distance=..64]
""")
FIL="execute positioned ~ ~{} ~ run particle minecraft:end_rod ~ ~3 ~ 0 2.5 0 0 10 normal @a[distance=..64]"
W(Q+"grimper.mcfunction",f"""
execute if block ~ ~4.6 ~ #clignombre:transparent run tp @s ~ ~.75 ~
{FIL.format(3)}
""")
def lache(m): return f"""
# {"Un Crachesoie" if m=="crachesoie" else "Deux Filoches"} descend{"" if m=="crachesoie" else "ent"} du plafond. Jamais plus de huit renforts à la fois.
execute store result score #r moteur.var if entity @e[type=minecraft:item_display,tag={A}renfort,scores={{moteur.mort=0}},distance=..80]
execute if score #r moteur.var matches 8.. run return 0
"""+"\n".join(f"execute positioned ~{x} ~-1.2 ~{z} run function {q}renfort_{m}" for x,z in ([(0,0)] if m=="crachesoie" else [(1.5,1.5),(-1.5,-1.5)]))+"\nplaysound minecraft:entity.spider.ambient hostile @a[distance=..48] ~ ~ ~ 1.6 1.4"
for m in ("filoche","crachesoie"):
    W(Q+f"lacher_{m}.mcfunction",lache(m))
    W(Q+f"renfort_{m}.mcfunction",f"""
execute unless block ~ ~ ~ #clignombre:transparent run return 0
function clignombre:monstres/invoquer/{m}
effect give @n[type=minecraft:ravager,tag={A}{m},distance=..3] minecraft:slow_falling 5 0 true
tag @n[type=minecraft:item_display,tag={A}racine.{m},tag=!{A}renfort,distance=..4] add {A}renfort
particle minecraft:end_rod ~ ~1 ~ 0 1 0 0 12 normal @a[distance=..64]
""")
W(Q+"ramper.mcfunction","""
# Au plafond, elle se place au-dessus de sa proie.
execute facing entity @p[tag=moteur.proie,distance=..60] feet rotated ~ 0 positioned ^ ^ ^.55 if block ~ ~1 ~ #clignombre:transparent if block ~ ~3 ~ #clignombre:transparent run function clignombre:monstres/arachnoire/pouvoir/ramper_pas
execute if score #q20 moteur.var matches 0 run playsound minecraft:entity.spider.step hostile @a[distance=..48] ~ ~ ~ 2 0.4
""")
W(Q+"ramper_pas.mcfunction","""
# déjà au-dessus d'elle : on ne bouge plus
scoreboard players set #la clignombre.monstres.var 0
execute as @p[tag=moteur.proie,distance=..60] at @s run summon minecraft:marker ~ 0 ~ {Tags:["clignombre.dessous"]}
execute positioned ~ 0 ~ if entity @e[type=minecraft:marker,tag=clignombre.dessous,distance=..1.2] run scoreboard players set #la clignombre.monstres.var 1
kill @e[type=minecraft:marker,tag=clignombre.dessous]
execute if score #la clignombre.monstres.var matches 0 run tp @s ~ ~ ~
""")
W(Q+"menacer.mcfunction","# Le sol tremble là où elle va tomber.\nscoreboard players set #pas clignombre.monstres.var 0\nexecute align y run function "+q+"menacer_pas")
W(Q+"menacer_pas.mcfunction","""
# Descend jusqu'au sol.
scoreboard players add #pas clignombre.monstres.var 1
execute if score #pas clignombre.monstres.var matches 40.. run return 0
execute if block ~ ~-1 ~ #clignombre:transparent positioned ~ ~-1 ~ run return run function clignombre:monstres/arachnoire/pouvoir/menacer_pas
"""+"\n".join(f'execute rotated ~{a} 0 run particle minecraft:dust{{color:[0.6,0.1,0.85],scale:2}} ^ ^.15 ^4.6 .1 0 .1 0 3 force @a[distance=..64]' for a in range(0,360,15))+"""
particle minecraft:block{block_state:"minecraft:deepslate_tiles"} ~ ~.1 ~ 2 .1 2 0.1 50 force @a[distance=..64]
playsound minecraft:block.deepslate_tiles.break hostile @a[distance=..48] ~ ~ ~ 1.6 0.4
""")
W(Q+"tomber.mcfunction","scoreboard players set #pas clignombre.monstres.var 0\nfunction "+q+"tomber_pas")
W(Q+"tomber_pas.mcfunction",f"""
# Quatre demi-blocs par tick, sans jamais traverser le sol.
execute unless block ~ ~-.5 ~ #clignombre:transparent run return run tp @s ~ ~ ~
scoreboard players add #pas {V} 1
execute if score #pas {V} matches 5.. run return run tp @s ~ ~ ~
execute positioned ~ ~-.5 ~ run function {q}tomber_pas
""")
W(Q+"ecraser.mcfunction",f"""
# Elle s'écrase : tout ce qui est resté sous elle le paie.
data merge entity @s {{NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}}
tag @s add moteur.frappeur
execute as @e[type=#moteur:cibles,distance=..4.9] run function moteur:frapper {{degats:14,magie:50,element:"end",par:"@n[tag=moteur.frappeur]"}}
tag @s remove moteur.frappeur
effect give @a[distance=..4.9,gamemode=!spectator] minecraft:slowness 2 1 true
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 2 0.5
playsound minecraft:entity.spider.death hostile @a[distance=..64] ~ ~ ~ 1.6 0.4
particle minecraft:block{{block_state:"minecraft:deepslate_tiles"}} ~ ~.2 ~ 2.6 .2 2.6 0.3 160 normal @a[distance=..64]
particle minecraft:explosion ~ ~.5 ~ 2 .2 2 0 8 normal @a[distance=..64]
""")
W(P+"evenement/tomber.mcfunction",f"""
# Un habitant de Clignombre tombe (appelée par #moteur:mort). Arachnoire emmène ses acolytes, et ceux qu'elle aveuglait revoient.
execute unless entity @s[tag={A}racine.arachnoire] run return 0
execute on vehicle run data modify entity @s NoGravity set value 0b
execute as @e[type=minecraft:item_display,tag={A}renfort,scores={{moteur.mort=0}},distance=..80] on vehicle run kill @s
kill @e[type=minecraft:block_display,tag=clignombre.soie]
effect clear @a[distance=..80] minecraft:blindness
""")
J("datapacks/clignombre-monstres/data/moteur/tags/function/mort.json",{"values":["clignombre:monstres/evenement/tomber"]})
