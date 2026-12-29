"""Coffres, livres, armes et leurs pouvoirs."""
from base import *
B="datapacks/clignombre-butin/data/clignombre/"
U=lambda a,b:{"type":"minecraft:uniform","min":a,"max":b}
it=lambda n,a,b,w=1:{"type":"minecraft:item","name":"minecraft:"+n,"weight":w,"modifier":{"type":"minecraft:set_count","count":U(a,b)}}
en=lambda n,a,b,w=1:{"type":"minecraft:item","name":"minecraft:"+n,"weight":w,"modifier":{"type":"minecraft:enchant_with_levels","levels":U(a,b),"options":"#minecraft:in_enchanting_table"}}
t=lambda v,w=1:{"type":"minecraft:loot_table","value":"clignombre:"+v,"weight":w}
def pool(e,r=1,c=None):
    p={"rolls":r}
    if c: p["condition"]={"type":"minecraft:random_chance","chance":c}
    return {**p,"entries":e}
def coffre(n,*pools,armure=.7):
    J(B+f"loot_table/coffres/{n}.json",{"type":"minecraft:chest","pools":[*pools,pool([t("armures/soie_noire")],1,armure if armure<1 else None)]})
pioche={"type":"minecraft:item","name":"minecraft:iron_pickaxe","modifier":{"type":"minecraft:set_components","components":{"minecraft:item_name":{"text":"Pioche de la réparatrice","color":"white"},"minecraft:lore":[{"text":"La seule chose que la pierre d'ici respecte","color":"gray","italic":False}]}}}
coffre("vestibule",pool([it("bread",4,8),it("cooked_beef",3,6)],2),pool([it("arrow",10,24,2),it("experience_bottle",3,7,2),it("iron_ingot",3,7,2),it("golden_apple",1,2,1)],3),armure=.4)
coffre("piliers",pool([t("armes/crochet")],1,.7),pool([it("emerald",3,7,2),it("gold_ingot",3,8,3),it("arrow",12,28,2),it("golden_carrot",3,7,2),it("experience_bottle",4,9,2)],U(4,6)),pool([en("diamond_boots",14,24),en("iron_chestplate",16,26),en("diamond_pickaxe",12,20)],1,.7))
# le mode d'emploi des statues, un peu plus loin que l'entrée : dans la salle des piliers
coffre("indices",pool([t("livres/1_mise_en_garde")]),pool([pioche],3),pool([it("emerald",3,7,2),it("gold_ingot",3,8,3),it("arrow",12,28,2),it("golden_carrot",3,7,2),it("experience_bottle",4,9,2)],U(3,5)),pool([en("diamond_boots",14,24),en("iron_chestplate",16,26),en("diamond_pickaxe",12,20)],1,.7))
coffre("carrefour",pool([t("livres/2_les_trois_mots")]),pool([it("amethyst_shard",3,8,2),it("emerald",3,7,2),it("gold_ingot",3,8,2),it("golden_apple",1,2,1)],U(3,5)),pool([t("armes/patte_crachesoie")],1,.5))
coffre("cocons",pool([t("livres/3_le_porteur")],1,.8),pool([t("armes/patte_crachesoie"),t("armes/masse")],1,.7),pool([it("string",4,12,2),it("diamond",1,4,2),it("emerald",4,9,2),it("golden_apple",1,3,2),it("experience_bottle",6,14,2)],U(4,6)),pool([en("diamond_helmet",18,28),en("diamond_leggings",18,28),en("book",18,28)],1,.8))
coffre("oriel",pool([t("armes/burin")]),pool([t("livres/4_derniere_page")]),pool([it("diamond",3,7,3),it("netherite_scrap",1,2,1),it("golden_apple",2,4,2),it("experience_bottle",10,20,2),it("emerald",8,16,2)],U(4,6)),pool([en("book",26,34)],2),armure=1)
coffre("arachnoire",pool([t("armes/dard")]),pool([t("livres/5_elle_garde_tout")],1,.8),pool([it("diamond",3,7,3),it("netherite_scrap",1,3,2),it("golden_apple",2,4,2),it("experience_bottle",12,24,2),it("emerald",8,18,2)],U(5,7)),pool([en("diamond_chestplate",26,34),en("diamond_leggings",26,34),en("book",28,36)]),armure=1)
X="(le nom est effacé)"
L={"1_mise_en_garde":("Mise en garde",X,["Si tu lis ceci, la porte noire s'est ouverte. Dommage.","Les statues ne bougent pas quand on les regarde.\n\nJ'insiste sur le mot « quand ».","L'épée les repousse. Rien ne les blesse, sauf une pioche, et il faut insister.\n\nJe t'en laisse. Moi, je n'ai plus le cœur à les casser.","À plusieurs, un seul regard suffit.\n\nDécidez tout de suite qui ne cligne pas."]),
"2_les_trois_mots":("Les trois mots",X,["J'ai appris à écrire dans une vallée où les pierres marchent. Leurs signes sont les seuls que je n'oublie pas.","À gauche de ma porte, j'ai gravé ce que je réparais là-bas.\n\nEn dessous, ce qu'on trouve quand on les ouvre.","À droite, ce que je ne regarde plus. Il y a une femme dedans, et elle ne me dit rien.","Ma porte ne s'ouvre qu'à mon nom.\n\nC'est une très bonne serrure. Même moi, je ne peux plus entrer."]),
"3_le_porteur":("Carnet d'un porteur","Tobin, porteur",["Elle m'a engagé pour descendre des livres. Vingt-deux caisses. Elle les a tous écrits, elle n'en a lu aucun.","Au carrefour, j'ai crié : « Oriel ! Votre caisse ! »\n\nElle a regardé derrière elle pour voir à qui je parlais.","Les statues la suivaient comme des chiens. Dès qu'elle se retournait, elles se cachaient les yeux.\n\nJe crois que c'était par politesse.","Il y a une corde blanche au plafond. Je n'ai pas apporté de corde."]),
"4_derniere_page":("Dernière page","Oriel",["Oriel.\n\nC'était donc ça. C'est court. J'aurais dû m'en souvenir.","Les Guettepierres ne sont pas méchants. Je les ai taillés pour qu'on les regarde.\n\nQuand personne ne regarde, ils viennent demander pourquoi.","Je tissais des phrases pour ne rien perdre. Un soir, quelque chose s'est mis à tisser aussi, plus bas, dans le noir.","Prends mon burin. Il se souvient de la pierre mieux que moi.\n\nEt si tu remontes dans la vallée, dis-leur bonjour. Ils sauront de la part de qui."]),
"5_elle_garde_tout":("Écrit sur de la soie","Sans signature",["Elle ne mange pas les gens. Elle mange ce qu'ils oublient.\n\nPar ici, on oublie beaucoup.","Vingt-deux caisses de livres. Il ne reste que les couvertures.","Elle a huit yeux et ne cligne d'aucun.\n\nC'est pour ça que les statues lui obéissent."])}
for k,(ti,au,pg) in L.items():
    J(f"datapacks/clignombre-histoire/data/clignombre/loot_table/livres/{k}.json",{"type":"minecraft:chest","pools":[{"rolls":1,"entries":[{"type":"minecraft:item","name":"minecraft:written_book","modifier":{"type":"minecraft:set_components","components":{"minecraft:written_book_content":{"title":{"raw":ti},"author":au,"pages":[{"raw":{"text":x}} for x in pg],"resolved":True}}}}]}]})
