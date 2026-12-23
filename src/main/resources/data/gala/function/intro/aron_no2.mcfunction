summon armor_stand ~9 ~1 ~8 {Tags:["gala_aron"],CustomName:'"Aron (?)"',CustomNameVisible:1b}
gamemode spectator @a
tp @a ~5 ~2 ~5 facing ~9 ~1 ~8
effect give @a minecraft:slowness 5 4 true
title @a times 10 60 15
title @a subtitle {"text":"..."}
title @a title {"text":"¿Dónde está Aron?","color":"red","bold":true}
execute as @a at @s run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
