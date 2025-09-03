function ghef:physics/collision/shape/convex_quad/helper/delta/pull/0

scoreboard players operation $delp3 ghef.col = $e3x ghef.col
scoreboard players operation #delp3.t0 ghef.col = $e3y ghef.col
scoreboard players operation #delp3.t1 ghef.col = $e3z ghef.col
scoreboard players operation $delp3 ghef.col *= $d0x ghef.col
scoreboard players operation #delp3.t0 ghef.col *= $d0y ghef.col
scoreboard players operation #delp3.t1 ghef.col *= $d0z ghef.col
scoreboard players operation $delp3 ghef.col += #delp3.t0 ghef.col
scoreboard players operation $delp3 ghef.col += #delp3.t1 ghef.col
scoreboard players operation $delp3 ghef.col /= $base ghef.col

scoreboard players operation @s ghef.col.delp3 = $delp3 ghef.col