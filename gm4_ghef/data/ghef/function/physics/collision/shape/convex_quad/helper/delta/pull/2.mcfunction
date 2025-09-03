
execute unless score @s ghef.col.d2.x matches -2147483648..2147483647 run return run function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/2

scoreboard players operation $d2x ghef.col = @s ghef.col.d2.x
scoreboard players operation $d2y ghef.col = @s ghef.col.d2.y
scoreboard players operation $d2z ghef.col = @s ghef.col.d2.z