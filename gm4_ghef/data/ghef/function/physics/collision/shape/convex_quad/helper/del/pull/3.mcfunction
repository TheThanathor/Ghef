
execute unless score @s ghef.col.del3 matches -2147483648..2147483647 run return run function ghef:physics/collision/shape/convex_quad/helper/del/calculate/3

scoreboard players operation $del3 ghef.col = @s ghef.col.del3