effect clear @a minecraft:slowness
kill @e[tag=gala_aron]
gamemode adventure @a
tag @a remove gala_in
title @a times 10 60 15
title @a subtitle {"text":"Pasen a sus lugares"}
title @a title {"text":"¡Que comience la gala!","color":"gold","bold":true}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
