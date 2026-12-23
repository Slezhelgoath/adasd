tag @a[name=SilverScape4171] add gala_in
tp @a[name=SilverScape4171] ~ ~ ~-19 0 0
title @a times 10 60 15
title @a subtitle {"text":"Entra por la alfombra roja"}
title @a title {"text":"¡SILVERSCAPE4171!","color":"light_purple","bold":true}
execute as @a at @s run playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 1 1
summon firework_rocket ~5 ~1 ~-12 {LifeTime:20}
summon firework_rocket ~-5 ~1 ~-12 {LifeTime:20}
schedule function gala:intro/r8 5s
