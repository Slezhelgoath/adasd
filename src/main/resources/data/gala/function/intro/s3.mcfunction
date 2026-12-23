tp @a[tag=!gala_host,tag=!gala_in] ~ ~6 ~6 facing ~ ~3 ~30
fill ~-10 ~1 ~24 ~10 ~11 ~24 air
title @a times 10 60 15
title @a subtitle {"text":"Y acá tenemos al presentador del evento"}
title @a title {"text":"¡SLEZH!","color":"aqua","bold":true}
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
effect give @a[tag=gala_host] minecraft:jump_boost 5 1 true
execute at @a[tag=gala_host] run summon firework_rocket ~3 ~ ~ {LifeTime:10}
execute at @a[tag=gala_host] run summon firework_rocket ~-3 ~ ~ {LifeTime:10}
schedule function gala:intro/r4 5s
