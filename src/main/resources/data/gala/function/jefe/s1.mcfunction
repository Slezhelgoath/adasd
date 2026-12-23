execute as @a at @s run tp @s ~ ~ ~ ~6 ~3
execute as @a at @s run playsound minecraft:entity.generic.explode master @s ~ ~ ~ 1 0.5
execute as @a at @s run tp @s ~ ~ ~ ~-6 ~-3
schedule function gala:jefe/r2 1s
