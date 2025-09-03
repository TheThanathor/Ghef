
scoreboard players operation $d0x ghef.col = $cx ghef.col
scoreboard players operation $d0y ghef.col = $cy ghef.col
scoreboard players operation $d0z ghef.col = $cz ghef.col
scoreboard players operation $d0x ghef.col -= @s ghef.col.p0.x
scoreboard players operation $d0y ghef.col -= @s ghef.col.p0.y
scoreboard players operation $d0z ghef.col -= @s ghef.col.p0.z

scoreboard players operation @s ghef.col.d0.x = $d0x ghef.col
scoreboard players operation @s ghef.col.d0.y = $d0y ghef.col
scoreboard players operation @s ghef.col.d0.z = $d0z ghef.col