tp @a[tag=!gala_host,tag=!gala_in] ~ ~6 ~6 facing ~ ~3 ~30
fill ~-2 ~1 ~24 ~2 ~11 ~24 air
execute as @a at @s run playsound minecraft:block.wooden_door.open master @s ~ ~ ~ 1 0.6
schedule function gala:intro/r2 2s
