title @a times 10 80 20
title @a subtitle {"text":"Por los mejores eventos del team","color":"white"}
title @a title {"text":"Flint","color":"gold","bold":true}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @e[type=marker,tag=gala_podio] run give @a[distance=..2,sort=nearest,limit=1] gold_ingot[custom_name='{"text":"Premio: Maestro de Eventos","color":"gold","italic":false}',lore=['{"text":"Flint - Por los mejores eventos del team","color":"white"}'],enchantment_glint_override=true]
execute at @e[type=marker,tag=gala_podio] run function gala:fuegos
schedule function gala:encore 2s
