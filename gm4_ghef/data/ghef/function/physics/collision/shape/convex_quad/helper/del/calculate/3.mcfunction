function ghef:physics/collision/shape/convex_quad/helper/delta/pull/3

scoreboard players operation $del3 ghef.col = $e3x ghef.col
scoreboard players operation $del3.t0 ghef.col = $e3y ghef.col
scoreboard players operation $del3.t1 ghef.col = $e3z ghef.col
scoreboard players operation $del3 ghef.col *= $d3x ghef.col
scoreboard players operation $del3.t0 ghef.col *= $d3y ghef.col
scoreboard players operation $del3.t1 ghef.col *= $d3z ghef.col
scoreboard players operation $del3 ghef.col += $del3.t0 ghef.col
scoreboard players operation $del3 ghef.col += $del3.t1 ghef.col
scoreboard players operation $del3 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.del3 = $del3 ghef.col