function ghef:physics/collision/shape/convex_quad/helper/delta/pull/3

scoreboard players operation $delp2 ghef.col = $e2x ghef.col
scoreboard players operation #delp2.t0 ghef.col = $e2y ghef.col
scoreboard players operation #delp2.t1 ghef.col = $e2z ghef.col
scoreboard players operation $delp2 ghef.col *= $d3x ghef.col
scoreboard players operation #delp2.t0 ghef.col *= $d3y ghef.col
scoreboard players operation #delp2.t1 ghef.col *= $d3z ghef.col
scoreboard players operation $delp2 ghef.col += #delp2.t0 ghef.col
scoreboard players operation $delp2 ghef.col += #delp2.t1 ghef.col
scoreboard players operation $delp2 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.delp2 = $delp2 ghef.col