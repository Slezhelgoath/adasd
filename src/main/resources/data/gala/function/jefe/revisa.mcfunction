scoreboard objectives add gala_vida dummy
execute store result score @s gala_vida run data get entity @s Health
execute if score @s gala_vida matches ..250 run function gala:jefe/fase2
