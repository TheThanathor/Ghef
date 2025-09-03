
execute unless score @s ghef.col.del1 matches -2147483648..2147483647 run return run function ghef:physics/collision/shape/convex_quad/helper/del/calculate/1

scoreboard players operation $del1 ghef.col = @s ghef.col.del1