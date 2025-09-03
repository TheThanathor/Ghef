
execute unless score @s ghef.col.d3.x matches -2147483648..2147483647 run return run function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/3

scoreboard players operation $d3x ghef.col = @s ghef.col.d3.x
scoreboard players operation $d3y ghef.col = @s ghef.col.d3.y
scoreboard players operation $d3z ghef.col = @s ghef.col.d3.z