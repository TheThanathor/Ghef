function ghef:physics/collision/shape/convex_quad/helper/delta/pull/1

scoreboard players operation $del1 ghef.col = $e1x ghef.col
scoreboard players operation $del1.t0 ghef.col = $e1y ghef.col
scoreboard players operation $del1.t1 ghef.col = $e1z ghef.col
scoreboard players operation $del1 ghef.col *= $d1x ghef.col
scoreboard players operation $del1.t0 ghef.col *= $d1y ghef.col
scoreboard players operation $del1.t1 ghef.col *= $d1z ghef.col
scoreboard players operation $del1 ghef.col += $del1.t0 ghef.col
scoreboard players operation $del1 ghef.col += $del1.t1 ghef.col
scoreboard players operation $del1 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.del1 = $del1 ghef.col