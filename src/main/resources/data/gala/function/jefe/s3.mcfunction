tp @a ~-45 ~ ~10 90 0
gamemode adventure @a
title @a times 10 60 15
title @a subtitle {"text":""}
title @a title {"text":"Algo se acerca","color":"dark_red","bold":true}
execute as @a at @s run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 1
schedule function gala:jefe/r4 4s
