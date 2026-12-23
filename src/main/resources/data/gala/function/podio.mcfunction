kill @e[type=marker,tag=gala_podio]
summon marker ~ ~ ~ {Tags:["gala_podio"]}
setblock ~ ~-1 ~ gold_block
tellraw @s "Podio listo."
