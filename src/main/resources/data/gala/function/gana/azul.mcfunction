title @a times 10 60 15
title @a subtitle {"text":"Campeones del Evento 1"}
title @a title {"text":"¡Gana el equipo Azul!","color":"blue","bold":true}
give @a[team=azul] gold_ingot[custom_name='"Campeón del Tesoro"',enchantment_glint_override=true]
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
