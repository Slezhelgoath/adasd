summon armor_stand ~9 ~1 ~8 {Tags:["gala_aron"],CustomName:'"Aron (?)"',CustomNameVisible:1b}
execute as @a at @s run tp @s ~ ~ ~ facing entity @e[type=armor_stand,tag=gala_aron,limit=1]
effect give @a minecraft:slowness 5 4 true
title @a times 10 60 15
title @a subtitle {"text":"..."}
title @a title {"text":"¿Dónde está Aron?","color":"red","bold":true}
execute as @a at @s run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
