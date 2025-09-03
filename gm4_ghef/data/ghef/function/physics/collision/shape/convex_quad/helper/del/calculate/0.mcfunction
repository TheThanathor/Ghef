function ghef:physics/collision/shape/convex_quad/helper/delta/pull/0

scoreboard players operation $del0 ghef.col = $e0x ghef.col
scoreboard players operation $del0.t0 ghef.col = $e0y ghef.col
scoreboard players operation $del0.t1 ghef.col = $e0z ghef.col
scoreboard players operation $del0 ghef.col *= $d0x ghef.col
scoreboard players operation $del0.t0 ghef.col *= $d0y ghef.col
scoreboard players operation $del0.t1 ghef.col *= $d0z ghef.col
scoreboard players operation $del0 ghef.col += $del0.t0 ghef.col
scoreboard players operation $del0 ghef.col += $del0.t1 ghef.col
scoreboard players operation $del0 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.del0 = $del0 ghef.col