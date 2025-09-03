
execute unless score @s ghef.col.d0.x matches -2147483648..2147483647 run return run function ghef:physics/collision/shape/convex_quad/helper/delta/calculate/0

scoreboard players operation $d0x ghef.col = @s ghef.col.d0.x
scoreboard players operation $d0y ghef.col = @s ghef.col.d0.y
scoreboard players operation $d0z ghef.col = @s ghef.col.d0.z