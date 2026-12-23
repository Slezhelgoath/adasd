kill @e[tag=gala_boss]
difficulty normal
summon wither_skeleton ~-56 ~ ~10 {Tags:["gala_boss"],PersistenceRequired:1b,CustomName:'"Año Viejo"',Health:500f,attributes:[{id:"minecraft:generic.max_health",base:500},{id:"minecraft:generic.scale",base:4},{id:"minecraft:generic.attack_damage",base:6},{id:"minecraft:generic.knockback_resistance",base:1}]}
bossbar add gala:jefe "Año Viejo"
bossbar set gala:jefe max 500
bossbar set gala:jefe color red
bossbar set gala:jefe players @a
give @a diamond_sword
give @a bow[enchantments={levels:{"minecraft:infinity":1}}]
give @a arrow
give @a cooked_beef 32
item replace entity @a armor.head with diamond_helmet
item replace entity @a armor.chest with diamond_chestplate
item replace entity @a armor.legs with diamond_leggings
item replace entity @a armor.feet with diamond_boots
tag @e[tag=gala_boss] remove gala_fase2
schedule function gala:jefe/tick 1s