W("datapacks/clignombre-histoire/data/clignombre/function/histoire/recevoir.mcfunction","# Donne les cinq livres.   /function clignombre:histoire/recevoir\n"+"\n".join(f"loot give @s loot clignombre:livres/{k}" for k in L))
# ---- armes
G={"crochet":{"nom":"Crochet de Filoche","couleur":"light_purple","description":"Un coup sur trois colle la cible au sol","objet":"iron_sword","degats":9,"coups_par_seconde":2.0,"usure":900,"pouvoir":True,"rarete":"uncommon"},
"patte_crachesoie":{"nom":"Patte de Crachesoie","couleur":"light_purple","description":"Pique de très loin","objet":"iron_spear","degats":13,"coups_par_seconde":1.2,"allonge":2,"usure":1000,"rarete":"rare"},
"masse":{"nom":"Poing de Guettepierre","couleur":"gray","description":"Un coup sur trois envoie voler tout ce qui entoure la cible","objet":"iron_axe","degats":19,"coups_par_seconde":0.85,"usure":1200,"enchantements":{"knockback":2},"pouvoir":True,"rarete":"rare"},
"burin":{"nom":"Burin d'Oriel","couleur":"light_purple","description":"Une pioche. Chaque coup compte triple sur les statues","objet":"diamond_pickaxe","degats":12,"coups_par_seconde":1.4,"usure":2200,"enchantements":{"efficiency":3,"unbreaking":3},"rarete":"epic"},
"dard":{"nom":"Dard d'Arachnoire","couleur":"dark_purple","description":"Toutes les 6 s, enferme dans la soie tous les ennemis autour de la cible","objet":"netherite_sword","degats":17,"coups_par_seconde":1.4,"usure":2600,"enchantements":{"sharpness":3,"unbreaking":3},"pouvoir":True,"rarete":"epic"}}
for v in G.values(): v["affinite"]="end"
J("armes.json",G)
Q="datapacks/clignombre-armes/data/clignombre/"; O="clignombre.armes."
C="@n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8]"
W(Q+"function/armes/charger.mcfunction",f"""
# Au chargement du monde ou après /reload.
scoreboard objectives add {O}var dummy
# coups portés avec le Crochet et avec le Poing, instant du prochain filet
scoreboard objectives add {O}pouvoir dummy
scoreboard objectives add {O}accrocs dummy
scoreboard objectives add {O}coups dummy
scoreboard objectives add {O}filet dummy
scoreboard players set #t {O}var 0
""")
W(Q+"function/armes/tick.mcfunction",f"scoreboard players add #t {O}var 1")
W(Q+"function/armes/pouvoir/crochet.mcfunction",f"""
# Crochet de Filoche : le troisième coup porté colle la cible au sol.
execute unless entity {C} run return 0
scoreboard players add @s {O}accrocs 1
execute if score @s {O}accrocs matches ..2 run return 0
scoreboard players set @s {O}accrocs 0
effect give {C} minecraft:slowness 3 4 true
execute at {C} run particle minecraft:block{{block_state:"minecraft:cobweb"}} ~ ~.4 ~ .4 .3 .4 0.05 30 normal @a[distance=..64]
playsound minecraft:block.cobweb.place player @a[distance=..48] ~ ~ ~ 1.4 0.7
""")
W(Q+"function/armes/pouvoir/masse.mcfunction",f"""
# Poing de Guettepierre : au troisième coup, tout ce qui entoure la cible s'envole.
execute unless entity {C} run return 0
scoreboard players add @s {O}coups 1
execute if score @s {O}coups matches ..2 run return 0
scoreboard players set @s {O}coups 0
tag @s add {O}porteur
tag {C} add {O}source
execute at @n[tag={O}source,distance=..8] as @e[type=#clignombre:armes/ennemis,tag=!{O}source,distance=..4] run damage @s 13 minecraft:player_attack by @p[tag={O}porteur]
execute at @n[tag={O}source,distance=..8] run effect give @e[type=#clignombre:armes/ennemis,tag=!clignombre.monstres.arachnoire,distance=..4] minecraft:levitation 1 6 true
execute at @n[tag={O}source,distance=..8] run particle minecraft:block{{block_state:"minecraft:deepslate_tiles"}} ~ ~.2 ~ 1.8 .1 1.8 0.2 70 normal @a[distance=..64]
execute at @n[tag={O}source,distance=..8] run playsound minecraft:block.anvil.land player @a[distance=..48] ~ ~ ~ 0.8 0.5
tag @e[tag={O}source,distance=..12] remove {O}source
tag @s remove {O}porteur
""")
W(Q+"function/armes/pouvoir/dard.mcfunction",f"""
# Dard d'Arachnoire : le filet, toutes les 6 secondes au plus.
execute if score @s {O}filet > #t {O}var run return 0
execute unless entity {C} run return 0
scoreboard players operation @s {O}filet = #t {O}var
scoreboard players add @s {O}filet 120
tag @s add {O}porteur
tag {C} add {O}source
execute at @n[tag={O}source,distance=..8] as @e[type=#clignombre:armes/ennemis,tag=!{O}source,distance=..5] run damage @s 14 minecraft:player_attack by @p[tag={O}porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag={O}source,distance=..8] run damage @s 30 minecraft:mob_attack by @p[tag={O}porteur]
execute at @n[tag={O}source,distance=..8] run effect give @e[type=#clignombre:armes/ennemis,tag=!clignombre.monstres.arachnoire,distance=..5] minecraft:slowness 3 6 true
execute at @n[tag={O}source,distance=..8] run particle minecraft:block{{block_state:"minecraft:cobweb"}} ~ ~.6 ~ 2 .6 2 0.1 120 normal @a[distance=..64]
execute at @n[tag={O}source,distance=..8] run playsound minecraft:entity.spider.death player @a[distance=..48] ~ ~ ~ 1 1.4
tag @e[tag={O}source,distance=..12] remove {O}source
tag @s remove {O}porteur
""")
W(Q+"tags/entity_type/armes/ennemis.json",(R.parent/"Portalrush-malenuit/datapacks/malenuit-armes/data/malenuit/tags/entity_type/armes/ennemis.json").read_text("utf8"))
W("datapacks/clignombre-terrain/data/clignombre/function/terrain/verifier.mcfunction","""# La première fois seulement : remplit les coffres, puis monte l'île.
execute unless score #installe clignombre.var matches 1 run function clignombre:butin/reinitialiser
execute unless score #installe clignombre.var matches 1 run function clignombre:terrain/installer""")
b=json.loads((R.parent/"Portalrush-malenuit/datapacks/malenuit-terrain/data/malenuit/worldgen/biome/nuit.json").read_text("utf8"))
b["attributes"].update({"minecraft:visual/fog_color":"#0d0b16","minecraft:visual/sky_color":"#120f1f"}); b["effects"].update({"grass_color":"#6d7a78","foliage_color":"#7c8582"})
J("datapacks/clignombre-terrain/data/clignombre/worldgen/biome/tunnel.json",b)
# ---- l'armure : celle de Malenuit, reteinte (acier -> basalte, sang -> violet)
from PIL import Image
import colorsys
MA=R.parent/"Portalrush-malenuit"
PIECES={"tete":"Capuche de Soie noire","torse":"Cuirasse de Soie noire","jambieres":"Jambières de Soie noire","pieds":"Bottes de Soie noire"}
D="Filée dans le noir, par quelqu'un qui n'oublie rien"
J("armures.json",{"soie_noire":{"nom":"Armure de Soie noire","affinite":"end","matiere":"iron","description":D,"pieces":PIECES,"raretes":{"tete":"rare","torse":"epic","jambieres":"rare","pieds":"uncommon"},"enchantements":{"toutes":{"protection":1,"unbreaking":2},"torse":{"projectile_protection":2},"pieds":{"feather_falling":2}}}})
def teinte(src,dst):
    i=Image.open(src).convert("RGBA"); q=i.load()
    for y in range(i.height):
        for x in range(i.width):
            r,g,b_,a=q[x,y]; h,s,v=colorsys.rgb_to_hsv(r/255,g/255,b_/255)
            if not a: continue
            if s>.45 and (h>.9 or h<.08): h,s,v=.76,s*.62,min(1,v*1.08)
            else: h,s,v=.72,min(1,s*.5+.08),v*.72
            q[x,y]=(*(int(255*c) for c in colorsys.hsv_to_rgb(h,s,v)),a)
    dst.parent.mkdir(parents=True,exist_ok=True); i.save(dst)
