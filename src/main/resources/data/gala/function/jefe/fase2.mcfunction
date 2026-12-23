tag @s add gala_fase2
effect give @s minecraft:speed 600 1 true
execute at @s run summon lightning_bolt ~3 ~ ~
execute at @s run summon zombie ~2 ~ ~2 {Tags:["gala_minion"]}
execute at @s run summon zombie ~2 ~ ~2 {Tags:["gala_minion"]}
execute at @s run summon zombie ~2 ~ ~2 {Tags:["gala_minion"]}
execute at @s run summon zombie ~2 ~ ~2 {Tags:["gala_minion"]}
title @a times 10 60 15
title @a subtitle {"text":"El año viejo no quiere irse"}
title @a title {"text":"¡FASE 2!","color":"red","bold":true}
