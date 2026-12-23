title @a times 10 80 20
title @a subtitle {"text":"Y el ganador es...","color":"white"}
title @a title {"text":"Maestro de Eventos","color":"gold","bold":true}
execute as @a at @s run playsound minecraft:block.note_block.basedrum master @s ~ ~ ~ 1 0.8
schedule function gala:drum/flint 1s
