
execute unless score @s ghef.col.d1.x matches -2147483648..2147483647 run return run function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/1

scoreboard players operation $d1x ghef.col = @s ghef.col.d1.x
scoreboard players operation $d1y ghef.col = @s ghef.col.d1.y
scoreboard players operation $d1z ghef.col = @s ghef.col.d1.z