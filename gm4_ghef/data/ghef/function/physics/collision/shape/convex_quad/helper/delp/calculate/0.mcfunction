function ghef:physics/collision/shape/convex_quad/helper/delta/pull/1

scoreboard players operation $delp0 ghef.col = $e0x ghef.col
scoreboard players operation #delp0.t0 ghef.col = $e0y ghef.col
scoreboard players operation #delp0.t1 ghef.col = $e0z ghef.col
scoreboard players operation $delp0 ghef.col *= $d1x ghef.col
scoreboard players operation #delp0.t0 ghef.col *= $d1y ghef.col
scoreboard players operation #delp0.t1 ghef.col *= $d1z ghef.col
scoreboard players operation $delp0 ghef.col += #delp0.t0 ghef.col
scoreboard players operation $delp0 ghef.col += #delp0.t1 ghef.col
scoreboard players operation $delp0 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.delp0 = $delp0 ghef.col