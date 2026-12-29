# La première fois seulement : remplit les coffres, puis monte l'île.
execute unless score #installe clignombre.var matches 1 run function clignombre:butin/reinitialiser
execute unless score #installe clignombre.var matches 1 run function clignombre:terrain/installer
