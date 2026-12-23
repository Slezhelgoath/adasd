bossbar remove gala:jefe
kill @e[tag=gala_minion]
title @a times 10 60 15
title @a subtitle {"text":"Adiós, 2026"}
title @a title {"text":"¡FELIZ AÑO NUEVO!","color":"gold","bold":true}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute as @a at @s run summon firework_rocket ~ ~1 ~3 {LifeTime:20,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"large_ball",colors:[I;16766720],has_twinkle:true}]}}}}
