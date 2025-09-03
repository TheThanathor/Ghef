function ghef:physics/collision/shape/convex_quad/helper/delta/pull/2

scoreboard players operation $del2 ghef.col = $e2x ghef.col
scoreboard players operation $del2.t0 ghef.col = $e2y ghef.col
scoreboard players operation $del2.t1 ghef.col = $e2z ghef.col
scoreboard players operation $del2 ghef.col *= $d2x ghef.col
scoreboard players operation $del2.t0 ghef.col *= $d2y ghef.col
scoreboard players operation $del2.t1 ghef.col *= $d2z ghef.col
scoreboard players operation $del2 ghef.col += $del2.t0 ghef.col
scoreboard players operation $del2 ghef.col += $del2.t1 ghef.col
scoreboard players operation $del2 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.del2 = $del2 ghef.col