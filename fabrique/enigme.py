"""L'énigme d'Oriel : cinq signes à tourner sur la porte du carrefour. Écrit le datapack clignombre-monstres/enigme et les images des signes.

Rien n'est noté dans des compteurs : chaque cadran porte sa lettre, et la porte est ouverte quand ses blocs ne sont plus là. Chaque copie de l'île a donc la sienne."""
import sys
from base import *
sys.path.insert(0,str(R/"terrain"))
from fabriquer_ile import SIGNES, PORTE, CARREFOUR, ANTRE, VOILE
from PIL import Image
LETTRES="GOLEMRNCI"; MOT="ORIEL"; DEPART="GMCNO"
A="clignombre.monstres."; E="clignombre:monstres/enigme/"
P="datapacks/clignombre-monstres/data/clignombre/function/monstres/enigme/"
TX=R/"resourcepacks/clignombre-textures/assets/clignombre"
for l in LETTRES:                                                               # 16 x 16, violet clair, avec un bord sombre
    im=Image.new("RGBA",(16,16)); q=im.load(); lignes=SIGNES[l].split("/")
    plein={(3+2*x+i,1+2*y+j) for y,g in enumerate(lignes) for x,c in enumerate(g) if c=="#" for i in (0,1) for j in (0,1)}
    for x,y in plein: q[x,y]=(206,164,255,255) if (x+y)%3 else (232,206,255,255)
    f=TX/f"textures/item/enigme/{l.lower()}.png"; f.parent.mkdir(parents=True,exist_ok=True); im.save(f)
    n=f"clignombre:item/enigme/{l.lower()}"
    f=TX/f"models/item/enigme/{l.lower()}.json"; f.parent.mkdir(parents=True,exist_ok=True); f.write_text(json.dumps({"parent":"minecraft:item/generated","textures":{"layer0":n}}))
    f=TX/f"items/enigme/{l.lower()}.json"; f.parent.mkdir(parents=True,exist_ok=True); f.write_text(json.dumps({"model":{"type":"minecraft:model","model":n}}))
px,pz=PORTE; s=CARREFOUR[2]; X=px-.06
def signe(l,y,z,t,tags):
    # le jeu montre un objet de dos (demi-tour) : un quart de tour le met face à l’ouest, vers celui qui lit
    return (f'summon minecraft:item_display {X:g} {y:g} {z:g} {{Tags:["clignombre.signe"{tags}],brightness:{{sky:15,block:15}},view_range:1f,item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"clignombre:enigme/{l.lower()}"}}}},'
            f'item_display:"none",transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0.70710677f,0f,0.70710677f],scale:[{t}f,{t}f,0.12f],right_rotation:[0f,0f,0f,1f]}}}}')
pose=["# Un joueur approche du carrefour : les mots gravés, et la porte si elle est encore fermée."]
def mot(m,y,z0,pas,t):
    for i,l in enumerate(m): pose.append(signe(l,y,z0+(i-(len(m)-1)/2)*pas,t,""))
mot("GOLEM",s+5.35,pz-7+.5,1.25,1.4); mot("ROC",s+3.15,pz-7+.5,1.25,1.4); mot("MIROIR",s+4.2,pz+7+.5,1.08,1.3)
pose.append(f"execute if block {px} {s+3} {pz} minecraft:chiseled_deepslate run function {E}cadrans")
W(P+"poser.mcfunction","\n".join(pose))
Y=s+3.5
c=[f"# Les cinq cadrans de la porte : clic droit, signe suivant ; clic gauche, signe d'avant."]
for i,l in enumerate(DEPART):
    z=pz-2+i+.5
    c+=[signe(l,Y,z,1.15,f',"clignombre.cadran.signe","clignombre.cadran.{i}"'),
        f'summon minecraft:interaction {X:g} {Y-.75:g} {z:g} {{Tags:["clignombre.cadran","clignombre.cadran.{i}","clignombre.neuf"],width:0.96f,height:1.5f,response:1b}}',
        f'scoreboard players set @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] {A}lettre {LETTRES.index(l)}',
        'tag @e[type=minecraft:interaction,tag=clignombre.neuf,distance=..200] remove clignombre.neuf']
