execute at @e[type=marker,tag=gala_origen] positioned ~32 ~5 ~12 run function gala:spleef/piso
execute at @e[type=marker,tag=gala_origen] run tp @a ~32 ~5 ~12
gamemode survival @a
clear @a iron_shovel
give @a iron_shovel[unbreakable={}]
title @a times 10 60 15
title @a subtitle {"text":"El que se cae pierde"}
title @a title {"text":"¡SPLEEF!","color":"aqua","bold":true}
