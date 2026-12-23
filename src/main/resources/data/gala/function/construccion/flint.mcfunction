title @a times 10 60 15
title @a subtitle {"text":"Mejor construcción"}
title @a title {"text":"¡Flint!","color":"green","bold":true}
give @a[name=Flintsita] gold_ingot[custom_name='"Mejor Constructor"',enchantment_glint_override=true]
execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