c.append(f'summon minecraft:text_display {px-.04:g} {s+6.2:g} {pz+.5:g} {{Tags:["clignombre.signe"],Rotation:[90f,0f],billboard:"fixed",background:0,line_width:400,brightness:{{sky:12,block:12}},text:{{text:"J\'ai tout écrit. Je ne sais plus qui je suis.",color:"#cbb2e6",italic:true}},transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.8f,0.8f,0.8f],right_rotation:[0f,0f,0f,1f]}}}}')
W(P+"cadrans.mcfunction","\n".join(c))
centre=f"{px-3} {s+3} {pz}"
W(P+"surveiller.mcfunction",f"""
# Deux fois par seconde. Ce qui est posé pendant la préparation de l'île se perd : on le pose donc à l'approche d'un joueur.
execute positioned {centre} if entity @a[distance=..34] unless entity @e[type=minecraft:item_display,tag=clignombre.signe,distance=..16] run function {E}poser
""")
W(P+"clic.mcfunction",f"""
# Exécutée par le cadran touché.
scoreboard players set #sens {A}var 1
execute if data entity @s attack run scoreboard players set #sens {A}var -1
data remove entity @s interaction
data remove entity @s attack
scoreboard players operation @s {A}lettre += #sens {A}var
execute if score @s {A}lettre matches {len(LETTRES)}.. run scoreboard players set @s {A}lettre 0
execute if score @s {A}lettre matches ..-1 run scoreboard players set @s {A}lettre {len(LETTRES)-1}
"""+"\n".join(f"execute if score @s {A}lettre matches {i} positioned ~ ~.75 ~ as @n[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..0.4] run data modify entity @s item.components.\"minecraft:item_model\" set value \"clignombre:enigme/{l.lower()}\"" for i,l in enumerate(LETTRES))+f"""
playsound minecraft:block.grindstone.use block @a[distance=..20] ~ ~ ~ 0.5 1.4
playsound minecraft:block.amethyst_block.chime block @a[distance=..20] ~ ~ ~ 1 0.8
execute """+" ".join(f"if entity @e[type=minecraft:interaction,tag=clignombre.cadran.{i},distance=..8,scores={{{A}lettre={LETTRES.index(l)}}}]" for i,l in enumerate(MOT))+f""" run function {E}ouvrir
""")
W(P+"ouvrir.mcfunction",f"""
# {MOT}. La porte reconnaît son nom.
kill @e[type=minecraft:interaction,tag=clignombre.cadran,distance=..8]
summon minecraft:marker {px} {s+1} {pz} {{Tags:["clignombre.battant"]}}
scoreboard players set @e[type=minecraft:marker,tag=clignombre.battant,distance=..12] {A}vol 0
title @a[distance=..40] times 10 60 20
title @a[distance=..40] subtitle {{text:"La porte se souvient d'elle",color:"gray",italic:true}}
title @a[distance=..40] title {{text:"Oriel",color:"light_purple"}}
playsound minecraft:block.amethyst_block.resonate block @a[distance=..40] ~ ~ ~ 2 0.6
playsound minecraft:block.bell.resonate block @a[distance=..40] ~ ~ ~ 1.4 0.7
particle minecraft:end_rod {px-.5} {s+3.5} {pz+.5} .2 1.4 1.6 0.03 60 normal @a[distance=..48]
""")
o=[f"# La porte rentre dans le sol, rangée par rangée. Exécutée par un repère posé derrière elle.",f"scoreboard players add @s {A}vol 1",
   f"execute if score @s {A}vol matches 30 run kill @e[type=minecraft:item_display,tag=clignombre.cadran.signe,distance=..12]"]