for g in (MA/"resourcepacks/malenuit-textures").rglob("*.png"):
    rel=g.relative_to(MA).as_posix()
    if "armures" in rel or "equipment" in rel: 
        n=rel.replace("malenuit","clignombre").replace("convive","soie_noire"); teinte(g,R/n)
        a=R/"armures/soie_noire"/g.name
import re
glyphe=lambda e: re.search(r'"text": ?"([^"]{1,2})"[^}]*?affinites:icones[^}]*\}[^{]*\{\s*"text": ?" \+\d+ '+e,(R/"datapacks/clignombre-armes/data/clignombre/loot_table/armes/dard.json").read_text("utf8"),re.S)[1]
def change(s):
    for a,b in (("Armure de Convive","Armure de Soie noire"),("Heaume de Convive",PIECES["tete"]),("Plastron de Convive",PIECES["torse"]),("Jambières de Convive",PIECES["jambieres"]),("Bottes de Convive",PIECES["pieds"]),
                ("malenuit","clignombre"),("Malenuit","Clignombre"),("convive","soie_noire"),("Le dernier invité n'en a plus besoin",D),('minecraft:thorns": 1','minecraft:projectile_protection": 2'),('"nether"','"end"'),(" Nether"," End"),("#ff7a33","#c58bff"),(glyphe("Nether"),glyphe("End"))): s=s.replace(a,b)
    return s
if (R/"datapacks/clignombre-armes/data/clignombre/loot_table/armes/dard.json").exists():
    for g in [*(MA/"datapacks/malenuit-armures").rglob("*"),*(MA/"resourcepacks/malenuit-textures/assets").rglob("*.json")]:
        rel=g.relative_to(MA).as_posix()
        if g.is_file() and g.suffix!=".png" and ("armures" in rel or "equipment" in rel): W(rel.replace("malenuit","clignombre").replace("convive","soie_noire"),change(g.read_text("utf8")))
