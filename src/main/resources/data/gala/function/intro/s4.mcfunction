title @a times 10 60 15
title @a subtitle {"text":"¡Démosles la bienvenida!"}
title @a title {"text":"Nuestros invitados","color":"yellow","bold":true}
tp @a[tag=!gala_host] ~-27 ~ ~-17
gamemode adventure @a[tag=!gala_host]
schedule function gala:intro/r5 3s