for k in range(5):
    t=34+k*9; y=s+5-k
    o.append(f"execute if score @s {A}vol matches {t} run fill {px} {y} {pz-2} {px+1} {y} {pz+2} minecraft:air")
    o.append(f'execute if score @s {A}vol matches {t} run particle minecraft:block{{block_state:"minecraft:chiseled_deepslate"}} {px} {y+.5:g} {pz+.5:g} .2 .3 1.4 0.1 50 normal @a[distance=..48]')
    o.append(f"execute if score @s {A}vol matches {t} run playsound minecraft:block.deepslate.break block @a[distance=..40] {px} {y} {pz} 1.6 0.5")
o.append(f"execute if score @s {A}vol matches {34+5*9}.. run kill @s")
W(P+"battant.mcfunction","\n".join(o))
W(P+"refermer.mcfunction",f"""
# Remet la porte à neuf. Les signes reviennent à l'approche du prochain joueur.
fill {px} {s+1} {pz-2} {px+1} {s+5} {pz+2} minecraft:chiseled_deepslate
kill @e[type=minecraft:interaction,tag=clignombre.cadran]
kill @e[type=minecraft:item_display,tag=clignombre.signe]
kill @e[type=minecraft:text_display,tag=clignombre.signe]
kill @e[type=minecraft:marker,tag=clignombre.battant]
""")
# ---- la sortie : le voile de soie se déchire quand l'Arachnoire meurt (appelé par donjons.py), et se retisse avec l'île
S_="datapacks/clignombre-monstres/data/clignombre/function/monstres/sortie/"
zs,ys=ANTRE[1],ANTRE[2]; boite=lambda x,X:f"{x} {ys+1} {zs-10} {X} {ys+16} {zs+10}"
W(S_+"ouvrir.mcfunction","# Le voile se déchire : on voit le bout du tunnel.\n"+"\n".join(f"fill {boite(VOILE,VOILE+1)} minecraft:air replace minecraft:{b}" for b in ("cobweb","white_wool","bone_block","barrier"))+f"""
particle minecraft:block{{block_state:"minecraft:white_wool"}} {VOILE} {ys+6} {zs+.5} .4 3 3 0.1 200 force @a[distance=..96]
particle minecraft:end_rod {VOILE+6} {ys+5} {zs+.5} 5 2 2 0.03 120 force @a[distance=..96]
playsound minecraft:block.wool.break block @a[distance=..96] {VOILE} {ys+5} {zs} 3 0.5
playsound minecraft:block.beacon.activate block @a[distance=..96] {VOILE} {ys+5} {zs} 3 1.3
""")
W(S_+"refermer.mcfunction",f"""
# Retisse le voile devant la sortie.
fill {boite(VOILE,VOILE)} minecraft:cobweb replace minecraft:air
fill {boite(VOILE+1,VOILE+1)} minecraft:barrier replace minecraft:air
""")
J("datapacks/clignombre-monstres/data/clignombre/tags/function/reinitialiser.json",{"values":[E+"refermer","clignombre:monstres/sortie/refermer"]})
M=json.loads((R/"monstres.json").read_text("utf8"))
M["charger"]+=["# l'énigme : la lettre montrée par chaque cadran",f"scoreboard objectives add {A}lettre dummy"]
M["tick"]+=["# l'énigme de la porte gravée",f"execute if score #q20 moteur.var matches 7 run function {E}surveiller",f"execute if score #q20 moteur.var matches 17 run function {E}surveiller",
 f"execute as @e[type=minecraft:interaction,tag=clignombre.cadran] if data entity @s interaction at @s run function {E}clic",f"execute as @e[type=minecraft:interaction,tag=clignombre.cadran] if data entity @s attack at @s run function {E}clic",
 f"execute as @e[type=minecraft:marker,tag=clignombre.battant] at @s run function {E}battant"]
J("monstres.json",M)
