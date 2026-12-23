execute store result bossbar gala:jefe value run data get entity @e[tag=gala_boss,limit=1] Health
execute as @e[tag=gala_boss,tag=!gala_fase2] unless entity @s[nbt={Health:500f}] run function gala:jefe/revisa
execute if entity @e[tag=gala_boss] run schedule function gala:jefe/tick 1s
execute unless entity @e[tag=gala_boss] run function gala:jefe/muerto
