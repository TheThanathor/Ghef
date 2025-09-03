function ghef:physics/collision/shape/convex_quad/helper/delta/pull/2

scoreboard players operation $delp1 ghef.col = $e1x ghef.col
scoreboard players operation #delp1.t0 ghef.col = $e1y ghef.col
scoreboard players operation #delp1.t1 ghef.col = $e1z ghef.col
scoreboard players operation $delp1 ghef.col *= $d2x ghef.col
scoreboard players operation #delp1.t0 ghef.col *= $d2y ghef.col
scoreboard players operation #delp1.t1 ghef.col *= $d2z ghef.col
scoreboard players operation $delp1 ghef.col += #delp1.t0 ghef.col
scoreboard players operation $delp1 ghef.col += #delp1.t1 ghef.col
scoreboard players operation $delp1 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.delp1 = $delp1 ghef.col