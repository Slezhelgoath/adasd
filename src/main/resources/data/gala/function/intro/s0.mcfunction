fill ~-10 ~1 ~24 ~10 ~11 ~24 gala:cortina
tp @a[tag=gala_host] ~ ~1 ~29 180 0
gamemode spectator @a[tag=!gala_host]
tp @a[tag=!gala_host,tag=!gala_in] ~ ~6 ~6 facing ~ ~3 ~30
title @a times 10 60 15
title @a subtitle {"text":"El día de hoy nos encontramos en esta hermosa reunión..."}
title @a title {"text":"Premios Vírgenes 2026","color":"gold","bold":true}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
schedule function gala:intro/r1 5s
